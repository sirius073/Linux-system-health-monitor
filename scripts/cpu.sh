#!/bin/bash
source "$(dirname "$0")/utils.sh"

show_cpu_info(){
	modelname=$(lscpu | grep "Model name" | cut -d: -f2 | xargs)
	arch=$(lscpu | awk -F: '/Architecture/ {print $2}' | xargs)
	cpu_cores=$(lscpu | awk -F: '/Core\(s\) per socket/ {print $2}' | xargs)
	cpu_threads=$(nproc)
	cpu_max=$(lscpu | awk -F: '/CPU max MHz/ {print $2}' | xargs)
	if [[ -z "$cpu_max" ]]; then
		cpu_max="Not availabele"
	else
		cpu_max="$cpu_max MHz"
	fi
	load_avg=$(awk '{print $1 $2 $3}' /proc/loadavg)
	cpu_usage=$(top -bn1 | awk -F',' '/Cpu\(s\)/ {
        	for(i=1;i<=NF;i++){
            		if($i ~ /id/){
                		gsub(/[^0-9.]/,"",$i)
                		print 100-$i
            		}	
        	}
    	}')
	if [[ -z "$cpu_usage" ]]; then
		cpu_usage="Not abailable"
	else
		cpu_usage=$(printf "%.2f%%" "$cpu_usage")
	fi
	echo "$modelname"
	echo "$arch"
	echo "$cpu_cores"
	echo "$cpu_threads"
	echo "$cpu_max"
	echo "$cpu_usage"
}
show_cpu_info
