AIM
To segment a tumor-like region from a medical image using thresholding and region growing.

INPUT
A de-identified teaching medical image such as tumor_sample.png. It may be grayscale or RGB.

THEORY / PRINCIPLE
Thresholding separates pixels by intensity. Region growing begins from a seed pixel and adds 
neighbouring pixels whose intensity is sufficiently similar. The two methods illustrate different 
approaches to image segmentation.

PROCEDURE
1. Read the image.
2. Convert to grayscale and normalize.
3. Smooth the image.
4. Apply global thresholding and morphological cleaning.
5. Select a seed point.
6. Perform four-connected region growing.
7. Display both masks and the boundary overlay.
8. Calculate segmented areas.
