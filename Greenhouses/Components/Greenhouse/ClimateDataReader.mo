within Greenhouses.Components.Greenhouse;
model ClimateDataReader
  "Reads the weather and climate set-point data files and converts the raw values to SI units"

  parameter String fileNameWeather=Modelica.Utilities.Files.loadResource(
      "modelica://Greenhouses/Resources/Data/10Dec-22Nov.txt")
    "Weather data file (raw columns: time, T_out [degC], RH [%], p [Pa], I_glob [W/m2], u_wind [m/s], T_sky [degC], ...)";
  parameter String fileNameSetpoint=Modelica.Utilities.Files.loadResource(
      "modelica://Greenhouses/Resources/Data/SP_10Dec-22Nov.txt")
    "Climate set-point file (raw columns: time, T_sp [degC], CO2_sp [ppm])";
  parameter String tableName="tab" "Table name in the data files";

  /******************** Outputs ********************/
  Modelica.Blocks.Interfaces.RealOutput T_out(
    displayUnit="degC",
    unit="K") "Outdoor air temperature";
  Modelica.Blocks.Interfaces.RealOutput RH_out(unit="1")
    "Outdoor relative humidity";
  Modelica.Blocks.Interfaces.RealOutput p_atm(unit="Pa")
    "Atmospheric pressure";
  Modelica.Blocks.Interfaces.RealOutput I_glob(unit="W/m2")
    "Global horizontal irradiance";
  Modelica.Blocks.Interfaces.RealOutput u_wind(unit="m/s") "Wind speed";
  Modelica.Blocks.Interfaces.RealOutput T_sky(
    displayUnit="degC",
    unit="K") "Sky temperature";
  Modelica.Blocks.Interfaces.RealOutput T_air_setpoint(
    displayUnit="degC",
    unit="K") "Greenhouse air temperature set-point";
  Modelica.Blocks.Interfaces.RealOutput CO2_setpoint(unit="mg/m3")
    "Greenhouse CO2 set-point";
  Modelica.Blocks.Interfaces.RealOutput ilu_switch(unit="1")
    "Supplementary lighting switch (0 or 1)";

  /******************** Raw data tables ********************/
  // One table per physical unit dimension: the CombiTimeTable output is a
  // single vector, so mixing different units in one table would couple their
  // unit checking in OpenModelica.
  Modelica.Blocks.Sources.CombiTimeTable weatherTemperature(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,2,7},
    fileName=fileNameWeather)
    "Outdoor air and sky temperature from weather file";
  Modelica.Blocks.Sources.CombiTimeTable weatherHumidity(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,3},
    fileName=fileNameWeather) "Relative humidity from weather file";
  Modelica.Blocks.Sources.CombiTimeTable weatherPressure(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,4},
    fileName=fileNameWeather) "Atmospheric pressure from weather file";
  Modelica.Blocks.Sources.CombiTimeTable weatherIrradiance(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,5},
    fileName=fileNameWeather) "Global horizontal irradiance from weather file";
  Modelica.Blocks.Sources.CombiTimeTable weatherWind(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,6},
    fileName=fileNameWeather) "Wind speed from weather file";
  Modelica.Blocks.Sources.CombiTimeTable weatherLighting(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,10},
    fileName=fileNameWeather) "Supplementary lighting switch from weather file";
  Modelica.Blocks.Sources.CombiTimeTable setpointTemperature(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,2},
    fileName=fileNameSetpoint) "Air temperature set-point from set-point file";
  Modelica.Blocks.Sources.CombiTimeTable setpointCO2(
    tableOnFile=true,
    verboseRead=false,
    tableName=tableName,
    columns={1,3},
    fileName=fileNameSetpoint) "CO2 set-point from set-point file";

protected
  Modelica.Units.NonSI.Temperature_degC T_out_degC
    "Outdoor air temperature from file in degC";
  Modelica.Units.NonSI.Temperature_degC T_sky_degC
    "Sky temperature from file in degC";
  Modelica.Units.NonSI.Temperature_degC T_air_setpoint_degC
    "Air temperature set-point from file in degC";
  Real RH_percent "Outdoor relative humidity from file in percent";

equation
  T_out_degC = weatherTemperature.y[2];
  T_sky_degC = weatherTemperature.y[3];
  T_out = Modelica.Units.Conversions.from_degC(T_out_degC);
  T_sky = Modelica.Units.Conversions.from_degC(T_sky_degC);

  RH_percent = weatherHumidity.y[2];
  RH_out = RH_percent/100;

  p_atm = weatherPressure.y[2];
  I_glob = weatherIrradiance.y[2];
  u_wind = weatherWind.y[2];
  ilu_switch = weatherLighting.y[2];

  T_air_setpoint_degC = setpointTemperature.y[2];
  T_air_setpoint = Modelica.Units.Conversions.from_degC(T_air_setpoint_degC);

  // 1 ppm CO2 = 1.94 mg/m3 (from 22.71108 l/mol and M_CO2 = 44.01 g/mol)
  CO2_setpoint = setpointCO2.y[2]*1.94;

  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,
            100}}), graphics={Rectangle(
          extent={{-100,100},{100,-100}},
          lineColor={0,0,127},
          fillColor={235,235,235},
          fillPattern=FillPattern.Solid), Text(
          extent={{-90,20},{90,-20}},
          textString="Climate\nreader")}),
    Documentation(info="<html>
<p>Reads the weather data file and the climate set-point file and converts
the raw file values to SI units:</p>
<ul>
<li>dry bulb and sky temperature from &deg;C to K,</li>
<li>relative humidity from % to a dimensionless fraction,</li>
<li>wind speed in m/s, irradiance in W/m2 and pressure in Pa,</li>
<li>CO<sub>2</sub> set-point from ppm to mg/m3.</li>
</ul>
<p>The lighting switch is dimensionless (0 or 1). Each unit group is read
with its own <code>CombiTimeTable</code>, so the table output vector never
mixes signals of different physical units.</p>
</html>"));
end ClimateDataReader;
