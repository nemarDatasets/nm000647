# Review packet: mendeley_377b4ff8p6

- cid: mendeley:377b4ff8p6 | family: snirf | census format: nirx; snirf | device: NIRx | licence: CC-BY-4.0 | census hours 6.52 | census participants 12
- BIDS tree: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/work/mendeley_377b4ff8p6/bids
- converter snapshot: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/4efc8a880f/scripts/fnirs_bids (commit 4efc8a880f)
- dataset config: /voyager/ceph/groups/sdp190/bpinto/fnirs-bids-20261104/code/4efc8a880f/scripts/fnirs_bids/configs/mendeley_377b4ff8p6.json

## Gate report
```json
{
 "id": "mendeley_377b4ff8p6",
 "validator": {
  "rc": 0,
  "errors": 0,
  "warnings": 362,
  "codes": {
   "warning:SIDECAR_KEY_RECOMMENDED": 252,
   "warning:JSON_KEY_RECOMMENDED": 109,
   "warning:TOO_FEW_AUTHORS": 1
  },
  "schema": "1.2.7",
  "validator": null
 },
 "roundtrip": {
  "n": 12,
  "ok": 12,
  "data_exact": 12,
  "n_times_ok": 12,
  "time_equal": 12,
  "mne_ok": 12
 },
 "events": {
  "expected": 576,
  "tsv": 576,
  "src_stim_rows": 576,
  "duplicate_rows": 0,
  "placeholder_rows": 0,
  "from_source_events_tsv": 0
 },
 "warnings": [],
 "privacy": {
  "n_files": 78,
  "findings": 0,
  "kinds": {},
  "tokens_checked": 0
 },
 "files": 78,
 "bytes": 79405810,
 "subjects": 12,
 "hours": 6.521,
 "verdict": "GATE_OK",
 "reasons": []
}
```
## Conversion report summary
- selected format snirf; formats seen {'snirf': 12, 'nirx': 12, 'duplicates_by_fingerprint': 0}; selected 12; ok 12; fail 0; subjects 12 (census measured 12); hours 6.521; subject rules {'bids': 12}
- errors: 0
- first and last recordings (of 12):
  - {"bids": "sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_nirs.snirf", "n_times_src": 7768, "n_times_out": 7768, "n_ch_src": 104, "data_exact": true, "time_equal": true, "events_src": 48, "events_tsv": 48, "events_from": "snirf_stim", "fs": 3.90625, "duration_s": 1988.61, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 3, "extra_nirs_blocks": 0, "renamed_block": 0, "renamed_stim": 4, "added_TimeUnit": 1, "added_FrequencyUnit": 1}, "notes": [], "types": {"NIRSCWAMPLITUDE": 104}}
  - {"bids": "sub-02/ses-01/nirs/sub-02_ses-01_task-AVCI_nirs.snirf", "n_times_src": 7717, "n_times_out": 7717, "n_ch_src": 104, "data_exact": true, "time_equal": true, "events_src": 48, "events_tsv": 48, "events_from": "snirf_stim", "fs": 3.90625, "duration_s": 1975.55, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 3, "extra_nirs_blocks": 0, "renamed_block": 0, "renamed_stim": 4, "added_TimeUnit": 1, "added_FrequencyUnit": 1}, "notes": [], "types": {"NIRSCWAMPLITUDE": 104}}
  - {"bids": "sub-03/ses-01/nirs/sub-03_ses-01_task-AVCI_nirs.snirf", "n_times_src": 7602, "n_times_out": 7602, "n_ch_src": 104, "data_exact": true, "time_equal": true, "events_src": 48, "events_tsv": 48, "events_from": "snirf_stim", "fs": 3.90625, "duration_s": 1946.11, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 3, "extra_nirs_blocks": 0, "renamed_block": 0, "renamed_stim": 4, "added_TimeUnit": 1, "added_FrequencyUnit": 1}, "notes": [], "types": {"NIRSCWAMPLITUDE": 104}}
  - {"bids": "sub-11/ses-01/nirs/sub-11_ses-01_task-AVCI_nirs.snirf", "n_times_src": 7435, "n_times_out": 7435, "n_ch_src": 104, "data_exact": true, "time_equal": true, "events_src": 48, "events_tsv": 48, "events_from": "snirf_stim", "fs": 3.90625, "duration_s": 1903.36, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 3, "extra_nirs_blocks": 0, "renamed_block": 0, "renamed_stim": 4, "added_TimeUnit": 1, "added_FrequencyUnit": 1}, "notes": [], "types": {"NIRSCWAMPLITUDE": 104}}
  - {"bids": "sub-12/ses-01/nirs/sub-12_ses-01_task-AVCI_nirs.snirf", "n_times_src": 7873, "n_times_out": 7873, "n_ch_src": 104, "data_exact": true, "time_equal": true, "events_src": 48, "events_tsv": 48, "events_from": "snirf_stim", "fs": 3.90625, "duration_s": 2015.49, "pos_dim": 3, "mne_ok": true, "edits": {"subject_id": 1, "date": 1, "dropped_tags": 2, "kept_tags": 3, "extra_nirs_blocks": 0, "renamed_block": 0, "renamed_stim": 4, "added_TimeUnit": 1, "added_FrequencyUnit": 1}, "notes": [], "types": {"NIRSCWAMPLITUDE": 104}}
