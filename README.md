[![DOI](https://img.shields.io/badge/DOI-10.82901%2Fnemar.nm000647-blue)](https://doi.org/10.82901/nemar.nm000647)

# Auditory- and visual-evoked activity in newly implanted adult CI recipients: fNIRS of 12 adults with cochlear implants listening to and watching a story


[![Paper DOI](https://img.shields.io/badge/Paper%20DOI-10.1016%2Fj.isci.2022.104737-blue)](https://doi.org/10.1016/j.isci.2022.104737)

NEMAR BIDS-NIRS release converted from the public Mendeley Data v1 fNIRS deposit (BIDS 1.10.0, SNIRF). Please cite the original release and companion paper.

## Original description (repository metadata)

Data reported in Shader et al. (2022), *Contralateral dominance to speech in the adult auditory cortex immediately after cochlear implantation*, iScience.

## Citation and contact

Maureen Shader, Robert Luke (2022). "Auditory- and visual-evoked activity in newly implanted adult CI recipients" (Version 1). Mendeley Data. https://doi.org/10.17632/377b4ff8p6.1. This deposit is a BIDS-NIRS conversion of the 12 SNIRF recordings in that release preserving raw continuous-wave optical intensity sample values.

## Source

- Repository: Mendeley Data (`10.17632/377b4ff8p6.1`, Version 1)
- Dataset DOI: https://doi.org/10.17632/377b4ff8p6.1
- URL: https://data.mendeley.com/datasets/377b4ff8p6/1
- Creators / contributors (repository metadata): Maureen Shader (DataCite creator; Mendeley publisher), Robert Luke (Mendeley Data contributor)
- Publication year: 2022
- Licence stated by the source: CC-BY-4.0 (https://creativecommons.org/licenses/by/4.0/legalcode)
- Associated paper: https://doi.org/10.1016/j.isci.2022.104737 (*Contralateral dominance to speech in the adult auditory cortex immediately after cochlear implantation*, iScience 25(8), 104737, 2022)

## Licence and ethics status (2026-12-11)

- Licence recorded for this deposit: CC-BY-4.0 (matching Mendeley Data Version 1 `10.17632/377b4ff8p6.1`; full legal text in `LICENSE`).
- Ethics approvals recorded in `dataset_description.json` (verbatim from Shader et al., 2022, `10.1016/j.isci.2022.104737`, Experimental model and subject details): "This study was approved by and conducted in accordance with the ethical standards of the Royal Victorian Eye and Ear Hospital human ethics committee, and all participants provided their written informed consent prior to testing."

## At a glance

- 12 participants (`sub-01` to `sub-12`); 1 session (`ses-01`); 12 SNIRF recordings (`*_task-AVCI_nirs.snirf`); 104 NIRS channels per recording.
- Task: `AVCI`. Sampling rate: 3.91 Hz (3.90625 Hz exact, as stored in each `*_nirs.json`).
- Total duration 6.521 h. Raw continuous-wave optical intensity is preserved.

## Contents of this copy (converted vs omitted upstream files)

- Converted and included: the 12 SNIRF recordings, one per participant (`sub-01/ses-01/nirs/` to `sub-12/ses-01/nirs/`), each with `_nirs.json`, `_channels.tsv`, `_events.tsv`, `_optodes.tsv` and `_coordsystem.json` companions, totaling 6.521 hours. The root `task-AVCI_events.json` describes the events columns.
- Omitted from this repository: the 120 upstream files of Mendeley Data v1 (`10.17632/377b4ff8p6.1`): 12 SNIRF source files, which were converted, and 108 native NIRx export files.
- Device and channels: NIRx continuous-wave fNIRS at 760 and 850 nm; every recording has 104 `NIRSCWAMPLITUDE` channels (16 sources, 23 detectors, 52 source-detector pairs x 2 wavelengths, including 8 short-separation pairs < 15 mm) sampled at 3.90625 Hz (31.5 to 33.6 minutes per recording).
- Events: 576 events across the 12 `*_events.tsv` files. Each recording has 48: 18 of code `1.0`, 18 of `2.0`, 10 of `3.0` and 2 of `15.0`, each with the 5 s duration stored in the source SNIRF file. The upstream files do not say which condition each code is. The paper reports 18 auditory-only, 18 visual-only and 10 silent control trials per participant, so the count of code `3.0` matches the control trials, but codes `1.0` and `2.0` have equal counts and cannot be told apart from the counts alone. The two `15.0` events are not explained. `trial_type` therefore keeps the source codes.

## Participants

- `participants.tsv` lists the 12 newly implanted adult cochlear-implant (CI) recipients (`sub-01` to `sub-12`); its only column is `participant_id`.

## Task (from the paper)

Participants followed a children's story presented in short segments of 10 to 16 s, each randomly either auditory-only or visual-only and in chronological order. Auditory segments were played from a loudspeaker at 55 dBA and heard through the newly implanted CI only. Silent control trials lasted 10 s. Segments were separated by random intervals of 15 to 30 s, and three on-screen text summaries of 10 s were shown during the session. Data were acquired with a NIRx NIRScout. See Shader et al. (2022), https://doi.org/10.1016/j.isci.2022.104737.

## Conversion

- Known SNIRF limitations, left as they are: none of the 12 files has the `/formatVersion` field, and `dataType` is present in only 1 of the 104 `measurementList` groups per file. Strict SNIRF validators may report both.

- Signal arrays, time vectors, optode positions (3-D NIRx template coordinates in MNE head RAS frame, metres), and stimulus groups were copied from the 12 upstream Mendeley SNIRF files without filtering, resampling, cropping, or rescaling. The unit and channel checks in `code/qc/` read all 12 recordings.
- Headers: in all 12 BIDS SNIRF files, `SubjectID` is the two-digit subject number (`01` to `12`), `MeasurementDate` is the placeholder `1985-01-01` and `MeasurementTime` is `00:00:00`. They hold no participant details and no recording date.
- Subject labels: `sub-01` to `sub-12`.

## Quality-control derivatives

- `derivatives/neuralreport/` contains the 4-file automated BIDS quality-control summary (`dataset_description.json`, `README.md`, `summary.json`, and `report.html`) generated during NEMAR curation under the same CC-BY-4.0 licence. It is not part of the upstream Mendeley Data archive.
- Unit and channel-distribution checks are in `code/qc/` (`units.json`, `channels.json`, `recordings.tsv`; see `code/qc/README`).

## Source data and code

- `code/` holds the scripts and reports that produced and checked this copy. Local paths, login and campaign names were replaced with placeholders (`<PATH_TO_DATA>`, `<PATH_TO_WORK>`, `<PATH_TO_GROUP>`) and contact addresses with `contact@example.org`. The shell scripts in `code/pipeline/` read `PATH_TO_WORK`, and `code/pipeline/fnirs_deposit.sh` also reads `PATH_TO_DATA` and `PATH_TO_GROUP`, from the environment. The Python scripts contain the placeholders and need them replaced before use. See `code/README`.
  - `code/pipeline/`: gate, load-check, enrichment, QC and deposit scripts used by the campaign.
  - `code/processing/`: `config.py` and `fnirs_pipeline.py` for one-command processing (see `code/processing/README`).
  - `code/qc/` and `code/review/`: unit and channel checks, and the code review, gate report, load check and deposit verification of this conversion.
  - `code/summary.json`: conversion summary written by the converter.

## Sampling Rate

- 3.91 Hz (3.90625 Hz exact, `SamplingFrequency` in every `*_nirs.json`), for all 12 recordings.

## Directory layout

Files and directories present in this repository:

```
.bidsignore
.gitattributes
.gitignore
.github/workflows/        bids-validation.yml, pr-merge.yml, version-check.yml
.nemar/metadata.json      NEMAR publication metadata
CHANGES                   version history (TAB-separated version headers)
LICENSE                   CC-BY-4.0 licence text
README                    this file
dataset_description.json
participants.tsv
participants.json
task-AVCI_events.json     description of the events columns
code/                     conversion, pipeline, processing, qc and review scripts and reports (see above)
derivatives/neuralreport/ dataset_description.json, README.md, summary.json, report.html
sub-01/ ... sub-12/ses-01/nirs/
    sub-XX_ses-01_coordsystem.json
    sub-XX_ses-01_optodes.tsv
    sub-XX_ses-01_task-AVCI_channels.tsv
    sub-XX_ses-01_task-AVCI_events.tsv
    sub-XX_ses-01_task-AVCI_nirs.json
    sub-XX_ses-01_task-AVCI_nirs.snirf
```

There is no `sub-*_scans.tsv` in this repository.
