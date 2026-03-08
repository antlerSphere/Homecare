#!/bin/bash
stty echo

function check_answer {		# one multiple choice selection only

  if [ "$choice" == $1 ]; then
    echo -e "\nCorrect\n"
    echo -e "\n$qnum) $choice" >> responseFile.txt
    score+=1
  else
    echo -e "\nwrong\n"
    echo -e "\n$qnum) $choice   X" >> responseFile.txt
    echo "correct answer: $1" >> responseFile.txt
  fi

}


function exclude_answer {	# when all answers except one are correct

  local excluded_answer="$1"
  shift

  local correct_answers=()
  local correct_count=0

  local has_excluded=false
  local printed_excluded_message=false

  local has_duplicates=false

  # Check for invalid number of selections
  if [[ $# -lt 1 ]]; then
    echo -e "\nNo selections entered\n"
    echo "$qnum) (left blank)   X\n" >> responseFile.txt
    return
  elif [[ $# -gt 7 ]]; then
    echo -e "\nThat is too many selections  (7 maximum)\n"
    echo "$qnum) (too many entries)   X" >> responseFile.txt
    return
  fi

  for arg in "$@"; do
    if [[ $arg == "$excluded_answer" ]]; then
      # Print the excluded message only once
      if ! $printed_excluded_message; then
        echo -e "\nThe answer '$excluded_answer' is wrong\n"
        echo "$qnum) $excluded_answer   X" >> responseFile.txt
        printed_excluded_message=true
      fi
      has_excluded=true
      if [[ $# -eq 7 ]]; then
        ((correct_count--))  # penalty for giving all selections
      fi
    elif [[ $arg =~ ^[a-ce-g]$ ]]; then
      # Check if the selection is valid (a-g, excluding d)

      # Check for duplicates before adding to the set
      local is_duplicate=false
      for answer in "${correct_answers[@]}"; do
        if [[ "$arg" == "$answer" ]]; then
          is_duplicate=true
          has_duplicates=true  # Set the flags when a duplicate is found
          break
        fi
      done
      if ! $is_duplicate; then
        correct_answers+=("$arg")
        ((correct_count++))
      fi
    else
      echo -e "\nSelection '$arg' not available (choose from a through g)\n"
      echo "$qnum) $arg   X" >> responseFile.txt
    fi
  done

  # Calculate missing answers
  local all_correct=("a" "b" "c" "e" "f" "g")
  local missing_answers=()
  for answer in "${all_correct[@]}"; do
    if [[ ! " ${correct_answers[*]} " =~ " $answer " ]]; then
      missing_answers+=("$answer")
    fi
  done

  # Check for correctness and partial credit
  if [[ $has_excluded && $correct_count -eq 6 ]]; then
    echo -e "\nCorrect\n"
    echo "$qnum) ${correct_answers[*]}" >> responseFile.txt
  elif $has_excluded && [[ $correct_count -eq 0 ]]; then
    # Only the excluded answer was selected
    # Do nothing, as the excluded message has already been printed
    :
  elif [[ $correct_count -lt 6 ]]; then
    echo -e "\nPartially correct: ($correct_count/6)\n"
    echo "$qnum) ${correct_answers[*]}   partial credit: ($correct_count/6)" >> responseFile.txt

    # Print missing answers
    if [[ ${#missing_answers[@]} -gt 0 ]]; then
      if [[ ${#missing_answers[@]} -eq 1 ]]; then
        echo "Missing correct answer: ${missing_answers[*]}" >> responseFile.txt
      else
        echo "Missing correct answers: ${missing_answers[*]}" >> responseFile.txt
      fi
    fi
  fi

  # Check for duplicates
  if $has_duplicates; then
    echo "No duplicate entries"
    echo "$qnum) (duplicate entries)   X" >> responseFile.txt
    echo
  fi

  # Update the score
  score+=$correct_count
}


function check_choices {
  local correct_answers=("$1" "$2" "$3")  # Correct answers
  local user_choices=("$choice1" "$choice2" "$choice3")  # User's selections
  local unique_choices=()
  local correct_count=0
  local invalid_count=0
  local duplicates=false
  local missing_answers=()  # To store missing correct answers

  # Check if too many selections were entered
  if [[ ${#user_choices[@]} -gt 3 ]]; then
    echo -e "\nToo many selections entered. Only three selections are allowed.\n"
    echo "$qnum) Too many selections entered   X" >> responseFile.txt
    return
  fi

  # Validate and process user choices
  for choice in "${user_choices[@]}"; do
    # Skip empty inputs
    if [[ -z "$choice" ]]; then
      continue
    fi

    # Check for invalid selections
    if [[ ! "$choice" =~ ^[a-d]$ ]]; then
      echo -e "\nwrong, '$choice' is not a valid selection (choose from a through d)\n"
      echo "$qnum) $choice   X  (invalid selection)" >> responseFile.txt
      ((invalid_count++))
      return  # Exit early since the input is invalid
    elif [[ " ${unique_choices[*]} " =~ " $choice " ]]; then
      duplicates=true
    else
      unique_choices+=("$choice")
      # Check if the choice is correct
      for correct in "${correct_answers[@]}"; do
        if [[ "$choice" == "$correct" ]]; then
          ((correct_count++))
          break
        fi
      done
    fi
  done

  # Determine missing correct answers
  for correct in "${correct_answers[@]}"; do
    if [[ ! " ${unique_choices[*]} " =~ " $correct " ]]; then
      missing_answers+=("$correct")
    fi
  done

  # Print results
  echo -n "$qnum) ${user_choices[*]} " >> responseFile.txt
  if ((invalid_count > 0)); then
    return  # Invalid selections are already handled above
  elif $duplicates; then
    echo "No duplicate entries" >> responseFile.txt
  elif ((correct_count == 3)); then
    echo -e "\nCorrect\n"
    echo "Correct" >> responseFile.txt
    score+=3
  elif ((correct_count == 2)); then
    echo -e "\nPartially correct (2/3)\n"
    echo "partial credit (2/3)" >> responseFile.txt
    echo -e "Missing correct answer: ${missing_answers[*]}\n" >> responseFile.txt
    score+=2
  elif ((correct_count == 1)); then
    echo -e "\nPartially correct (1/3)\n"
    echo "partial credit (1/3)" >> responseFile.txt
    echo -e "Missing correct answers: ${missing_answers[*]}\n" >> responseFile.txt
    score+=1
  else
    echo -e "\nwrong\n"
    echo "$qnum) ${user_choices[*]}   X" >> responseFile.txt
  fi
}


function check_response {	# for a fill in the blank question

  echo -e "\n${qnum})    Trainee's answers: $response\n" >> responseFile.txt
  echo -e "       Correct answers: $1\n" >> responseFile.txt

}

echo "" > responseFile.txt	# create a new file
declare -i qnum=1
declare -i score=0
clear


echo "1) If a consumer has a problem with ear wax buildup, you should

a) Place warm moist wash cloths on the outside of the ear before cleaning
b) Gently clean out the ear canal as far as you can reach with a cotton swab
c) Place warm oil in the ear
d) Advise the consumer to make a physician's appointment and tell the
responsible family member and your supervisor"		# (correct)
echo "e) b & d"

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "2) What can you do for a consumer with visual impairment?

a) Provide adequate lighting
b) Remind the consumer to wear their glasses
c) Describe the placement of food on plate, like a clock
d) All of the above"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "3) If a consumer is using oxygen and develops a red area under his nose,
you are allowed to

a) Clean the area well and apply Vaseline twice a day for three days
b) Put a small amount of baby oil on the red area to soothe the area
c) Clean the area twice a day with rubbing alcohol
d) None of the above"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "4) If a consumer has had a stroke and cannot say words easily, you should

a) Immediately step in and complete the consumer's sentence so he / she is not
embarrassed
b) Tell the consumer to speak as little as possible, so he / she does not
become frustrated
c) Have patience when the consumer is speaking"		# (correct)
echo "d) All of the above
e) a & c"

