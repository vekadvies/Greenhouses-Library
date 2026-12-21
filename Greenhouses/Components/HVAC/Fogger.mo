within Greenhouses.Components.HVAC;
model Fogger
  "High-pressure fogging system: injects water vapour into the greenhouse air and removes its evaporation heat"

  parameter Modelica.Units.SI.SpecificEnergy h_fg=2.45e6
    "Sensible heat absorbed from the air per kg of water evaporated (latent heat; CEA fogh dHeat is 0.15 kW per kg/h = 0.54e6 J/kg)";
  parameter Modelica.Units.SI.MassFlowRate m_dot_max=0.2
    "Maximum evaporation rate";

  Modelica.Blocks.Interfaces.RealInput u(min=0, max=1) "Control signal" annotation (Placement(
        transformation(extent={{-140,-20},{-100,20}})));
  output Modelica.Units.SI.MassFlowRate m_dot "Evaporated water flow rate";
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b heatPort
    "Heat port connected to the greenhouse air" annotation (Placement(
        transformation(extent={{90,-10},{110,10}})));
  Greenhouses.Interfaces.Vapour.WaterMassPort_b massPort
    "Vapour mass port connected to the greenhouse air" annotation (Placement(
        transformation(extent={{90,-50},{110,-30}})));
equation
  m_dot = u*m_dot_max;
  // Positive heatPort.Q_flow takes heat out of the connected air into the fogger.
  heatPort.Q_flow = m_dot*h_fg;
  // Negative connector flow injects vapour into the connected air.
  massPort.MV_flow = -m_dot;
end Fogger;
