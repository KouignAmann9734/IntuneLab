#Healthcheck script for the system
import os
import sys


def check_service_status():
     # Perform health check logic here
    # For example, check if a critical service is running
    service_status = True  # Replace with actual check
    if service_status:
        print("System is healthy")
        return True
    else:
        print("System is not healthy")
        return False
def network_check():
    try:
        ping_result = os.system("ping -c 1 8.8.8.8")
        if ping_result == 0:
            print("Network is healthy")
            return True
        else:
            print("Network is not healthy")
            return False
    except Exception as e:
        print(f"Network check failed: {e}")
        return False

def disk_check():
    try:
        disk_usage = os.statvfs('/')
        free_space = disk_usage.f_bavail * disk_usage.f_frsize
        if free_space > 1024 * 1024 * 1024:  # Check if free space is greater than 1GB
            print("Disk space is healthy")
            return True
        else:
            print("Disk space is low")
            return False
    except Exception as e:
        print(f"Disk check failed: {e}")
        return False

def ram_check():
    try:
        with open('/proc/meminfo', 'r') as meminfo:
            meminfo_lines = meminfo.readlines()
        mem_total = int(meminfo_lines[0].split()[1])
        mem_free = int(meminfo_lines[1].split()[1])
        if mem_free > 1024 * 1024:  # Check if free RAM is greater than 1GB
            print("RAM is healthy")
            return True
        else:
            print("RAM is low")
            return False
    except Exception as e:
        print(f"RAM check failed: {e}")
        return False

print("Starting system health check...")
if __name__ == "__main__":
    all_checks_passed = True
    if not check_service_status():
        all_checks_passed = False
    if not network_check():
        all_checks_passed = False
    if not disk_check():
        all_checks_passed = False
    if not ram_check():
        all_checks_passed = False
    if all_checks_passed:
        print("All system health checks passed")
        sys.exit(0)
    else:
        print("Some system health checks failed")
        sys.exit(1)