sleep 1
read -e -p "Enter choice: " choice
check_answer c
qnum+=1

#=======

echo "5) A new or enlarged darkened area on the skin is

a) Concern as there may be tissue damage that cannot be seen and should be
reported to the family and your supervisor"		# (correct)
echo "b) A good sign that the skin is healing and is scabbing over
c) Is not a major concern, unless it is larger than a half dollar"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "6) If a consumer must urinate often, interventions you may perform include

a) Having a consumer perform special exercises
b) Leaving a light on in the bathroom"		# (correct)
echo "c) Talk to the consumer about seeing the doctor to have him perform surgical
enlargement of the urethra so it functions properly"

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "7) Intervention you may perform if a consumer has a hearing impairment

a) Sit in front of a consumer when speaking
b) Avoid background noises
c) Use a lower tone to your voice
d) All of the above"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "8) The purpose of a care plan is to coordinate care for the consumer

a) True"		# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "9) If a consumer's needs change, the personal care provider should mark
the change on the care plan and then advise the supervisor as to the change.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "10) The service plan is written when the consumer has been on services for
one week.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "11) Care Plans include

a) Activities of daily living
b) Favorite foods, color and music of consumer
c) Cleaning responsibilities of provider
d) a & c above"		# (correct)
echo "e) All of the above"

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "12) You should always ask the consumer what they need done throughout the day.

