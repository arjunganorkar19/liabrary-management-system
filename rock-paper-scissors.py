# Rock-Paper-Scissor Game for Fun 
import random

print("Rock - Paper - Scissor Game")
print("1. Rock")
print("2. Paper")
print("3. Scissor")

user = int(input("Enter your choice (1-3) :"))
computer = random.randint(1,3)

choices = {1:"Rock" , 2:"Paper" , 3:"Scissor"}

print("\n Your Choice :", choices.get(user, "Invalid"))
print("Computer Choice :", choices[computer])

if user == computer :
    print("Result: It's a Tie!")
elif user == 1 and user == 3 :
    print("Result: You Win!")    
elif user == 2 and user == 1 :
    print("Result: You Win!")    
elif user == 3 and user == 2 :
    print("Result: You Win!")    
elif user >= 1 and user <= 3 :
    print("Result: Computer Wins!")    
else :
    print("Result: Invalid choice!") 
                                                                       