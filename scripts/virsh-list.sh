#!/bin/bash


echo $(virsh --connect qemu:///system list --name | tr '\n' ' ')
