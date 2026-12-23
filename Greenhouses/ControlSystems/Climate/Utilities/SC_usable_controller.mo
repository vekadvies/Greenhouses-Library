within Greenhouses.ControlSystems.Climate.Utilities;
model SC_usable_controller
  "Computes thermal-screen usable hours from solar geometry (night plus margin around dawn/dusk)"

  parameter Modelica.Units.SI.Angle latitude=50.8*Modelica.Constants.pi/180
    "Site latitude (north positive)";
  parameter Modelica.Units.SI.Angle longitude=4.35*Modelica.Constants.pi/180
    "Site longitude (east positive)";
  parameter Modelica.Units.SI.Time timeZone=3600
    "UTC offset of the simulation time variable (3600 s for Belgium)";
  parameter Modelica.Units.SI.Time margin=1.5*3600
    "Usable screen time before dusk and after dawn";
  parameter Integer startDayOfYear=344
    "Day of year corresponding to simulation time = 0 (Dec 10 = 344)";

  Modelica.Blocks.Interfaces.RealOutput y
    "1 when screen operation is usable; 0 during the day" annotation (Placement(
        transformation(extent={{100,-10},{120,10}})));

protected
  constant Modelica.Units.SI.Angle sunriseAltitude=-0.833*Modelica.Constants.pi/180
    "Sun-centre altitude at sunrise/sunset";
  Real dayOfYear;
  Real gamma;
  Real eqTimeMinutes;
  Real declination;
  Real hourAngle;
  Real sunriseHourAngle;
  Real usableHourAngle;
  Real solarMinutes;
  Real longitudeDeg;
  Real cosHa;
equation
  longitudeDeg = longitude*180/Modelica.Constants.pi;
  dayOfYear = mod(startDayOfYear - 1 + time/86400, 365) + 1;
  gamma = 2*Modelica.Constants.pi/365*(dayOfYear - 1);
  eqTimeMinutes = 229.18*(0.000075 + 0.001868*cos(gamma)
    - 0.032077*sin(gamma) - 0.014615*cos(2*gamma)
    - 0.040849*sin(2*gamma));
  declination = 0.006918 - 0.399912*cos(gamma) + 0.070257*sin(gamma)
    - 0.006758*cos(2*gamma) + 0.000907*sin(2*gamma)
    - 0.002697*cos(3*gamma) + 0.00148*sin(3*gamma);
  solarMinutes = mod(time/60 - timeZone/60 + 4*longitudeDeg + eqTimeMinutes, 1440);
  hourAngle = (solarMinutes/4 - 180)*Modelica.Constants.pi/180;
  cosHa = (sin(sunriseAltitude) - sin(latitude)*sin(declination))
    / (cos(latitude)*cos(declination));
  sunriseHourAngle = acos(max(-1, min(1, cosHa)));
  usableHourAngle = max(0, sunriseHourAngle
    - margin*2*Modelica.Constants.pi/86400);
  y = if cos(hourAngle) <= cos(usableHourAngle) then 1 else 0;
  annotation (
    Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
      graphics={Rectangle(extent={{-100,100},{100,-100}},
          lineColor={0,0,127},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(extent={{-90,40},{90,-40}},
          lineColor={0,0,127},
          textString="SC usable")}),
    Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}})),
    Documentation(info="<html>
<p>Returns 1 during the night and for <code>margin</code> before sunset and after sunrise,
and 0 during the daytime. Sunrise and sunset are computed using the NOAA solar position
approximation (solar declination and equation of time) from the simulation time and site
coordinates.</p>
</html>"));
end SC_usable_controller;
