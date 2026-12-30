# Control systems in MATLAB

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

These simulations use synthetic data to study cooling, temperature control and backup power. Each project changes one operating condition and compares the response. In the leak detection example, the flow difference crosses the alarm threshold later under stress. The confirmation time stays at two seconds.

## Projects

| No. | Project | Reference result | Main file | Replay |
| --- | --- | --- | --- | --- |
| 01 | [Cooling fault detection](01-Cooling-Diagnostics/) | The leak alarm took 6 s at standard load and 13 s under stress. | [NikulCoolingDiagnostics.m](01-Cooling-Diagnostics/NikulCoolingDiagnostics.m) | [GIF](01-Cooling-Diagnostics/AlarmReplay.gif) · [Video](01-Cooling-Diagnostics/AlarmReplay.mp4) |
| 02 | [Data centre fan control](02-Intelligent-Data-Centre-Cooling/) | Predictive control used 0.483 kWh of fan energy against 1.312 kWh at fixed speed in the standard run. | [NikulSmartCooling.m](02-Intelligent-Data-Centre-Cooling/NikulSmartCooling.m) | [GIF](02-Intelligent-Data-Centre-Cooling/SmartCooling.gif) · [Video](02-Intelligent-Data-Centre-Cooling/SmartCooling.mp4) |
| 03 | [Wafer temperature control](03-Wafer-Temperature-Control/) | Three heater zones reduced the final temperature spread from 28.65 °C to 2.86 °C. | [NikulWaferControl.m](03-Wafer-Temperature-Control/NikulWaferControl.m) | [GIF](03-Wafer-Temperature-Control/WaferControl.gif) · [Video](03-Wafer-Temperature-Control/WaferControl.mp4) |
| 04 | [UPS and emergency power](04-UPS-Emergency-Power/) | Pausing flexible work avoided a 15 s loss of critical power. | Private | [GIF](04-UPS-Emergency-Power/UPSReplay.gif) · [Video](04-UPS-Emergency-Power/UPSReplay.mp4) |
| 05 | [Cleanroom air control](05-Semiconductor-Cleanroom-Control/) | Feedback kept room pressure positive, but the particle count exceeded the threshold for 48 s. | Private | [GIF](05-Semiconductor-Cleanroom-Control/Cleanroom.gif) · [Video](05-Semiconductor-Cleanroom-Control/Cleanroom.mp4) |
| 06 | [Autonomous wafer handling robot](06-Autonomous-Wafer-Handling-Robot/) | Sensor feedback cut the three-wafer stress run from 21.4 s to 20.8 s. | Private | [GIF](06-Autonomous-Wafer-Handling-Robot/WaferRobot.gif) · [Video](06-Autonomous-Wafer-Handling-Robot/WaferRobot.mp4) |
| 07 | [Data centre fire detection](07-Data-Centre-Fire-Detection/) | Confirmation rejected one nuisance alarm and added 9 s of delay under stress. | Private | [GIF](07-Data-Centre-Fire-Detection/FireReplay.gif) · [Video](07-Data-Centre-Fire-Detection/FireReplay.mp4) |

## Running a simulation

Download a linked `.m` file and open it in MATLAB. Select **Run** to start the dashboard. The UPS and cleanroom folders contain public replays and results.

For example, run the cooling diagnostics dashboard from the folder containing `NikulCoolingDiagnostics.m`.

```matlab
NikulCoolingDiagnostics
```

## Testing and limitations

The figures come from independent calculations using the simulation equations. Native MATLAB execution remains unverified. The thresholds are examples for these models.

## Use of AI

AI tools helped edit this README.

## Academic use and attribution

This is a personal student portfolio. Please link to this page when discussing the work, ask me before reusing the material and do not submit it as your own.

No open-source license is granted. [GitHub’s Terms of Service](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service#5-license-grant-to-other-users) and applicable law still apply.
