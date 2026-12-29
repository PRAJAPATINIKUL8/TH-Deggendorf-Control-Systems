# Semiconductor wafer temperature control

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

The model compares one heater with three independently controlled zones. The single heater brings the average to 100.00 °C in the standard run, but the centre reaches 116.90 °C while the edge stays at 88.25 °C.

## Running the project

Download [NikulWaferControl.m](NikulWaferControl.m) and open it in MATLAB. Select **Run** to start the dashboard. Select **Run stress** to switch scenarios.

![Standard run showing the two temperature maps and their changing spreads during 120 simulated seconds.](WaferControl.gif)

[Watch the 14-second replay](WaferControl.mp4) · [Open the final dashboard](WaferDashboard.png) · [Back to the project index](../)

## Edge cooling at 10 seconds

The simulated wafer starts at 100°C. Extra cooling then draws heat away most strongly near the rim. On the left, a single controller adjusts heating across the entire wafer using the average temperature. The centre heats up as the controller tries to compensate for the cold rim.

On the right, the centre, middle and edge each have their own feedback. By the end of the standard run, the outer heater is at about 71% while the other two are close to 45%. Both designs have the same heater limits.

## Results

| Scenario | Single zone at 120 s | Three zones at 120 s | Reduction in final spread | Peak three-zone spread |
| --- | ---: | ---: | ---: | ---: |
| Standard | 28.65°C | 2.86°C | 90.01% | 3.70°C |
| Stress | 41.60°C | 4.24°C | 89.80% | 5.58°C |

Spread is the hottest temperature minus the coolest at the same instant. Percentages use unrounded values. The stress run increases the extra cooling disturbance by 55%.

The three-zone spread peaks at 22.5 seconds in the standard case. Even after it recovers, the wafer still has a measurable temperature gradient. If uniformity matters, the average alone is a poor acceptance test.

## Testing and limitations

This is a teaching simulation with ideal temperature measurements and a radially symmetric wafer. It cannot represent a hot spot confined to one side. The replay was rendered independently from the numerical model. The results are synthetic and have not been validated on fabrication equipment or in a native MATLAB run.

## Use of AI

AI tools helped edit this README.
