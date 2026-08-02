function  [poresProps, scaffoldProps, poresArea, scaffoldArea, area_pores_cm2,peri_pores_cm, mask]=scaffoldfeat_blackbackground(image_binary)
%The following function helps users process images and transform them into
%topographic colormaps for digital image analysis, especifically in the
%process of sweat gland sweat secretion. 

%Label the image
L_pores=bwlabel(imcomplement(image_binary));
L=bwlabel(imcomplement(image_binary));

%figure(1);
%imshow(label2rgb(L));

%Compute region properties
props=regionprops(L,'Area'); 

distance = 180;
cmPerPixel = (1 / distance);


%Compute region properties
props_pores=regionprops((L_pores),'Area');
props_scaffold=regionprops((L_pores),'Area'); 

idx_pores=(20<[props_pores.Area]) & ( [props_pores.Area] < 300);
%Filter scaffolds
idx_scaffold=(8000<[props_scaffold.Area]);

%Filter Area
Lfiltered_pores=ismember(L,find(idx_pores)); 
Lfiltered_scaffold=ismember(L,find(idx_scaffold)); 

%Second filter
Lfiltered_scaffold=bwareaopen(imcomplement(Lfiltered_scaffold), 100);

%Label the image
L_pores=bwlabel(Lfiltered_pores);
L_scaffold=(bwlabel(Lfiltered_scaffold));

%Convert label matrix into RGB image
Lrgb_pores=label2rgb(Lfiltered_pores);
Lrgb_scaffold=label2rgb(Lfiltered_scaffold);

% figure(2);
imshow(Lrgb_pores);
% 
% figure(3);
imshow(Lrgb_scaffold);

%Measure area of image pores
props_pores=regionprops(L_pores,'Area'); 
props_pores_cell = struct2cell(props_pores);
props_pores_mat =cell2mat(props_pores_cell);
area_pores_cm2 = props_pores_mat*cmPerPixel^2;

poresArea=[props_pores.Area];
poresProps=regionprops(L_pores,'BoundingBox'); 

%Measure perimeter of image pores
peri_pores=regionprops(L_pores,'Perimeter'); 
peri_pores_cell = struct2cell(peri_pores);
peri_pores_mat =cell2mat(peri_pores_cell);
peri_pores_cm = peri_pores_mat*cmPerPixel;

poresPeri=[peri_pores.Perimeter];
poresProps=regionprops(L_pores,'BoundingBox'); 


%Measure properties of image pores
props_scaffold=regionprops(L_scaffold,'Area'); 
scaffoldArea=[props_scaffold.Area];
scaffoldProps=regionprops(L_scaffold,'BoundingBox'); 

area_pores_cm2 = area_pores_cm2';
peri_pores_cm = peri_pores_cm';

%Compute mask
mask=Lfiltered_scaffold-Lfiltered_pores;
end