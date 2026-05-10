{ lib
  , buildPythonPackage
  , pythonOlder
  , cmake
  , scikit-build-core
  , ninja
  , pybind11
  , spdlog
  , numpy
  , stdenv
}:

buildPythonPackage rec {
  pname = "nixpy";
  version = "1.0.0";
  pyproject = true;

  disabled = pythonOlder "3.8";

  src = ../.;
  dontStrip = true;

  build-system = [ scikit-build-core ninja cmake pybind11 ];
  dontUseCmakeConfigure = true;

  # macOS needs to leave Python symbols undefined for dynamic lookup at runtime
  NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-undefined dynamic_lookup";

  # Ensure the compiler doesn't hide everything by default
  # This can be set in CMake or here as a fallback
  CXXFLAGS = "-fvisibility=default";

  dependencies = [
    numpy
  ];

  buildInputs = [
    spdlog
  ];

  pythonImportCheck = [ "nixpy" ];

  meta = with lib; {
    description = ''
      An example nix powered pybind11 starter skeleton
    '';
    license = licenses.mit;
    maintainers = with maintainers; [ breakds ];
  };
}
