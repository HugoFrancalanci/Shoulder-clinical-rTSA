<p align="center">
  <img src="docs/banner.png" alt="Hôpitaux Universitaires de Genève and B-Lab" width="640">
</p>

<h1 align="center">Shoulder Clinical rTSA</h1>

<p align="center">
  A MATLAB toolbox to process shoulder biomechanical data<br>
  before and after reverse shoulder arthroplasty.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Processing-MATLAB-b3124f" alt="MATLAB processing">
  <img src="https://img.shields.io/badge/Input-C3D-b3124f" alt="C3D input files">
  <img src="https://img.shields.io/badge/Platform-Windows-b3124f" alt="Windows">
  <img src="https://img.shields.io/badge/Patient_data-not_included-2b1459" alt="Patient data not included">
</p>

<p align="center"><b>English</b> | <a href="README.fr.md">Français</a></p>

![The same arm movement before and after surgery, then arm elevation for the whole group](docs/overview_en.png)

<p align="center"><sub>Drawn from real recordings, without any identifying information.</sub></p>

## Why

At the Geneva University Hospitals (HUG), quantified shoulder analysis measures how the shoulder moves before and after reverse shoulder arthroplasty. Each session produces many motion, muscle and force recordings.

This repository develops the toolbox that processes them. The aim is a smoother workflow: fewer manual steps, and sessions that run through even when some trials are missing.

## What it measures

| Domain | Content |
|---|---|
| **Kinematics** | Shoulder joint angles, movement cycles, scapulohumeral rhythm |
| **Muscle activity** | Seven muscles per side: anterior, middle and posterior deltoid, upper, middle and lower trapezius, serratus anterior |
| **Force** | Isometric strength, right and left |
| **Pain** | Score from 0 to 10 for each task and side |

| Tasks | |
|---|---|
| **Analytic** | Sagittal elevation, coronal elevation, external rotation, internal rotation |
| **Functional** | Hand to mouth, to head, overhead, behind the back |

## How it works

```mermaid
flowchart LR
    A[C3D files and<br>session sheet] --> B[Pre-processing<br>gaps, smoothing, filtering]
    B --> C[Kinematics<br>and cycle detection]
    C --> D[Session results<br>.mat file]
    D --> E[Before / after<br>comparison report]
```

## Workflow improvements

- **Assisted cycle detection**: cycles are found from a threshold, adjusted and confirmed on the figure. Manual selection stays available.
- **Incomplete sessions accepted**: missing trials are skipped.
- **Calibration files renamed automatically** when their name differs from the protocol.
- **Long folder paths handled**, a common cause of unreadable files on Windows.
- **Session folder chosen in a window**, with no path to edit for each session.

## Getting started

You need Windows and MATLAB with the Signal Processing Toolbox. The C3D reader (BTK) is included.

1. Clone the repository.
2. Set `MainFolder` at the top of `MAIN_Protocol_01.m` to the location of the repository.
3. Prepare one folder per session, outside the repository, with the C3D files in `Raw/` and a completed copy of `Session_template.xlsx` named `Session.xlsx`.
4. For a new session, set `doPreprocessing = true` in `MAIN_Protocol_01.m`.
5. Run the script and select the session folder:

   ```matlab
   MAIN_Protocol_01
   ```

`MAIN_ComparisonReport.m` compares two sessions of the same person, from the `.mat` file in the `Report/` folder of each session. This requires the report section of `MAIN_Protocol_01.m`, currently commented out. Its folders are also set at the top of the file.

## Repository layout

```
0-Preprocessing/
  MAIN_Preprocessing_toolbox.m    pre-processing of the C3D files
  userCommands.txt                markers, muscles, tasks and filters
1-Processing/
  Protocol01/
    MAIN_Protocol_01.m            processing of one session
    MAIN_ComparisonReport.m       comparison of two sessions
    Session_template.xlsx         blank session sheet
    Report/                       report templates and figures
  dependencies/                   third-party functions
docs/                             images of this page
```

Console messages and reports are in French.

## Privacy

This repository is for code only. Session sheets, recordings and local patient lists (`*_local.m`) stay outside it and are ignored by Git.

## License

[CC BY-NC 4.0](LICENSE.md): reuse with credit to the authors, no commercial use. Third-party functions in the `dependencies/` folders keep their own license.
