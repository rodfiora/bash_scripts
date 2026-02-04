#!/bin/bash

IP="127.0.0.1"
PORT=1883
TOPIC="mqtt/sample/test"
clientID="mqttClient"

user="user"
psswd="password"

echo "----------------------------Publishing msg with QoS=0,1-----------------------------------"
for ((i=0; i<2; i++))
	do
		echo "publishing qos=$i"
			
		echo mosquitto_pub -h "$IP" -p "$PORT" -u "$user" -P "$psswd" -i "$clientID" -t "$TOPIC" -m "hello world, qos=$i" -q $i
		mosquitto_pub -h "$IP" -p "$PORT" -u "$user" -P "$psswd" -i "$clientID" -t "$TOPIC" -m "hello world, qos=$i" -q $i
			
		sleep 1
	done
echo "---------------------------Publishing msg QoS=0,1 END----------------------------------"	
echo "---------------------------------retained start----------------------------------------"
for ((i=0; i<2; i++))
	do
		echo "publishing retained with qos=$i"
			
		echo mosquitto_pub -h "$IP" -p "$PORT" -u "$user" -P "$psswd" -i "$clientID" -t "$TOPIC"/$i -m "hello world,retained qos=$i" -q $i -r
		mosquitto_pub -h "$IP" -p "$PORT" -u "$user" -P "$psswd" -i "$clientID" -t "$TOPIC"/$i -m "hello world,retained qos=$i" -q $i -r
				
		sleep 1
	done
echo "--------------------------------retained END------------------------------------------"

read -p "Do you want to erase the retained messages from the topics?(y/n)" eraseTopic
	if [ "$eraseTopic" = "y" ]; then
		echo "--------------------------------erasing topics----------------------------------------" 
		for ((i=0; i<2; i++))
			do
				echo "erasing topic "$TOPIC"/$i"
				
				echo mosquitto_pub -h "$IP" -p "$PORT" -u "$user" -P "$psswd" -i "$clientID" -t "$TOPIC"/$i -n -q 1 -r
				mosquitto_pub -h "$IP" -p "$PORT" -u "$user" -P "$psswd" -i "$clientID" -t "$TOPIC"/$i -n -q 1 -r
				
				sleep 1
			done
		echo "--------------------------------Messages erased---------------------------------------"
	fi
