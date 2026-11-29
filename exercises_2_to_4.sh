#!/bin/bash
# Lab 5, Exercises 2-4: start, stop, pause and resume a background process.
# Run with:  make shell-demo     (or: bash exercises_2_to_4.sh)

set -u

echo "=== Exercise 2: start a process in the background ==="
sleep 300 &
PID=$!
echo "Started: sleep 300 &  (PID $PID)"
echo "--- jobs ---"
jobs

echo
echo "=== Exercise 3: stop the process ==="
echo "--- ps aux | grep sleep (before kill) ---"
ps aux | grep "[s]leep 300"
echo "--- kill $PID ---"
kill "$PID"
wait "$PID" 2>/dev/null
echo "--- ps aux | grep sleep (after kill) ---"
ps aux | grep "[s]leep 300" || echo "(no sleep process running)"

echo
echo "=== Exercise 4: pause and resume ==="
sleep 300 &
PID=$!
echo "Started a new sleep 300 (PID $PID)"
sleep 0.5   # give the shell time to exec sleep before we signal it
kill -STOP "$PID"
echo "After kill -STOP, state (T = stopped):"
ps -o pid,stat,cmd -p "$PID"
kill -CONT "$PID"
echo "After kill -CONT, state (S = sleeping, i.e. running again):"
ps -o pid,stat,cmd -p "$PID"

# clean up
kill "$PID"
wait "$PID" 2>/dev/null
echo
echo "Done. Cleaned up the demo process."