a) True"		# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "13) The Personal Care Provider's input on the care plan is critical.

a) True"		# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "14) The Care Plan is not required to be signed.

a) True
b) False"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "15) What do you do if coming upon a consumer with the following:

The consumer is sitting on the porch getting some fresh air while you vacuum
her house. You hear a scream and run to the porch. The consumer shows you her
leg with two puncture wounds in it and tells you a snake just bit her!

a) Put an ice bag on the bite immediately
b) Cut the skin between the fang marks with a knife and suck the poison from
the wound
c) Suck out the poison with your mouth, being careful not to swallow any
d) Have the consumer keep the affected leg still, keep the consumer calm and
phone 911"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "16) While the consumer, Sandra, is eating, you see her grab her throat.
She cannot cough. When you ask her if she can speak, she shakes her head no.
What should you do next?

a) Tell her you will help and give abdominal thrusts (the Heimlich maneuver)
b) Tell her you will help and give 5 blows to the back between the shoulder
blades"		# (correct)
echo "c) Perform a head tilt - chin lift to open the airway
d) Give several rescue breaths and start CPR
e) Encourage her to continue to try to cough"

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "17) Your consumer has diabetes and asks for your help. She says that she
skipped lunch. She is sweaty, pale and confused. What is the first thing you
should do?

a) Give her some soda or juice to drink"	# (correct)
echo "b) Call 911
c) Ask your consumer to lie quietly and rest"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "18) Your consumer, Joe, who is known to have seizures, becomes rigid,
falls to the floor and appears to be having a seizure. You should

a) Hold him down
b) Place your fingers in his mouth to keep him from biting his tongue
c) Open his airway with a head tilt - chin lift
d) Protect the victim from injury and wait for the seizure to stop"	# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

echo "19) You have taken a first aid course and passed. As a personal care provider,
which phrase best describes your responsibility in applying first aid?

a) Give first aid if you feel like it
b) Give first aid when you are on duty"		# (correct)
echo "c) Give the type of aid given by EMS rescuers
d) Give aid even when the victim does not want it"

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "20) Your company has asked you to take a first aid course and you are
responsible for providing first aid when on duty. What is first aid?

a) The immediate first care given to a victim of an illness or injury before
professional medical rescuers arrive"		# (correct)
echo "b) The help given to a new consumer when you are orienting to their needs
c) The medical care given to a victim of an illness or injury by professional
medical rescuers
d) Medical help given in a hospital or doctor's office"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "21) A consumer needs some groceries and wants you to help obtain them. You are
allowed

a) To go shopping for them"		# (correct)
echo "b) To take them in your car and help them in the grocery store
c) To take them in your car and drop them off while they do their shopping and
come back and pick them up later
d) a & b above
e) All of the above"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "22) Medication reminders include the following - Choose THREE:

a) Asking if the medications were taken."	# (correct)
echo "b) Opening the appropriately marked minder box if the client is
physically unable to do it."			# (correct)
echo "c) Opening a clearly marked prescription bottle, taking the medication
out of the bottle and putting it in the client's hand as long as the client is
able to direct the PCP.
d) Handing an appropriately marked medication minder to the consumer."	# (correct)

sleep 1
read -e -p "Enter selections: " choice1 choice2 choice3
check_choices a b d
qnum+=1

#=======

echo "23) Choose all options below that are part of the _personal_care_ allowed
for a personal care provider to do

