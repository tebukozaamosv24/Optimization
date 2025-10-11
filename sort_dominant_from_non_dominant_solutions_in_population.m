function [dominant_solutions,non_dominant_solutions]=sort_dominant_from_non_dominant_solutions_in_population(population,population_dominance_vector)
    % create the dominant solution vector
    dominant_solutions=[];
    % create the non dominant soltuin vector
    non_dominant_solutions=[];
    for i=1:length(population)
        if population_dominance_vector(i,1)==1
            dominant_solutions=[dominant_solutions;population(i,1)]; 
        else
            non_dominant_solutions=[non_dominant_solutions;population(i,1)];
        end
    end
end