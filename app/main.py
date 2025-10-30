#!/usr/bin/env python3
"""
Simple hello world script that outputs a message with timestamp.
This script is designed to be run by cron on a daily schedule.
"""

from datetime import datetime


def main():
    """Main function that prints hello world with timestamp."""
    current_time = datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    message = f"Hello World! Current time: {current_time}"
    print(message)


if __name__ == "__main__":
    main()
