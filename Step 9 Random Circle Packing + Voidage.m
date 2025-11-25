% CHEN10040 Assignment 2 - Step 9: Random Circle Packing + Voidage
clear; clc;

L = 1;                              % square side length
r = input('Enter disc radius r (try 0.05 or 0.03 or 0.01): ');

N_attempts = 100000;                % how many times we try to place a disc
discs = [];                         % will store center (x,y) of placed discs
count = 0;                          % number of successfully placed discs

fprintf('Packing discs of radius r = %.4f into 1x1 square...\n', r);

for i = 1:N_attempts
    % Step 1: propose a random center inside the square
    x = r + (L - 2*r)*rand;         % keep disc fully inside square
    y = r + (L - 2*r)*rand;
    
    % Step 2: check it doesn't overlap with any existing disc
    overlap = false;
    for j = 1:count
        dist = sqrt( (x - discs(j,1))^2 + (y - discs(j,2))^2 );
        if dist < 2*r                       % two discs overlap!
            overlap = true;
            break;
        end
    end
    
    % Step 3: if no overlap → accept it!
    if ~overlap
        count = count + 1;
        discs(count,1) = x;
        discs(count,2) = y;
    end
end

% Calculations
area_one_disc = pi * r^2;
total_disc_area = count * area_one_disc;
square_area = L * L;
packing_fraction = total_disc_area / square_area;
voidage = 1 - packing_fraction;               % ε = unfilled fraction

% === STEP 8 STYLE: Write neat results to file ===
fileID = fopen('Circle_Packing_Results.txt','w');
fprintf(fileID,'=== RANDOM CIRCLE PACKING IN SQUARE ===\n\n');
fprintf(fileID,'Square side length L         = %.1f\n', L);
fprintf(fileID,'Disc radius r                = %.4f\n', r);
fprintf(fileID,'Number of discs placed       = %d\n', count);
fprintf(fileID,'Area of one disc             = %.6f\n', area_one_disc);
fprintf(fileID,'Total disc area              = %.6f\n', total_disc_area);
fprintf(fileID,'Packing fraction (filled)    = %.4f (%.2f%%)\n', packing_fraction, packing_fraction*100);
fprintf(fileID,'Voidage ε (unfilled fraction)= %.4f (%.2f%%)\n', voidage, voidage*100);
fclose(fileID);

% Also show on screen
disp(' ');
disp('=== PACKING COMPLETE ===');
disp(['Discs placed       : ' num2str(count)]);
disp(['Packing fraction   : ' num2str(packing_fraction*100) ' %']);
disp(['Voidage ε          : ' num2str(voidage*100) ' %']);
disp('Full results saved to: Circle_Packing_Results.txt');

% Optional: quick plot so you can see it!
figure; axis equal; axis([0 1 0 1]); hold on;
rectangle('Position',[0 0 1 1],'EdgeColor','k','LineWidth',2);
for i = 1:count
    rectangle('Position',[discs(i,1)-r, discs(i,2)-r, 2*r, 2*r], ...
              'Curvature',[1 1], 'EdgeColor','b');
end
title(['Random packing of ' num2str(count) ' discs, r = ' num2str(r)]);