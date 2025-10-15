% BEAM PROPRIETY
m  = 35.72;     % mass per unit length
L  = 6.096;     % wing span
Jp = 7.452;      % inertia per unit length
b  = 0.914;     % wing half chord
c  = b*2;       % wing chord    
xt = 0.1*c;     % mass axis wrt to elastic axis

% FLAP PROPRIETY
flap = 0;       % 0 to suppress flap
cail = 0.4*b;   % aileron chord
sail = 0.4*L;   % aileron span
yail = 0.6*L;   % aileron starting y
yhin = 0.8*L;   % aileron hinge y

% MASS and ELASTIC AXIS DEFINITION
maxis = -0.67;
eaxis = 0.33;

% NUMBER OF ELEMENTS for the MODEL
n_elem = 30;

% NODE GRID DISTRIBUTION (uniform) 
x = 0:1/n_elem:1;

% two nodes at the begin and end of the flap
if flap ~= 0
    [xamin, Idmin] = min(abs(x-yail/L));
    [xamax, Idmax] = min(abs(x-(yail+sail)/L));
    x(Idmin) = yail/L;
    x(Idmax) = (yail+sail)/L;
end

x_av = 1/2*(x(1:end-1) + x(2:end));

if flap ~= 0
    fileID = fopen('Goland_Grid_Aileron.bdf', 'w');
else
    fileID = fopen('Goland_Grid_Base.bdf', 'w');
end

%GRID.
for i = 1: n_elem + 1
    fprintf(fileID, 'GRID, %u, ,%6.4f, 0., 0.,,126\n', i, x(i)*L);
end

if flap ~= 0
    fprintf(fileID, 'GRID, 3001, ,%6.4f, %6.4f, 0.,,1256\n', yail+sail/2, maxis*c+cail);

    for i = 1: Idmin-1
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+1000, x(i)*L, eaxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u \n', i+3000, i, i+1000);
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+2000, x(i)*L, maxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u\n', i+4000, i, i+2000);        
    end

    for i = Idmin: Idmax
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+1000, x(i)*L, eaxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u \n', i+3000, i, i+1000);
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+2000, x(i)*L, maxis*c+cail);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u\n', i+4000, i, i+2000);
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+3000, x(i)*L, maxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u\n', i+5000, 3001, i+3000);
    end

    for i = Idmax+1: n_elem + 1
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+1000, x(i)*L, eaxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u \n', i+3000, i, i+1000);
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+2000, x(i)*L, maxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u\n', i+4000, i, i+2000);        
    end
else
    % GRIDS for PLOTEL
    for i = 1: n_elem + 1
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+1000, x(i)*L, eaxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u \n', i+3000, i, i+1000);
        fprintf(fileID, 'GRID, %u, ,%6.4f,%6.4f, 0.\n', i+2000, x(i)*L, maxis*c);
        fprintf(fileID, 'RBE2, %u, %u, 123456, %u\n', i+4000, i, i+2000);
    end
end

for i = 1: n_elem + 1
    fprintf(fileID, 'PLOTEL, %u,%u,%u\n', i+1000, i, i+1000);
    fprintf(fileID, 'PLOTEL, %u,%u,%u\n', i+2000, i, i+2000);
end

if flap ~= 0
    for i = Idmin: Idmax
        fprintf(fileID, 'PLOTEL, %u,%u,%u\n', i+5000, i+2000, i+3000);
    end
end

% BARS
for i = 1: n_elem
    fprintf(fileID, 'CBAR, %u, 1, %u, %u, 0., 1., 0.\n', i, i, i+1);
end

% MASS
md = zeros(size(x));
Jpd = zeros(size(x));
Jbd = zeros(size(x));
md(1) = m*L*x_av(1);
Jpd(1) = Jp*L*x_av(1);
Jbd(1) = 1/12*md(1)*(x_av(1)*L)^3/100;
for i = 1 : n_elem - 1
    md(i+1) = m*L*(x_av(i+1)-x_av(i)); 
    Jpd(i+1) = Jp*L*(x_av(i+1)-x_av(i)); 
    Jbd(i+1) = 1/12*md(i+1)*((x_av(i+1)-x_av(i))*L)^3; 
end
md(end) = m*L*(x(end)- x_av(end));
Jpd(end) = Jp*L*(x(end)- x_av(end));
Jbd(end) = 1/12*md(end)*((x(end)-x_av(end))*L)^3; 

if flap ~= 0
    for i = 1: Idmin-1
        fprintf(fileID, 'CONM2, %u, %u, , %6.4f, 0., %6.4f, 0.\n', i+100, i, md(i), -xt);
        fprintf(fileID, ', %6.4f, , %6.4f\n', Jpd(i), Jbd(i));
    end
    nnod = (Idmax-Idmin);
    for i = Idmin: Idmax
        fprintf(fileID, 'CONM2, %u, %u, , %6.4f, 0., %6.4f, 0.\n', i+100, i, md(i)-(m*sail*cail/c)/nnod, -xt);
        fprintf(fileID, ', %6.4f, , %6.4f\n', Jpd(i)-(Jp*sail*cail/c)/nnod, Jbd(i));
    end
    for i = Idmax +1: n_elem + 1
        fprintf(fileID, 'CONM2, %u, %u, , %6.4f, 0., %6.4f, 0.\n', i+100, i, md(i), -xt);
        fprintf(fileID, ', %6.4f, , %6.4f\n', Jpd(i), Jbd(i));
    end

else
    for i = 1: n_elem + 1
        fprintf(fileID, 'CONM2, %u, %u, , %6.4f, 0., %6.4f, 0.\n', i+100, i, md(i), -xt);
        fprintf(fileID, ', %6.4f, , %6.4f\n', Jpd(i), Jbd(i));
    end
end

if flap ~= 0
    fprintf(fileID, 'CONM2, 3001, 3001, , %6.4f, 0., %6.4f, 0.\n', m*sail*cail/c, 0.0);
    fprintf(fileID, ',%6.4f\n', Jp*sail*cail/c);
    
    % write the aileron MPC
    [xp,Id] = min(abs(x-yhin/L));
    
    fprintf(fileID, 'MPC,1,3001,3,-1.,%u,3,1.0\n', Id);
    fprintf(fileID, ' , ,%u,4,%6.4f\n', Id, maxis*c+cail);
    fprintf(fileID, 'MPC,1,3001,5,-1.,%u,5,1.0\n', Id);
    
    xa = [(0:1/5:1)*yail, yail+(1/3:1/3:1)*sail];   
    fprintf(fileID, 'AEFACT,1, %6.4f,%6.4f,%6.4f,%6.4f,%6.4f,%6.4f\n', xa(1), xa(2), xa(3), xa(4), xa(5), xa(6));
    fprintf(fileID, ',%6.4f,%6.4f,%6.4f,%6.4f,%6.4f\n', xa(7), xa(8), xa(9), xa(10), xa(11));
end

fclose(fileID);
