function [Fitn] = obj_function(soln)
    global Info Data
    Fitn = zeros(size(soln, 1), 1);  % Initialize fitness array
    success_threshold = 1000;  % threshold for a task to be considered successful
    
    for i = 1:size(soln,1)  % for each solution
        sol = round(soln(i,:));
        if length(size(sol)) > 1
            sol = reshape(sol, length(sol), 1);
        end
        tic;
        
        num_successful_tasks = 0; % Counter for successful tasks
        total_tasks = 0;          % Counter for total tasks
        
        for j = 1:length(sol)
            ind{j} = find(Info.VM_id == sol(j));
            Id(j) = unique(Info.VM_id(ind{1, j}));
            E_texe(j) = Id(j) * sum(Info.CPU_util(ind{1, j})) * sum(Info.S_wt(ind{1, j}));
            E_tt(j) = (sum(Info.TT(ind{1, j})) / sum(Info.BW(ind{1, j}))) * sum(Info.CPU_util(ind{1, j}));
            E_active = E_texe(j) * E_tt(j);
            E_idle = (2/3) * (sum(Info.CPU_util(ind{1, j})));
            E_cons(j) = E_active + E_idle;
            RT(j) = sum(Info.RT(ind{1, j}));
            Cost(j) = sum(Info.S_wt(ind{1, j})) * 100;
            CT(j) = sum(Data{1, 4}(ind{1, j}));
            Resource_util(j) = sum(Info.TT(ind{1, j})) + sum(Info.S_wt(ind{1, j})); % Resource Utilization
            Residual_Ene(j) = sum(Info.Init_Energy) - sum(Info.Energy(1, ind{1, j})); % Residual Energy
            Th(j) = round(1 ./ sum(Info.S_wt(ind{1, j}))); % Throughput
            
            % Example success criterion: task is successful if E_texe < success_threshold
            if E_texe(j) < success_threshold
                num_successful_tasks = num_successful_tasks + 1;
            end
            total_tasks = total_tasks + 1;
        end

        Distance = 20; % Distance between two servers
        delay = median(Distance ./ Info.RT);
        
        % Aggregate metrics
        Makespan = sum(CT);               % Makespan
        ARU = sum(Resource_util);         % Resource Utilization
        Thro = sum(Th);                   % Throughput
        ActSer = length(Id);              % Active Servers
        Time = toc;                       % Execution time
        
        % Calculate Success Rate
        if total_tasks > 0
            Success_rate = num_successful_tasks / total_tasks;
        else
            Success_rate = 0;  % If no tasks, success rate is 0
        end
        
        % Scalability Calculation
        if ActSer > 0
            Scalability = total_tasks / (ActSer + 1);
        else
            Scalability = 0;
        end

        % Fitness function calculations
        F1 = 1 / (Success_rate +  Thro + Makespan + Scalability);
        F2 = ARU + delay + Time + ActSer;
        Fitness = F1 + F2;
        Fitn(i) = Fitness;
    end
end
