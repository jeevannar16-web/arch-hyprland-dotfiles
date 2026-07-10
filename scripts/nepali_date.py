#!/usr/bin/env python3
import nepali_datetime, datetime
days = ["Monday","Tuesday","Wednesday","Thursday","Friday","Saturday","Sunday"]
today_bs = nepali_datetime.date.today()
dow = days[datetime.date.today().weekday()]
print(f"{dow}, {today_bs.strftime(chr(37)+chr(89)+chr(45)+chr(37)+chr(109)+chr(45)+chr(37)+chr(100))} BS")
