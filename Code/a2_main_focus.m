
ip='169.254.121.215';
mypi=raspi(ip,'pi','raspberry');
flag = 1;

%%PARA ENFOCAR LA CAMARA USAMOS ESTE LOOP
while flag == 1
clear cam
%Create a Camera Board object
cam = cameraboard(mypi,'Resolution','640x480');

%Adquiere la foto de la camara
img=snapshot(cam);

%Rota la imagen 180 grados
grados = 180;
img_rotar=imrotate(img,grados,'bilinear');

%Ver imagen
figure(1);
imshow(img_rotar);

clear cam img_rotar img

end 

clear cam