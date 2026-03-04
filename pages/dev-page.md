<!-- @format -->

<style>
:global(.card) {
  border-radius: var(--sm-card-radius);
}
:global(.h1) {
  color: var(--primary) !important;
  font-family: var(--font-headline) !important;
  font-size: var(--h1-font-size) !important;
  font-weight: var(--h1-font-weight) !important;
  letter-spacing: var(--h1-letter-spacing) !important;
  line-height: var(--h1-line-height) !important;
  text-transform: uppercase !important;
  text-wrap: balance !important;
}

:global(.is-color-2) {
  background-color: var(--color-2) !important;
  color: var(--color-2-inverse) !important;
}

  :global(.evidence-chart text) {
    font-family: var(--font-headline) !important;
    font-weight: bold;
    font-size: 10px;
    fill: var(--primary);
  }
.container {
  overflow: hidden;
  margin-top: 4rem;
  margin-bottom: 4rem;
}

.monthly-metric-wrapper {
   width: 200px;
}


.kpi-metric-wrapper {
   width: 100px;
  justify-content: flex-end;
  align-items: center;
}
    .tag.is-color-7 {
        background-color: var(--color-7);
        border-color: var(--color-7);
        border-style: solid;
        border-width: 4px;
        color: var(--color-7-inverse);
        font-family: var(--tags-tag-font);
        font-size: var(--text-size-sm);
        font-weight: var(--tags-font-weight);
        letter-spacing: 0.025em;
        line-height: var(--tags-line-height);
        padding-bottom: var(--tags-padding-bottom);
        padding-left: var(--tags-padding-left-right);
        padding-right: var(--tags-padding-left-right);
        padding-top: var(--tags-padding-top);
        text-transform: uppercase;
        transform: rotate(-1deg);
}

.kpi-card {
  background: white;
  border-radius: var(--radius-sm-radius);
  border: 1px solid var(--primary);
  padding: 1.5rem 2rem;
  display: grid;
  grid-auto-columns: 1fr;
  grid-template-columns: 1fr 1fr;
  grid-template-rows: auto auto auto;
  width: 500px;
  gap: 16px;
  position: relative;
  box-shadow: 
    var(--primary) 0.5px 0.5px 0px, 
    var(--primary) 1.5px 1.5px, 
    var(--primary) 1px 1px 0px, 
    var(--primary) 2.5px 2.5px, 
    var(--primary) 2px 2px 0px, 
    var(--primary) 3.5px 3.5px, 
    var(--primary) 3px 3px 0px, 
    var(--primary) 4.5px 4.5px, 
    var(--primary) 4px 4px 0px, 
    var(--primary) 5.5px 5.5px,
    var(--primary) 5px 5px 0px; 
}
.card {
  align-items: center;
  border-color: var(--primary);
  border-radius: var(--radius-sm-radius);
  border-style: solid;
  border-width: 1px;
  box-shadow: 
  var(--primary) 0.5px 0.5px 0px, 
  var(--primary) 1.5px 1.5px, 
  var(--primary) 1px 1px 0px, 
  var(--primary) 2.5px 2.5px, 
  var(--primary) 2px 2px 0px, 
  var(--primary) 3.5px 3.5px, 
  var(--primary) 3px 3px 0px, 
  var(--primary) 4.5px 4.5px, 
  var(--primary) 4px 4px 0px, 
  var(--primary) 5.5px 5.5px,
  var(--primary) 5px 5px 0px;
  justify-content: center;
  padding: 1.5rem 2rem;
}
.card.shadow-primary {
  align-items: center;
  justify-content: center;
  box-shadow:
    .5px .5px 0 var(--primary),
    1px 1px 0 var(--primary),
    1.5px 1.5px 0 var(--primary),
    2px 2px 0 var(--primary),
    2.5px 2.5px 0 var(--primary),
    3px 3px 0 var(--primary),
    3.5px 3.5px 0 var(--primary),
    4px 4px 0 var(--primary),
    4.5px 4.5px 0 var(--primary),
    5px 5px 0 var(--primary),
    5.5px 5.5px 0 var(--primary);
}

