#Number Analyzer
numbers = []

n = int(input("How many numbers do you want to  enter ? "))

for i in range(n):
    number = int(input("enter  number :"))
    numbers.append(number)

print("\nNumbers:", numbers)    

total = sum(numbers)
print("Total  :", total)

average = sum(numbers)
print("Average :" , average/len(numbers)) 

highest = max(numbers)
print("Highest Number :", highest)

lowest = min(numbers)
print('Lowest Number :', lowest)

print("\n Even Numbers :")
for number in numbers :
    if number % 2 == 0:
        print(number)

print("\n Odd Numbers :")
for number in numbers :
    if number % 2!= 0:
     print(number)