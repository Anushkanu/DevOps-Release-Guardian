#!/bin/bash

#cd ~/DevOps-Release-Guardian
#bash guardian.sh

welcome(){
echo "============================================"
echo "===========DEVOPS RELEASE GUARDIAN=========="
echo "============================================"
echo "Welcome to Devops Release Guardian"
}
welcome

read -r -p "Enter your Name:" developerName
while [[ -z "${developerName// /}" ]]
do
echo "Developer name cannot be empty!"
read -p "Enter your Name Again: " developerName
done

read -r -p "Enter Applicaion Name:" appName
while [[ -z "${appName// /}" ]]
do
    echo "Application name cannot be empty!"
    read -p "Enter Application Name Again: " appName
done

validate_version() {
read -p "Enter Application Version:" appVer
version_pattern='^[0-9]+\.[0-9]+(\.[0-9]+)?$'
while [[ ! $appVer =~ $version_pattern ]]
do
echo "Invalid Version Format!"
echo "Examples: 1.0 or 2.3 or 2.3.6"
read -p "Enter Application Version Again: " appVer
done
echo "Application Version Accepted : $appVer"
}
validate_version

appStatus="Not Deployed"
current_user=$(whoami)
current_directory=$(pwd)
current_date=$(date)
release_id="REL-$(date +%Y%m%d-%H%M%S)"

echo ""
echo "============== DEPLOYMENT DETAILS =========="
echo "Developer Name: $developerName"
echo "Application Name: $appName"
echo "Application Version: $appVer"
echo "Application Status: $appStatus"

select_environment(){
echo ""
echo "=========== ENVIRONMENT DETAILS ==========="

while true
do
echo "Select Application Environment (1-3):"
echo "1. Development"
echo "2. Testing"
echo "3. Production"

read -p "Enter your choice (1-3):" choice
if [ "$choice" == "1" ]; then
appEnv="Development"
break

elif [ "$choice" == "2" ]; then
appEnv="Testing"
break

elif [ "$choice" == "3" ]; then 
appEnv="Production"
break

else 
echo "Invalid choice! Please select 1, 2 or 3."
fi

done

echo "Selected Environment: $appEnv"
echo "Environment Accepted"
}
select_environment


echo ""
echo "============ SYSTEM INFORMATION ============"
echo "Current User: $current_user"
echo "Project Location: $current_directory"
echo "Current Date: $current_date"

save_release_log() {
mkdir -p logs
echo "============================================" >> logs/release.log
echo "Release ID: $release_id" >> logs/release.log
echo "Developer Name: $developerName" >> logs/release.log
echo "Application Name: $appName" >> logs/release.log
echo "Application Version: $appVer" >> logs/release.log
echo "Application Environment: $appEnv" >> logs/release.log
echo "Application Status: $appStatus" >> logs/release.log
echo "Current Date: $current_date" >> logs/release.log
echo "============================================" >> logs/release.log

echo ""
echo "Deployment Information Saved!"
}
save_release_log
#-------------------------------------------PRACTICE----------------------------------
# echo "Welcome to the deployment system!"
# echo "Project initialized successfully"

# echo "Project: devops"
# echo "name-Beginner" 
# echo "Date- $(date)"
# echo "User - $(whoami)"

# projectName="Devops Release Guardian"
# developer="Beginner"
# version="1.0"

# echo "Project: $projectName"
# echo "Developer: $developer"
# echo "Version: $version"

# echo " Enter your name:"
# read userName
# echo "Welcome $userName"

# names=$(whoami)
# folders=$(pwd)
# read -p "Enter version" ver
# read -p "Enter Environment" envi
# echo "$names, $folders, $ver, $envi"