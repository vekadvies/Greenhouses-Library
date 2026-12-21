within Greenhouses.Components.HVAC;
model PadFan
  "Evaporative pad and fan cooling system: removes sensible heat from the greenhouse air and adds water vapour"

  parameter Modelica.Units.SI.Power Q_max=1e6 "Maximum sensible cooling power";
  parameter Real latent_fraction=1.0
    "Water evaporated per unit sensible cooling: 1 = adiabatic evaporative pad, 0 = sensible-only";
  parameter Modelica.Units.SI.SpecificEnergy h_fg=2.45e6
    "Latent heat of vaporisation of water";

  Modelica.Blocks.Interfaces.RealInput u(min=0, max=1) "Control signal" annotation (Placement(
        transformation(extent={{-140,-20},{-100,20}})));
  output Modelica.Units.SI.Power Q_cool "Sensible heat removed from the air";
  output Modelica.Units.SI.MassFlowRate m_dot "Water evaporated into the air";
  Modelica.Thermal.HeatTransfer.Interfaces.HeatPort_b heatPort
    "Heat port connected to the greenhouse air" annotation (Placement(
        transformation(extent={{90,-10},{110,10}})));
  Greenhouses.Interfaces.Vapour.WaterMassPort_b massPort
    "Vapour mass port connected to the greenhouse air" annotation (Placement(
        transformation(extent={{90,-50},{110,-30}})));
equation
  Q_cool = u*Q_max;
  m_dot = latent_fraction*Q_cool/h_fg;
  // Positive heatPort.Q_flow removes heat from the connected air.
  heatPort.Q_flow = Q_cool;
  // Negative connector flow injects vapour into the connected air.
  massPort.MV_flow = -m_dot;
end PadFan;
