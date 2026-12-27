[← Control Systems Mini-Projects](../)

# 01 · Data centre cooling diagnostics

**Main MATLAB file** · [NikulCoolingDiagnostics.m](NikulCoolingDiagnostics.m)

Choose **Download raw file** on GitHub, open the file in MATLAB and click **Run**. Use **Run stress test** to switch scenarios.

A server rack is getting warmer. Is the filter blocked, is coolant escaping, or is a fan slowing down? I used a six-minute MATLAB simulation to compare how quickly a detector could distinguish those three faults.

## Alarm replay

The leak starts at 141 seconds in both runs. The clock below starts at that instant. The circles mark when the detector confirms the leak.

![Dashboard showing standard and stress flow readings. At 13 seconds both alarms are active.](AlarmReplay.gif)

[Still dashboard](AlarmComparison.png) · [Video replay](AlarmReplay.mp4) · [Annotated graph](LeakDetection.png)

This replay uses independently calculated values from the simulation equations. It shows the two runs side by side so the effect of stress is visible at each sample.

## Method

The model records one sample per second. It compares pressure drop across the filter, inlet and outlet coolant flow, and fan speed against separate limits. Three consecutive matching readings are required to change the alarm state. The detector receives the sensor readings, while the scoring step compares its decisions with the known fault labels.

The stress run combines a slower onset of each fault with three times the noise amplitude. Both factors change together, so this comparison cannot isolate the effect of noise alone.

## Results

| Simulated fault | Signal | Standard delay | Stress delay |
| --- | --- | ---: | ---: |
| Blocked filter | Pressure drop | 6 s | 8 s |
| Coolant leak | Inlet minus outlet flow | 6 s | 13 s |
| Fan degradation | Fan speed | 6 s | 8 s |

| Across all 361 samples | Standard | Stress |
| --- | ---: | ---: |
| Correct classifications | 337 | 326 |
| Sample accuracy | 93.35% | 90.30% |
| New false alarms during normal operation | 0 | 0 |

An alarm that remains active briefly after a fault clears counts as a classification error, even though it does not start a new false alarm.

## Why the leak took longer to detect

<img src="LeakDetection.png" width="600" alt="The flow difference first exceeds 0.41 litres per second after 4 seconds in the standard run and 11 seconds under stress. Two further readings confirm each alarm.">

The first crossing came at **4 seconds** in the standard run and **11 seconds** under stress. The detector then waited for two more samples in each case. Shortening that confirmation period could save at most two seconds in these runs.

I would next test a range of thresholds against slower leaks and longer fault-free periods. That would show whether an earlier warning comes at the cost of more false alarms.

## Limits

Each scenario includes one occurrence of each fault with no overlap. The results describe synthetic signals. They do not establish reliability or safe operating limits for real cooling equipment.

---

Nikul Prajapati , M.Sc. Electrical Engineering and Information Technology (Automation), TH Deggendorf.
