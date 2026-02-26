function [best_fitness, Convergence_curve, best_orca, computation_time] = AOA(population, fitness_function, fmin, fmax, max_iter)
    % Artificial Orcas Algorithm (AOA)
    % Parameters
    num_pods = 2;  % Number of worst orcas to update in diversification
    Dc = 1.0;      % Distance between clans
    Dp = 0.5;      % Distance between pods in a clan
    Dr = 0.1;      % Distance between individuals in a pod
    [num_orcas, dim] = size(population);  % Number of orcas and dimension of problem
    Convergence_curve = zeros(1, max_iter);  % Array to hold the convergence curve
    
    % Step 1: Evaluate initial fitness
    for i = 1:num_orcas
        fitness(i) = feval(fitness_function,population(i, :));
    end
    best_orca = population(1, :);
    best_fitness = min(fitness);
    
    % Start timer
    tic;
    
    % Main loop for AOA iterations
    for t = 1:max_iter
        % Step 3a: Sort population by fitness
        [fitness, sorted_indices] = sort(fitness);
        population = population(sorted_indices, :);

        % Intensification Search (Echolocation/Cooperation)
        best_orca = population(1, :);
        for i = 1:num_orcas
            if rand < 0.5
                % Echolocation search
                population(i, :) = population(i, :) + 0.5 * (best_orca - population(i, :)) .* rand(1, dim);
            else
                % Cooperation search (local exploration)
                population(i, :) = population(i, :) + unifrnd(-1, 1, [1, dim]);
            end
        end
        
        for i = 1:size(population, 1)
            for j = 1:size(population, 2)
                while population(i, j) > num_orcas
                    population(i, j) = population(i, j) - 1;
                end
                while population(i, j) < 1
                    population(i, j) = population(i, j) + 2;
                end
            end
        end
        
        % Step 3b: Recalculate fitness after intensification search
        fitness = feval(fitness_function,population);

        % Diversification Search (update worst orcas in population)
        worst_orcas = sorted_indices(end-num_pods+1:end);
        for idx = 1:length(worst_orcas)
            population(worst_orcas(idx), :) = population(worst_orcas(idx), :) + Dr * unifrnd(-1, 1, [1, dim]);
        end

        % Step 3c: Recalculate fitness after diversification
        fitness = feval(fitness_function, population);

        % Update the best solution
        current_best_fitness = min(fitness);
        if current_best_fitness < best_fitness
            best_fitness = current_best_fitness;
            best_orca = population(fitness == current_best_fitness, :);
        end

        % Record convergence
        Convergence_curve(t) = best_fitness;
    end
    
    % Record the total computation time
    computation_time = toc;
end

