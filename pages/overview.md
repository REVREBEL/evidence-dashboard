---
title: Overview
---

<!-- @format -->

<style>

.kpi-card {
  background: white;
  border-radius: var(--radius-sm-radius);
  border: 1px solid var(--primary);
  padding: 1.5rem 2rem;
  display: grid;
  grid-auto-columns: 1fr;
  grid-template-columns: 1fr 1fr;
  grid-template-rows: auto auto auto;
  gap: 16px;
  position: relative;
}

</style>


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
    primary_metric_fmt="usd_whole"
    primary_metric_var="revenue_var"
    primary_metric_var_fmt="usd_whole_var"
    
    metric1_value="occ_cy"
    metric1_fmt="pct"
    metric1_var="occ_var"
    metric1_var_fmt="pct_var"
    
    metric2_value="rooms_cy"
    metric2_fmt="num_whole"
    metric2_var="rooms_var"
    metric2_var_fmt="num_whole_var"
    
    metric3_value="adr_cy"
    metric3_fmt="usd"
    metric3_var="adr_var"
    metric3_var_fmt="usd_var"
    
    metric4_value="revpar_cy"
    metric4_fmt="usd"
    metric4_var="revpar_var"
    metric4_var_fmt="usd_var"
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

## Revenue by Segment

<BarChart 
    data={revenue_by_segment} 
    x=segment_group 
    y=total_revenue 
    fmt=usd
    title="Revenue On The Books by Segment Group"
    swapXY={true}
/>
