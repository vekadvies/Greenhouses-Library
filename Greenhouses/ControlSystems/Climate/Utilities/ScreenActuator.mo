within Greenhouses.ControlSystems.Climate.Utilities;
model ScreenActuator
  "Continuous rate-limited thermal screen actuator"
  parameter Real eps=0.01
    "Smooth velocity transition half-width in screen closure fraction";
  parameter Real SC_start=1 "Initial screen closure (0 fully open, 1 fully closed)";

  Modelica.Blocks.Interfaces.RealInput SC_cmd
    "Target screen closure (0 fully open, 1 fully closed)" annotation (
      Placement(transformation(extent={{-140,-20},{-100,20}})));
  Modelica.Blocks.Interfaces.RealInput t_open(unit="s")
    "Time to move from fully closed to fully open" annotation (Placement(
        transformation(extent={{-140,20},{-100,60}})));
  Modelica.Blocks.Interfaces.RealInput t_close(unit="s")
    "Time to move from fully open to fully closed" annotation (Placement(
        transformation(extent={{-140,-60},{-100,-20}})));
  Modelica.Blocks.Interfaces.RealOutput SC(start=SC_start, fixed=true)
    "Actual screen closure" annotation (Placement(transformation(extent={{100,-10},{120,10}})));

protected
  Real s "Smooth direction signal: -1 opening, +1 closing";
equation
  s = Modelica.Math.tanh((SC_cmd - SC)/eps);
  der(SC) = max(0, s)/t_close - max(0, -s)/t_open;
  annotation (Icon(coordinateSystem(preserveAspectRatio=false, extent={{-100,-100},{100,100}}),
      graphics={Rectangle(extent={{-100,100},{100,-100}},
          lineColor={0,0,127},
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid),
        Text(extent={{-80,40},{80,-40}},
          lineColor={0,0,127},
          textString="ScrAct")}),
    Documentation(info="<html>
<p>Rate-limited continuous actuator for the thermal screen closure. When the target
<code>SC_cmd</code> differs from <code>SC</code>, the closure moves toward the target
at rate <code>1/t_open</code> when opening (decreasing closure) or
<code>1/t_close</code> when closing (increasing closure). The transition is smoothed
over a small closure band <code>eps</code> so it does not generate per-step events.</p>
</html>"));
end ScreenActuator;
