# SE375 Final Project

Link to Final Presentation Video: https://teams.microsoft.com/dl/launcher/launcher.html?url=%2F_%23%2Fl%2Fmeetingrecap%3FdriveId%3Db%2521R8em4tmTkEOxwlUjdcyNb9OA5ILKqrFMpSnvCUopLc2UA_1HlOFNR5bPjTjGJooc%26driveItemId%3D01FBFMTFF5PU55AHUOJ5D3MPZKCZRJ6VDI%26sitePath%3Dhttps%253A%252F%252Fusarmywestpoint-my.sharepoint.com%252F%253Av%253A%252Fg%252Fpersonal%252Fnoah_mallory_westpoint_edu%252FIQC9fTvQHo5PR7Y_KhZin1RoAUM4qmmd4daHjIywn3Ag6FI%26fileUrl%3Dhttps%253A%252F%252Fusarmywestpoint-my.sharepoint.com%252F%253Av%253A%252Fg%252Fpersonal%252Fnoah_mallory_westpoint_edu%252FIQC9fTvQHo5PR7Y_KhZin1RoAUM4qmmd4daHjIywn3Ag6FI%26threadId%3D19%253A016c146c-9bcf-4c89-8e0f-e537f283b186_ce6324f0-fa53-42fa-81e3-4433a6b42816%2540unq.gbl.spaces%26callId%3Dee4609a6-f934-4a9b-8df1-97bc17c96838%26threadType%3DOneOnOneChat%26meetingType%3DUnknown%26subType%3DRecapSharingLink_RecapChiclet%26recapType%3DRecordingAndTranscript&type=meetingrecap&deeplinkId=663226b7-c5e3-46cf-84c3-0a900eef15bb&directDl=true&msLaunch=true&enableMobilePage=true&suppressPrompt=true 

## Introduction 

### Problem Overview

The purpose of this experiment was to determine which main factors influence the distance a projectile is launched from the Statapult structure, and to determine whether notable interactions exist between these factors. The goal was to launch the projectile forward 55 inches, which was the distance assigned to our group.

### Experimental Design and Execution

We chose to conduct a full factorial experiment. We varied three different factors, assigning both “high” and “low” levels. Our three factors with two levels each gave us 8 combinations, and we repeated each combination four times, recording total of 32 observations. Additionally, the order of these observations was randomized before the experiment was performed.

We chose a full factorial experiment over a fractional factorial experiment because although having replicates reduces error, more information would have been lost by not testing every possible combination. Since the physical structure of the Statapult does not vary significantly, we could reduce error by ensuring the settings are correct for each observation, while still benefitting from testing every possible combination.

Table 1 displays the factors varied in the experiment, as well as their designated “high” and “low” levels. Additionally, the factors held constant are shown in Table 2 with their constant values.

| **Factor:**     | **“Low” Level** | **“High” Level** |
|-----------------|-----------------|------------------|
| Projectile Type | Smooth          | Dimple           |
| Hook Position   | 2               | 4                |
| Arm Angle       | 160 degrees     | 170 degrees      |

Table 1: Varied Factors and their High and Low Values

| **Factor (Held Constant)** | **Level Held At** |
|----------------------------|-------------------|
| Tension Pin                | 2                 |
| Stop Angle                 | 2                 |

Table 2: Factors Held Constant and their Values

## Analysis 

The data collected can be found in the subfolder titled “data,” within an Excel file titled “statapult_data.” Additionally, the RStudio code for the analysis conducted can be found within the subfolder titled “code.”

### Summary Statistics 

The overall summary statistics for the data collected can be found below. The statistics below describe the overall trends in the projectile distance measured:

- Mean: 53.78 inches

- Median: 50.50 inches

- Minimum: 36.00

- Maximum: 74.00

- Standard deviation: 11.60849

The boxplot below provides a visual summary of all 32 datapoints.

![](image1.png)

Further analysis was performed using RStudio to determine which factors had the greatest effect in launching the projectile to its goal distance of 55 inches. Additionally, analysis was conducted on the interaction effects between the factors.

### Main Effect Analysis 

The main effect in this experiment would show how a change in one specific factor influences the ultimate projectile distance. Rather than holding the additional factors at a constant level, observations from all levels of the other factors are included in the calculation.

To calculate main effect, we first calculated the mean projectile distance for each factor at both its “high” and “low” level. These means were calculated using observations that had varying combinations of levels for the other factors. The RStudio output for this can be found below:

![](image2.png)

The main effect of each factor can be calculated with the equation below:

**Main effect = Yhigh – Ylow.**

Yhigh represents the mean projectile distance at the designated “high” level, and ylow represents the mean projectile distance at the designated “low” level.

The calculations for the main effect can be found in the table below.

| **Factor**      | **Yhigh** | **Ylow** | **Main Effect** |
|-----------------|-----------|----------|-----------------|
| Projectile Type | 54.3750   | 53.1875  | -1.188          |
| Hook Position   | 49.6250   | 57.9375  | -8.313          |
| Arm Angle       | 64.13333  | 44.64706 | \+ 19.846       |

The following charts were created in RStudio to visually represent how projectile distance changes as the individual factors are changed.

