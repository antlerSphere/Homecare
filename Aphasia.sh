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


echo "1) Communication is necessary for a normal, happy life because:

A) It helps to provide a sense of well-being and connectedness
B) We have a deep need to share our thoughts, feelings, needs and dreams with others
C) Without social interaction, we become isolated, frustrated and even angry
D) All of the above"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice D
qnum+=1

#=======

echo "2) The role of the speech-language pathologist is:

A) To test the hearing of the person with aphasia in order to determine if a hearing aid is necessary
B) To record the aphasic person's voice in order to analyze tonal patterns
C) To develop a treatment plan that will help the aphasic person utilize their remaining communication skills" # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice C
qnum+=1

#=======

echo "3) The most common cause of aphasia is:

A) Old age
B) Sedentary lifestyle
C) Stroke"	# (correct)
echo "D) Excessive sugar in the diet"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice C
qnum+=1

#=======

echo "4) The person with aphasia may:

A) Be better in a warm climate
B) Experience depression"   # (correct)
echo "C) Act outrageous on purpose
D) None of the above"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "5) Sometimes people with aphasia do no want to go out in public because:

A) They are ashamed and embarrassed about their condition"  # (correct)
echo "B) They like to make life difficult for family members
C) They are afraid that they might faint
D) All of the above"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "6) Some effective ways to communicate with a people with aphasia include:

A) Face the person and maintain eye contact as you talk
B) Speak louder
C) Speak slowly
D) A and C only"  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice D
qnum+=1

#=======

echo "7) When communicating with a person who has aphasia:

A) Talk about the person as if he or she is not there
B) Assume the person cannot understand or hear what is being said
C) Never ask for the person's opinion
D) Treat the person as a mature adult"  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice D
qnum+=1

#=======

echo "8) Recovery is helped by:

A) A regular daily schedule
B) Family involvement
C) Being patient
D) All of the above"  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice D
qnum+=1

#=======

echo "9) Signs posted around the house can help the person relearn language skills.

A) True"    # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "10) Aphasia is a disorder that causes mental retardation.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "11) It's important to speak louder when talking to a person who has aphasia, because it enables them to understand you
better.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "12) Maintaining a routine daily schedule helps provide people with aphasia an opportunity to relearn language through
repeated exposure to the same objects and events.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "13) People who have aphasia sometimes swear as a way of being antisocial and provocative.

A) True
B) False"   # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "14) Using pictures, objects and gestures can help break through communication barriers.

A) True"  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "15) Family and friends are not important in the recovery process.

A) True
B) False"	  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "16) To give the best support possible, you should push the aphasiac person to practice and perfect speech.

A) True
B) False"	  # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "17) Once the aphasiac person learns to respond to a communication prompt, it will usually work every time.

A) True
B) False"	  # (correct)


sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "18) It is more difficult for the person with aphasia to answer yes-no questions.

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