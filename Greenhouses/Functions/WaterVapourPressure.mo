within Greenhouses.Functions;
function WaterVapourPressure
  "Water vapour pressure of a gas computed by the relative humidity and the saturation water vapour pressure at the gas temperature"
  input Modelica.Units.SI.Temperature T "Gas temperature";
  input Real RH(unit="1", min=0, max=1, nominal=0.7) "Relative humidity";
  output Modelica.Units.SI.Pressure VP "Water vapour pressure";

algorithm
  VP := RH*Functions.SaturatedVapourPressure(
    Modelica.Units.Conversions.to_degC(T));

end WaterVapourPressure;
