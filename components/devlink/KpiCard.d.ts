import * as React from "react";
import * as Types from "./types";

declare function KpiCard(props: {
  as?: React.ElementType;
  /** Current Revenue On the Books. Format $0*/
  primaryMetricPrimaryMetricRuntimeProps?: Types.Devlink.RuntimeProps;
  /** Current Occupancy On the Books. . Format 0.0%*/
  metric1SubMetricRuntimeProps?: Types.Devlink.RuntimeProps;
  metric1SubMetricSlot?: Types.Devlink.Slot;
  /** Current Rooms On the Books*/
  metric2SubMetricRuntimeProps?: Types.Devlink.RuntimeProps;
  metric2SubMetricSlot?: Types.Devlink.Slot;
  /** Current Rooms Variance to Budget. Format +/- $0*/
  metric2SubMetricVarRuntimeProps?: Types.Devlink.RuntimeProps;
  /** Current ADR On the Books. Format $0.00*/
  metric3SubMetricRuntimeProps?: Types.Devlink.RuntimeProps;
  metric3SubMetricSlot?: Types.Devlink.Slot;
  /** Current ADR Variance to Budget Format +/- $0.00*/
  metric3SubMetricVarRuntimeProps?: Types.Devlink.RuntimeProps;
  metric3SubMetricVarSlot?: Types.Devlink.Slot;
  /** Current REVPAR On the Books. Format $0.00*/
  metric4SubMetricRuntimeProps?: Types.Devlink.RuntimeProps;
  metric4SubMetricSlot?: Types.Devlink.Slot;
  primaryMetricPrimaryMetricSlot?: Types.Devlink.Slot;
  /** Current Revenue Variance to Budget. Format +/- $0*/
  primaryMetricPrimaryMetricVarRuntimeProps?: Types.Devlink.RuntimeProps;
  primaryMetricPrimaryMetricVarSlot?: Types.Devlink.Slot;
  /** Current Occupancy Variance to Budget. Format +/- 0.0%*/
  metric1MetricVarRuntimeProps?: Types.Devlink.RuntimeProps;
  metric1SubMetricVarSlot?: Types.Devlink.Slot;
  metric2SubMetricVarSlot?: Types.Devlink.Slot;
  /** Donut chart the includes a fill for current revenue OTB with the full amount as the total budget. In the center of the donut, it should include two row, the first with the total revenue remaining to book in order to reach budget with the label underneath.*/
  chart1ChartRuntimeProps?: Types.Devlink.RuntimeProps;
  chart1ChartSlot?: Types.Devlink.Slot;
  /** a vertical bar chart representing each day of the month. The Bar representing the budget revenue for the day with the fill represents revenue on the books revenue with a hover card that show the detailed revenue amounts.*/
  chart2ChartSlot?: Types.Devlink.Slot;
  chart2ChartRuntimeProps?: Types.Devlink.RuntimeProps;
  /** Current REVPAR Variance to Budget Format +/- $0.00*/
  metric4SubMetricVarRuntimeProps?: Types.Devlink.RuntimeProps;
  metric4SubMetricVarSlot?: Types.Devlink.Slot;
}): React.JSX.Element;
