from pathlib import Path
folder = Path("weberp")
count = 0


for f in folder.rglob("*.php"):
    count+=1


print(count)
