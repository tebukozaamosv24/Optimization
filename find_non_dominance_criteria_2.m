% clearvars;clc;
function non_dominance_criteria_2_results = find_non_dominance_criteria_2(primary_solution,secondary_solution)
% this function compares each obj in the primary solution to that in the secondary solution
% it seeks to find that the primary obj is less than or equal to the secondary obj value (checks criteria on each obj)
% it then checks to see if this is met for all the objs


% find the lenght of the primary solution
number_of_objs=length(primary_solution);

% create result collection filled with zeros
non_dominance_criteria_2_results=zeros(number_of_objs,1);

% loop through the solutions to check the criteria on each pair of the elements
for i=1:number_of_objs
    if primary_solution(i)<=secondary_solution(i)
        non_dominance_criteria_2_results(i)=1;
    else
        non_dominance_criteria_2_results(i)=0;
% check the results collection to see if all elements have the value of 1 hence fulfill the criteria
% this is done by looking for the minimum value in the collection
% if the is equalt to 0 then the criteria is not met
% if the minimum value is 1 then the criteria is met
      
[min_value,~]=min(non_dominance_criteria_2_results);
    if min_value==1
    non_dominance_criteria_2_results=1;
else
    non_dominance_criteria_2_results=0;
    end
    end 
end
end