clc;
clear;
close all;

%% 1. CONSTANTS

mu = 398600.4418; % km^3/s^2
Re = 6378.137;    % km

%% 2. INITIAL CONDITIONS

% Operational satellite
Xs0 = satellite_state();

% Space debris
Xd0 = debris_state();

%% 3. SIMULATION TIME

r_sat = norm(Xs0(1:3));
r_debris = norm(Xd0(1:3));

Ts = 2*pi*sqrt(r_sat^3/mu);
Td = 2*pi*sqrt(r_debris^3/mu);

% Simulate 10 satellite orbital periods
t_final = 10*Ts;

tspan = linspace(0,t_final,20001);

%% 4. ORBITAL PROPAGATION

options = odeset( ...
    'RelTol',1e-10, ...
    'AbsTol',1e-12);

% Satellite propagation
[t,Xs] = ode45( ...
    @(t,X) twoBodyODE(t,X,mu), ...
    tspan,Xs0,options);

% Debris propagation
[~,Xd] = ode45( ...
    @(t,X) twoBodyODE(t,X,mu), ...
    tspan,Xd0,options);

%% 5. RELATIVE POSITION

relative_position = Xs(:,1:3) - Xd(:,1:3);

distance = vecnorm(relative_position,2,2);

%% 6. RELATIVE VELOCITY

relative_velocity = Xs(:,4:6) - Xd(:,4:6);

relative_speed = vecnorm(relative_velocity,2,2);

%% 7. CLOSEST APPROACH

[min_distance,index] = min(distance);

TCA = t(index);

relative_speed_TCA = relative_speed(index);

%% 8. EARTH VISUALIZATION

figure;

[Xe,Ye,Ze] = sphere(100);

surf(Re*Xe,Re*Ye,Re*Ze);

hold on;

% Satellite trajectory
plot3(Xs(:,1),Xs(:,2),Xs(:,3), ...
    'b','LineWidth',1.5);

% Debris trajectory
plot3(Xd(:,1),Xd(:,2),Xd(:,3), ...
    'r','LineWidth',1.5);

% Initial positions
plot3(Xs0(1),Xs0(2),Xs0(3), ...
    'go','MarkerFaceColor','g');

plot3(Xd0(1),Xd0(2),Xd0(3), ...
    'mo','MarkerFaceColor','m');

xlabel('X (km)');
ylabel('Y (km)');
zlabel('Z (km)');

title('Satellite and Space Debris Orbital Propagation');

legend('Earth','Satellite Orbit', ...
    'Debris Orbit','Satellite Initial Position', ...
    'Debris Initial Position');

axis equal;
grid on;
view(3);

%% 9. RELATIVE DISTANCE GRAPH

figure;

plot(t/3600,distance,'LineWidth',1.5);

xlabel('Time (hours)');
ylabel('Relative Distance (km)');

title('Satellite-Debris Relative Distance');

grid on;

%% 10. RELATIVE VELOCITY GRAPH

figure;

plot(t/3600,relative_speed,'LineWidth',1.5);

xlabel('Time (hours)');
ylabel('Relative Velocity (km/s)');

title('Satellite-Debris Relative Velocity');

grid on;

%% 11. RESULTS

fprintf('\n');
fprintf('DUAL ORBITAL PROPAGATION RESULTS\n');

fprintf('-----------------------------------\n');

fprintf('Satellite Altitude: %.3f km\n',r_sat-Re);

fprintf('Debris Altitude: %.3f km\n',r_debris-Re);

fprintf('Satellite Orbital Period: %.3f minutes\n',Ts/60);

fprintf('Debris Orbital Period: %.3f minutes\n',Td/60);

fprintf('Initial Separation: %.6f km\n',distance(1));

fprintf('Minimum Separation: %.6f km\n',min_distance);

fprintf('Time of Closest Approach: %.3f hours\n',TCA/3600);

fprintf('Relative Velocity at TCA: %.6f km/s\n', ...
    relative_speed_TCA);

%% 12. TWO-BODY EQUATIONS OF MOTION

function dX = twoBodyODE(~,X,mu)

    r = norm(X(1:3));

    acceleration = -mu*X(1:3)/r^3;

    dX = [
        X(4:6);
        acceleration
    ];

end