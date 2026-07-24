import cv2
import numpy as np

img = cv2.imread('baitap2_anhgoc.jpg', 1)

h, w, c = img.shape 
print(f"Size: {h} x {w}")
print(f"Total Pixels: {h * w}")

with open('rgb_input.txt', 'w') as f:
    for i in range(h):
        for j in range(w):
            b, g, r = img[i, j]
            f.write(f'{r:02x}{g:02x}{b:02x}\n')
