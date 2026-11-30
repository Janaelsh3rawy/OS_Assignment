#!/bin/bash
# Exercises 2, 3 and 4: start, list, pause, resume and stop a background process.
sleep 300 &
echo "--- jobs ---";             jobs
PID=$!
echo "--- ps (running) ---";     ps aux | grep "[s]leep 300"
kill -STOP $PID; sleep 1
echo "--- after kill -STOP (state T = stopped) ---"; ps -o pid,stat,cmd -p $PID
kill -CONT $PID; sleep 1
echo "--- after kill -CONT (state S = sleeping/running) ---"; ps -o pid,stat,cmd -p $PID
kill $PID; sleep 1
echo "--- after kill (should print nothing) ---"; ps aux | grep "[s]leep 300"
echo "done"
