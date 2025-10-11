function solution_dominance_in_population=find_solution_dominance_in_population(solution_index,population)
    % this function checks if the solution at the index passed is dominated by any other solution in the population
    % it returns 1 if it is dominated and 0 if it is not dominated
    % get the solution at the index passed
    solution_to_check=population(solution_index).objs;
    % create a flag to indicate if the solution is dominated or not
    is_dominated=0;
    % loop through the population to compare the solution to check with each other solution
    for i=1:length(population)
        if i~=solution_index
            % get the other solution to compare with
            other_solution=population(i).objs;
            % check if the other solution dominates the solution to check
            dominance_check_result=find_non_dominance_criteria_2(other_solution,solution_to_check);
            if dominance_check_result==1
                is_dominated=1;
                break;
            end
        end
    end
    % return the result
    solution_dominance_in_population=is_dominated;
end

