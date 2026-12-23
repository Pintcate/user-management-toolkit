
#!/bin/bash

# User Management Toolkit
# Project: usermar.sh
# Purpose: Linux user administration automation

# ========================================
# 1. ROOT PRIVILEGE VALIDATION
# ========================================

if [ "$(id -u)" -ne 0 ]; then
    echo "[!] Please run this script with sudo."
    echo "Usage: sudo bash ./usermar.sh"
    exit 1
fi

# ========================================
# 2. ACTIVITY LOGGING
# ========================================

LOG_FILE="logs/usermgr.log"

mkdir -p logs

log_action() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# ========================================
# 3. MAIN MENU
# ========================================

echo "========================================"
echo "       USER MANAGEMENT TOOLKIT"
echo "========================================"

PS3="Enter your choice: "

select option in \
    "Create User" \
    "Delete User" \
    "Reset User Password" \
    "List Users" \
    "List Inactive Users" \
    "Exit"
do

    case $option in

        # CREATE USER
        "Create User")

            read -p "Enter username to create: " username

            if [ -z "$username" ]; then
                echo "[!] Username cannot be empty."

            elif [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
                echo "[!] Invalid username format."

            elif id "$username" &>/dev/null; then
                echo "[!] User '$username' already exists."

            else
                if useradd -m "$username"; then
                    echo "[✓] User '$username' created successfully."
                    log_action "User '$username' created successfully."
                else
                    echo "[!] Failed to create user '$username'."
                    log_action "Failed to create user '$username'."
                fi
            fi
            ;;


              
        # DELETE USER
        "Delete User")

            read -p "Enter username to delete: " username

            if [ -z "$username" ]; then
                echo "[!] Username cannot be empty."

            elif [ "$username" = "root" ]; then
                echo "[!] The root account cannot be deleted."

            elif [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
                echo "[!] Invalid username format."

                   elif ! id "$username" &>/dev/null; then
                echo "[!] User '$username' does not exist."

            else
                echo "WARNING: You are about to delete '$username'."
                read -p "Are you sure? (y/n): " confirm

                if [[ "$confirm" == "y" || "$confirm" == "Y" ]]; then

                    if userdel -r "$username"; then
                        echo "[✓] User '$username' deleted successfully."
                        log_action "User '$username' deleted successfully."
                    else
                        echo "[!] Failed to delete user '$username'."
                        log_action "Failed to delete user '$username'."
                    fi

                else
                    echo "[!] User deletion cancelled."
                    log_action "Deletion cancelled for '$username'."
                fi
            fi
             ;;

        # RESET PASSWORD
        "Reset User Password")

            read -p "Enter username to reset password: " username

            if [ -z "$username" ]; then
                echo "[!] Username cannot be empty."

            elif [[ ! "$username" =~ ^[a-z_][a-z0-9_-]*$ ]]; then
                echo "[!] Invalid username format."

            elif ! id "$username" &>/dev/null; then
                echo "[!] User '$username' does not exist."

            else
                echo "Resetting password for '$username'..."

                if passwd "$username"; then
                    echo "[✓] Password reset successfully."
                    log_action "Password reset successfully for '$username'."
                else
                    echo "[!] Password reset failed."
                    log_action "Password reset failed for '$username'."
                fi
            fi
            ;;

        # LIST USERS
        "List Users")

            echo "========================================"
            echo "          SYSTEM USER ACCOUNTS"
            echo "========================================"

            printf "%-20s %-12s %s\n" "USERNAME" "USER ID" "LOGIN SHELL"

            echo "------------------------------------------------"

            awk -F: '{
                printf "%-20s %-12s %s\n", $1, $3, $7
            }' /etc/passwd

            echo "========================================"

            log_action "Displayed system user accounts."
            ;;
      

         # LIST INACTIVE USERS
         "List Inactive Users")
            echo "========================================"
            echo "          INACTIVE USER ACCOUNTS"
            echo "========================================"

            echo
            echo "Users who have never logged in:"
            echo "----------------------------------------"

            NEVER_LOGGED=$(lastlog2 | grep -F "**Never logged in**" || true)

            if [ -n "$NEVER_LOGGED" ]; then
                echo "$NEVER_LOGGED"
            else
                echo "No accounts found."
            fi

            echo
            echo "Accounts with login records older than 90 days:"
            echo "----------------------------------------"

            lastlog2 --before 90

            echo "========================================"

            log_action "Checked inactive user accounts."

            ;;
        
        # EXIT
        "Exit")

            echo "Exiting User Management Toolkit..."
            break
            ;;

        # INVALID INPUT
        *)

            echo "[!] Invalid option. Please choose 1-6."
            ;;

    esac

done

