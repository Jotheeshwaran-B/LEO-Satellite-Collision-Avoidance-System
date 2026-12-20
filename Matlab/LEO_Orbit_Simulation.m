clc;
clear;
close all;

%% 1. EARTH PARAMETERS

mu = 398600.4418;       % km^3/s^2
Re = 6378.137;          % km

%% 2. SATELLITE PARAMETERS

altitude = 500;        % km
inclination = 51.6;    % degrees
eccentricity = 0;

a = Re + altitude;

%% 3. INITIAL ORBITAL CONDITIONS

r0 = a;

v0 = sqrt(mu/a);

inc = deg2rad(inclination);

% Initial position (ECI)
R0 = [r0; 0; 0];

% Initial velocity (ECI)
V0 = [0;
      v0*cos(inc);
      v0*sin(inc)];

% Initial state vector
X0 = [R0; V0];

%% 4. ORBITAL PERIOD

T = 2*pi*sqrt(a^3/mu);

fprintf('Orbital Radius: %.3f km\n',a);

fprintf('Orbital Velocity: %.4f km/s\n',v0);

fprintf('Orbital Period: %.2f minutes\n',T/60);

%% 5. SIMULATION TIME

tspan = linspace(0,2*T,2000);

%% 6. TWO BODY DYNAMICS

orbitFunction = @(t,X) [

    X(4:6);

    -mu*X(1:3)/(norm(X(1:3))^3)

];

%% 7. NUMERICAL PROPAGATION

options = odeset('RelTol',1e-10,...
                 'AbsTol',1e-12);

[t,X] = ode45(orbitFunction,...
              tspan,...
              X0,...
              options);

%% 8. EXTRACT POSITION

x = X(:,1);

y = X(:,2);

z = X(:,3);

%% 9. EARTH VISUALIZATION

figure;

[xe,ye,ze] = sphere(60);

surf(Re*xe,Re*ye,Re*ze,...
    'EdgeColor','none');

hold on;

%% 10. SATELLITE TRAJECTORY

plot3(x,y,z,'r','LineWidth',2);

plot3(x(1),y(1),z(1),'go',...
      'MarkerFaceColor','g');

plot3(x(end),y(end),z(end),'bo',...
      'MarkerFaceColor','b');

axis equal;

grid on;

xlabel('X (km)');

ylabel('Y (km)');

zlabel('Z (km)');

title('500 km LEO Satellite Orbit');

legend('Earth',...
       'Satellite Orbit',...
       'Initial Position',...
       'Final Position');

view(3);
