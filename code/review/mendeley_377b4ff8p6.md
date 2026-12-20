VERDICT: FIX

# QA review: mendeley_377b4ff8p6 (mendeley:377b4ff8p6, Shader et al. 2022, CI recipients, NIRx -> SNIRF)

## Summary
The 12 source SNIRF files (MNE-exported, 104 CW-amplitude channels, 760/850 nm, 3.90625 Hz) were copied near-natively, and
signal, time and channels match exactly. The events are missing from the BIDS layer, though. Every source file has 48 stimulus rows
in groups named `stim1.0`, `stim2.0`, `stim3.0` and `stim15.0` (18/18/10/2, the same counts as the NIRx `.evt` files). The converter
and the gate's "independent" counter both match only `stim\d+`, so the run reported 0 events, wrote no events.tsv, and the
README says the files "carry no event markers". These groups also have no `name` dataset, so MNE cannot open any output file.
Both problems can be fixed in the converter. Privacy is clean.

## Findings

### P1-1 All 576 events dropped from the BIDS layer (events.tsv missing for 12/12 runs)
- Evidence: source `sub-01_ses-01_task-AVCI.snirf` has `/nirs/stim1.0/data` (18x3), `stim15.0` (2x3), `stim2.0` (18x3) and
  `stim3.0` (10x3), and so do all 12 files. Onsets are in s, the duration column is 5 s and the amplitude column is 1. NIRx `NIRS-*.evt` for every
  recording: 48 rows with the same code split (codes 1, 2, 3, 15 = 18/18/10/2). conversion_report: `events_src 0`,
  `events_tsv 0` for every run. The validator gives `EVENTS_TSV_MISSING` x12. The census lists conditions `stim1.0; stim2.0; stim3.0; stim15.0`
  ("stim/markers inside the recordings").
- Cause: `code/8f018278cb/scripts/fnirs_bids/snirf_io.py:118` `re.fullmatch(r'stim\d+', k)` does not match `stim1.0`, so
  `Recording.stims` is empty. convert.py:220 then counts 0, and no events.tsv is written.
- Fix: accept `stim[^/]*` (at least `stim\d+(\.\d+)?`) in read_snirf. With no `name` dataset, use the suffix as trial_type
  (`1.0`, or normalised to `1`; keep the source label and say so in events.json). Use duration from column 2 and drop
  amplitude 1 or keep it as `value`. Expected result: 48 rows per run, 576 in total. Give events.json a Levels description that states the codes'
  meaning is not given in the files (paper: auditory speech / visual checkerboard conditions, labelled as paper-derived).

### P1-2 Gate cannot detect this loss (events check compares the converter with itself)
- Evidence: `snirf_io.py:274` (`source_event_rows`, documented as the independent HDF5 count) uses the same
  `stim\d+` regex, so the gate gives `expected 0 == tsv 0` and `src_stim_rows 0` → GATE_OK. The NIRx `.evt` files (48 rows each)
  were not consulted, even though the census holds both formats for the same 12 recordings.
- Fix: in source_event_rows, count every child group whose name starts with `stim` and has a `data` dataset. Add a
  gate warning or failure when the SNIRF has stim-like groups but 0 events are counted. Where a NIRx twin of the recording is present,
  check the event count against its `.evt` as well (12/12 have one here).

### P1-3 README states something false about events
- Evidence: README "Events": "The fNIRS files of this release carry no event markers." (emitted by
  `dataset_text.py:403-405` because ne == 0). Two lines later it lists census condition labels, which contradicts it.
- Fix: this resolves itself after P1-1. Also, never print that sentence when stim-like groups or `.evt` files exist in the
  source.

### P1-4 0/12 output files open with MNE (`AttributeError: 'NoneType' object has no attribute 'decode'`)
- Evidence: conversion_report `mne_error` for all runs. The output keeps the source stim groups verbatim, and they have no `name`
  dataset (SNIRF requires `/nirs/stimN/name`, and stim groups must be indexed `stimN`). MNE's read_raw_snirf calls
  `.decode()` on the missing name. README line "0 of 12 converted files open with mne.io.read_raw_snirf" is true, but the copy is
  hard to use and does not conform to SNIRF.
