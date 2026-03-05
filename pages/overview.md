---
title: Overview
---
<LastRefreshed prefix="Data last updated"/>



```sql properties
select distinct property_name from vw_pace_segment_current
```

```sql current_period

select
    date_part('year', current_date) as current_year,
    date_part('month', current_date) as current_month
```

```sql years

SELECT DISTINCT date_part('year', stay_date) AS year_val
FROM vw_pace_segment_current
ORDER BY 1
```

```sql months
select 1 as m, 'Jan' as label union all
select 2, 'Feb' union all select 3, 'Mar' union all select 4, 'Apr' union all
select 5, 'May' union all select 6, 'Jun' union all select 7, 'Jul' union all
select 8, 'Aug' union all select 9, 'Sep' union all select 10, 'Oct' union all
select 11, 'Nov' union all select 12, 'Dec'
order by m asc
```

<Dropdown 
    name=selected_hotel 
    data={properties} 
    value=property_name 
    title="Select Hotel" 
/>

<div style="position: sticky; top: 0; z-index: 100; padding: 10px 0; border-bottom: 1px solid #eee;">
<ButtonGroup
    name=selected_year 
    data={years} 
    value=year_val 
    defaultValue={current_period[0].current_year}
/>
<ButtonGroup 
    name=selected_month  
    data={months} 
    value=m 
    label=label
    defaultValue={current_period[0].current_month}
/>
</div>

```sql all_kpis

WITH seg_totals AS (
    SELECT
        sum(rooms_otb) as rooms_otb,
        sum(rev_otb) as rev_otb,
        sum(rooms_ly_actual) as rooms_ly_actual,
        sum(rev_ly_actual) as rev_ly_actual,
    coalesce(sum(rev_budget), 0) as rev_budget,
        sum(rooms_budget) as rooms_budget
    FROM vw_pace_segment_current
    WHERE property_name = '${inputs.selected_hotel.value}'
      AND date_part('year', stay_date) = COALESCE(${inputs.selected_year}, ${current_period[0].current_year})
      AND date_part('month', stay_date) = COALESCE(${inputs.selected_month}, ${current_period[0].current_month})
),
cap_totals AS (
    SELECT
        sum(available_rooms) as available_rooms
    FROM vw_pace_property_current
    WHERE property_name = '${inputs.selected_hotel.value}'
      AND date_part('year', stay_date) = COALESCE(${inputs.selected_year}, ${current_period[0].current_year})
      AND date_part('month', stay_date) = COALESCE(${inputs.selected_month}, ${current_period[0].current_month})
)
SELECT
    -- CY Totals
    seg_totals.rooms_otb as rooms_cy,
    seg_totals.rev_otb as revenue_cy,
    -- PY Totals
    seg_totals.rooms_ly_actual as rooms_ly_actual,
    seg_totals.rev_ly_actual as rev_ly_actual,
    -- Budget & available_rooms
    seg_totals.rev_budget as rev_budget,
    seg_totals.rooms_budget as rooms_budget,
    cap_totals.available_rooms as available_rooms,
    -- Calculated Metrics
    (seg_totals.rooms_otb / nullif(cap_totals.available_rooms, 0)) as occ_cy,
    (seg_totals.rooms_ly_actual / nullif(cap_totals.available_rooms, 0)) as occ_py,
    (seg_totals.rooms_budget / nullif(cap_totals.available_rooms, 0)) as occ_budget,
    (seg_totals.rev_otb / nullif(seg_totals.rooms_otb, 0)) as adr_cy,
    (seg_totals.rev_ly_actual / nullif(seg_totals.rooms_ly_actual, 0)) as adr_py,
    (seg_totals.rev_budget / nullif(seg_totals.rooms_budget, 0)) as adr_budget,
    (seg_totals.rev_otb / nullif(cap_totals.available_rooms, 0)) as revpar_cy,
    (seg_totals.rev_ly_actual / nullif(cap_totals.available_rooms, 0)) as revpar_py,
    (seg_totals.rev_budget / nullif(cap_totals.available_rooms, 0)) as revpar_budget,
    -- Variances
    ((seg_totals.rooms_otb / nullif(cap_totals.available_rooms, 0)) - (seg_totals.rooms_ly_actual / nullif(cap_totals.available_rooms, 0))) as occ_var,
    ((seg_totals.rev_otb / nullif(seg_totals.rooms_otb, 0)) - (seg_totals.rev_ly_actual / nullif(seg_totals.rooms_ly_actual, 0))) as adr_var,
    ((seg_totals.rev_otb / nullif(cap_totals.available_rooms, 0)) - (seg_totals.rev_ly_actual / nullif(cap_totals.available_rooms, 0))) as revpar_var,
    ((seg_totals.rooms_budget / nullif(cap_totals.available_rooms, 0)) - (seg_totals.rooms_otb / nullif(cap_totals.available_rooms, 0))) as occ_budget_var,
    ((seg_totals.rev_budget / nullif(seg_totals.rooms_budget, 0)) - (seg_totals.rev_otb / nullif(seg_totals.rooms_otb, 0))) as adr_budget_var,
    ((seg_totals.rev_budget / nullif(cap_totals.available_rooms, 0)) - (seg_totals.rev_otb / nullif(cap_totals.available_rooms, 0))) as revpar_budget_var,
    (seg_totals.rooms_otb - seg_totals.rooms_ly_actual) as rooms_var,
    (seg_totals.rev_otb - seg_totals.rev_ly_actual) as revenue_var,
    (seg_totals.rooms_budget - seg_totals.rooms_otb) as rooms_budget_var,
    (seg_totals.rev_budget - seg_totals.rev_otb) as revenue_budget_var,
    (seg_totals.rev_budget - seg_totals.rev_otb) as rev_to_budget,
    (seg_totals.rev_otb / nullif(seg_totals.rev_budget, 0)) as budget_reach_pct,
    greatest(seg_totals.rev_budget - seg_totals.rev_otb, 0) as budget_remaining,
    least(seg_totals.rev_otb, seg_totals.rev_budget) as budget_reach_amount
FROM seg_totals
CROSS JOIN cap_totals

```

