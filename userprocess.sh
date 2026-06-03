#!/bin/bash
echo "Process for user: $USER"
ps aux | grep "^$USER"
