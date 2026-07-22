#!/bin/bash
set -xe 
aws ec2 describe-Vpcs | jq ".Vpcs[].VpcId"