```sql gauge_viz
SELECT 'Budget Pace' as label, ${all_kpis[0].budget_reach_amount} as value, 'OTB' as category
UNION ALL
SELECT 'Budget Pace' as label, ${all_kpis[0].budget_remaining} as value, 'Remaining' as category
```


```sql daily_ticks
SELECT
    stay_date,
    rooms_budget as "Budgeted Rooms",
    (rev_budget / nullif(rooms_budget, 0)) as "ADR",
    rev_budget as "Budgeted Revenue"
FROM vw_pace_segment_current
WHERE property_name = '${inputs.selected_hotel.value}'
  AND date_part('year', stay_date) = COALESCE(${inputs.selected_year}, ${current_period[0].current_year})
  AND date_part('month', stay_date) = COALESCE(${inputs.selected_month}, ${current_period[0].current_month})
ORDER BY 1
```








## Total Performance On The Books

<DashboardKpiCard 
    data={all_kpis}
    primary_metric_value="revenue_cy"
    primary_metric_fmt="usd0"
    primary_metric_var="revenue_var"
    primary_metric_var_fmt="usd0"
    
    metric1_value="occ_cy"
    metric1_fmt="pct"
    metric1_var="occ_var"
    metric1_var_fmt="pct1"
    
    metric2_value="rooms_cy"
    metric2_fmt="num0"
    metric2_var="rooms_var"
    metric2_var_fmt="num0"
    
    metric3_value="adr_cy"
    metric3_fmt="usd2"
    metric3_var="adr_var"
    metric3_var_fmt="usd2"
    
    metric4_value="revpar_cy"
    metric4_fmt="usd2"
    metric4_var="revpar_var"
    metric4_var_fmt="usd2"
