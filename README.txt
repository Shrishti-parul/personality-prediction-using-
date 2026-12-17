SHRISHTI PROJECT
================

Title:
Personality Prediction Using Decision Tree in R

Files:
1. personality_prediction.R  - complete R program
2. personality_data.csv       - dataset used by the program
3. README.txt                 - instructions

How to run:
1. Install R (and optionally RStudio).
2. Put both files in the same folder.
3. Open personality_prediction.R in RStudio.
4. Set the working directory to the folder containing the files, OR open the .R
   file directly from that folder.
5. Run the complete script.

The script automatically installs missing R packages:
- rpart
- rpart.plot
- caret
- ggplot2

Algorithm:
Decision Tree classification using rpart.

Input features:
- screen_time_hours
- sleep_hours
- social_interaction
- social_events_per_week
- study_hours
- gaming_hours
- communication_frequency
- home_preference
- creative_activity_hours

Output:
- Introvert
- Ambivert
- Extrovert

Important:
This is an educational machine-learning demonstration. The dataset is
synthetically generated for the project, and the output is NOT a validated
psychological diagnosis or scientific personality assessment.
