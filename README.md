# Control Systems Mini-Projects · TH Deggendorf

**Nikul Prajapati** · M.Sc. student in Electrical Engineering and Information Technology · Automation (AT)

I study automation at [Technische Hochschule Deggendorf (THD)](https://www.th-deg.de/et-m-en) in Germany. This is my personal portfolio of Control Systems mini-projects. I use MATLAB to explore how an engineering decision, such as the number of readings needed to confirm an alarm, changes the way a system responds.

## What I investigate

- **Measurement** — Which sensor readings distinguish one fault from another?
- **Decision logic** — When should a controller act on a change, and when should it wait for more evidence?
- **Performance** — How do noise and changing operating conditions affect response time, false alarms and energy use?

## Project index

| No. | Mini-project | Engineering question | Tools and main files |
| --- | --- | --- | --- |
| 01 | [Data centre cooling diagnostics](01-Cooling-Diagnostics/) | How quickly can a detector identify a blocked filter, a coolant leak or a slowing fan? | MATLAB · [NikulCoolingDiagnostics.m](01-Cooling-Diagnostics/NikulCoolingDiagnostics.m) |
| 02 | [Intelligent data centre cooling](02-Intelligent-Data-Centre-Cooling/) | How much fan energy can a predictive controller save, and when does it reach its limit? | MATLAB · [NikulSmartCooling.m](02-Intelligent-Data-Centre-Cooling/NikulSmartCooling.m) |
| 03 | [Semiconductor wafer temperature control](03-Wafer-Temperature-Control/) | Can an average temperature of 100°C hide a hot centre and a cold edge? | MATLAB · [NikulWaferControl.m](03-Wafer-Temperature-Control/NikulWaferControl.m) |
| 04 | [Data centre UPS and emergency power management](04-UPS-Emergency-Power/) | Can pausing flexible work keep critical servers powered through a delayed generator start? | [Dashboard](04-UPS-Emergency-Power/UPSDashboard.png) · [Replay](04-UPS-Emergency-Power/UPSReplay.mp4) |
| 05 | [Intelligent semiconductor cleanroom control](05-Semiconductor-Cleanroom-Control/) | Can airborne particles exceed the study threshold while room pressure stays positive? | [Dashboard](05-Semiconductor-Cleanroom-Control/Dashboard.png) · [Replay](05-Semiconductor-Cleanroom-Control/Cleanroom.mp4) |

## Project 01 · Where did the extra seven seconds go?

The simulated coolant leak alarm took **6 seconds** in the standard run and **13 seconds** under stress. The detector spent exactly two seconds confirming the signal in each case. The extra time came from waiting for the first reading above the threshold.

[![Animated dashboard comparing the standard and stress runs. The first leak alarm appears at 6 seconds and the second at 13 seconds.](01-Cooling-Diagnostics/AlarmReplay.gif)](01-Cooling-Diagnostics/)

[Read the case study](01-Cooling-Diagnostics/) · [View the still dashboard](01-Cooling-Diagnostics/AlarmComparison.png) · [See the results](01-Cooling-Diagnostics/README.md#results) · [Watch the 17-second replay](01-Cooling-Diagnostics/AlarmReplay.mp4)

The dashboard is a visual replay of simulated data. The project uses synthetic sensor readings and illustrative thresholds.

## Project 02 · How far can fan control go?

Over 15 simulated minutes, predictive control used **63.19% less fan energy** than a fixed 90% fan speed in the standard case. Under stress, it saved **44.79%**, but at least one rack still exceeded 28°C for 222 seconds.

[![Six rack temperatures and fan commands during a stress test. The hottest rack reaches 29.13°C at full fan speed.](02-Intelligent-Data-Centre-Cooling/SmartCooling.gif)](02-Intelligent-Data-Centre-Cooling/)

[Read the case study](02-Intelligent-Data-Centre-Cooling/) · [See the performance chart](02-Intelligent-Data-Centre-Cooling/Performance.png) · [Watch the 23-second replay](02-Intelligent-Data-Centre-Cooling/SmartCooling.mp4)

## Project 03 · Can an average hide a hot spot?

At 120 seconds the average wafer temperature was **100.00°C** to two decimal places. The centre was at 116.90°C and the edge at 88.25°C. Giving the outer heater its own feedback reduced the final temperature spread from **28.65°C to 2.86°C** in the standard simulation.

[![Animated temperature maps comparing one heater zone with three during an edge cooling disturbance.](03-Wafer-Temperature-Control/WaferControl.gif)](03-Wafer-Temperature-Control/)

[Read the case study](03-Wafer-Temperature-Control/) · [Inspect the dashboard](03-Wafer-Temperature-Control/WaferDashboard.png) · [Watch the 14-second replay](03-Wafer-Temperature-Control/WaferControl.mp4)

## Project 04 · What if the generator starts late?

In a synthetic 75-second wait for generator power, pausing flexible work kept the critical load online. The baseline lost **15 seconds** of critical service. The trade-off was **40 additional seconds** without flexible service.

[Read the case study](04-UPS-Emergency-Power/) · [View the independent animation](04-UPS-Emergency-Power/UPSReplay.gif) · [Watch the 20-second replay](04-UPS-Emergency-Power/UPSReplay.mp4)

## Project 05 · Does positive pressure guarantee clean air?

In a synthetic cleanroom stress test, feedback kept pressure positive and reduced peak particle concentration by **46.15%**. The room still spent **48 seconds** above the study threshold.

[Read the case study](05-Semiconductor-Cleanroom-Control/) · [View the independent animation](05-Semiconductor-Cleanroom-Control/Cleanroom.gif) · [Watch the 20-second replay](05-Semiconductor-Cleanroom-Control/Cleanroom.mp4)

## Academic use and attribution

This is a personal student portfolio. Please link to this page when discussing the work, ask me before reusing the material and do not submit it as your own.

No open-source license is granted. [GitHub’s Terms of Service](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service#5-license-grant-to-other-users) and applicable law still apply.

---

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.