>
    <div slot="chart1" class="kpi-right-top" style="width: 100%; height: 100%;">
        <ECharts config={{
            series: [{
                type: 'pie',
                radius: ['65%', '85%'],
                avoidLabelOverlap: false,
                label: {
                    show: true,
                    position: 'center',
                    formatter: `{value|${fmt(all_kpis[0].budget_reach_amount, 'usd0')}}\n{label|REVENUE REACH}`,
                    rich: {
                        value: { fontSize: 22, fontWeight: 'bold', color: '#163666', fontFamily: 'Khand' },
                        label: { fontSize: 10, color: '#163666', fontFamily: 'Khand', padding: [5, 0] }
                    }
                },
                data: [
                    { value: all_kpis[0].budget_reach_amount, itemStyle: { color: '#163666' } },
                    { value: (all_kpis[0].rev_budget - all_kpis[0].budget_reach_amount), itemStyle: { color: '#71c9c5' } }
                ]
            }]
        }}/>
    </div>

    <div slot="chart2" class="kpi-right-bottom" style="width: 100%; height: 100%;">
        <BarChart 
            data={daily_ticks} 
            x=stay_date
            y="Budgeted Rooms" 
            fillColor="#71c9c5"
            yAxisLabels=false
            xAxisLabels=false
            yBaseline=false
            xBaseline=false
            xGridlines=false
            yGridlines=false
            barWidth={1}
            chartAreaHeight={80}
            echartsOptions={{ backgroundColor: 'transparent' }}
        />
    </div>
</DashboardKpiCard>




<style>
  :root {
  --primary: #163666;
  --primary-fade: color-mix(in srgb, var(--primary) 80%, white 20%);
  --primary-inverse-fade: color-mix(in srgb, var(--primary-inverse) 80%, white 30%);
  --primary-inverse: #b2d3de;
  --color-1: #047c97;
  --color-1-fade: color-mix(in srgb, var(--color-1) 80%, white 20%);
  --color-1-inverse-fade: color-mix(in srgb, var(--color-1-inverse) 90%, black 10%);
  --color-1-inverse: #eff5f6;
  --color-2: #00a6b6;
  --color-2-fade: color-mix(in srgb, var(--color-2) 80%, white 20%);
  --color-2-inverse: #faca78;
  --color-2-inverse-fade: color-mix(in srgb, var(--color-2-inverse) 80%, white 20%);
  --color-3: #71c9c5;
  --color-3-fade: color-mix(in srgb, var(--color-3) 80%, white 20%);
  --color-3-inverse: #8e456a;
  --color-3-inverse-fade: color-mix(in srgb, var(--color-3-inverse) 80%, white 20%);
  --color-4: #b2d3de;
  --color-4-fade: color-mix(in srgb, var(--primary) 80%, white 20%);
  --color-4-inverse-fade: color-mix(in srgb, var(--primary) 80%, white 20%);
  --color-4-inverse: #163666;
  --color-5: #faca78;
  --color-5-fade: color-mix(in srgb, var(--primary) 80%, white 20%);
  --color-5-inverse-fade: color-mix(in srgb, var(--color-5-inverse) 90%, white 10%);
  --color-5-inverse: #163666;
  --color-6-fade: color-mix(in srgb, var(--color-6) 80%, white 20%);
  --color-6-inverse-fade: color-mix(in srgb, var(--color-6-inverse) 80%, white 20%);
  --color-6-inverse: #163666;
  --color-6: #f37d59;
  --color-7-fade: color-mix(in srgb, var(--color-7) 85%, black 15%);
  --color-7-inverse-fade: color-mix(in srgb, var(--color-4-inverse) 85%, black 15%);
  --color-7-inverse: #b2d3de;
  --color-7: #e05047;
  --color-8-fade: color-mix(in srgb, var(--color-8) 80%, white 20%);
  --color-8-inverse-fade: color-mix(in srgb, var(--color-8-inverse) 80%, white 20%);
  --color-8-inverse: #b2d3de;
  --color-8: #8e456a;
  --color-9: #eff5f6;
  --color-9-fade: color-mix(in srgb, var(--color-9) 80%, white 20%);
  --color-9-inverse-fade: color-mix(in srgb, var(--color-9-inverse) 80%, white 20%);
  --color-9-inverse: #163666;
  --color-grey-1: #ababab;
  --color-grey-2: #575757;
  --color-grey-3: #2e2e2e;
  --color-placeholder: var(--color-3);
  --color-muted: var(--grey-1);
  --color-warning: var(--color-5);
  --color-alert: var(--color-7);
  --color-success: var(--color-3);
  --color-danger: var(--color-7);
  --color-error: var(--color-7);
  --color-disabled: var(--color-grey-2);
  --primary: #163666;
  --metric-label-font: Khand, Impact, sans-serif;
  --metric-font: Supreme, Tahoma, sans-serif;
  --primary-mertic-font-weight: 700;
  --metric-font-weight: 300;
  --kpi-card-border-radius: 8px;
}

