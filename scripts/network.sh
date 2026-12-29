#!/bin/bash
source "$(dirname "$0")/utils.sh"

show_network_info(){
	show_banner
	section_header "NETWORK INFO"
	check_dependencies
	loading
	hostname=$(hostname)
	ip=$(hostname -I)
	gateway=$(ip route | awk '/defualt/ {print $3}')
	dns=$(cat /etc/resolv.conf | awk '/nameserver/ {print $2}')
	print_item "Hostname:" "$hostname"
	print_item "IP address:" "$ip"
	print_item "Gateway:" "$gateway"
	print_item "DNS:" "$dns"
	divider
	echo
	echo "Network interfaces"
	divider
	ip -brief address
	divider
	echo
	echo "Listening TCP/UDP ports"
	divider
	ss -tuln

	divider
	echo
	echo "Internet connectivity"
	divider

	if ping -c 1 8.8.8.8 >/dev/null 2>&1; then
		success "Internet connection available"
	else 
		error "No connection available"
	fi
	pause
}
if ! (return 2>/dev/null); then
	show_network_info
fi
