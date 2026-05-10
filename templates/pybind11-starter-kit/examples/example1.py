import nixpy
import numpy as np

a = np.array([[1, 2, 3, 4, 5]], dtype=np.int32)

print(nixpy.count_unique_integers(a))
