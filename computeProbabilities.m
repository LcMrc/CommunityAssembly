%==========================================================================
% Function: computeProbabilities
% Computes the probabilities of co-occurrence in communities
% Created by Loïc Marrec
%==========================================================================

function [P0, PK, Pcooc] = computeProbabilities(Nlist, K)

    P0 = length(Nlist(Nlist == 0)) / length(Nlist);
    PK = length(Nlist(Nlist == K)) / length(Nlist);
    Pcooc = 1 - P0 - PK;

end