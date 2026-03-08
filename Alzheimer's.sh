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


echo "1) When someone with Alzheimer's asks the same question over and over:

A) The caregiver's goal is to make the question go away.
B) The caregiver's goal is to make the worry go away."  # (correct)
echo "C) It usually means that the caregiver is using poor technique.
D) It is not advisable to answer the question in the same way each time it is asked."

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "2) Agressive behavior is:

A) Often in response to the environment
B) A form of communication
C) Sometimes the result of a caregiver's approach to the situation
D) All of the above"  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice D
qnum+=1

#=======

echo "3) A strength of the person with AAlzheimer's is:

A) Old memories"  # (correct)
echo "B) The ability to express him or herself accurately
C) The ability to manipulate situations in order to get his or her way
D) His or her understanding of the disease"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "4) A person with Alzheimer's may substitute words. The caregiver should:

A) Let him know that he has used the incorrect word so he can correct it.
B) Just ignore it and accept that that is part of the disease."  # (correct)
echo "C) Try to teach him or her new words to use.
D) Encourage him or her to try a little harder."

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "5) When someone with Alzheimer's asks for someone who has passed away, it is best to:

A) Avoid the subject
B) Pursue the memory"   # (correct)
echo "C) Tell the truth
D) Smile and talk about someone who is alive"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "6) People with Alzheimer's have days when they are alert and clear-headed.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "7) It is important to remind the person that he or she has Alzheimer's.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "8) Alzheimer's Disease only affects certain areas of the brain.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "9) Baby talk has been shown to be an effective communication technique for people with Alzheimer's.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "10) Even when people with Alzheimer's can no longer talk or have trouble finding words, they can usually still sing
the lyrics of a song from beginning to end.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "11) Generally, it is unrealistic to expect that people with Alzheimer's can learn new information, especially in the
later stages of the disease.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "12) When caring for someone with Alzheimer's, the most important thing to take care of is that person's feelings.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "13) Self-care is as important as providing care for the person with Alzheimer's Disease.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "14) Activities can often be enjoyable experiences for the person with Alzheimer's especially when expectations
for a certain outcome are met.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "15) Non-verbal communication including posture and gestures is important in Alzheimer's care.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "16) It's okay to go anywhere in any time period to communicate with the person with Alzheimer's.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "17) The person with Alzheimer's has only the present moment and usually cannot remember the moment before that.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "18) The caregiver's role is to get the person with Alzheimer's to try harder and pay attention more closely.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B

#=======

echo >> responseFile.txt
printf "Score: $score / 18 = %.2f%%\n" "$(( 100 * $score / 18 ))" >> responseFile.txt
echo
printf "Score: $score / 18 = %.2f%%\n" "$(( 100 * $score / 18 ))"

sleep 10