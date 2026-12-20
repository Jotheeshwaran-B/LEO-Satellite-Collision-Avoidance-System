function X0 = debris_state()

% Earth gravitational parameter
mu = 398600.4418; % km^3/s^2

% Earth radius
Re = 6378.137; % km

% Debris altitude
altitude = 510; % km

% Orbital radius
r = Re + altitude;

% Circular orbital velocity
v = sqrt(mu/r);

% Initial phase angle
theta = deg2rad(5);

% Initial position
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
