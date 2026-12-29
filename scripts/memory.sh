#!/bin/bash
source "$(dirname "$0")/utils.sh"

show_mem_info(){

	totalram=$(free | awk '/^Mem:/ {print $2}')
	usedram=$(free | awk '/^Mem:/ {print $3}')
	freeram=$(free | awk '/^Mem:/ {print $4}')
	availableram=$(free | awk '/^Mem:/ {print $7}')
	ramusage=$(free | awk '/^Mem:/ {printf("%.2f%%",$3*100/$2)}')
	totalswap=$(free | awk '/^Swap:/ {print $2}')
	usedswap=$(free | awk '/^Swap:/ {print $3}')
	freeswap=$(free | awk '/^Swap:/ {print $4}')
	echo "$totalram"
	echo "$usedram"
	echo "$freeram"
	echo "$availableram"
	echo "$ramusage"
	echo "$totalswap"
	echo "$usedswap"
	echo "$freeswap"
}
show_mem_info
