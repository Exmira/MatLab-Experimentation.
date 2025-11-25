% Monte Carlo Integration – WORKS 100% on every MATLAB (Steps 7 & 8)
clear; clc;

% === USER INPUT ===
N = input('Enter number of random points N (e.g. 100000): ');
a = input('Enter lower limit a: ');
b = input('Enter upper limit b: ');

% === CHANGE ONLY THIS LINE FOR DIFFERENT FUNCTIONS ===
f = @(x) x.^2;           % Example: integral of x²
% f = @(x) sin(x);
% f = @(x) exp(x);
% f = @(x) 4./(1 + x.^2);   % this one gives pi from 0 to 1 !

% === Monte Carlo (works for any positive function) ===
width = b - a;

% Find approximate maximum of the function in [a,b]
x_test = linspace(a, b, 10000);
y_test = f(x_test);
ymax = max(y_test);           % height of the rectangle

isuc = 0;
for i = 1:N
    x = a + width * rand;     % random x in [a,b]
    y = ymax * rand;          % random y in [0,ymax]
    
    if y <= f(x)              % point is under the curve
        isuc = isuc + 1;
    end
end

estimated_integral = width * ymax * (isuc / N);

% === EXACT VALUE (you type it yourself – no integral() needed!) ===
% Change this line to match the function and limits you chose
exact_value = 8/3;           % example: integral of x² from 0 to 2 = 8/3
% exact_value = -cos(b) + cos(a);     % for sin(x)
% exact_value = exp(b) - exp(a);      % for exp(x)
% exact_value = 4*atan(b) - 4*atan(a); % for 4/(1+x²)

error_abs   = abs(estimated_integral - exact_value);
error_perc  = 100 * error_abs / exact_value;

% === STEP 8 – Write results to file ===
fileID = fopen('MonteCarlo_Integration_Results.txt', 'w');
fprintf(fileID, 'MONTE CARLO INTEGRATION RESULTS\n');
fprintf(fileID, '================================\n\n');
fprintf(fileID, 'Function      : f(x) = x.^2\n');
fprintf(fileID, 'Limits        : %.4f to %.4f\n', a, b);
fprintf(fileID, 'Number of points N = %d\n\n', N);
fprintf(fileID, 'Estimated integral = %.8f\n', estimated_integral);
fprintf(fileID, 'Exact value        = %.8f\n', exact_value);
fprintf(fileID, 'Absolute error     = %.8f\n', error_abs);
fprintf(fileID, 'Percentage error   = %.4f %%\n', error_perc);
fclose(fileID);

% Show on screen too
disp(' ');
disp('=== RESULTS ===');
disp(['Estimated integral = ' num2str(estimated_integral)]);
disp(['Exact value        = ' num2str(exact_value)]);
disp(['Percentage error   = ' num2str(error_perc) ' %']);
disp('Results also saved to: MonteCarlo_Integration_Results.txt');