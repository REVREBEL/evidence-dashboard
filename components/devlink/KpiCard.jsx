"use client";
import React from "react";
import * as _Builtin from "./_Builtin";
import * as _utils from "./utils";
import _styles from "./KpiCard.module.css";

export function KpiCard({
  as: _Component = _Builtin.BlockContainer,
  primaryMetricPrimaryMetricRuntimeProps = {},
  metric1SubMetricRuntimeProps = {},
  metric1SubMetricSlot,
  metric2SubMetricRuntimeProps = {},
  metric2SubMetricSlot,
  metric2SubMetricVarRuntimeProps = {},
  metric3SubMetricRuntimeProps = {},
  metric3SubMetricSlot,
  metric3SubMetricVarRuntimeProps = {},
  metric3SubMetricVarSlot,
  metric4SubMetricRuntimeProps = {},
  metric4SubMetricSlot,
  primaryMetricPrimaryMetricSlot,
  primaryMetricPrimaryMetricVarRuntimeProps = {},
  primaryMetricPrimaryMetricVarSlot,
  metric1MetricVarRuntimeProps = {},
  metric1SubMetricVarSlot,
  metric2SubMetricVarSlot,
  chart1ChartRuntimeProps = {},
  chart1ChartSlot,
  chart2ChartSlot,
  chart2ChartRuntimeProps = {},
  metric4SubMetricVarRuntimeProps = {},
  metric4SubMetricVarSlot,
}) {
  return (
    <_Component
      className={_utils.cx(_styles, "container")}
      tag="div"
      grid={{
        type: "container",
      }}
    >
      <_Builtin.HFlex className={_utils.cx(_styles, "kpi-card")} tag="div">
        <_Builtin.VFlex
          className={_utils.cx(_styles, "kpi-card_left")}
          tag="div"
        >
          <_Builtin.HFlex
            className={_utils.cx(_styles, "kpi-card_top")}
            tag="div"
          >
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_sub-metric")}
              tag="div"
            >
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_label", "is-secondary")}
                tag="div"
              >
                {"Occupancy"}
                <br />
              </_Builtin.Block>
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_metric-wrapper")}
                tag="div"
              >
                <_Builtin.Block
                  className={_utils.cx(
                    _styles,
                    "kpi-card_metric",
                    "is-secondary"
                  )}
                  tag="div"
                  {...metric1SubMetricRuntimeProps}
                >
                  {metric1SubMetricSlot ?? "$0"}
                </_Builtin.Block>
                <_Builtin.Block
                  className={_utils.cx(_styles, "kpi-card_delta")}
                  tag="div"
                  {...metric1MetricVarRuntimeProps}
                >
                  {metric1SubMetricVarSlot ?? "+/- $0"}
                </_Builtin.Block>
              </_Builtin.Block>
            </_Builtin.Block>
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_sub-metric")}
              tag="div"
            >
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_label", "is-secondary")}
                tag="div"
              >
                {"Rooms"}
              </_Builtin.Block>
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_metric-wrapper")}
                tag="div"
              >
                <_Builtin.Block
                  className={_utils.cx(
                    _styles,
                    "kpi-card_metric",
                    "is-secondary"
                  )}
                  tag="div"
                  {...metric2SubMetricRuntimeProps}
                >
                  {metric2SubMetricSlot ?? "$0"}
                </_Builtin.Block>
                <_Builtin.Block
                  className={_utils.cx(_styles, "kpi-card_delta")}
                  tag="div"
                  {...metric2SubMetricVarRuntimeProps}
                >
                  {metric2SubMetricVarSlot ?? "+/- $0"}
                </_Builtin.Block>
              </_Builtin.Block>
            </_Builtin.Block>
          </_Builtin.HFlex>
          <_Builtin.Block
            className={_utils.cx(_styles, "kpi-card_middle")}
            tag="div"
          >
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_primary-metric")}
              tag="div"
            >
              <_Builtin.VFlex
                className={_utils.cx(_styles, "flex-block")}
                tag="div"
              >
                <_Builtin.Heading
                  className={_utils.cx(_styles, "kpi-card_label", "is-primary")}
                  tag="h1"
                >
                  {"Budget"}
                </_Builtin.Heading>
              </_Builtin.VFlex>
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_metric-wrapper")}
                tag="div"
              >
                <_Builtin.Block
                  className={_utils.cx(
                    _styles,
                    "kpi-card_metric",
                    "is-primary"
                  )}
                  tag="div"
                  {...primaryMetricPrimaryMetricRuntimeProps}
                >
                  {primaryMetricPrimaryMetricSlot ?? "$0"}
                </_Builtin.Block>
                <_Builtin.Block
                  className={_utils.cx(_styles, "kpi-card_delta")}
                  tag="div"
                  {...primaryMetricPrimaryMetricVarRuntimeProps}
                >
                  {primaryMetricPrimaryMetricVarSlot ?? "+/- $0"}
                </_Builtin.Block>
              </_Builtin.Block>
            </_Builtin.Block>
          </_Builtin.Block>
          <_Builtin.HFlex
            className={_utils.cx(_styles, "kpi-card_bottom")}
            tag="div"
          >
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_sub-metric")}
              tag="div"
            >
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_label", "is-secondary")}
                tag="div"
              >
                {"ADR"}
              </_Builtin.Block>
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_metric-wrapper")}
                tag="div"
              >
                <_Builtin.Block
                  className={_utils.cx(
                    _styles,
                    "kpi-card_metric",
                    "is-secondary"
                  )}
                  tag="div"
                  {...metric3SubMetricRuntimeProps}
                >
                  {metric3SubMetricSlot ?? "$0"}
                </_Builtin.Block>
                <_Builtin.Block
                  className={_utils.cx(_styles, "kpi-card_delta")}
                  tag="div"
                  {...metric3SubMetricVarRuntimeProps}
                >
                  {metric3SubMetricVarSlot ?? "+/- $0"}
                </_Builtin.Block>
              </_Builtin.Block>
            </_Builtin.Block>
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_sub-metric")}
              tag="div"
            >
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_label", "is-secondary")}
                tag="div"
              >
                {"REVPAR"}
              </_Builtin.Block>
              <_Builtin.Block
                className={_utils.cx(_styles, "kpi-card_metric-wrapper")}
                tag="div"
              >
                <_Builtin.Block
                  className={_utils.cx(
                    _styles,
                    "kpi-card_metric",
                    "is-secondary"
                  )}
                  tag="div"
                  {...metric4SubMetricRuntimeProps}
                >
                  {metric4SubMetricSlot ?? "$0"}
                </_Builtin.Block>
                <_Builtin.Block
                  className={_utils.cx(_styles, "kpi-card_delta")}
                  tag="div"
                  {...metric4SubMetricVarRuntimeProps}
                >
                  {metric4SubMetricVarSlot ?? "+/- $0"}
                </_Builtin.Block>
              </_Builtin.Block>
            </_Builtin.Block>
          </_Builtin.HFlex>
        </_Builtin.VFlex>
        <_Builtin.VFlex
          className={_utils.cx(_styles, "kpi-card_rght")}
          tag="div"
        >
          <_Builtin.Block
            className={_utils.cx(
              _styles,
              "kpi-card_chart-wrapper",
              "is-chart-1"
            )}
            tag="div"
          >
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_chart", "is-donut-chart")}
              tag="div"
              {...chart1ChartRuntimeProps}
            >
              {chart1ChartSlot}
            </_Builtin.Block>
          </_Builtin.Block>
          <_Builtin.Block
            className={_utils.cx(
              _styles,
              "kpi-card_chart-wrapper",
              "is-chart-2"
            )}
            tag="div"
          >
            <_Builtin.Block
              className={_utils.cx(_styles, "kpi-card_chart", "is-bar-chart")}
              tag="div"
              {...chart2ChartRuntimeProps}
            >
              {chart2ChartSlot}
            </_Builtin.Block>
          </_Builtin.Block>
        </_Builtin.VFlex>
      </_Builtin.HFlex>
      <_Builtin.Block
        className={_utils.cx(_styles, "variable-classes")}
        tag="div"
      >
        <_Builtin.Block
          className={_utils.cx(_styles, "is-positive")}
          tag="div"
        />
        <_Builtin.Block
          className={_utils.cx(_styles, "is-negative")}
          tag="div"
        />
      </_Builtin.Block>
    </_Component>
  );
}
