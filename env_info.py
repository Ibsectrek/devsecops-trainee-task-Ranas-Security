#!/usr/bin/env python3
# env_info.py - print current user, cwd and APP_ENV
import os
import getpass

def main():
    user = getpass.getuser()
    cwd = os.getcwd()
    app_env = os.environ.get("APP_ENV", "default")
    print(f"Current user: {user}")
    print(f"Current working directory: {cwd}")
    print(f"APP_ENV: {app_env}")

if __name__ == "__main__":
    main()
