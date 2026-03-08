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


echo "1) OSHA estimates that about 32 million workers work with and are
potentially exposed to one or more chemical hazards.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "2) A statement describing the nature of the chemical hazard is called a
Precautionary Statement.

A) True
B) False"	    # (correct)


sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "3) The HCS uses a downstream flow of information to ensure the
dissemination of chemical information to everyone covered by the
HCS.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "4) There are four types of Precautionary Statements used on labels:
Prevention, Response, Storage and Disposal.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "5) The HCS does not apply to consumer products when used in the
workplace in the same manner as that of a normal household
consumer.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "6) Employers must establish and implement a written hazard
communication program.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "7) Chemicals have both physical and health hazard potentials.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "8) Some of the physical hazards of chemicals include: Explosive,
Flammable and Unstable.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "9) Chemical labels must have a Signal Word to alert employees of a
potential hazard and its relative level of severity. The two signal words
used are Danger and Caution.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "10) A chemical is considered a carcinogen if it has been shown to cause
cancer.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "11) Pure water is neutral, has a pH balance of 7 and can neutralize /
weaken both bases and acids.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "12) A chemical that is not a corrosive, but which causes a reversible
inflammatory effect at the site of contact is considered toxic.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "13) Employees are exposed to chemicals through three primary routes:
contact, inhalation and swallowing.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "14) Ingesting chemicals usually happens when an employee doesn't wash
their hands before eating.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "15) A pictogram is a composition which is intended to convey specific
information about the hazards of a chemical. OSHA has mandated
eight specific pictograms to be used on chemical labels.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "16) The SDS is a standardized, 16-section, detailed information bulletin
prepared by the manufacturer or importer of a chemical that
describes the chemical.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "17) SDSs must be printed in English and Spanish.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "18) Manufacturers and importers have up to one year to update SDSs
after learning of new or significant information regarding the chemical
hazard potential.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "19) PPE is usually an optional step for employees in dealing with
hazardous chemicals.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "20) Any employee is qualified to help with the clean-up of a chemical leak
or spill.

A) True
B) False"     # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B

#=======

echo >> responseFile.txt
printf "Score: $score / 20 = %.2f%%\n" "$(( 100 * $score / 20 ))" >> responseFile.txt
echo
printf "Score: $score / 20 = %.2f%%\n" "$(( 100 * $score / 20 ))"

sleep 10