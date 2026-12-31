# Predictive Maintenance of Industrial Motors

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

A short load spike and a deteriorating bearing can both raise vibration in this simulation. I compared a fixed alarm with a trend forecast to see how much warning the forecast gave before vibration reached the study limit.

In the stress run, the fixed alarm responded to a spike at hour 22. The forecast ignored it and warned at hour 87, **six hours before** the vibration crossed the limit again.

This is a personal simulation project from my master's studies at TH Deggendorf.

## Watch the stress run

[20-second MP4](MotorReplay.mp4) · [Animated GIF](MotorReplay.gif) · [Still dashboard](Dashboard.png)

![Motor bearing at hour 105 with RMS velocity, forecast and six-hour warning lead](Dashboard.png)

The turquoise trace shows measured RMS. The amber trace shows each forecast at the hour it was issued. Watch the red arc grow with bearing wear. Shaft rotation is slowed for visibility.

The images and replays are independent renderings of the offline simulation. Both animations were decoded and checked. The MATLAB source is private.

## How the comparison works

The virtual motor runs at 1,500 rpm. Every hour, the model takes one second of synthetic vibration velocity and calculates its root mean square (RMS). Bearing wear starts at hour 30 and grows faster in the stress run. The stress run also includes a one-hour load disturbance.

The fixed alarm responds to any RMS reading of at least 2.0 mm/s. The forecast uses a three-sample trailing median to reduce the effect of spikes. It fits a line to the last ten filtered readings and projects 12 hours ahead. Two consecutive forecasts at or above the limit trigger a warning.

| Scenario | Fixed alarm after wear begins | Trend warning | Warning lead | Nuisance alarms, fixed / trend |
| --- | ---: | ---: | ---: | ---: |
| Standard | Hour 108 | Hour 97 | 11 h | 0 / 0 |
| Stress | Hour 93 | Hour 87 | 6 h | 1 / 0 |

Lead time is the difference between the two alarm times after wear begins. Each alarm that starts before hour 30 counts separately as a nuisance alarm. The model uses the known wear onset only to score the alarms. The 12-hour forecast horizon does not guarantee 12 hours of warning.

## Testing and limitations

An offline Python simulation generated 121 hourly snapshots per scenario. An independent calculation using the signal amplitudes and a closed-form linear fit reproduced the RMS and forecast values within 0.000000000001 mm/s and matched every alarm state. MATLAB execution, dashboard controls and CSV export remain unverified.

The wear index is dimensionless and can exceed one. The frequencies and limit are assumptions for this exercise. The simulation does not estimate remaining bearing life or establish a maintenance limit for real equipment.

[Case Western Reserve University](https://engineering.case.edu/bearingdatacenter/apparatus-and-procedures) describes a physical motor bearing experiment. [MathWorks](https://au.mathworks.com/help/predmaint/ug/signal-features.html) discusses RMS as a vibration feature. All signals here are synthetic.

## Use of AI

AI assisted with the MATLAB implementation, numerical checks, graphics and documentation.
