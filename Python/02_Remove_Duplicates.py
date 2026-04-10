def unique_string(s):
    seen = set()
    result = ""

    for char in s:
        if char not in seen:
            seen.add(char)
            result += char

    return result

string = input("Enter a string: ")
print(unique_string(string))