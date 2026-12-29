# Data centre UPS and emergency power management

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

The simulated UPS can supply the full 342 kW load for 60 seconds. In the stress test, the generator takes 75 seconds to start. The model compares keeping every load connected with pausing flexible work to protect critical servers.

## Main project file

The MATLAB source is private. The replay and dashboard below show the simulated power transfer.

![Animated stress run comparing battery charge and critical power through the outage, generator transfer and recharge](UPSReplay.gif)

[Open the 20-second MP4](UPSReplay.mp4) · [Inspect the dashboard at 90 seconds](UPSDashboard.png)

The still, GIF and MP4 are independent renderings of the same simulated stress run. The replay shows ten simulated seconds per second of video. Orange marks the baseline and green marks the priority policy. Where the traces overlap, both policies have the same value.

## Load transfer and recharge

The grid fails at 20 seconds. Both policies initially supply 228 kW of critical demand and 114 kW of flexible work. If the generator is ready by 40 seconds, both transfer immediately. Otherwise the priority controller pauses flexible work until transfer. The baseline keeps both loads connected down to the battery reserve.

![At 90 seconds the baseline has reached its 20% reserve. Priority still supplies 228 kW at 26.7% charge.](UPSDashboard.png)

At 90 seconds the baseline has already missed ten seconds of critical demand. Five seconds later, the generator takes both loads. The grid returns at 130 seconds. After a ten-second stability check, the grid takes over and battery charging begins.

## Results over 200 simulated seconds

| Run and policy | Minimum charge | Critical interruption | Critical energy missed | Flexible energy missed |
| --- | ---: | ---: | ---: | ---: |
| Standard, both policies (20 s start) | 60.00% | 0 s | 0 kWh | 0 kWh |
| Stress, baseline (75 s start) | 20.00% | 15 s | 0.950 kWh | 0.475 kWh |
| Stress, priority (75 s start) | 23.33% | 0 s | 0 kWh | 1.742 kWh |

The priority policy protects 0.950 kWh of critical demand at the cost of 1.267 kWh more unserved flexible demand. It pauses flexible work for 55 seconds and retains five seconds of critical runtime at transfer. The exercise gives critical service priority even when that increases total unserved energy. It does not model catching up on delayed work.

## Battery runtime

The 10 kWh battery starts at 80% charge. A 20% reserve and 95% discharge efficiency leave 5.7 kWh at the load. The first 20 seconds use 1.9 kWh. The remaining 3.8 kWh can sustain the critical load for another 60 seconds. A start delay beyond 80 seconds therefore interrupts even the priority case.

## Testing and limitations

These are illustrative one-second calculations with ideal transfers, constant demand and a 120 kW grid charger at 90% efficiency. They omit electrical transients, battery ageing, equipment ratings and protection design. The results were independently calculated and checked against the energy budget. Native MATLAB validation is pending. This is an educational example with no connection to operating equipment.

[Schneider Electric’s data centre UPS overview](https://blog.se.com/datacenter/2020/07/20/design-considerations-deployment-ups-systems-in-data-centers/) and [Eaton’s UPS guide](https://www.eaton.com/content/dam/eaton/markets/marine/documents/the-evolution-of-UPS.pdf) explain the role of battery backup during generator startup. The numerical assumptions here are specific to this exercise.

## Use of AI

AI tools helped edit this README.
