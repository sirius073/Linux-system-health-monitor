#!/bin/bash
source "$(dirname "$0")/utils.sh"

show_system_info(){
	hostname=$(hostname)
	username=$(whoami)
	os_name=$(grep "^PRETTY_NAME=" /etc/os-release | cut -d= -f2 | tr -d '"')
	kernel=$(uname -r)
	arch=$(uname -m)
	uptime=$(uptime -p)
	shellname=$SHELL
	home_dir=$HOME
	current_dir=$(pwd)
	date_time=$(date)

	echo "$hostname"
	echo "$username"
	echo "$os_name"
	echo "$kernel"
	echo "$arch"
	echo "$uptime"
	echo "$shellname"
	echo "$home_dir"
	echo "$current_dir"
	echo "$date_time"

}
show_system_info