.w-layout-blockcontainer {
  display: block;
  margin-left: auto;
  margin-right: auto;
  max-width: 940px;
}

.w-container {
  margin-left: auto;
  margin-right: auto;
  max-width: 940px;
}

.w-layout-hflex {
  align-items: flex-start;
  display: flex;
  flex-direction: row;
}
.w-layout-vflex {
  align-items: flex-start;
  display: flex;
  flex-direction: column;
}

.container {
  max-width: 800px;
  padding: 1rem;
  border-style: solid;
  border-width: 1.5px;
  border-color: rgba(171, 171, 171, 0.5);
  border-top-left-radius: var(--kpi-card-border-radius);
  border-top-right-radius: var(--kpi-card-border-radius);
  border-bottom-left-radius: var(--kpi-card-border-radius);
  border-bottom-right-radius: var(--kpi-card-border-radius);
  background-color: #ffffff;
}

@media screen and (max-width: 767px) {
  .container {
    padding: 10px;
  }
}

@media screen and (max-width: 767px) {
  .container {
    padding: 10px;
  }
}

.kpi-card {
  height: 100%;
  justify-content: center;
  align-items: stretch;
}

.kpi-card_left {
  min-width: 40%;
  justify-content: center;
  align-items: flex-start;
  flex: 0 auto;
}

.kpi-card_top {
  padding-top: 1rem;
  justify-content: space-between;
  align-self: stretch;
}

.kpi-card_label {
  font-family: Khand;
  color: var(--primary);
  font-weight: 700;
  text-transform: uppercase;
}

.kpi-card_label.is-secondary {
  font-family: var(--metric-label-font);
  color: var(--primary);
  font-size: 1rem;
  line-height: 1.5;
}

.kpi-card_label.is-primary {
  margin-top: 0px;
  margin-bottom: 0px;
  font-family: var(--metric-label-font);
  color: var(--primary);
  font-size: 4rem;
  line-height: 1.25;
  font-weight: var(--primary-label-font-weight);
}

.kpi-card_label.is-secondary-font {
  font-family: var(--metric-font);
  font-weight: 400;
  text-transform: none;
}

.kpi-card_metric-wrapper {
  display: flex;
  flex-flow: column;
  justify-content: flex-start;
  align-items: flex-start;
}

.kpi-card_metric {
  font-family: 'General Sans';
  font-weight: 300;
}

.kpi-card_label.is-primary {
  margin-top: 0px;
  margin-bottom: 0px;
  font-family: var(--metric-label-font);
  color: var(--primary);
  font-size: 4rem;
  line-height: 1.25;
  font-weight: var(--primary-mertic-font-weight);
}

.kpi-card_metric.is-secondary {
  font-family: var(--metric-font);
  color: var(--primary);
  font-size: 1.5rem;
  line-height: 1.5;
  font-weight: var(--metric-font-weight);
}

.kpi-card_delta {
  align-self: flex-start;
  font-family: var(--metric-font);
  color: var(--primary);
  font-size: 0.95rem;
  line-height: 1.5;
  font-weight: var(--metric-font-weight);
}

.is-positive {
  color: var(--color-2);
}

.is-negative {
  color: var(--color-7);
}

.kpi-card_middle {
  display: flex;
  max-height: 300px;
  align-items: center;
  align-self: stretch;
  flex: 1;
}

