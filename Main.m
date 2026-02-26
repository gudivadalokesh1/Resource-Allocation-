function [] = Main_20_03_2025()
clc;
close all;
clear all;

global Info Data 

%% Data-collection %%
an = 0;
if an == 1
    No_of_VM = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100];
    VC_limit = [1 98]; % CPU - (capacity)
    VM_limit = [0 80]; % GB Ram (Memory)
    CT_limit = [200 1400]; % completion time limit(sec)
    U_limit = [20, 99]; % Utilization limit in (%)
    R_limit = [0, 2]; % Response time limit(sec)
    size=10000;
    for i = 1 : length(No_of_VM)
        VC = randi([VC_limit(1) VC_limit(2)], 1, size);  % VM - CPU
        VM = randi([VM_limit(1) VM_limit(2)], 1, size);  % VM - Memory
        BW = randi([5 50], 1, size);  % Bandwidth
        CT = randi([CT_limit(1) CT_limit(2)], 1, size);  % Completion Time
        UT = randi([U_limit(1) U_limit(2)], 1, size); % Maximum Utilization time
        RT = randi([R_limit(1) R_limit(2)], 1, size); % Response time
        T = rand(1, size); % performance
        Data{i} = [VC; VM; BW; CT; UT; RT; T]';
        Target{i} = T;
    end
    save Data Data
    save Target Target
end

%% Data initialization
an = 0;
if an == 1
    No_of_VM = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100];
    No_of_Server = [100, 120, 140, 160, 180, 200, 220, 240, 260, 280];
    size = 10000;
    load Data
    for i = 1 : length(No_of_VM)
        Var(i).BW = reshape((Data{i}(:, 3)), 1, length(Data{i}(:, 3))); % Bandwidth reshape(original_matrix, 1, 1000)
        Var(i).VM_id = randi([1 No_of_VM(i)], 1, size);  % Virtual machines
        Var(i).S_wt = rand(1, size); % Weight of The Server
        Var(i).TT = rand(1, size); % Task Transfer between two VM's x and y
        Var(i).RT = reshape((Data{i}(:, 6)), 1, length(Data{i}(:, 6))); % Response Time  
        Var(i).SS = No_of_Server(i); % Number of Servers
        Var(i).CPU_util = rand(1, size); % CPU Utilization
        Var(i).Init_Energy = 0.05; % Initial Energy 
        Var(i).Energy = 0.0001 + (0.0099-0.0001).*rand(1, size); % Consumed Energy
    end
    save Var Var 
end


%% Optimization  for Resource allocation
an = 0;
if an == 1
    load Var
    load Data
    load Target
    VM = [10, 20, 30, 40, 50, 60, 70, 80, 90, 100];
    no_of_Nodes = [50, 100, 150, 200] ;
    bestsolution = {};
    Fitness = {};
    for i = 1:length(VM)
        best_sol_task = {};
        Fitness_task = {};
        for j =1:length(no_of_Nodes)
            Info = Var(i);
            Targ = Target;
            Npop = 10;
            Ch_len = no_of_Nodes(j);  % No of Nodes 
            xmin = ones(Npop,Ch_len);
            xmax = VM(i).*ones(Npop, Ch_len);
            initsol = unifrnd(xmin,xmax);
            itermax = 250;    % iteration value
            fname = 'obj_function';  % obj_function obj_fun

            disp('AOA')
            [bestfit,fitness,bestsol,time] = AOA(initsol,fname,xmin,xmax,itermax);  % AOA
            Aoa(i, j).bf = bestfit; Aoa(i, j).fit = fitness; Aoa(i,j).bs = bestsol; Aoa(i,j).ct = time;
            save Aoa Aoa

            disp('AOO')
            [bestfit,fitness,bestsol,time] = AOOA(initsol,fname,xmin,xmax,itermax);  % AOO
            Aoo(i,j).bf = bestfit; Aoo(i,j).fit = fitness; Aoo(i,j).bs = bestsol; Aoo(i,j).ct = time;
            save Aoo Aoo

            disp('OOA')
            [bestfit,fitness,bestsol,time] = OOA(initsol,fname,xmin,xmax,itermax);  % OOA
            Ooa(i,j).bf = bestfit; Ooa(i,j).fit = fitness; Ooa(i,j).bs = bestsol; Ooa(i,j).ct = time;
            save Ooa Ooa

            disp('AZOA')
            [bestfit,fitness,bestsol,time] = AZOA(initsol,fname,xmin,xmax,itermax);  % AZOA
            Azoa(i,j).bf = bestfit; Azoa(i,j).fit = fitness; Azoa(i,j).bs = bestsol; Azoa(i,j).ct = time;
            save Azoa Azoa

            disp('PROPOSED')
            [bestfit,fitness,bestsol,time] = PROPOSED(initsol,fname,xmin,xmax,itermax);  % IAZOA
            Prop(i,j).bf = bestfit; Prop(i,j).fit = fitness; Prop(i,j).bs = bestsol; Prop(i,j).ct = time;
            save Prop Prop
            
            best_sol = [Aoa(i, j).bs; Aoo(i, j).bs; Ooa(i, j).bs; Azoa(i, j).bs; Prop(i, j).bs];
            best_Fit = [Aoa(i, j).fit; Aoo(i, j).fit; Ooa(i, j).fit; Azoa(i, j).fit; Prop(i, j).fit];
            
            best_sol_task = [best_sol_task, best_sol];
            Fitness_task = [Fitness_task, best_Fit];
        end
        Fitness = [Fitness, Fitness_task];
        bestsolution = [bestsolution, best_sol_task];
    end
    save bestsolution bestsolution; 
    save Fitness Fitness;
end

Plot_results();
end
