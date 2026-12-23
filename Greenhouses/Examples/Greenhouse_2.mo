within Greenhouses.Examples;
model Greenhouse_2
  "Simulation of a Venlo-type greenhouse for tomato crop cultivated from 10Dec-22Nov (weather data from TMY)"
  extends Modelica.Icons.Example;
  Modelica.Units.SI.HeatFlux q_tot;

  Real E_th_tot_kWhm2(unit="kW.h/m2");
  Real E_th_tot(unit="kW.h");

  Real DM_Har(unit="mg/m2") "Accumulated harvested tomato dry matter";

  Real W_el_illu(unit="kW.h/m2");
  Real E_el_tot_kWhm2(unit="kW.h/m2");
  Real E_el_tot(unit="kW.h");

  Real DELTAT;
  Real error;

  Components.Greenhouse.Unit.Greenhouse G(
    hasUpperPipe=false,
    useScreenControl2=true,
    Mdotnom_pipe_low=0.0607*625,
    PVmin_PID_Mdot=13 + 273.15,
    PVmax_PID_Mdot=28 + 273.15,
    Kp_PID_Mdot=0.9,
    Ti_PID_Mdot=900,
    CSmax_PID_Mdot=38)
    annotation (Placement(transformation(extent={{-60,-60},{60,60}})));
  Flows.FluidFlow.Reservoirs.SourceMdot sourceMdot_1ry(
    redeclare package Medium = Modelica.Media.Water.ConstantPropertyLiquidWater,
    Mdot_0=0.5,
    T_0=363.15)
    annotation (Placement(transformation(extent={{28,-86},{6,-64}})));
  Flows.FluidFlow.Reservoirs.SinkP sinkP_2ry(redeclare package
      Medium = Modelica.Media.Water.ConstantPropertyLiquidWater, p0=1000000)
    annotation (Placement(transformation(extent={{64,16},{74,26}})));
