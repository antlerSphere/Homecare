#!/bin/bash
stty echo

function multiple_choice() {
  
  # Convert the correct answer and the user's choice to uppercase for comparison
  local correct_answer=$(echo "$1" | tr '[:lower:]' '[:upper:]')
  local user_choice=$(echo "$choice" | tr '[:lower:]' '[:upper:]')

  if [ "$user_choice" == "$correct_answer" ]; then
    echo -e "\nCorrect\n"
    echo "$qnum) $user_choice" >> responseFile.txt
    score+=1
  else
    echo -e "\nwrong\n"
    echo "$qnum) $user_choice  X" >> responseFile.txt
    echo "correct answer: $1" >> responseFile.txt
    echo >> responseFile.txt
  fi
}

echo "" > responseFile.txt	# create a new file
declare -i qnum=1
declare -i score=0
clear


echo "1) If a resident insists on wearing the same clothes every day, it may be
helpful to:

A) Remove the soiled clothing at night when the resident is sleeping"    # (correct)
echo "B) Let the resident continue to wear the same clothing, it is their choice
C) Do not allow the resident to put on the same clothes in the morning"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "2) Which of the following may be the cause of a resident becoming
aggressive when performing personal care?

A) Feeling pain and not being able to communicate it
B) Not understanding what is being done to them
C) A caregiver invading their personal space
D) The resident feeling overwhelmed
E) All of the above"  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice E
qnum+=1

#=======

echo "3) Encouraging a resident's family to bring items that are familiar and
comforting to the resident can help bring a sense of home to the resident.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "4) When beginning a shower or bath:

A) Set the water temperature so that it is comfortable
B) Let the resident feel the water with their hands first, and then adjust the
temperature to their wishes"    # (correct)
echo "C) A & B"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "5) A very cool room temperature is always the best environment for toileting.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "6) When a caregiver is brushing the teeth of a resident, use:

A) Quick vigorous brush strokes
B) Use gentle short strokes"    # (correct)
echo "C) Caregivers may never brush a resident's teeth"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "7) When a resident sits down for a meal:

A) Ask them to eat as quickly as possible
B) Use an authoritative tone of voice and tell them to "eat now"
C) None of the above"    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice C
qnum+=1

#=======

echo "8) If a resident wishes to eat when pacing, a banana may be a good food choice.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "9) Finger foods are not encouraged as they may make the resident feel like a child.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "10) When serving a resident their meal, many times it is easier for the resident if you:

A) Place one ready to eat item from the meal on the table before the resident
sits down, and then bring the remaining items one at a time"    # (correct)
echo "B) Have the resident serve themselves from serving bowls at the center of the table"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "11) Surrounding the resident with 3 or 4 care staff when toileting may:

A) Offer a sense of security
B) Cause fear and resistance to toileting"    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "12) When a resident is making inappropriate weather related clothing choices:

A) Tell the resident that they may not wear those clothes and pick something the
caregiver feels is more appropriate
B) Let the resident wear whatever they want
C) As the weather changes throughout the year, pack up in storage boxes the
inappropriate clothing so the resident will have appropriate choices in their
drawers/closet"    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice C
qnum+=1

#=======

echo "13) It is best practice when bathing a resident to make sure they are close to the hot
water controls so the resident may adjust temperature as desired.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "14) In some cases, it is more comfortable for a resident to undress in their room, place a
robe on, and then enter the bath area.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A

#=======

echo >> responseFile.txt
printf "Score: $score / 14 = %.2f%%\n" "$(( 100 * $score / 14 ))" >> responseFile.txt
echo
printf "Score: $score / 14 = %.2f%%\n" "$(( 100 * $score / 14 ))"

sleep 10