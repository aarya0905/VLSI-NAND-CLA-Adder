#!/bin/bash
cd "$(dirname "$0")/magic"
magic -T SCN6M_DEEP.09.tech27 ${1:-dff_hand}
