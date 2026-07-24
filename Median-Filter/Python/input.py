import cv2
import numpy as np

img = cv2.imread('baitap1_nhieu.jpg', 0)

h, w = img.shape
print(f"Size: {h} x {w}")
print(f"Pixel: {h * w}")

with open('pic_input.txt', 'w') as f:
    for i in range(h):
        for j in range(w):
            f.write(f'{img[i, j]}\n')
