function [I_gray] =image_adquire(mypi) %#ok<STOUT>

%Create camera object
camObjt = cameraboard(mypi,'Resolution','640x480');

%Adquiere la foto de la camara
I =snapshot(camObjt);

% %Ver imagen
% figure(1);
% imshow (I);

%Rota la imagen 180 grados
grados = 180;
I_rotar=imrotate(I,grados,'bilinear');

% %Ver imagen
% figure(2);
% imshow (I_rotar);
% title('con barrel effect'),

%Corregir el barrel effect
I_correct=lensdistort(I_rotar,-0.15);

% figure(3);
% imshow(I_correct);
% title('sin barrel effect');

%Ajustar la imagen en escala gris
I_gray=im2gray(I_correct);

% figure(4);
% imshow(I_gray);
% title('imagen en escala gris');
end
