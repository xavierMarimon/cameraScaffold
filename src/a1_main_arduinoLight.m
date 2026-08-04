clc;
clear all;
close all;

%Create Arduino object
a = arduino('COM9', 'Uno', 'Libraries', 'Adafruit/NeoPixel');

%Create NeoPixel object
nstrip = addon(a, 'Adafruit/NeoPixel', 'D6', 12, 'NeoPixelType', 'GRB');

%All leds to white
writeColor(nstrip, 1:12, 'white');

%Define Brightness 
nstrip.Brightness =0.05;
