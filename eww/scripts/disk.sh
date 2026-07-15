#!/bin/bash
echo $(df --output=pcent / | tail -1 | tr -d ' %')
