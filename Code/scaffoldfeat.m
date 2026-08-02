function  [poresProps, scaffoldProps, poresArea, scaffoldArea]=scaffoldfeat(image_binary)
%The following function helps users process images and transform them into
%topographic colormaps for digital image analysis, especifically in the
%process of sweat gland sweat secretion. 

%Label the image
L_pores=bwlabel(image_binary);
L_scaffold=bwlabel(imcomplement(image_binary));

figure(1);
imshow(label2rgb(L_pores));

%Compute region properties
props_pores=regionprops((L_pores),'Area'); 
props_scaffold=regionprops((L_pores),'Area'); 

%Filter small and big pores
idx_pores=(20<[props_pores.Area]) & ( [props_pores.Area] < 8000);
%Filter scaffolds
idx_scaffold=([props_scaffold.Area] >8000);

%Filter Area
Lfiltered_pores=ismember(L_pores,find(idx_pores)); 
Lfiltered_scaffold=ismember(L_scaffold,find(idx_scaffold)); 

%Label the image
L_pores=bwlabel(Lfiltered_pores);
L_scaffold=(bwlabel(Lfiltered_scaffold));

%Convert label matrix into RGB image
Lrgb_pores=label2rgb(Lfiltered_pores);
Lrgb_scaffold=label2rgb(Lfiltered_scaffold);

%figure(2);
%imshow(Lrgb_pores);

%figure(3);
%imshow(Lrgb_scaffold);

%Measure properties of image pores
props_pores=regionprops(L_pores,'Area'); 
poresArea=[props_pores.Area];
poresProps=regionprops(L_pores,'BoundingBox'); 

%Measure properties of image pores
props_scaffold=regionprops(L_scaffold,'Area'); 
scaffoldArea=[props_scaffold.Area];
scaffoldProps=regionprops(L_scaffold,'BoundingBox'); 



end