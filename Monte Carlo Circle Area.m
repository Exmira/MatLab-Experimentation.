clc; clear;

N = input('How many points do you want \n'); % gets N from user

r = 0.5; % Radius of Circle

isuc = 0; % Set nummber of successes  to 0

for i = 1:N % loops from 1 to N

  x = -0.5 + rand; % Generated x Cord

y = -0.5 + rand; % Generates y coord

    
 if (x^2 + y^2 <= r^2) % sees if  x and y coord are in circle.
    isuc = isuc + 1;  % adds 1 to isuc if they are in circle.
 end

end

a_estimate = 1 * isuc / N; % Estimates area of circle

a_real = pi * r^2; % Gets real area by area of circle formula.

error = abs(a_real - a_estimate);

percent_accuracy = (1 - (error / a_real)) * 100;

fprintf('the estimated area was %f\n', a_estimate)
fprintf('The real area was %f\n', a_real)
fprintf('Percent Accuracy = %f %%\n', percent_accuracy);
fprintf('Error was %f\n', error)



