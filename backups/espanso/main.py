name= str(input("Enter your name: "))

age= int(input("Enter your age: "))

print(f"Hello, {name}. You are {age} years old.")

if age >= 18:
    print("You are an adult.")
else:
    print("You are a minor.")

while  age < 100:
    age += 1
    print(f"Next year, you will be {age} years old.")   
    if age == 100:
        print("You are a centenarian.")
        break

