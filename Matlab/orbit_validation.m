%% ORBIT VALIDATION

radius = sqrt(sum(X(:,1:3).^2,2));

velocity = sqrt(sum(X(:,4:6).^2,2));

specificEnergy = velocity.^2/2 - mu./radius;

angularMomentum = cross(X(:,1:3),X(:,4:6),2);

hMagnitude = sqrt(sum(angularMomentum.^2,2));

fprintf('Initial Energy: %.8f\n',specificEnergy(1));

fprintf('Final Energy: %.8f\n',specificEnergy(end));

fprintf('Initial Angular Momentum: %.8f\n',hMagnitude(1));

fprintf('Final Angular Momentum: %.8f\n',hMagnitude(end));