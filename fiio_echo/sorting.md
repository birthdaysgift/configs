```bash
# Find Your SD Card's Device Name (in this example sdb1)
lsblk

# Unmount the SD Card
sudo umount /dev/sdb1

# Run fatsort (-c ignores case)
sudo fatsort -c /dev/sdb1

# Done!
```
