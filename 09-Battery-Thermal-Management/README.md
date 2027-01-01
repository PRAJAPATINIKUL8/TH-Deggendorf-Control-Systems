# Smart Battery Thermal Management

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

## Project description

How much cooling does a battery module need when one cell heats up faster than the others? For this project during my master's studies at TH Deggendorf, I simulated 12 cells and compared a fixed cooling command with feedback from the hottest cell.

In the stress run, cell 06 reached **43.08 °C** with fixed cooling and **39.32 °C** with feedback. Feedback kept the module below the 40 °C study threshold, but the average cooling command rose from 45.0% to 57.8%.

## Watch the stress run

[20-second MP4](BatteryReplay.mp4) · [Animated GIF](BatteryReplay.gif) · [Still dashboard](Dashboard.png)

![Feedback heat map at 355 seconds with cell 06 at 39.2 °C and cooling at full command](Dashboard.png)

Watch the outlined cell in the second row during the shaded period. The map shows feedback cooling. The chart compares the hottest cell under each controller. At 12 seconds in the video, the extra heat stops and both temperature traces begin to fall.

The still and replays are independent renderings of the offline simulation. Both animations were decoded and checked. The MATLAB source is private.

## Simulated load and results

The cells start at 25 °C. Each cell generates about 2 W at low load and 12 W from 60 s until 420 s, with small differences between cells. The stress run adds 14 W to cell 06 for 150 seconds starting at 210 s. Both controllers receive the same heat input.

The baseline holds the cooling command at 45%. Feedback starts at 15% and adds 12 percentage points per degree above 30 °C, up to 100%. One command cools the whole module.

| Run | Cooling | Peak cell temperature | Time above 40 °C | Mean command |
| --- | --- | ---: | ---: | ---: |
| Standard | Fixed | 39.22 °C | 0 s | 45.0% |
| Standard | Feedback | 36.09 °C | 0 s | 52.9% |
| Stress | Fixed | 43.08 °C | 150 s | 45.0% |
| Stress | Feedback | 39.32 °C | 0 s | 57.8% |

Both stress peaks occurred at 360 s. The feedback command reached 100%, yet the gap between the hottest and coolest cells still reached 6.04 °C. The command measures cooling demand. The model does not calculate electrical energy use.

## Testing and limitations

Two offline Python calculations used different ways of summing heat from neighbouring cells. They agreed on the cell temperatures and cooling commands at all 601 sample times for each run. The module heat balance also passed at every one-second step. MATLAB execution, dashboard controls and CSV export remain unverified.

The model assumes one temperature per cell, ideal measurements and constant coolant temperature. It omits electrochemistry, ageing and coolant dynamics. All parameters are synthetic. The 40 °C threshold serves only to compare the two controllers.

[MathWorks](https://www.mathworks.com/help/simscape-battery/ug/inter-cell-thermal-path-workflow.html) describes thermal paths between cells. [NREL](https://www.nrel.gov/docs/fy99osti/25992.pdf#page=4) discusses pack temperature and temperature uniformity. Neither source supplies the numerical results here.

## Use of AI

AI assisted with the MATLAB model, independent checks, graphics and documentation.
