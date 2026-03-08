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


echo "1) Risk of occupational exposure means you could reasonably
anticipate skin, eye, mucous membrane, or parenteral contact with
blood or other potentially infectious materials that may result from
the performance of your job duties.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "2) The most common cause of transmission in the workplace is when
an infected person's blood enters another person's bloodstream
through an open wound.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "3) If employees risk occupational exposure, employers must implement
an Exposure Control Plan for the worksite with details on employee
protection measures.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "4) Exposure control plans must include procedures for investigation of
exposure incidents.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "5) Individuals with Hepatitis B, Hepatitis C, HIV, and AIDS may lead
fairly normal lives, but bloodborne diseases can still be painful,
dangerous, and even deadly.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "6) Some Hepatitis B infections can lead to liver failure, cancer, and even
death.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "7) Employees are required to get the Hepatitis B vaccine if their
employer provides them.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "8) People who contract Hepatitis C will usually know within 7-10 days.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "9) Symptoms of HIV usually occur two to four weeks after infection.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "10) If you have any symptoms after a potential exposure to bloodborne
pathogens, you should report it to your supervisor and see a health
care provider immediately.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "11) Standard Precautions are the minimum infection control practices
used to prevent transmission of diseases that can be acquired by
contact with blood or other potentially infectious material.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "12) Treating all bodily fluids as if they are known to be infectious is
called Universal Precautions.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "13) PPE should be selected based upon the type of expected exposure
you are facing.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "14) Engineering and work practice controls are designed to reduce the
likelihood of an exposure incident.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "15) Engineering and work practice controls have limitations and should
be used in conjunction with other methods to prevent exposure.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "16) The proper color for biological contaminated waste is red or red-
orange bags or fluorescent orange labeled containers.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "17) Activities in areas with possible bloodborne pathogen exposure
should be limited and include no eating, drinking, or smoking.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "18) Contaminated waste should immediately be placed in the nearest
wastebasket.

A) True
B) False"	    # (correct)

sleep 1
read -e -p "Enter choice: " choice
multiple_choice B
qnum+=1

#=======

echo "19) If an exposure incident happens, your blood should be tested for
diseases.

A) True"		  # (correct)
echo "B) False"

sleep 1
read -e -p "Enter choice: " choice
multiple_choice A
qnum+=1

#=======

echo "20) Training on bloodborne pathogens is required by OSHA for
employees who risk occupation exposure.

A) True"		  # (correct)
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