# Intelligent semiconductor cleanroom control

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

The cleanroom model tracks the pressure difference between the room and the corridor during an internal particle release. Feedback keeps the pressure at least 6.67 Pa above the corridor in the stress test. The particle concentration still exceeds the study threshold for 48 seconds.

## Main project file

The MATLAB source is private. The replay and dashboard below show the simulated particle release.

![Stress replay comparing fixed settings and feedback during a particle release and reduced filtration](Cleanroom.gif)

[Open the 20-second MP4](Cleanroom.mp4) · [Inspect the dashboard at 75 seconds](Dashboard.png)

The GIF, MP4 and still are independent renderings of simulated data. The shaded interval marks the release. Dot density represents the room average. The moving dots are illustrative and do not track individual particles.

## Recirculation and make-up air

At 40 seconds a particle release begins inside the room and the pressure difference drops. The orange room keeps its recirculation fan at 60% and its make-up air setting unchanged. The green room increases filtered recirculation as particle counts rise and adds make-up air as pressure falls.

Positive pressure helps limit particles entering from the corridor. It cannot remove the particles released inside. That distinction matters most when filtration capacity drops to 70% in the stress run.

![At 75 seconds feedback holds positive pressure but the particle count is still above 1,000 per cubic metre](Dashboard.png)

At 75 seconds the release ends. Both rooms reach their peak concentration at that point. The feedback room falls back below 350 particles/m³ at 93 seconds. The fixed room takes until 122 seconds, two seconds after full filtration capacity returns.

## Results over 200 seconds

| Scenario | Settings | Peak particles/m³ | Above 350 | Minimum pressure | Mean fan command |
| --- | --- | ---: | ---: | ---: | ---: |
| Standard | Fixed | 584.1 | 21 s | +2.07 Pa | 60.00% |
| Standard | Feedback | 431.4 | 12 s | +8.67 Pa | 66.79% |
| Stress | Fixed | 2,037.3 | 78 s | −4.00 Pa | 60.00% |
| Stress | Feedback | 1,097.1 | 48 s | +6.67 Pa | 74.50% |

Feedback reduced the stress peak by 46.15% and cut time below corridor pressure from 31 seconds to zero. It also raised the mean fan command by 14.50 percentage points. The model does not calculate electricity consumption.

## Testing and limitations

The standard release lasts 20 seconds. The stronger stress release lasts 35 seconds, with reduced filtration from 40 to 120 seconds. Both rooms start at 60 particles/m³ and +12 Pa. Durations use one-second samples. The 350 particles/m³ threshold is illustrative. No particle size class, ISO classification, wafer yield or actual facility performance is implied.

An independent numerical check reproduced the simulated traces. Native MATLAB validation is pending. The model assumes uniform mixing and ideal measurements.

[ASHRAE on clean spaces](https://handbook.ashrae.org/handbooks/A23/IP/A23_Ch19/a23_ch19_ip.aspx) explains how pressure differences affect air movement. [Berkeley Lab’s demand-controlled filtration study](https://eta.lbl.gov/publications/energy-savings-cleanrooms-demand) describes adjusting recirculation in response to particle counts. The simulated settings and results are specific to this exercise.

## Use of AI

AI tools helped edit this README.
