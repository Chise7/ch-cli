# Save current terminal settings
old_stty_settings=$(stty -g)

# Set terminal to raw mode and disable echoing
stty raw -echo

# Loop indefinitely
while true; do
  # Perform your desired script actions here
  echo "Current time: $(date)"
  sleep 1 # Wait for 1 second before the next iteration

  # Read a single character with a short timeout
  # -t 0.1: timeout after 0.1 seconds
  # -s: do not echo input
  read -n1 -t0.1 input_char

  # Check if the pressed key is the spacebar
  if [[ "$input_char" == " " ]]; then
    echo "Exiting."
    break # Exit the loop
  fi
done

# Restore original terminal settings
stty "$old_stty_settings"
