# Data Centre Fire Detection and Emergency Response

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

This simulation asks what happens when a data centre alarm waits for a second sensor. In the stress run, a four-second spike triggered the single-sensor alarm. Waiting for confirmation rejected the spike but delayed the alarm for the simulated smoke event by **9 seconds**.

This is an educational exercise from my master's studies. Isolation is a flag on the dashboard. The model cannot operate equipment.

## Watch the stress run

[20-second MP4](FireReplay.mp4) · [Animated GIF](FireReplay.gif) · [Still dashboard](Dashboard.png)

![Stress run at 64 seconds with both alarms and simulated isolation active](Dashboard.png)

Follow the white cursor. At 15 s only A responds. At 59 s the second rule confirms the alarm. After both alarms clear at 91 s, the isolation bar stays active. The graphics are independent renderings of the synthetic data. The MATLAB source is private.

## Simulated inputs and results

The model samples two synthetic smoke indices once per second for 120 seconds. The smoke event starts at 40 s. Sensor A reaches the threshold at 50 s. Sensor B follows A by 2 s in the standard run and 7 s under stress. The stress run also adds a spike to A from 15 s through 18 s.

The baseline uses A alone. The comparison requires three consecutive samples with both indices at or above 45. The simulated isolation flag turns on two seconds after confirmation and stays on until the run ends.

| Scenario | A alone delay | Confirmed delay | Nuisance alarms, A alone / confirmed | Isolation time |
| --- | ---: | ---: | ---: | ---: |
| Standard | 10 s | 14 s | 0 / 0 | 56 s |
| Stress | 10 s | 19 s | 1 / 0 | 61 s |

Delays start at smoke onset. Isolation time starts at the beginning of the run. Each alarm transition from off to on before 40 s counts as one nuisance alarm.

## Testing and limitations

An independent Python calculation checked the alarm and isolation states at all 121 sample times in each scenario. MATLAB execution, dashboard interaction and CSV export remain unverified.

NIST studies describe [nuisance aerosols](https://www.nist.gov/publications/smoke-detector-response-nuisance-aerosols) and [detector lag](https://www.nist.gov/publications/particulate-entry-lag-smoke-detectors-nistir-6242). All values here are invented for the exercise. A sensor stuck low could prevent confirmation entirely. The model omits smoke transport, real detectors and physical isolation. Do not use it to configure fire protection or emergency procedures.

## Use of AI

AI assisted with the MATLAB model, independent calculations, replay graphics and documentation.
