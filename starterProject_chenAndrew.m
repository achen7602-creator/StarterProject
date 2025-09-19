numPoints = 100;
g = 9.8;                     %Gravity
v0 = 50;                    %Initial velocity
x0 = 0; y0 = 0;          %Initial component velocity

angles = [15 -30 45 -60 75 90];    %Launch Angles

figure(1)
hold on

for k = 1:length(angles)

         angle = angles(k);


         tTotalDuration = v0*sind(angle) + sqrt((v0*sind(angle)^2) + 2*g*y0)/g          %Time projectile in air

         time = linspace(0,tTotalDuration,numPoints);          %Makes array of timesteps

         %velocity components
         vx =v0 * cosd(angle);
         vy =  v0 * sind(angle);

         %position
         yList = y0 + vy.*time - (0.5*g*time.^2);
         xList = x0 + vx.*time;

         plot(xList, yList, 'DisplayName', sprintf('Angle = %d°', angle),  'linewidth', 1);
end

%Labels and legend
title("Projectile Motion");
xlabel("X Position"); ylabel("Y Position");
ylim([0,inf]);
legend show
grid on
hold off


