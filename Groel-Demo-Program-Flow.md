This was listed under https://github.com/GorgonCryoEM/Gorgon/issues/39 which is a general testing workflow. But, the flow listed is specific to the groel demo. So, it is moved here for reference.

Program Flow:
http://gorgon.wustl.edu/pages/userGuide.php

1. Load Volume: “densityMap.mrc”, “wireframe” option.
1. Load Skeleton: “**densityMap-skeleton.mrc**”
1. Load Helix Annotations: “**helices-densityMap.wrl**”.
1. Load Sheet Annotation: For our GroEL example, _no sheets_ were identified using SSEHunter and SSEBuilder.
1. Load C-Alpha Atoms: For the demo, _no C-alpha atoms_ will be loaded.
1. Load Sequence and SSE Prediction: “**groel-segment.seq**”. To open the file from the menu bar, select “File>Open>Sequence and SSE Prediction…”.
1. Generating a helix correspondence: “Actions>Secondary Structure Elements> Find Alpha-Helix Correspondences”.
1. Helix Lengths: “helix-lengths.sse”.
1. Sequence: The sequence file is identical to the file Sequence and SSE Prediction file that was loaded in section 2.6. If the file is not pre-populated, select the file again using the file select button to the right of this option.
1. Finding a correspondence: The list of results can be used as reference. Need to save the results.
