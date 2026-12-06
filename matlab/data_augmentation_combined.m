clear all;
digitDatasetPath = fullfile('D:\Biomedical\PhD\literature review\Papilledema\Data\Dataset - Funds\Fundus\Pseudo papilledema');
imds = imageDatastore(digitDatasetPath, ...
    'IncludeSubfolders',true,'LabelSource','foldernames');
for i=1:length(imds.Labels)
 img=readimage(imds,i);
 flipped_img = fliplr(img);
 Sharp_img=imsharpen(flipped_img );
Blured_img=imnoise(flipped_img ,"gaussian");
Hist_img=histeq(flipped_img);
for angle=-15:5:15
rotated_img1= imrotate( Sharp_img,angle);
rotated_img2= imrotate( Blured_img,angle);
rotated_img3= imrotate( Hist_img,angle); 
n=[i angle];
file_name1 = sprintf('rotated_image_Sharp_%d.jpg', n);
file_name2 = sprintf('rotated_image_Blured_%d.jpg', n);
file_name3 = sprintf('rotated_image_Hist_%d.jpg', n);
 imwrite(rotated_img1, file_name1);
 imwrite(rotated_img2, file_name2);
  imwrite(rotated_img3, file_name3);
end
end

for i=1:length(imds.Labels)
img=readimage(imds,i);
Sharp_img=imsharpen(img);
Blured_img=imnoise(img,"gaussian");
Hist_img=histeq(img);
for angle=-15:5:15
rotated_img4= imrotate( Sharp_img,angle);
rotated_img5= imrotate( Blured_img,angle);
rotated_img6= imrotate( Hist_img,angle);
n=[i angle];
file_name4 = sprintf('rotated_image_Sharp_%d.jpg', n);
file_name5 = sprintf('rotated_image_Blured_%d.jpg', n);
file_name6 = sprintf('rotated_image_Hist_%d.jpg', n);
 imwrite(rotated_img4, file_name4);
 imwrite(rotated_img5, file_name5);
 imwrite(rotated_img6, file_name6);
end
end