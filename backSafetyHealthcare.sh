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


echo "1) There are 2 major components in the back.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "2) There are 31 pairs of nerves that extend out of the spinal cord.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "3) The muscles in the back help stabilize the spine.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "4) When moving a patient from a bed to a wheelchair you should
bend your knees and move your feet to turn and lower the
patient into the chair.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "5) Herniated discs happen when the jelly-like fluid in the disc puts
pressure on the nerves of the spinal cord.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "6) It is especially important that you have had properly
supervised practice before you use equilift patients.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "7) When performing a lateral transfer of a patient, you must
position one bed lower than the other so you can "lower" the
patient to the other bed.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "8) Pinched nerves are caused by problems with the alignment of
the spine.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "9) When the muscle receives too many impulses from the nerves,
it causes a sprain.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "10) The first step to proper lifting is to bend at the knees.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "11) When bending to pick an object up, focus on keeping the back straight.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "12) Keep feet about shoulder width apart when lifting and carrying an object.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "13) It is ok to lift an object without first bringing it close to the body.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "14) When a patient is falling, you should try to catch them and
prevent the fall.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "15) Exercising does not help in maintaining a healthy back.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "16) The hip flexor is done by laying on the floor with the knees
bent, then tightening the stomach and buttocks muscles to
press the back against the ground.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "17) Maintaining proper weight reduces stress on the back.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "18) The proper posture when sitting is keeping the knees at a 90
degree angle, feet flat and sitting up straight.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "19) Standing is easier on the back than sitting.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "20) It is a good idea to stretch before work or exercise.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A

#=======

echo >> responseFile.txt
printf "Score: $score / 20 = %.2f%%\n" "$(( 100 * $score / 20 ))" >> responseFile.txt
echo
printf "Score: $score / 20 = %.2f%%\n" "$(( 100 * $score / 20 ))"

sleep 10