# Preprocessing code for the papilledema OCT dataset

MATLAB scripts used to prepare the images of the **OCT dataset of papilledema, pseudopapilledema and normal optic nerve heads** (Heidelberg Spectralis B-scans, South Valley University Hospital, Egypt).

- **Dataset (figshare):** https://figshare.com/articles/dataset/OCT_images_for_Papilledema_Detection_and_Grading/31136554
- **Paper:** A. M. Salaheldin, M. Abdel Wahed, M. Talaat and N. Saleh, *An Optical Coherence Tomography Dataset of Papilledema, Pseudopapilledema and Normal Optic Nerve Heads with Expert Grade Labels*

This repository contains **code only**. It contains no images and no patient data.

## The dataset in brief

| Class | Participants | Original scans | Augmented images |
|---|---:|---:|---:|
| Normal | 15 | 137 | 10,000 |
| Pseudopapilledema | 13 | 114 | 10,000 |
| Papilledema G1 (minimal) | 2 | 40 | 1,480 |
| Papilledema G2 (low degree) | 12 | 598 | 2,910 |
| Papilledema G3 (moderate) | 4 | 184 | 2,910 |
| Papilledema G4 (severe) | 3 | 73 | 2,700 |
| **Total** | **49** | **1,146** | **30,000** |

Original images are JPEG B-scans: normal images are 224 × 224 pixels, all other classes 500 × 350 pixels. Augmented images are 227 × 227 pixel RGB JPEGs. File names of the originals follow `P###_E_Bscan#.jpg` (participant code, eye R/L, B-scan index); participant codes restart in each class folder.

## Repository contents

```
matlab/
  data_cropping.m               crop B-scans to the retinal region
  data_augmentation_combined.m  generate augmented images
  data_resizing.m               resize images to 227 x 227 pixels
```

## Pipeline

1. **Cropping** (`data_cropping.m`) reads every image in a folder with `imageDatastore` and crops it with `imcrop(img, [1 1 500 700])`, that is, a window starting at pixel (1, 1) with width 500 and height 700 (MATLAB clips the window to the image). The cropped image **replaces the original file**.
2. **Augmentation** (`data_augmentation_combined.m`) reads every image of a class folder and produces, for each image, three intensity variants, each rotated through seven angles (−15°, −10°, −5°, 0°, 5°, 10°, 15°):
   - sharpening, `imsharpen` (default parameters);
   - additive Gaussian noise, `imnoise(img, "gaussian")` (MATLAB defaults: mean 0, variance 0.01);
   - histogram equalisation, `histeq`.

   The script runs two passes over the folder: the first applies these operations to the horizontally flipped image (`fliplr`), the second to the unflipped image. Rotation uses `imrotate` with its default settings.
3. **Resizing** (`data_resizing.m`) resizes every image in a folder to 227 × 227 pixels with `imresize` (no aspect-ratio preservation). The resized image **replaces the original file**.

## Requirements

- MATLAB with the Image Processing Toolbox (`imageDatastore`, `imcrop`, `imsharpen`, `imnoise`, `histeq`, `imrotate`, `imresize`).

## How to run

1. **Work on a copy of the images.** Steps 1 and 3 overwrite files in place.
2. Open a script and set `digitDatasetPath` to the folder you want to process. The paths in the scripts are the authors' original Windows paths and **must be changed**. Each script processes one folder (one class) per run, with the folder name used as the label.
3. Run the script. The augmentation script writes its output to MATLAB's **current folder**, so change to an empty output folder first.

## Notes and caveats

- **The scripts are a record of the processing, not a one-command reproduction.** The released augmented set has class-specific sizes (see the table above), so the scripts were run per class and, as released, produce a different number of images per original for different classes. Class counts of the released set are reported in the paper.
- **Output names in the augmentation script.** Both passes use the same file-name pattern (`rotated_image_<operation>_<index>…`), so if both passes write to the same folder the second pass overwrites the first. Direct each pass to its own output folder if you want to keep both.
- **Augmented images are not linked to their source images** in the released files, and every augmented image shares the participant of its source image. Use augmented images for training only.
- **Split by participant.** Keep all B-scans of a participant (both eyes) in the same fold, and augment only the training fold.

## Licence

- Code: MIT licence (see `LICENSE`).
- Data: CC BY 4.0 (figshare record).

## Citation

If you use the data or code, please cite the paper above and the dataset record. A `CITATION.cff` file is provided.
