#!/usr/bin/env bash

# Lock first, then suspend so the session is protected on resume.
swaylock -f
systemctl suspend
