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


echo "1) All fires involve a chemical reaction between four elements:
oxygen, heat, flame, and fuel.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "2) Fires will continue to burn until one of the following occurs:
oxygen is depleted, the heat is removed, or the fuel is consumed.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "3) Some sources of ignition for a fire include open flames, static
electricity, chemical reactions, and friction.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "4) In the U.S. fires are classified into five different classes: A, B, C,
D, and K.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "5) Class A fires are the least common type of fire as the fuel
involved in such a fire consists of silica material.

A) True
B) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "6) Class C fires involve energized electrical wiring and equipment
and are unique because they become a different class of fire
once the electricity is removed.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "7) Sprinkler systems should maintain a minimum 30-minute
water supply and an audible water flow alarm to alert
employees and occupants that a sprinkler has gone off.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "8) OSHA strongly recommends all employers have a Fire
Prevention Plan.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "9) Kitchen and cooking equipment is a major cause of workplace fires.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "10) Some steps to take to prepare for a fire emergency include
installing fire and/or smoke alarms, identifying all exits with
signage, and keeping exits and exit pathways clear of any
storage material or trash.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "11) Fire extinguishers should be inspected monthly and annually,
with the annual inspection performed by a State Fire Marshal.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "12) There are different types of fire extinguishers/agents used for
different types of fires and using the wrong extinguisher/agent
can make a fire emergency worse.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "13) The acronym PASS is good to know and remember to help you
use a fire extinguisher correctly.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "14) If a fire occurs, some steps you should take include activating
the fire alarm, attempting to extinguish the fire if safe to do so,
and assisting others in exiting the building.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "15) If you are going to attempt to fight a fire you must be
designated and trained on the use of the firefighting
equipment, be safe from toxic smoke, and have a means of escape.

A) True"		# (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A

#=======

echo >> responseFile.txt
printf "Score: $score / 15 = %.2f%%\n" "$(( 100 * $score / 15 ))" >> responseFile.txt
echo
printf "Score: $score / 15 = %.2f%%\n" "$(( 100 * $score / 15 ))"

sleep 10