a) Stand by assistance with bathing"		# (correct)
echo "b) Wash the hair of a consumer while they are in the shower"	# (correct)
echo "c) Do laundry"				# (correct)
echo "d) Put lotion on the consumer's legs that are dry and have open sores or rashes
e) Help the consumer get dressed"		# (correct)
echo "f) Vacuum"				# (correct)
echo "g) Remind consumer to brush teeth"	# (correct)

sleep 1
read -e -a choices -p "Enter selections: "  # Read all selections into an array
exclude_answer d "${choices[@]}"           # Pass all selections to the function
qnum+=1

#=======

echo "24) Hand washing is an important part of disease prevention. How many
seconds are recommended to rub your hands together applying a vigorous contact
on all surfaces?

a) At least one minute
b) At least 10 seconds
c) At least 20 seconds"		# (correct)
echo "d) At least 45 seconds"

sleep 1
read -e -p "Enter choice: " choice
check_answer c
qnum+=1

#=======

echo "25) When washing your hands, always hold your hands down for the water to
run off the finger tips. Then dry with a

a) Paper towel"		# (correct)
echo "b) Freshly washed towel
c) Either of the above"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "26) Which of the following encourages independence with activities of
daily living?

a) Adequate lighting
b) Putting items within easy reach
c) Praising the resident
d) All of the above"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "27) Describe TWO important steps when transferring a client from a
wheelchair to a bed or chair."

sleep 1
read -e -p "Fill in the blank: " response
check_response "Lock wheelchair brakes, raise the foot rests"
qnum+=1

#=======
echo
echo "28) When assisting a consumer to transfer, you should:

a) Bend at the waist
b) Bend at the knees"		# (correct)
echo "c) Always use a mechanical lift
d) Always get assistance from a second personal care provider."

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "29) Name at least TWO actions you should perform after transferring and
before walking away from the consumer."

sleep 1
read -e -p "Fill in the blank: " response
check_response "Ask if they are comfortable, ensure their good posture"
qnum+=1

#=======
echo
echo "30) How should the water for the shower be checked?

a) First by the personal care provider, then pointed at the consumer so he can
feel it on his legs
b) By the consumer, since he is the one taking the shower
c) By the personal care provider, then pointed away from the consumer allowing
him to feel it with his hand"		# (correct)
echo "d) By the personal care provider only"

sleep 1
read -e -p "Enter choice: " choice
check_answer c
qnum+=1

#=======

echo "31) When washing the consumer's face:

a) Use soap as this is most hygenic
b) Use water only as soap can be drying
c) Use a combination of soap and water at all times
d) Use what the consumer prefers"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer d
qnum+=1

#=======

echo "32) When assisting the consumer to shave with an electric razor, the face
should be:

a) Dry"		# (correct)
echo "b) Wet"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "33) When assisting the consumer to shave with a safety razor, the face should
be:

a) Dry
b) Wet"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "34) If a consumer has a weakened arm due to a stroke, when dressing you
should:

a) Put the sleeve on the strong side first
b) Put the sleeve on the weak side first"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "35) If a consumer has a weakened arm due to a stroke, when undressing you
should:

a) Take off the strong side first"		# (correct)
echo "b) Take off the weak side first"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "36) When cleaning the consumer's genital area:

a) Wipe from the back to the front
b) Wipe from the front to the back"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "37) When assisting a consumer to eat who is visually impaired, how can you
describe where the food is on the plate?"

sleep 1
read -e -p "Fill in the blank: " response
check_response "Describe it like the numbers on a clock"
qnum+=1

#=======
echo
echo "38) Describe at least TWO important steps when assisting a consumer to eat:"

sleep 1
read -e -p "Fill in the blank: " response
check_response "Check food temperature and offer small bite sizes. Offer use of a
straw for drinking liquids and hold cup"
qnum+=1

#=======
echo
echo "39) When cleaning a consumer's dentures, what should you do to the sink
to help prevent damaging the dentures?"

sleep 1
read -e -p "Fill in the blank: " response
check_response "Fill the sink with water and place a wash cloth in the sink"
qnum+=1

#=======
echo
echo "40) Who only can determine the need for an ambulatory device for a consumer?

a) Physician"		# (correct)
echo "b) Personal Care Provider
c) Family
d) Director"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "41) Who should train a consumer how to use an ambulatory device?