.kpi-left {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
  grid-column: 1;
  grid-row: 1;
}
.kpi-middle{
    place-self: center;
    grid-column: 1;
    grid-row: 2;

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

.kpi-right-bottom :global(.evidence-chart) {
  height: 90px;
}


.kpi-top {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
}

.kpi-bottom {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 12px;
  width: 100%;
  grid-column: 1;
  grid-row: 3;
  align-self: end;
}

.month-card {
  width: 75%;
  min-width: 640px;
  max-width: 1100px;
  border: 1px solid var(--primary);
  border-radius: var(--radius-sm-radius);
  background: white;
  padding: 1.5rem 2rem;
  box-shadow: 
    var(--primary) 0.5px 0.5px 0px, 
    var(--primary) 1.5px 1.5px, 
    var(--primary) 1px 1px 0px, 
    var(--primary) 2.5px 2.5px, 
    var(--primary) 2px 2px 0px, 
    var(--primary) 3.5px 3.5px, 
    var(--primary) 3px 3px 0px, 
    var(--primary) 4.5px 4.5px, 
    var(--primary) 4px 4px 0px, 
    var(--primary) 5.5px 5.5px,
    var(--primary) 5px 5px 0px; 
    height: 275px;
    width: 100%; 
}


.month-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr)) 2fr;
  column-gap: 16px;
  row-gap: 0px;
  width: 100%;
  align-items: start;
}

.unset-text-transform {
  text-transform: unset;
}

.month-revenue {
  text-align: right;
}

.month-metric-label,
.kpi-label {
  color: var(--primary);
  font-family: var(--font-headline);
  font-weight: var(--h1-font-weight);
  line-height: 1.25;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  font-size: .85rem;
  color: var(--primary)
}

.month-metric-value,
.month-metric ,
.kpi-value {
  font-family: var(--font-base);
  font-size: 1.25rem;
  line-height: 1.5;
  color: var(--primary);
}


.kpi-sub {
  font-size: 12px;
  color: #555;
}

.kpi-delta {
  font-size: 12px;
  border: var(--tw-border-opacity);
  font-family: system-ui;
  color: hsl(var(--twc-negative) / var(--twc-negative-opacity, var(--tw-text-opacity)));
  line-height: 1.5;
  text-transform: revert !important;
}

.month-rev-label {
  color: var(--primary) !important;
  font-family: var(--font-headline) !important;
  font-weight: var(--h3-font-weight) !important;
  letter-spacing: var(--h3-letter-spacing) !important;
  line-height: .95;
  text-transform: uppercase !important;
  font-size: 4rem;
  font-weight: 700;
  margin: 2px 0 0;
  padding-bottom: 0;
  padding-right: 1rem;
  text-align:right;
}

.month-title {
  color: var(--primary) !important;
  font-family: var(--font-headline) !important;
  font-weight: var(--h1-font-weight) !important;
  letter-spacing: var(--h1-letter-spacing) !important;
  line-height: .95;
  text-transform: uppercase;
  font-size: 5rem;
  font-weight: 700;
  display: flex;
  justify-content: flex-start;
  align-items: flex-end;
  padding-top: 0;
}

.month-card-header {
  margin-bottom: 0;
  align-items: start;
}

.month-grid {
  margin-top: 0;
}




.kpi-budget-title {
  color: var(--primary) !important;
  font-family: var(--font-headline) !important;
  font-weight: var(--h1-font-weight) !important;
  letter-spacing: var(--h1-letter-spacing) !important;
  line-height: .95;
  text-transform: uppercase !important;
  font-size: 4rem;
  font-weight: 700;
  margin: 2px 0 0;
  padding-top: .5rem;

}

