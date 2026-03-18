#!/bin/bash

# 捕获 Ctrl+C (SIGINT) 和终止信号 (SIGTERM)
trap 'kill %1 ; kill %2' SIGINT SIGTERM

bash ./launch_gz.sh & 
bash ./docker_launch_sentry.sh & 

# 等待所有后台任务结束
wait