![](image3.png)

Based on the calculated main effects of the individual factors, the following conclusions can be made:

1.  Changing the projectile type from dimpled ball to smooth ball decreases the projectile distance by 1.188 inches

2.  Changing the hook position from 2 to 4 decreases the projectile distance by 8.313 inches

3.  Changing the arm angle from 160 to 170 degrees increases the projectile distance by 19.846 inches.

Ultimately, based on the calculated main effects of all the factors, the arm angle seems to have the greatest impact on projectile distance. Hook position has a relatively moderate impact on projectile distance, and projectile type has little effect on projectile distance.

### Interaction effects

Next, the interactions between the factors were analyzed. Interaction describes a situation where the effect of one factor on the projectile distance depends on the levels of the other factors.

Using RStudio, the interaction effects were calculated. The RStudio output can be found in the image below, and the results are consolidated into the table below the output:

![](image4.png)

| Interaction | Factors Involved                          | Calculated Interaction Effect |
|-------------|-------------------------------------------|-------------------------------|
| AB          | Projectile type, hook position            | -2.033333                     |
| AC          | Projectile type, arm angle                | 0.0083333                     |
| BC          | Hook position, arm angle                  | -2.866667                     |
| ABC         | Projectile type, hook position, arm angle | -2.508333                     |

Interaction plots can be found below. If the lines are parallel, it suggests no interaction. However, the greater the difference in slopes, the stronger the interaction between the two factors.

![](image6.png)
Interaction Plot 1 (AB): Hook Position and Projectile Type

![](image5.png)
Interaction Plot 2 (AC): Projectile Type and Arm Angle

![](image7.png)
Interaction Plot 3 (BC): Hook Position and Arm Angle

The analysis of the interaction effect suggests that there is relatively little interaction. The largest interaction effect was displayed between hook position and arm angle, with a value of 2.86667. The smallest interaction effect was the interaction effect between projectile type and arm angle, with an effect of 0.008- almost a negligible amount.

### ANOVA

To investigate the statistical significance of the main effects and interaction effects, ANOVA was conducted. The goal of this was to distinguish statistically significant effects from variability due to human or experimental error.

Conducting ANOVA in RStudio produced the following output:

![](image8.png)

To determine statistical significance, we must compare the F-value of the determined main effects and determined interaction effects to an appropriate critical value obtained from a table within the SE375 Reference Handbook.

The rejection criteria below states that if the the determined F-value of an effect is greater than the critical F-value, then we reject the null hypothesis that there is no effect of that factor on the projectile distance, or that there is no significant interaction effect present.

![](image9.png)

Assuming an alpha of 0.05, we get a critical value of 4.260. Therefore, if an effect’s F-Value is greater than 4.260, then we can reject the null that the effect is not statistically significant.

The table below consolidates the F-Values of all main effects and interaction effects. By comparing them with the critical F-Value of 4.260 it displays whether that main effect or interaction effect can be considered statistically significant.

| **Effect**                                      | **F-Value** | **Significant?**         |
|-------------------------------------------------|-------------|--------------------------|
| Projectile type (A)                             | 1.206       | No (fail to reject null) |
| Hook position (B)                               | 59.103      | Yes (reject null)        |
| Arm Angle (C)                                   | 346.337     | Yes (reject null)        |
| Projectile Type: Hook Position (AB)             | 3.600       | No (fail to reject null) |
| Projectile Type: Arm Angle (AC)                 | 0.000       | No (fail to reject null) |
| Hook Position: Arm Angle (BC)                   | 7.116       | Yes (reject null)        |
| Projectile Type: Hook Position: Arm Angle (ABC) | 5.293       | Yes (reject null)        |

### Targeting Data Day

We conducted three additional test shots with settings adjusted to what gave us the correct targeting distance during the data collection day. The settings for each factor are as follows:

- Projectile type: smooth

- Stop angle: 2

- Tension pin: 2

- Arm angle: 170 degrees

- Hook position: 4

The results of the three trials are displayed below:

| **Trial Number** | **Distance (Inches)** |
|------------------|-----------------------|
| 1                | 53                    |
| 2                | 51                    |
| 3                | 50                    |

These results give a mean distance of 51.333 inches. Based on the results, the chosen settings were relatively successful in hitting the target distance. Each one fell slightly short. A possible way to adjust the settings to add approximately 3.67 more inches would be to release the Statpult at a slightly greater stop angle.

### Conclusion 
Our goal throughout the project has been to get the closest launch distance to 55 inches. After testing the projectile type, hook position, and arm angle we found that army angle has the strongest effect on the distance of the Statpult with a main effect of 19.846. We found that hook position and arm angle had the highest interaction effect between the two, with a calculated interaction effect of -2.867. Our ANOVA testing suggests that the main effects from arm angle and hook position are significant while the projectile type is not. After reflecting on our results and analysis, we decided to go with the following settings to reach our target goal as closely as possible: projectile type smooth, stop angle 2, tension pin 2, arm angle 170 degrees, and hook position 4. These settings produced three distances with an average launch being 51.33 inches. We believe that if we changed the stop angle slightly more it would have resulted in an average closer to our target goal of 55 inches.  
