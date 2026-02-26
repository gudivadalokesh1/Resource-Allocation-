function [ best_fitness, convergence,best_solution, elapsed_time] = AOOA(n_bees, dim, max_iter, lb, ub, obj_func)
    % Initialize bee population
    bees = lb + (ub - lb) .* rand(n_bees, dim);
    fitness = arrayfun(@(i) obj_func(bees(i, :)), 1:n_bees)';
    
    % Identify the best bee
    [best_fitness, best_idx] = min(fitness);
    best_solution = bees(best_idx, :);
    
    % Initialize convergence tracking
    convergence = zeros(max_iter, 1);
    
    % Start timing
    tic;
    
    % Main loop of the algorithm
    for iter = 1:max_iter
        for i = 1:n_bees
            % Generate new candidate solutions
            phi = rand() * 2 - 1;  % Random value in range [-1, 1]
            j = randi([1, dim]);   % Random dimension
            new_bee = bees(i, :);
            new_bee(j) = new_bee(j) + phi * (best_solution(j) - new_bee(j));
            new_bee = max(min(new_bee, ub), lb); % Boundary handling
            
            % Evaluate new solution
            new_fitness = obj_func(new_bee);
            
            % Greedy selection
            if new_fitness < fitness(i)
                bees(i, :) = new_bee;
                fitness(i) = new_fitness;
                
                % Update best solution
                if new_fitness < best_fitness
                    best_fitness = new_fitness;
                    best_solution = new_bee;
                end
            end
        end
        
        % Store best fitness for convergence tracking
        convergence(iter) = best_fitness;
        
        % Display iteration progress
        fprintf('Iteration %d: Best Fitness = %.6f\n', iter, best_fitness);
    end
    
    % Stop timing
    elapsed_time = toc;
end
