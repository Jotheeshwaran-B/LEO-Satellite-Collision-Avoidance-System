function X0 = satellite_state()

% Earth gravitational parameter
mu = 398600.4418; % km^3/s^2

% Earth radius
Re = 6378.137; % km

% Satellite altitude
altitude = 500; % km

% Orbital radius
r = Re + altitude;

% Circular orbital velocity
v = sqrt(mu/r);

% Initial position
theta = deg2rad(0);

x = r*cos(theta);
y = r*sin(theta);
z = 0;

% Initial velocity
vx = -v*sin(theta);
vy = v*cos(theta);
vz = 0;

% State vector
X0 = [x; y; z; vx; vy; vz];

end
