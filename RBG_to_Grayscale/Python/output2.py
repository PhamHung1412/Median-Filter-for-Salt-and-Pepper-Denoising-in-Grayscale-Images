import cv2
import numpy as np

pixels = np.array([int(line, 16) for line in open('gray_output.txt')], dtype=np.uint8)

cv2.imwrite('output_image.jpg', pixels.reshape(1365, 2048))