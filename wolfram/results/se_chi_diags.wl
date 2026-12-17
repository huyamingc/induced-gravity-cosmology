TopologyList[Process -> {S[100]} -> {S[100]}, Model -> {"SMchi_FA"}, 
  GenericModel -> {"SMchi_FA"}, InsertionLevel -> {Particles}, 
  ExcludeParticles -> {}, ExcludeFieldPoints -> {}, LastSelections -> {}][
 Topology[2][Propagator[Incoming][Vertex[1][1], Vertex[3][3], Field[1]], 
   Propagator[Outgoing][Vertex[1][2], Vertex[3][4], Field[2]], 
   Propagator[FALoop[1]][Vertex[3][3], Vertex[3][4], Field[3]], 
   Propagator[FALoop[1]][Vertex[3][3], Vertex[3][4], Field[4]]] -> 
  Insertions[Generic][FeynmanGraph[2, Generic == 1][Field[1] -> S[100], 
     Field[2] -> S[100], Field[3] -> S, Field[4] -> S] -> 
    Insertions[Particles][FeynmanGraph[2, Particles == 1][Field[1] -> S[100], 
      Field[2] -> S[100], Field[3] -> S[1], Field[4] -> S[1]], 
     FeynmanGraph[2, Particles == 2][Field[1] -> S[100], Field[2] -> S[100], 
      Field[3] -> S[2], Field[4] -> S[2]], FeynmanGraph[1, Particles == 3][
      Field[1] -> S[100], Field[2] -> S[100], Field[3] -> -S[3], 
      Field[4] -> S[3]]], FeynmanGraph[1, Generic == 2][Field[1] -> S[100], 
     Field[2] -> S[100], Field[3] -> S, Field[4] -> V] -> 
    Insertions[Particles][FeynmanGraph[1, Particles == 1][Field[1] -> S[100], 
      Field[2] -> S[100], Field[3] -> S[2], Field[4] -> V[2]], 
     FeynmanGraph[1, Particles == 2][Field[1] -> S[100], Field[2] -> S[100], 
      Field[3] -> -S[3], Field[4] -> V[3]], FeynmanGraph[1, Particles == 3][
      Field[1] -> S[100], Field[2] -> S[100], Field[3] -> S[3], 
      Field[4] -> -V[3]]], FeynmanGraph[2, Generic == 3][Field[1] -> S[100], 
     Field[2] -> S[100], Field[3] -> V, Field[4] -> V] -> 
    Insertions[Particles][FeynmanGraph[2, Particles == 1][Field[1] -> S[100], 
      Field[2] -> S[100], Field[3] -> V[2], Field[4] -> V[2]], 
     FeynmanGraph[1, Particles == 2][Field[1] -> S[100], Field[2] -> S[100], 
      Field[3] -> -V[3], Field[4] -> V[3]]]]]