- aggregates over recordings: {'data_exact': 12, 'time_equal': 12, 'mne_ok': 12, 'optodes_differ_from_first_run': 0, 'pos_dim_3': 12, 'events_from_snirf_stim': 12}

## Tree (top level + first subject; tree total 78 files)
- README
- code
- dataset_description.json
- participants.json
- participants.tsv
- sub-01
- sub-02
- sub-03
- sub-04
- sub-05
- sub-06
- sub-07
- sub-08
- sub-09
- sub-10
- sub-11
- sub-12
- task-AVCI_events.json
- sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_nirs.snirf
- sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_channels.tsv
- sub-01/ses-01/nirs/sub-01_ses-01_coordsystem.json
- sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_events.tsv
- sub-01/ses-01/nirs/sub-01_ses-01_optodes.tsv
- sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_nirs.json

## dataset_description.json
```
{
  "Name": "Auditory- and visual-evoked activity in newly implanted adult CI recipients (fNIRS)",
  "BIDSVersion": "1.10.0",
  "DatasetType": "raw",
  "License": "CC-BY-4.0",
  "Authors": [
    "Maureen Shader"
  ],
  "ReferencesAndLinks": [
    "https://doi.org/10.17632/377b4ff8p6",
    "https://doi.org/10.1016/j.isci.2022.104737"
  ],
  "GeneratedBy": [
    {
      "Name": "fnirs_bids converter (ieeg-discovery-agent, scripts/fnirs_bids)",
      "Version": "4efc8a880f",
      "CodeURL": "https://github.com/bruAristimunha/ieeg-discovery-agent/tree/fnirs-bids/scripts/fnirs_bids",
      "Description": "Conversion of the public release to BIDS-NIRS for a private NEMAR copy"
    }
  ],
  "SourceDatasets": [
    {
      "URL": "https://doi.org/10.17632/377b4ff8p6"
    }
  ],
  "HowToAcknowledge": "Please cite the original data release and the associated paper (doi:10.1016/j.isci.2022.104737)."
}

```
## participants.tsv
```
participant_id
sub-01
sub-02
sub-03
sub-04
sub-05
sub-06
sub-07
sub-08
sub-09
sub-10
sub-11
sub-12

```
## participants.json
```
{
  "participant_id": {
    "Description": "BIDS subject label (source code kept when it is a plain code; otherwise replaced by p### to avoid identifying names)"
  }
}

```
## README
```
# Auditory- and visual-evoked activity in newly implanted adult CI recipients (fNIRS)

Private NEMAR copy of a public fNIRS data release, converted to BIDS-NIRS (BIDS 1.10, SNIRF). It is not for publication by this deposit; please obtain and cite the original release.

## Original description (repository metadata, shortened)

Data reported in Shader et al., (2022) Contralateral dominance to speech in the adult auditory cortex immediately after cochlear implantation,

## Source

- Repository: mendeley (mendeley:377b4ff8p6)
- URL: https://doi.org/10.17632/377b4ff8p6
- Creators (repository metadata): Maureen Shader
- Publication year: 2022
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: doi:10.1016/j.isci.2022.104737 (Contralateral dominance to speech in the adult auditory cortex immediately after cochlear implantation) [paper link (confirmed, reverse;title)]

## Contents of this copy

- Recordings converted: 12 of 12 selected (snirf files in the release); subjects: 12; total duration: 6.521 h.
- fNIRS recording files found by the census, by format: {'snirf': 12, 'nirx': 12}. Only the snirf files were converted.
- Other files in the release, not converted (file type: count, from the census inventory): {'inf': 12, 'mat': 12, 'tpl': 12, 'wl1': 12, 'set': 12, 'hdr': 12, 'evt': 12, 'wl2': 12}. They stay available from the source repository.
- Tasks (BIDS task labels): AVCI.
- Device (census): NIRx.
- Wavelengths (census, nm): 760; 850.
- Signal type (census): raw CW intensity (NIRx .wl1/.wl2); raw CW intensity (SNIRF dataType 1).
- BIDS channel types in the converted files (channel count over all runs): {'NIRSCWAMPLITUDE': 1248}. channels.tsv units are n/a unless the SNIRF file states a dataUnit.

## Participants

- participants.tsv lists the 12 converted subjects. The release has no per-subject demographic table, so only participant_id is given.
- Dataset title (repository metadata): newly implanted adult cochlear-implant (CI) recipients. See the associated paper (doi:10.1016/j.isci.2022.104737) for participant details; no per-subject demographics are converted.

## Conversion

- SNIRF files were copied object by object (signals, time, probe, stimuli and auxiliary groups unchanged). Only /nirs/metaDataTags was rewritten: SubjectID set to the BIDS label, MeasurementDate reduced to year-month-01 (or set to unknown when the tag held no date), and tags outside a technical allow-list (units, manufacturer, model, software version, measurement time of day) dropped.
- Subject labels: plain source codes are kept; other source codes (names, initials, dates in folder names) are replaced by p###. The source-file -> BIDS mapping is kept by the depositor and not included.
- No signal was filtered, resampled, cropped or rescaled. The conversion was checked by re-reading every output SNIRF and comparing samples, time vector and channel list with the source file (all equal), and by counting events independently in the source.
- 12 of 12 converted files open with mne.io.read_raw_snirf (MNE-Python).
- Original files are not included under sourcedata/ in this copy (they keep acquisition dates and source folder names that this copy removes); they remain available from the source repository.

## Optode positions

- Positions stored in the source files were kept as they are (dimensions seen: [3]). Coordinate frame: Optode positions as stored in the source SNIRF files, not transformed. The files were written by MNE-Python and carry the tag MNE_coordFrame=4 (MNE head coordinates: RAS frame defined by nasion, LPA and RPA, which are stored among the probe landmarks), in metres. According to the census these positions come from the NIRx probe template, not from individual digitisation.
- Census position class: (a) MNI / template 3D.

## Events

- 576 events over all runs, one events.tsv per run with events; trial_type is the stimulus name in the source file.
- Condition labels found by the census: stim1.0; stim15.0; stim2.0; stim3.0.

## Known gaps

- the event codes (source stim groups stim1.0, stim2.0, stim3.0, stim15.0; NIRx trigger codes 1, 2, 3, 15) are not described in the release files; trial_type keeps the source code, and its mapping to the auditory and visual conditions of the paper is not stated by the source.


```
## sample sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_nirs.json
```
{
  "TaskName": "AVCI",
  "SamplingFrequency": 3.90625,
  "NIRSChannelCount": 104,
  "NIRSSourceOptodeCount": 16,
  "NIRSDetectorOptodeCount": 23,
  "RecordingDuration": 1988.61,
  "RecordingType": "continuous"
}

```
## sample sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_channels.tsv
```
name	type	source	detector	wavelength_nominal	units	status
S1_D1 760	NIRSCWAMPLITUDE	S1	D1	760.0	n/a	good
S1_D16 760	NIRSCWAMPLITUDE	S1	D16	760.0	n/a	good
S2_D1 760	NIRSCWAMPLITUDE	S2	D1	760.0	n/a	good
S2_D17 760	NIRSCWAMPLITUDE	S2	D17	760.0	n/a	good
S3_D1 760	NIRSCWAMPLITUDE	S3	D1	760.0	n/a	good
S3_D2 760	NIRSCWAMPLITUDE	S3	D2	760.0	n/a	good
S4_D1 760	NIRSCWAMPLITUDE	S4	D1	760.0	n/a	good
S4_D2 760	NIRSCWAMPLITUDE	S4	D2	760.0	n/a	good
S5_D1 760	NIRSCWAMPLITUDE	S5	D1	760.0	n/a	good
S5_D2 760	NIRSCWAMPLITUDE	S5	D2	760.0	n/a	good
S5_D3 760	NIRSCWAMPLITUDE	S5	D3	760.0	n/a	good
S6_D3 760	NIRSCWAMPLITUDE	S6	D3	760.0	n/a	good
S6_D4 760	NIRSCWAMPLITUDE	S6	D4	760.0	n/a	good
S6_D18 760	NIRSCWAMPLITUDE	S6	D18	760.0	n/a	good
S7_D3 760	NIRSCWAMPLITUDE	S7	D3	760.0	n/a	good
S7_D5 760	NIRSCWAMPLITUDE	S7	D5	760.0	n/a	good
S7_D6 760	NIRSCWAMPLITUDE	S7	D6	760.0	n/a	good
S8_D3 760	NIRSCWAMPLITUDE	S8	D3	760.0	n/a	good
S8_D4 760	NIRSCWAMPLITUDE	S8	D4	760.0	n/a	good
S8_D5 760	NIRSCWAMPLITUDE	S8	D5	760.0	n/a	good
S8_D6 760	NIRSCWAMPLITUDE	S8	D6	760.0	n/a	good
S8_D7 760	NIRSCWAMPLITUDE	S8	D7	760.0	n/a	good
S8_D19 760	NIRSCWAMPLITUDE	S8	D19	760.0	n/a	good
S9_D5 760	NIRSCWAMPLITUDE	S9	D5	760.0	n/a	good
S9_D6 760	NIRSCWAMPLITUDE	S9	D6	760.0	n/a	good
S9_D7 760	NIRSCWAMPLITUDE	S9	D7	760.0	n/a	good
S9_D13 760	NIRSCWAMPLITUDE	S9	D13	760.0	n/a	good
S10_D8 760	NIRSCWAMPLITUDE	S10	D8	760.0	n/a	good
S10_D9 760	NIRSCWAMPLITUDE	S10	D9	760.0	n/a	good
S10_D20 760	NIRSCWAMPLITUDE	S10	D20	760.0	n/a	good
S11_D8 760	NIR
```
## sample sub-01/ses-01/nirs/sub-01_ses-01_task-AVCI_events.tsv
```
onset	duration	trial_type	value
8.704	5.0	15.0	1.0
26.88	5.0	2.0	1.0
66.816	5.0	1.0	1.0
109.568	5.0	3.0	1.0
163.072	5.0	2.0	1.0
205.824	5.0	2.0	1.0
234.752	5.0	1.0	1.0
274.176	5.0	2.0	1.0
317.184	5.0	3.0	1.0
373.76	5.0	2.0	1.0
413.696	5.0	3.0	1.0
463.36	5.0	1.0	1.0
489.728	5.0	1.0	1.0
521.472	5.0	2.0	1.0
611.328	5.0	1.0	1.0
639.744	5.0	1.0	1.0
668.672	5.0	1.0	1.0
707.584	5.0	2.0	1.0
745.216	5.0	3.0	1.0
805.376	5.0	2.0	1.0
836.352	5.0	1.0	1.0
866.304	5.0	2.0	1.0
907.264	5.0	2.0	1.0
944.384	5.0	1.0	1.0
983.808	5.0	1.0	1.0
1081.088	5.0	2.0	1.0
1114.624	5.0	1.0	1.0
1150.208	5.0	3.0	1.0
1202.688	5.0	2.0	1.0
1238.272	5.0	3.0	1.0
1288.704	5.0	2.0	1.0
1320.704	5.0	1.0	1.0
1351.168	5.0	3.0	1.0
1391.616	5.0	2.0	1.0
1424.384	5.0	3.0	1.0
1476.096	5.0	2.0	1.0
1511.168	5.0	2.0	1.0
1549.568	5.0	1.0	1.0
1586.432	5.0	3.0	1.0
1629.696	5.0	2.0	1.0
1712.896	5.0	1.0	1.0
1753.6	5.0	1.0	1.0
1792.256	5.0	3.0	1.0
1840.896	5.0	1.0	1.0
1874.176	5.0	2.0	1.0
1908.224	5.0	1.0	1.0
1944.832	5.0	1.0	1.0
1981.44	5.0	15.0	1.0

```
## sample sub-01/ses-01/nirs/sub-01_ses-01_optodes.tsv
```
name	type	x	y	z
S1	source	-0.0560197	0.0989296	0.0174384
S2	source	-0.0721639	0.0730645	0.0179371
S3	source	-0.052565	0.0980167	0.0523304
S4	source	-0.0533869	0.0890464	0.0735446
S5	source	-0.0791259	0.0514093	0.05737
S6	source	-0.0866532	0.0142595	0.024229
S7	source	-0.0832573	0.00381266	0.088475
S8	source	-0.0844666	-0.0142706	0.0700316
S9	source	-0.0600157	-0.0466713	0.100324
S10	source	0.0828041	0.0157302	0.0248515
S11	source	0.0808973	-0.0134688	0.0706999
S12	source	0.0792798	0.00496347	0.0891861
S13	source	0.0561054	-0.0462695	0.101057
S14	source	-0.00235726	-0.0725018	0.0976718
S15	source	-0.0323671	-0.0842077	0.053001
S16	source	0.0283811	-0.0842454	0.0531962
D1	detector	-0.0665711	0.0814158	0.0470168
D2	detector	-0.0680479	0.0707966	0.0682915
D3	detector	-0.0859044	0.0189717	0.0650976
D4	detector	-0.0859868	-0.0157126	0.0293062
D5	detector	-0.0712055	-0.0128743	0.107879
D6	detector	-0.0753074	-0.0305424	0.0890146
D7	detector	-0.0726223	-0.0456917	0.0696709
D8	detector	0.0818869	0.0204279	0.0657133
D9	detector	0.0825792	-0.0149002	0.0298681
D10	detector	0.0671277	-0.0121992	0.108573
D11	detector	0.0715256	-0.0299469	0.0898286
D12	detector	0.0690303	-0.045194	0.0703242
D13	detector	-0.0409569	-0.0714971	0.0824493
D14	detector	-0.00220538	-0.0874295	0.0605325
D15	detector	0.0368557	-0.0714512	0.0830189
D16	detector	-0.0500962	0.104471	0.016563
D17	detector	-0.0687889	0.0798305	0.017595
D18	detector	-0.0855782	0.0219467	0.0244166
D19	detector	-0.0861536	-0.00627758	0.068
```
## sample sub-01/ses-01/nirs/sub-01_ses-01_coordsystem.json
```
{
  "NIRSCoordinateSystem": "Other",
  "NIRSCoordinateUnits": "m",
  "NIRSCoordinateSystemDescription": "Optode positions as stored in the source SNIRF files, not transformed. The files were written by MNE-Python and carry the tag MNE_coordFrame=4 (MNE head coordinates: RAS frame defined by nasion, LPA and RPA, which are stored among the probe landmarks), in metres. According to the census these positions come from the NIRx probe template, not from individual digitisation."
}

```