.kpi-card_primary-metric {
  display: flex;
  width: 100%;
  padding-top: 15px;
  padding-bottom: 25px;
  flex-direction: column;
  justify-content: center;
  flex-wrap: nowrap;
  align-items: flex-start;
  align-self: center;
  order: -9999;
}

.kpi-card_bottom {
  padding-bottom: 1rem;
  justify-content: space-between;
  align-self: stretch;
}

.kpi-card_right {
  min-width: 60%;
  padding-left: 20px;
  justify-content: space-between;
  align-items: stretch;
  align-self: stretch;
  flex: 1 1 0%;
  gap: 0.5rem;
}

.kpi-card_chart-wrapper {
  padding: 1rem;
  align-self: stretch;
  border-radius: 8px;
  background-color: var(--color-9);
}

.kpi-card_chart-wrapper.is-chart-1 {
  flex: 1;
}

.kpi-card_chart-wrapper.is-chart-2 {
  height: 35%;
}

.kpi-card_chart {


}

.kpi-card_chart is-donut-chart {

}
.kpi-card_chart.is-bar-chart {
    height: 150px;
}

.variable-classes {
  display: none;
}


.kpi-bars {
  height: 42px;
  display: grid;
  grid-template-columns: repeat(36, 1fr);
  gap: 2px;
}
.kpi-bars {
  background: var(--color-4);
  border-radius: 1px;
}
.ring {
  width: 190px;
  height: 190px;
  border-radius: 50%;
  background: conic-gradient(var(--color-1) calc(var(--pct) * 1turn), var(--color-3) 0);
  display: grid;
  place-items: center;
  box-shadow: var(--color-1), var(--color-1), var(--color-1), 0 0 var(--color-1);
}

.ring-inner {
  width: 118px;
  height: 118px;
  border-radius: 50%;
  background: #fff;
  display: grid;
  place-items: center;
  text-align: center;
  padding: 8px;
}
.ring-metric-wrapper {
  display: flex;
  flex-flow: column;
  justify-content: center;
  align-items: center;
  row-gap: 0.5rem;
}

.ring-value {
  font-family: var(--font-base);
  font-weight: 400;
  font-size: 1.35rem;
  line-height: 1;
  color: var(--primary);
  text-transform: uppercase;
  padding-top: .35rem;
}

.ring-label {
  color: var(--primary) !important;
  font-family: var(--font-headline) !important;
  font-weight: var(--semi-bold);
  line-height: .95;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-size: .75rem;
  color: var(--primary)
}


.kpi-right-top {
  grid-column: 2;
  grid-row: 1 / span 2;
  justify-self: center;
  padding-top: 1rem;
}

.kpi-right-bottom {
  grid-column: 2;
  grid-row: 3;
  width: 100%;
  height: 90px;
  max-height: 90px;
  padding-bottom: 12px;
  position: relative;
  align-self: end;
  overflow: hidden;
}
</style>