a) Physician
b) Medical Professional"		# (correct)
echo "c) Family
d) Personal Care Provider"

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "42) Which of the following should typically be used to clean an ambulatory
device?

a) Soap and water
b) Windex or other chemical cleaners
c) Damp cloth followed by a dry cloth polish"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer c
qnum+=1

#=======

echo "43) Walkers should never be used as a wheelchair or scooter.

a) True"			# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "44) Typically, consumers with dementia require about the same amount of
monitoring as consumers without dementia when using ambulatory devices.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "45) It is important to watch for changes to consumers when they are using
ambulatory devices. These would include, but are not limited to:

a) Swelling in the lower legs or feet
b) Bruising
c) Change in skin color
d) Any changes you feel are important
e) All of the above"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer e
qnum+=1

#=======

echo -e "46) A consumer's walker never needs to be adjusted, they are \"one size
fits all.\"

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "47) You may use a wheelchair cushion if:

a) The consumer requests it
b) If their physician ordered it"		# (correct)
echo "c) The family requests it
d) All of the above"

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "48) A physician has ordered a shampoo that requires a prescription. It is
okay to use the medicated shampoo to wash a consumer's hair as long as the
label says it is for this consumer and how often it is to be used.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "49) It is permissible to dry, comb and style a consumer's hair under HCBS
regulations.

a) True"		# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "50) Give the most common condition why you should not do the nail care of
a consumer."

sleep 1
read -e -p "Fill in the blank: " response
check_response "Accidental cuts from sudden movement"
qnum+=1

#=======
echo
echo "51) Unskilled nail care is limited to filing.

a) True"		# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "52) A consumer asks you to do mouth care for them. Which of the following is
okay to do?

a) Normal denture care
b) A consumer has the flu and you use gloves and help them brush
c) Actually brushing the teeth for a bedfast consumer who is crippled with
arthritis, but is fully awake and alert to what you are doing and is not a
choking risk
d) a & b
e) a & c"				# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer e
qnum+=1

#=======

echo "53) Unskilled assistance with exercise is limited to the encouragement of
normal bodily movement as tolerated or to remind them of exercises prescribed
that the consumer has directions and pictures showing how to do them.

a) True"			# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "54) Assisting someone in a cast is always considered skilled.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "55) Passive range of motion exercises are considered skilled.

a) True"			# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "56) Repositioning may be done by the personal care provider every two
hours if advised by a therapist or physician, whether or not the consumer can
communicate the need to the personal care provider.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "57) A consumer asks the personal care provider to reposition him/her. They
are in a wheelchair. There are no problems that would make the repositioning
skilled. The consumer can stand with assistance. Name TWO things you might
consider helping the consumer with to make them more comfortable."

sleep 1
read -e -p "Fill in the blank: " response
check_response "Make sure their clothing is not bunched up. Lock wheels and move
foot steps out of the way"
qnum+=1

#=======
echo
echo "58) A personal care provider can change from a leg bag to a night bag
that is used by a consumer with a catheter as long as they have been trained
to do it.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "59) A personal care provider can empty a catheter drainage bag.

a) True"			# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "60) A personal care provider can empty a colostomy bag when there is no
need of skilled skin care and the consumer can direct the care.

a) True"			# (correct)
echo "b) False"

sleep 1
read -e -p "Enter choice: " choice
check_answer a
qnum+=1

#=======

echo "61) Unskilled bowel care may include assisting the consumer to and from
the bathroom, assistance with bed pans and commodes, changing of Depends and
pads, cleansing the area and applying prescribed lotion to protect the skin
from the incontinence.

a) True
b) False"		# (correct)

sleep 1
read -e -p "Enter choice: " choice
check_answer b
qnum+=1

#=======

echo "62) Name FOUR tasks that Homemaking may include:"

sleep 1
read -e -p "Fill in the blank: " response
check_response "Light house work, vacuuming, going for a walk, cooking meals,
doing laundry, bed making"

#=======
echo

echo >> responseFile.txt
echo "Out of the multiple choice questions," >> responseFile.txt
printf "Score: $score / 61 = %.2f%%\n" "$(( 100 * $score / 61 ))" >> responseFile.txt

echo "Out of the multiple choice questions,"
printf "Score: $score / 61 = %.2f%%\n" "$(( 100 * $score / 61 ))"

sleep 10