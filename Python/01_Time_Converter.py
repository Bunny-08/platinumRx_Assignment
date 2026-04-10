def convert_minutes(minutes):
    if minutes < 0:
        return "Invalid input"

    hrs = minutes // 60
    mins = minutes % 60

    if hrs == 0:
        return f"{mins} minutes"
    elif mins == 0:
        return f"{hrs} hr" if hrs == 1 else f"{hrs} hrs"
    else:
        return f"{hrs} hr{'s' if hrs > 1 else ''} {mins} minutes"

minutes = int(input("Enter minutes: "))
print(convert_minutes(minutes))