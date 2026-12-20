{
  flake.modules.homeManager.python =
    { pkgs, ... }:
    {
      home.packages = [
        (pkgs.python3.withPackages (
          ps: with ps; [
            jupyterlab
            notebook
            ipykernel

            matplotlib
            numpy
            pandas
          ]
        ))
      ];
    };
}
