#!/bin/bash

source "$(dirname "$0")/utils.sh"
show_disk_info(){
	show_banner
	section_header "DISK INFO"
	check_dependencies
	loading
	root_usage="$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')"
	total="$(df / | awk 'NR==2 {print $2}')"
	used="$(df / | awk 'NR==2 {print $3}')"
	free="$(df / | awk 'NR==2 {print $4}')"
	
	print_item "Root usage:" "$root_usage %"
	print_item "Total space:" "$total"
	print_item "Used space:" "$used"
	print_item "Free space:" "$free"
	echo
	echo
	divider
	echo "Mounted File Systems"
   	divider
    	df -h
	echo
	echo
    	divider

    	echo "Block Devices"
    	divider
    	lsblk

    	divider
	echo
	echo
	if (( "$root_usage" >= 80 )); then
        	warning "Disk usage is above 80%."
   	else
        	success "Disk usage is healthy."
    	fi

    	pause
}
if ! (return 2>/dev/null); then
	show_disk_info
fi
