# Слайд 17: Поток управления: if / elif / else (2)
def main():
    var age: Int = 20
    var has_ticket: Bool = True

    if age >= 18 and has_ticket:
        print("Access")
    elif age >= 18 and not has_ticket:
        print("Need ticket")
    else:
        print("Need 18 years")
    #Output Access
