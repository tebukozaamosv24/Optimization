function population_dominace_vector=find_population_dominance(population)
    % create the vector for the results
    population_dominace_vector=zeros(length(population),1);
    % loop through each element of the population
    % for each element pass its solution and the popultion to the find_solution_dominance_in_population method

    for i=1: length(population)
    population_dominace_vector(i,1)=find_solution_dominance_in_population(i,population);
    end 
end

