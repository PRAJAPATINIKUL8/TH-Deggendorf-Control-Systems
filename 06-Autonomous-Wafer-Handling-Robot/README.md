# Autonomous Wafer Handling Robot

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.

A wafer robot can leave the pickup station as soon as the grip sensor confirms a wafer. How much time does that save if the receiving station is busy? This synthetic simulation compares two ways to move three wafers between the same stations.

The baseline waits at least 1.0 s at each pickup. The sensor controller leaves as soon as the grip is confirmed. Both require confirmation before moving a wafer, hold it until the receiver is ready and freeze motion while the guard is open.

## Watch the stress test

[Play or download the 22-second MP4](WaferRobot.mp4) · [Open the animated GIF](WaferRobot.gif) · [View the dashboard](Dashboard.png)

![The arm carries the third wafer just before the guard opens. Both controllers have placed two wafers.](Dashboard.png)

The arm shows sensor control. The graph compares placements over time, and the figures below it give the final batch times. Watch the loaded arm wait at the right station at 11 s, then stop in transit at 16.8 s.

These are independent renderings of the simulated positions and events. Both replays were decoded in full and sample frames were inspected. The MATLAB source is private.

## Results

Batch time includes the final return home. These values come from independent offline calculations.

| Scenario | Fixed dwell | Sensor control | Time saved | Placed by each |
| --- | ---: | ---: | ---: | ---: |
| Standard | 19.8 s | 18.0 s | 1.8 s | 3 of 3 |
| Stress | 21.4 s | 20.8 s | 0.6 s | 3 of 3 |

In the standard run, grip confirmation takes 0.4 s each time. The stress run extends the second pickup to 1.0 s and makes the receiver unavailable from 10.0 to 12.4 s. The sensor controller reaches it at 11.0 s and the baseline at 11.6 s. Both release at 12.4 s, cancelling the first pickup’s advantage.

The guard opens at 16.8 s during the third transfer. Both arms hold position for 0.8 s. Only the shorter third pickup contributes to the final saving.

## Testing and limitations

An independent Python simulation checked all four runs against separately calculated event times. Checks covered pickup and release positions, the guard pause, receiver availability and the arm geometry. Both MATLAB files passed a static syntax parse. Native MATLAB execution, dashboard interaction, CSV export and the MATLAB regression run are pending.

The arm follows prescribed paths in a plane. Pickup and release are logical events. The model assumes perfect sensing, instantaneous stops and automatic resumption. It omits vertical motion, actuator dynamics, collision checks and wafer slip. The interlocks illustrate sequencing only. This student simulation cannot validate machine safety.

The geometry follows the [University of Illinois notes on two-link inverse kinematics](https://motion.cs.illinois.edu/RoboticSystems/InverseKinematics.html). The motion profile uses [fifth-order time scaling from Modern Robotics](https://modernrobotics.northwestern.edu/nu-gm-book-resource/9-1-and-9-2-point-to-point-trajectories-part-2-of-2/). All dimensions and times are synthetic.

## Use of AI

AI assisted with the model, independent checks, visualisations and documentation.