.month-revenue-value,
.kpi-budget-value {
  font-family: var(--font-base);
  font-weight: 400;
  font-size: 3rem;
  line-height: .9;
  letter-spacing: -.0125rem;
  color: var(--primary);
  padding-bottom: 1rem;
  margin: 4px 0 0;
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
FROM vw_pace_property_current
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

<h4>Key Metrics</h4>

```sql all_kpis

WITH seg_totals AS (
    SELECT
        sum(rooms_otb) as rooms_otb,
        sum(rev_otb) as rev_otb,
        sum(rooms_ly_actual) as rooms_ly_actual,
        sum(rev_ly_actual) as rev_ly_actual,
    coalesce(sum(rev_budget), 0) as rev_budget,
        sum(rooms_budget) as rooms_budget
    FROM vw_pace_property_current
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
    seg_totals.rooms_ly_actual as rooms_py,
    seg_totals.rev_ly_actual as revenue_py,
    -- Budget & Capacity
    seg_totals.rev_budget as rev_budget,
    seg_totals.rooms_budget as rooms_budget,
    cap_totals.available_rooms as capacity,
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

<BarChart
data={gauge_viz}
x=label
y=value
series=category
swapXY=true
stacked=true
colorScale={['#002C5F', '#e5e7eb']}
title="Revenue Pace to Budget"
/>

<div style="text-align: center; margin-top: -15px;"> "{fmt(all_kpis[0].budget_remaining, 'usd0k')} Reach to Budget" </div>

```sql daily_ticks
SELECT
    stay_date,
    rooms_budget as "rooms_budget",
    (rev_budget / nullif(rev_budget, 0)) as "ADR",
    rev_budget as "Budgeted Revenue"
FROM vw_pace_segment_current
WHERE property_name = '${inputs.selected_hotel.value}'
  AND date_part('year', stay_date) = COALESCE(${inputs.selected_year}, ${current_period[0].current_year})
  AND date_part('month', stay_date) = COALESCE(${inputs.selected_month}, ${current_period[0].current_month})
ORDER BY 1
```

```sql month_name
SELECT
  CASE COALESCE(${inputs.selected_month}, ${current_period[0].current_month})
    WHEN 1 THEN 'January'
    WHEN 2 THEN 'February'
    WHEN 3 THEN 'March'
    WHEN 4 THEN 'April'
    WHEN 5 THEN 'May'
    WHEN 6 THEN 'June'
    WHEN 7 THEN 'July'
    WHEN 8 THEN 'August'
    WHEN 9 THEN 'September'
    WHEN 10 THEN 'October'
    WHEN 11 THEN 'November'
    WHEN 12 THEN 'December'
  END AS month_name
```

```sql month_kpis
WITH seg_totals AS (
    SELECT
        sum(rooms_otb) as rooms_otb,
        sum(rev_otb) as rev_otb,
        sum(rooms_ly_actual) as rooms_ly_actual,
        sum(rev_ly_actual) as rev_ly_actual
    FROM vw_pace_property_current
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
    seg_totals.rooms_otb as rooms_otb,
    seg_totals.rev_otb as rev_otb,
    (seg_totals.rooms_otb / nullif(cap_totals.available_rooms, 0)) as occ_cy,
    (seg_totals.rev_otb / nullif(seg_totals.rooms_otb, 0)) as adr_cy,
    (seg_totals.rev_otb / nullif(cap_totals.available_rooms, 0)) as revpar_cy,
    (seg_totals.rooms_ly_actual / nullif(cap_totals.available_rooms, 0)) as occ_py,
    (seg_totals.rev_ly_actual / nullif(seg_totals.rooms_ly_actual, 0)) as adr_py,
    (seg_totals.rev_ly_actual / nullif(cap_totals.available_rooms, 0)) as revpar_py,
    (seg_totals.rooms_otb - seg_totals.rooms_ly_actual) as rooms_var,
    (seg_totals.rev_otb - seg_totals.rev_ly_actual) as revenue_var,
    ((seg_totals.rooms_otb / nullif(cap_totals.available_rooms, 0)) - (seg_totals.rooms_ly_actual / nullif(cap_totals.available_rooms, 0))) as occ_var,
    ((seg_totals.rev_otb / nullif(seg_totals.rooms_otb, 0)) - (seg_totals.rev_ly_actual / nullif(seg_totals.rooms_ly_actual, 0))) as adr_var,
    ((seg_totals.rev_otb / nullif(cap_totals.available_rooms, 0)) - (seg_totals.rev_ly_actual / nullif(cap_totals.available_rooms, 0))) as revpar_var
FROM seg_totals
CROSS JOIN cap_totals
```

<container>
  <div class="kpi-card" style="{`--pct: ${Math.max(0, Math.min(1, all_kpis[0].budget_reach_pct || 0))};`}">
    <div class="kpi-left">
      <div class="kpi-metric-wrapper">
        <div class="kpi-label">Occupancy</div>
        <div class="kpi-value">{fmt(all_kpis[0].occ_budget, 'pct1')}</div>
        <div class="kpi-delta">
          <span class="{all_kpis[0].occ_budget_var>= 0 ? 'text-positive' : 'text-negative'}" > {all_kpis[0].occ_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].occ_budget_var, 'pct1')} vs PY </span>
        </div>
      </div>
      <div class="kpi-metric-wrapper">
        <div class="kpi-label">Rooms</div>
        <div class="kpi-value">{fmt(all_kpis[0].rooms_budget, 'num0')}</div>
        <div class="kpi-delta">
          <span class="{all_kpis[0].rooms_budget_var>= 0 ? 'text-positive' : 'text-negative'}" > {all_kpis[0].rooms_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].rooms_budget_var, 'num0')} vs PY </span>
        </div>
      </div>
    </div>
    <div class="kpi-right-top">
      <div class="ring">
        <div class="ring-inner">
          <div class="ring-metric-wrapper">
            <div class="ring-value">{fmt(all_kpis[0].budget_reach_amount, 'usd0')}</div>
            <div class="ring-label">Revenue Reach</div>
          </div>
        </div>
      </div>
    </div>
    <div class="kpi-right-bottom">
      <BarChart 
          data={daily_ticks} 
          x=stay_date
          y="rooms_budget" 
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
    <div class="kpi-middle">
      <div class="kpi-budget-title">Budget</div>
      <div class="kpi-budget-value">{fmt(all_kpis[0].rev_budget, 'usd0')}</div>
      <div class="kpi-delta">
        <span class="{all_kpis[0].revenue_budget_var <= 0?'text-positive':'text-negative' }" > {all_kpis[0].revenue_budget_var <= 0 ?'▲':'▼' } {fmt(all_kpis[0].revenue_budget_var * -1,'usd0k')} vs Budget
        </span>
      </div>

    </div>
    <div class="kpi-bottom">
      <div class="kpi-metric-wrapper">
        <div class="kpi-label">ADR</div>
        <div class="kpi-value">{fmt(all_kpis[0].adr_budget, 'usd0')}</div>
        <div class="kpi-delta">
          <span class="{all_kpis[0].adr_budget_var>= 0 ? 'text-positive' : 'text-negative'}" > {all_kpis[0].adr_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].adr_budget_var, 'usd0')} vs PY
          </span>
        </div>
      </div>
      <div class="kpi-metric-wrapper">
        <div class="kpi-label">RevPAR</div>
        <div class="kpi-value">{fmt(all_kpis[0].revpar_budget,'usd0')}</div>
        <div class="kpi-delta">
          <span class="{all_kpis[0].revpar_budget_var>= 0? 'text-positive' : 'text-negative'}" > {all_kpis[0].revpar_budget_var >= 0 ? '▲' : '▼'} {fmt(all_kpis[0].revpar_budget_var, 'usd0')} vs PY </span>
        </div>
      </div>
    </div>

  </div>
</container>

<container>
<div class="month-card">
  <div class="month-card-header">
    <div class="month-title">{month_name[0].month_name}</div>
    <div class="month-rev-label" style="text-align:right">Revenue</div>
  </div>
  <div class="month-grid">
    <div class="month-metric">
      <div class="month-metric-label">Occupancy</div>
      <div class="month-metric-value">{fmt(month_kpis[0].occ_cy, 'pct1')}</div>
      <div class="kpi-delta">
        <span class={month_kpis[0].occ_var >= 0 ? 'text-positive' : 'text-negative'}>
          {month_kpis[0].occ_var >= 0 ? '▲' : '▼'} {fmt(month_kpis[0].occ_var, 'pct1')} vs STLY
        </span>
      </div>
    </div>
    <div class="month-metric monthly-metric-wrapper">
      <div class="month-metric-label">Rooms</div>
      <div class="month-metric-value">{fmt(month_kpis[0].rooms_otb, 'num0')}</div>
      <div class="kpi-delta">
        <span class={month_kpis[0].rooms_var >= 0 ? 'text-positive' : 'text-negative'}>
          {month_kpis[0].rooms_var >= 0 ? '▲' : '▼'} {fmt(month_kpis[0].rooms_var, 'num0')} vs STLY
        </span>
      </div>
    </div>
    <div class="month-metric monthly-metric-wrapper">
      <div class="month-metric-label">ADR</div>
      <div class="month-metric-value">{fmt(month_kpis[0].adr_cy, 'usd0')}</div>
      <div class="kpi-delta">
        <span class={month_kpis[0].adr_var >= 0 ? 'text-positive' : 'text-negative'}>
          {month_kpis[0].adr_var >= 0 ? '▲' : '▼'} {fmt(month_kpis[0].adr_var, 'usd0')} vs STLY
        </span>
      </div>
    </div>
    <div class="month-metric monthly-metric-wrapper">
      <div class="month-metric-label">RevPAR</div>
      <div class="month-metric-value">{fmt(month_kpis[0].revpar_cy, 'usd0')}</div>
      <div class="kpi-delta">
        <span class={month_kpis[0].revpar_var >= 0 ? 'text-positive' : 'text-negative'}>
          {month_kpis[0].revpar_var >= 0 ? '▲' : '▼'} {fmt(month_kpis[0].revpar_var, 'usd0')} vs STLY
        </span>
      </div>
    </div>
    <div class="month-revenue monthly-metric-wrapper">
      <div class="month-revenue-value">{fmt(month_kpis[0].rev_otb, 'usd0')}</div>
      <div class="kpi-delta" style="text-align:right">
        <span class={month_kpis[0].revenue_var >= 0 ? 'text-positive' : 'text-negative'}>
          {month_kpis[0].revenue_var >= 0 ? '▲' : '▼'} {fmt(month_kpis[0].revenue_var, 'usd0')} vs STLY
        </span>
      </div>
    </div>
  </div>
</div>
</container>