- Fix: in `sanitized_copy` (snirf_io.py:198 ff.), write the stim groups as `stim1..stimN` with a `name` dataset (the source
  suffix) and data unchanged. Record this in `edits` and in the README Conversion section ("stim groups renamed to the SNIRF pattern;
  names added from the group suffix"). Then re-run the round trip and the MNE open test, and expect mne_ok 12/12.

### P2-1 coordsystem.json / README say the frame is unknown, but the source declared it
- Evidence: source metaDataTags `MNE_coordFrame` = 4 (MNE FIFFV_COORD_HEAD), which was dropped by the allow-list. The probe has 55 landmarks,
  including NASION/LPA/RPA. The census notes the positions are the NIRStar/NIRSite template head (MNI-like) from probeInfo.mat.
  coordsystem.json text (dataset_text.py:143) says "The source file does not state the coordinate frame".
- Fix: a dataset config `coord_description` that states the positions are MNE head-frame coordinates (fiducial-based, m),
  derived by the source from the NIRx template montage, not digitised. Keep `NIRSCoordinateSystem: Other` or use the matching BIDS
  label only if justified. Optionally add AnatomicalLandmarkCoordinates from the NASION/LPA/RPA landmarks.

### P2-2 README "Paper text on participants" quotes the wrong sentence
- Evidence: the quoted line is about the montage ("44 source-detector pairs ..."), not participants (census
  `participants_paper_src` mis-extraction, inserted by dataset_text.py:318-325).
- Fix: set `participants_note` in a dataset config, e.g. the paper's "Twelve adult CI recipients ..." sentence, labelled as paper text.
  The age-range and mean-age lines repeat the same sentence twice, so drop one.

### P2-3 Per-subject sex available in the source but not exported
- Evidence: every source file has a `sex` metaDataTag (MNE coding: 1 = male, 2 = female). participants.tsv has only participant_id, and the README says
  "The release has no per-subject demographic table". That is literally true, but sex is in the headers.
- Fix (optional, non-identifying): add a `sex` column decoded from the tag, with participants.json describing the source coding. Do not export
  DateOfBirth. If age is wanted, give only whole years at recording (not DOB-derived to the day).

### P3-1 Short channels and the 44-pair paper montage not explained
- The files hold 52 source-detector pairs (8 under 15 mm per census, median 33.2 mm). The paper text quoted in the README says 44 pairs.
  Add a line saying the 8 short pairs are short-separation channels, if a source confirms it. Otherwise just give the measured
  distance split.

### P3-2 "Original description" is a truncated sentence ending with a comma
- It is the DataCite text verbatim. Mark it "(truncated in the source metadata)" or end it cleanly.

### P3-3 Privacy gate checked 0 tokens
- `forbidden_tokens.txt` is empty and privacy.json reports `tokens_checked 0`, so the gate could not have matched a source subject
  code. My own check (below) found no leak, but the gate should seed its tokens from source SubjectID/DateOfBirth tags.

## Checks performed
- Read the packet, gate_report, conversion_report (all 12 records), subject_map, privacy.json, census row, and the converter code at
  8f018278cb (snirf_io.read_snirf, sanitized_copy, source_event_rows, convert.py event/MNE paths, dataset_text README and coordsystem).
- h5py on all 12 source SNIRFs: shapes (7389-7873 x 104), time step 0.256 s, stim groups/counts, metaDataTags keys.
  Full object walk of the sub-01 source. Output sub-01: stim groups copied (same data), metaDataTags reduced to
  SubjectID, MeasurementDate (day 01), MeasurementTime, LengthUnit, TimeUnit, FrequencyUnit.
- NIRx `.evt`: 12 files with 48 rows each and the same code split as the SNIRF stims, so they corroborate P1-1.
- Subject grouping: source files are already named sub-01..sub-12, and the mapping is identity. That gives 12 subjects, the same as the census and the paper.
  The source SubjectID tags give 11 distinct values across 12 files, but the birth dates are all distinct, so they are 12 different people and
  the 12-subject split is plausible.
- Privacy: none of the source SubjectID or DateOfBirth values appear in any output text file or any SNIRF string dataset
  (0 hits over 65 files). DOB and sex tags were removed, dates are day-01, and README/participants carry no source codes.
- Metadata: License CC-BY-4.0 matches the census. Authors, ReferencesAndLinks (data DOI + paper DOI), GeneratedBy and SourceDatasets
  are present. channels.tsv 104 rows with wavelengths 760/850, matching probe/wavelengths. Source/detector counts 16/23.

## Not covered
- The full round-trip comparison was not re-run (I trusted data_exact/time_equal from the report). The other 11 output files were not walked object by object.
- No check that the SNIRFs and NIRx raw files carry identical samples (only dates/event counts were compared). No BIDS validator re-run.
- The meaning of event codes 1/2/3/15 was not checked against the paper.
