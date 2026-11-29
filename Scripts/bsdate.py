import nepali_datetime
import os

# Get the directory where the script is located
script_dir = os.path.dirname(os.path.abspath(__file__))
# Define the path to bs.txt in the parent directory
output_file = os.path.join(script_dir, "..", "bs.txt")

with open(output_file, "w", encoding="utf-8") as f:
    f.write(str(nepali_datetime.date.today()))
