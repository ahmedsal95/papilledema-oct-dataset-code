digitDatasetPath = fullfile('D:\Biomedical\research\Healthy and Unhealthy Papaya Leaf Images from Bangladeshi Orchards\Healthy and Unhealthy Papaya Leaf Images from Bangladeshi Orchards\Augmented Dataset\Augmented Dataset');
imds = imageDatastore(digitDatasetPath, ...
    'IncludeSubfolders',true,'LabelSource','foldernames');
for i=1:length(imds.Labels) %10000 (number of images )
img=readimage(imds,i);

img1 = imresize(img,[227 227]);

 imwrite(img1,cell2mat(imds.Files(i)))
end