import cv2
import numpy as np

w, h = 430, 554

with open('pic_output.txt', 'r') as f:
    data = [int(line.strip()) for line in f if line.strip()]

img_array = np.array(data[:h*w], dtype=np.uint8).reshape((h, w))

cv2.imwrite('pic_output.jpg', img_array)
print(f"Đã lưu ảnh thành công: {h}x{w}")