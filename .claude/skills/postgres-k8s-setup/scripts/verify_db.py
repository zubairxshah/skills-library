#!/usr/bin/env python3
import subprocess
import time

def check_postgres():
    # Check if the pod is ready
    cmd = "kubectl get pods -n db -l app.kubernetes.io/name=postgresql -o jsonpath='{.items[0].status.containerStatuses[0].ready}'"
    try:
        result = subprocess.check_output(cmd, shell=True).decode('utf-8')
        if "true" in result:
            print("✓ PostgreSQL Pod is Ready")
            return True
    except:
        pass
    print("... Waiting for PostgreSQL")
    return False

# Retry loop
for i in range(10):
    if check_postgres():
        exit(0)
    time.sleep(5)

exit(1)
