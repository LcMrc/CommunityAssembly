%==========================================================================
% Function: simulateAssembly
% Simulates the assembly of a microbial community via division and dispersal
% Created by Loïc Marrec
%==========================================================================

function [NAlist, NBlist] = simulateAssembly(Nrep, rA, rB, cA, cB, N0A, N0B, K)
                                                   
    % Preallocate result matrices
    NAlist = zeros(1, Nrep);
    NBlist = zeros(1, Nrep);
        
    for i = 1 : Nrep

        %% Initialization

        NA = N0A;   % Initial number of A microbes   
        NB = N0B;   % Initial number of B microbes 

        %% Community assembly
        while (NA + NB) < K

            % Compute % Compute event rates
            TdivA = rA * (1 - (NA + NB) / K) * NA;  % Division of A  
            TdivB = rB * (1 - (NA + NB) / K) * NB;  % Division of B
            TdispA = cA * (1 - (NA + NB) / K);      % Dispersal of A 
            TdispB = cB * (1 - (NA + NB) / K);      % Dispersal of B

            % Total event rates
            T = TdivA + TdivB + TdispA + TdispB;

            % Determine event
            r = rand;

            % Division of A
            if r <= TdivA/T
                    
                    NA = NA+1;

            % Division of B
            elseif r > TdivA/T && r <= (TdivA+TdivB)/T
                    
                    NB = NB+1;
            
            % Dispersal of A
            elseif r > (TdivA+TdivB)/T && r <= (TdivA+TdivB+TdispA)/T
                    
                    NA = NA+1;

            % Dispersal of B
            else
                    
                    NB = NB+1;

            end
        
        end

        %% Save final population sizes
        NAlist(i) = NA;
        NBlist(i) = NB;
    
    end
   
end