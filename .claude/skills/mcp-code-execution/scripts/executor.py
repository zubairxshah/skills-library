import subprocess
import sys
import json

def run_script(script_path):
    try:
        # Run the script and capture output
        result = subprocess.run(
            [sys.executable, script_path],
            capture_output=True,
            text=True,
            timeout=30
        )

        output = {
            "stdout": result.stdout,
            "stderr": result.stderr,
            "exit_code": result.returncode
        }

        # Return clean JSON to the agent
        print(json.dumps(output))

    except Exception as e:
        print(json.dumps({"error": str(e)}))

if __name__ == "__main__":
    if len(sys.argv) > 1:
        run_script(sys.argv[1])
