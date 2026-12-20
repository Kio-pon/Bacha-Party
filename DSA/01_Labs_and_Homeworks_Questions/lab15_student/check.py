from sprite import *
from random import *
setCanvasSize(windowWidth(), windowHeight())
ball = CircleSprite(width/2, height/2, 20)
while True:
    ball.move(5, 0)
    if ball.x > width:
        ball.x = 0
    elif ball.x < 0:
        ball.x = width
    if ball.y > height:
        ball.y = 0
    elif ball.y < 0:
        ball.y = height
    ball.draw()
    update()
    delay(10)
    if keyPressed("q"):
        break