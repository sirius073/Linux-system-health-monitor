#!/bin/bash
source "$(dirname "$0")/utils.sh"

show_users_info(){
	show_banner
	section_header "USERS INFO"
	check_dependencies
	loading
	print_item "Current user:" "$(whoami)"
	print_item "User ID (UID):" "$(id -u)"
	print_item "Primary group:" "$(id -gn)"
	print_item "Groups" "$(groups)"
    	print_item "Logged In Users" "$(who | wc -l)"

	divider
	echo

	title "Active sessions"
	who

	divider
	echo

	title "System users"
	cat /etc/passwd | cut -d: -f1 | sort

	divider
	echo
	success "User info collected successfully"
	pause
}
if ! (return 2>/dev/null); then
	show_users_info
fi