equation
  q_tot = G.q_tot;
  E_th_tot_kWhm2 = G.E_th_tot_kWhm2;
  E_th_tot = G.E_th_tot;
  DM_Har = G.DM_Har;
  W_el_illu = G.W_el_illu;
  E_el_tot_kWhm2 = G.E_el_tot_kWhm2;
  E_el_tot = G.E_el_tot;

  // Error temperature
  DELTAT = abs(G.air.T - G.Tair_setpoint.y);
  DELTAT = der(error);
  connect(G.PID_Mdot_CS, sourceMdot_1ry.in_Mdot) annotation (Line(
      points={{72,-25},{84,-25},{84,-68},{23.6,-68}},
      color={0,0,127},
      smooth=Smooth.None,
      pattern=LinePattern.Dash));
  connect(sourceMdot_1ry.flangeB, G.flangeA) annotation (Line(
      points={{7.1,-75},{7.1,-88},{-82,-88},{-82,-80},{-53.4,-80},{-53.4,-60}},
      color={0,128,255},
      smooth=Smooth.Bezier));
  connect(G.flangeB, sinkP_2ry.flangeB) annotation (Line(
      points={{53.4,-9},{64,-9},{64,21},{64.8,21}},
      color={0,0,255},
      smooth=Smooth.None));

  annotation (
      Diagram(coordinateSystem(preserveAspectRatio=false, extent={{-240,-180},{240,
            180}}), graphics={
        Polygon(
          points={{-190,-158},{130,-158},{130,66},{-30,166},{-190,66},{-190,-158}},
          lineColor={135,135,135},
          smooth=Smooth.None,
          lineThickness=1),
        Line(
          points={{-70,124}},
          color={135,135,135},
          thickness=1,
          smooth=Smooth.None),
        Line(
          points={{50,116},{114,76}},
          color={255,255,255},
          thickness=1,
          smooth=Smooth.None),
        Line(
          points={{50,116},{122,116}},
          color={135,135,135},
          thickness=1,
          smooth=Smooth.None),
        Line(
          points={{146,-138},{166,-138}},
          color={255,128,0},
          smooth=Smooth.Bezier),
        Line(
          points={{146,-146},{166,-146}},
          color={191,0,0},
          smooth=Smooth.Bezier),
        Line(
          points={{146,-154},{166,-154}},
          color={255,207,14},
          smooth=Smooth.Bezier),
        Text(
          extent={{170,-136},{230,-172}},
          lineColor={0,0,0},
          fillColor={0,0,255},
          fillPattern=FillPattern.Solid,
          horizontalAlignment=TextAlignment.Left,
          textString="Convection
Long-wave radiation
Short-wave radiation
Conduction
Vapour transfer"),
        Line(
          points={{146,-162},{166,-162}},
          color={0,127,0},
          smooth=Smooth.Bezier),
        Line(
          points={{146,-170},{166,-170}},
          color={0,0,255},
          smooth=Smooth.Bezier),
        Line(
          points={{-190,52},{130,52}},
          color={135,135,135},
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-190,44},{130,44}},
          color={135,135,135},
          smooth=Smooth.None,
          thickness=0.5),
        Line(
          points={{-190,52},{-180,44},{-170,52},{-160,44},{-150,52},{-140,44},{-130,
              52},{-120,44},{-110,52},{-100,44},{-90,52},{-80,44},{-70,52},{-60,
              44},{-50,52},{-40,44},{-30,52},{-20,44},{-10,52},{0,44},{10,52},{20,
              44},{30,52},{40,44},{50,52},{60,44},{70,52},{80,44},{90,52},{100,44},
              {110,52},{120,44},{130,52}},
          color={135,135,135},
          thickness=0.5,
          smooth=Smooth.None),
        Line(
          points={{-190,62},{-186,66},{-182,58},{-178,66},{-174,58},{-170,66},{-166,
              58},{-162,66},{-158,58},{-154,66},{-150,58},{-146,66},{-142,58},{-138,
              66},{-134,58},{-130,66},{-126,58},{-122,66},{-118,58},{-114,66},{-110,
              58},{-106,66},{-102,58},{-98,66},{-94,58},{-90,66},{-86,58},{-82,66},
              {-78,58},{-74,66},{-70,58},{-66,66},{-62,58},{-58,66},{-54,58},{-50,
              66},{-46,58},{-42,66},{-38,58},{-34,66},{-30,58},{-26,66},{-22,58},
              {-18,66},{-14,58},{-10,66},{-6,58},{-2,66},{2,58},{6,66},{10,58},{
              14,66},{18,58},{22,66},{26,58},{28,62},{32,62}},
          color={95,95,95},
          thickness=0.5,
          smooth=Smooth.Bezier),
        Rectangle(
          extent={{32,64},{34,60}},
          lineColor={95,95,95},
          lineThickness=0.5,
          fillColor={215,215,215},
          fillPattern=FillPattern.Solid)}),
                                 Icon(coordinateSystem(preserveAspectRatio=false,
          extent={{-100,-100},{100,100}})),
    experiment(StartTime=0, StopTime=29808000, Interval=3600, Tolerance=1e-6),
    __OpenModelica_simulationFlags(s="cvode", stepSize="3600"),
    Documentation(info="<html>
<p><b></font><font style=\"font-size: 12pt; \">Simulation of greenhouse climate</b></p>
<p></font><font style=\"font-size: 10pt; \">This example intends to illustrate the simulation of a greenhouse climate. The greenhouse is built by interconnecting all of the energy and mass <a href=\"modelica://Greenhouses.Flows\">Flows</a> presents in a greenhouse to their related <a href=\"modelica://Greenhouses.Components.Greenhouse\">Components</a>. As it can be distinguished, the greenhouse modeled in this example consists of one level of heating circuit, roof windows (but not side vents), natural ventilation (no forced ventilation) and a movable thermal screen. It should be noted that, when the screen is drawn, the air of the greenhouse is divided in two zones, i.e. below and above the screen. These zones are modeled separately (models air and air_Top) and their climate is assumed to be homogeneous. The models parameters have been set to typical values for Venlo-type greenhouse construction design dedicated to tomato crop cultivation. The greenhouse floor area and the mean greenhouse height are set in two individual block sources.</p>
<p><big>The simulated greenhouse is located in Belgium and the simulation period is from December 10th to November 22nd. Two data files are required: </p>
<ul>
<li><big><i>Weather data</i>: The input weather data for the simulation period is extracted from a TMY for Brussels and can be found in <a href=\"modelica://Greenhouses/Resources/Data/10Dec-22Nov.txt\">&lsquo;Greenhouses/Resources/Data/10Dec-22Nov.txt&rsquo;</a>. The file contains data for the outside air temperature, air pressure, wind speed and global irradiation. The sky temperature, previously computed in a Python script, is also included in this file. </li>
<li><big><i>Climate control set-points</i>: The temperature and CO2 set-points for the simulation period are calculated according to the strategy presented in the online documentation and can be found in <a href=\"modelica://Greenhouses/Resources/Data/SP_10Dec-22Nov.txt\">&lsquo;Greenhouses/Resources/Data/SP_10Dec-22Nov.txt&rsquo;</a>.</li>
</ul>
<p><big> These '.txt' files are accessed by means of <i>TMY_and_control</i> and <i>SP_new</i>, which are two CombiTimeTables models from the Modelica Standard Library.</p>
<p><big>The goal of this example is to show the energy flows interacting in a greenhouse. Thus, no generation units are included. Instead, the heating pipes are connected to a water source and sink model. The model includes the following controls:</p>
<ul>
<li><big><i>PID_Mdot</i>: A PI controller adjusts the output mass flow rate of the water source connected to the heating pipes by comparing the air temperature set-point and present value.</li>
<li><big><i>PID_CO2</i>: A PI controller adjusts the output of the CO2 external source by comparing the actual CO2 concentration of the air to its set-point.</li>
<li><big><i>Ctrl_SC</i>: A state graph adjusts the screen closure (SC) according to the strategy presented in <a href=\"modelica://Greenhouses.ControlSystems.Climate.Control_ThScreen_2\">Control_ThScreen_2</a>. The real inputs must be connected to the air relative humidity, the outdoor temperature, the indoor air temperature set-point and the usable hours of the screen. The usable hours are 1h30 before dusk, 1h30 after dawn and during night.</li>
<li><big><i>vents</i>: A PI controller adjusts the opening of the windows according to the strategy presented in <a href=\"modelica://Greenhouses.ControlSystems.Climate.Uvents_RH_T_Mdot\">Uvents_RH_T_Mdot</a>. The opening depends mainly on the indoor air relative humidity and temperature.</li>
<li><big><i>OnOff</i>: controls the ON/OFF operation of the supplementary lighting according to the strategy presented in Control Systems. The control output, previously computed in a Python script, is input as a .txt file by means of the TMY_and_control CombiTimeTable.</li>
</ul>
<p><b>OpenModelica 1.27.2 / CVODE note:</b> the model annotation selects the CVODE solver with a 3600 s step. OpenModelica 1.27.2 hard-codes <code>CVodeSetMaxNumSteps(&hellip;, 1000)</code> in <code>cvode_solver_initial</code> (SimulationRuntime/c/simulation/solver/cvode_solver.c, compiled into lib/omc/libSimulationRuntimeC.so). A full-year run can hit this limit and terminate with <code>##CVODE## -1 error ... mxstep steps taken before reaching tout</code>. Raise the limit (for example to 1,000,000) by patching or recompiling the OpenModelica runtime library; OpenModelica 1.27.2 has no simulation flag for this setting.</p>
</html>"));
end Greenhouse_2;
