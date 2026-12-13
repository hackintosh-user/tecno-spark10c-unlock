# Sprd_batt

The stock page shows a fake 5000 mAh (100%). `sprd_batt.sh` measures real capacity by coulomb counting while charging and bind-mounts the value over `charge_full`.

- Needs a charge of at least 20 points between 5% and 92% for a reading
- `sepolicy.rule` lets the health service read the value
- State and log: `/data/adb/sprd_batt/`
