# Control Systems Mini-Projects · TH Deggendorf

**Nikul Prajapati** · M.Sc. student in Electrical Engineering and Information Technology · Automation (AT)

I study automation at [Technische Hochschule Deggendorf (THD)](https://www.th-deg.de/et-m-en) in Germany. This is my personal portfolio of Control Systems mini-projects. I use MATLAB to explore how an engineering decision, such as the number of readings needed to confirm an alarm, changes the way a system responds.

## What I investigate

- **Measurement** — Which sensor readings distinguish one fault from another?
- **Decision logic** — When should a controller act on a change, and when should it wait for more evidence?
- **Performance** — How do noise and changing operating conditions affect response time, false alarms and energy use?

## Project index

| No. | Mini-project | Engineering question | Tools |
| --- | --- | --- | --- |
| 01 | [Data centre cooling diagnostics](01-Cooling-Diagnostics/) | How quickly can a detector identify a blocked filter, a coolant leak or a slowing fan? | MATLAB |
| 02 | [Intelligent data centre cooling](02-Intelligent-Data-Centre-Cooling/) | How much fan energy can a predictive controller save, and when does it reach its limit? | MATLAB |

## Project 01 · Where did the extra seven seconds go?

The simulated coolant leak alarm took **6 seconds** in the standard run and **13 seconds** under stress. The detector spent exactly two seconds confirming the signal in each case. The extra time came from waiting for the first reading above the threshold.

[![Animated dashboard comparing the standard and stress runs. The first leak alarm appears at 6 seconds and the second at 13 seconds.](01-Cooling-Diagnostics/AlarmReplay.gif)](01-Cooling-Diagnostics/)

[Read the case study](01-Cooling-Diagnostics/) · [View the still dashboard](01-Cooling-Diagnostics/AlarmComparison.png) · [See the results](01-Cooling-Diagnostics/README.md#results) · [Watch the 17-second replay](01-Cooling-Diagnostics/AlarmReplay.mp4)

The dashboard is a visual replay of simulated data. The project uses synthetic sensor readings and illustrative thresholds.

## Project 02 · How far can fan control go?

Over 15 simulated minutes, predictive control used **63.19% less fan energy** than a fixed 90% fan speed in the standard case. Under stress, it saved **44.79%**, but at least one rack still exceeded 28°C for 222 seconds.

[![Six rack temperatures and fan commands during a stress test. The hottest rack reaches 29.13°C at full fan speed.](02-Intelligent-Data-Centre-Cooling/SmartCooling.gif)](02-Intelligent-Data-Centre-Cooling/)

[Read the case study](02-Intelligent-Data-Centre-Cooling/) · [See the performance chart](02-Intelligent-Data-Centre-Cooling/Performance.png) · [Watch the 23-second replay](02-Intelligent-Data-Centre-Cooling/SmartCooling.mp4)

## Academic use and attribution

This is a personal student portfolio. Please link to this page when discussing the work, ask me before reusing the material and do not submit it as your own.

No open-source license is granted. [GitHub’s Terms of Service](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service#5-license-grant-to-other-users) and applicable law still apply.

---

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.
