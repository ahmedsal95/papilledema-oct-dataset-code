clear all
digitDatasetPath = fullfile('D:\Biomedical\PhD\literature review\Papilledema\Dataset - Funds\OCT\Pseudo papilledema');
imds = imageDatastore(digitDatasetPath, ...
    'IncludeSubfolders',true,'LabelSource','foldernames');
for i=1:length(imds.Labels)
img=readimage(imds,i);
img1=imcrop(img,[1 1 500 700]);
 imwrite(img1,cell2mat(imds.Files(i)));
end