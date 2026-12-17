Print["Loading FeynCalc installer..."];
Import["https://raw.githubusercontent.com/FeynCalc/feyncalc/master/install.m"];
Print["Running InstallFeynCalc..."];
InstallFeynCalc[];
Print["FeynCalc installed: ", PacletFind["FeynCalc"]];