<div class="w-layout-blockcontainer container w-container">
<div class="w-layout-hflex kpi-card">
  <div class="w-layout-vflex kpi-card_left">
    <div class="w-layout-hflex kpi-card_top">
      <div class="kpi-card_sub-metric">
        <div class="kpi-card_label is-secondary">Occupancy<br></div>
        <div class="w-layout-vflex kpi-card_metric-wrapper">
          <div class="kpi-card_metric is-secondary">
            {fmt(all_kpis[0].occ_budget, 'pct1')}
          </div>
          <div class="kpi-card_delta">
            <span class="{all_kpis[0].occ_budget_var>= 0 ? 'text-positive' : 'text-negative'}"> {all_kpis[0].occ_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].occ_budget_var, 'pct1')} vs PY </span>
          </div>
        </div>
      </div>
      <div class="kpi-card_sub-metric">
        <div class="kpi-card_label is-secondary">Rooms</div>
        <div class="w-layout-vflex kpi-card_metric-wrapper">
          <div class="kpi-card_metric is-secondary">
            {fmt(all_kpis[0].rooms_budget, 'num0')}
          </div>
          <div class="kpi-card_delta">
            <span class="{all_kpis[0].rooms_budget_var>= 0 ? 'text-positive' : 'text-negative'}"> {all_kpis[0].rooms_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].rooms_budget_var, 'num0')} vs PY </span>
          </div>
        </div>
      </div>
    </div>
    <div class="kpi-card_middle">
      <div class="kpi-card_primary-metric">
        <div class="w-layout-vflex flex-block">
          <h1 class="kpi-card_label is-primary">Budget</h1>
        </div>
        <div class="kpi-card_metric-wrapper">
          <div class="kpi-card_metric is-primary">
            {fmt(all_kpis[0].rev_budget, 'usd0')}

          </div>
          <div class="kpi-card_delta">
            <span class="{all_kpis[0].revenue_budget_var <= 0?'text-positive':'text-negative' }"> {all_kpis[0].revenue_budget_var <= 0 ?'▲':'▼' } {fmt(all_kpis[0].revenue_budget_var * -1,'usd0k')} vs Budget
                </span>
          </div>
        </div>
      </div>
    </div>
    <div class="w-layout-hflex kpi-card_bottom">
      <div class="kpi-card_sub-metric">
        <div class="kpi-card_label is-secondary">ADR</div>
        <div class="w-layout-vflex kpi-card_metric-wrapper">
          <div class="kpi-card_metric is-secondary">
            {fmt(all_kpis[0].adr_budget, 'usd0')}
          </div>
          <div class="kpi-card_delta">
            <span class="{all_kpis[0].adr_budget_var>= 0 ? 'text-positive' : 'text-negative'}"> {all_kpis[0].adr_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].adr_budget_var, 'usd0')} vs PY</span>
          </div>
        </div>
      </div>
      <div class="kpi-card_sub-metric">
        <div class="kpi-card_label is-secondary">REVPAR</div>
        <div class="w-layout-vflex kpi-card_metric-wrapper">
          <div class="kpi-card_metric is-secondary">
            {fmt(all_kpis[0].revpar_budget,'usd0')}
          </div>
          <div class="kpi-card_delta">
            <span class="{all_kpis[0].revpar_budget_var>= 0? 'text-positive' : 'text-negative'}"> {all_kpis[0].revpar_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].revpar_budget_var, 'usd0')} vs PY </span>
          </div>
        </div>
      </div>
    </div>
  </div>
  <div class="w-layout-vflex kpi-card_right">
    <div class="kpi-card_chart-wrapper is-chart-1">
      <div class="kpi-card_chart is-donut-chart">
        <ECharts config={{
          series: [{
          type: 'pie' ,
          radius: ['55%', '85%' ],
          avoidLabelOverlap: false,
          label: {
          show: true,
          position: 'center' ,
          formatter: `{value|${fmt(all_kpis[0].budget_reach_amount, 'usd0' )}}\n{label|REVENUE REACH}`,
          rich: {
          value: { fontSize: 24, fontWeight: 300, color: '#163666' , fontFamily: 'Supreme' },
          label: { fontSize: 16, fontWeight: 'bold' , color: '#163666' , fontFamily: 'Khand' , padding: [5, 0] }
          }
          },
          data: [
          { value: all_kpis[0].budget_reach_amount, itemStyle: { color: '#163666' } },
          { value: (all_kpis[0].rev_budget - all_kpis[0].budget_reach_amount), itemStyle: { color: '#71c9c5' } }
          ]
          }]
          }} />
      </div>
    </div>
    <div class="kpi-card_chart-wrapper is-chart-2">
      <div class="kpi-card_chart is-bar-chart">
        <BarChart
            data={daily_ticks}
            x=stay_date
            y="Budgeted Rooms"
            fillColor="light-green"
            yAxisLabels=false
            xAxisLabels=false
            yBaseline=false
            xBaseline=false
            xGridlines=false
            yGridlines=false
            barWidth={1}
            chartAreaHeight={80}
            echartsOptions={{ backgroundColor: 'transparent' }}
        /> 
      </div>
    </div>
  </div>
</div>
</div>

