#!/bin/bash
source "$(dirname "$0")/utils.sh"
show_process_info(){
	show_banner
	section_header "PROCESS INFO"
	check_dependencies
	loading
	total=$(ps -e --no-headers | wc -l)
	print_item "Running processes:" "$total"

	divider
	title  "Top 10 CPU usage :-"
	ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -11
	divider
	title "Top 10 Memory Usage"

    	ps -eo pid,user,%mem,%cpu,comm --sort=-%mem | head -11

    	divider

    	success "Process information collected successfully."

    	pause

}

if ! (return 2>/dev/null); then
	show_process_info
fi
