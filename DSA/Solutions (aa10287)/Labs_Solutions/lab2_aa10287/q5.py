s = "1234522896"
#converti this into a matrix and save it in a nested list
#output should be [[1,2,3],[4,5,6],[7,8,9]]
#Hint: use list comprehension
#Write your code here
mat = [[int(s[i*3+j]) for j in range(3)] for i in range(3)]
#using a differemt method (using slicing)
mat = [list(map(int, s[i*3:i*3+3])) for i in range(3)]

#print a pyramid of 5 lenth
for i in range(5):
    print(" "*(5-i-1) + "*"*(2*i+1))


print(mat)