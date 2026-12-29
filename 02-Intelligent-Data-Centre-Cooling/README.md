# Intelligent data centre cooling

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

This simulation compares predictive fan control with a fixed fan speed of 90%. Both strategies use the same synthetic heat loads for six racks. The comparison tracks fan energy and the time that any inlet exceeds 28 °C.

## Running the project

Download [NikulSmartCooling.m](NikulSmartCooling.m) and open it in MATLAB. Select **Run** to start the dashboard. Select **Run stress test** to switch scenarios.

## Stress test replay

The six panels show the inlet temperature and fan command for each rack. The chart follows the hottest inlet for both strategies. The energy and warning-time counters accumulate as the simulation advances.

![Stress replay of six independent fan banks. Some rack inlets exceed 28°C before temperatures recover.](SmartCooling.gif)

[Watch the 23-second video](SmartCooling.mp4) · [Inspect the peak at 10:10](StressDashboard.png) · [Compare both scenarios](Performance.png)

This dashboard replays an independent calculation of the MATLAB model. Each frame advances 20 simulated seconds. The chart and totals use the full two-second sampling interval.

## Results

| Scenario | Fan strategy | Fan energy | Peak inlet | Time above 28°C |
| --- | --- | ---: | ---: | ---: |
| Standard | Fixed at 90% | 1.312 kWh | 27.01°C | 0 s |
| Standard | Predictive | 0.483 kWh | 26.45°C | 0 s |
| Stress | Fixed at 90% | 1.312 kWh | 30.53°C | 232 s |
| Stress | Predictive | 0.724 kWh | 29.13°C | 222 s |

![Comparison of total fan energy, hottest inlet and warning duration. Fan energy falls by 63.19% at standard load and by 44.79% under stress.](Performance.png)

Both runs cover 15 minutes. Energy reductions use unrounded totals and refer only to the six fan banks. Warning time counts an interval once if any rack exceeds 28°C.

## Fan speed limit

Every two seconds, the controller uses a model fitted to synthetic data to forecast each rack’s inlet temperature one minute ahead. It selects the lowest fan setting predicted to finish at or below 26.5°C. If none qualifies, it commands full speed.

At 10 minutes 10 seconds, Rack 1 reached 29.13°C with its fan already at 100%. The controller had no fan speed left to add. In the stress run, predictive control lowered the peak by 1.40°C but shortened time above the warning level by only 10 seconds.

![At 610 seconds, Rack 1 is at 29.13°C with its fan at 100%. Rack 6 is also over the warning threshold.](StressDashboard.png)

## Testing and limitations

The results were calculated independently. Native MATLAB execution remains unverified. The model uses a fixed supply temperature and synthetic loads. The stress case exceeds the highest heat input used for calibration. The fitted model and the simulated racks share similar assumptions, so these results do not predict savings in a working facility.

## Use of AI

AI tools helped edit this README.
