<style>
:global(.card) {
  border-radius: var(--sm-card-radius);
}
:global(.h1) {
  color: var(--primary) !important;
  font-family: var(--font-headline) !important;
  font-size: var(--h1-font-size) !important;
  font-weight: var(--h-font-weight) !important;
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

</style>

<h4> Key Metrics</h4> 

```sql current_period
select 
    date_part('year', current_date) as current_year,
    date_part('month', current_date) as current_month
```

```sql years
SELECT DISTINCT date_part('year', stay_date) AS year_val
FROM vw_segment_current_snapshot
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

# Hotel Pace Performance





```sql properties
select distinct property_name from vw_segment_current_snapshot
```

<Dropdown name=selected_hotel data={properties} value=property_name title="Select Hotel" />

```sql filtered_data
select 
    stay_date,
    sum(rooms_otb) as rooms,
    sum(rev_otb) as revenue
from vw_segment_current_snapshot
where property_name = '${inputs.selected_hotel.value}'
  
  -- Year logic (working)
  and date_part('year', stay_date) = COALESCE(${inputs.selected_year}, ${current_period[0].current_year})
  
  -- Month logic (single select)
  and date_part('month', stay_date) = COALESCE(${inputs.selected_month}, ${current_period[0].current_month})
group by 1
order by 1

```




<h4> Revenue Pace by Stay Date </h4> 

<LineChart data={filtered_data} x=stay_date y=revenue yAxisTitle="Revenue ($)" title="Revenue OTB Curve" />

<h4> Room Type Performance </h4>

<div class="text-primary uppercase">
<DataTable data={filtered_data} class="text-primary uppercase"> 
<Column id=stay_date title="Date" /> 
<Column id=rooms title="Rooms" /> 
<Column  id=revenue title="Revenue" fmt=usd /> 
</DataTable>
</div>


```sql daily_pace

SELECT
  s.stay_date,
  CAST(strftime(s.stay_date, '%d') AS int) AS day_num,
  CASE
    WHEN dayofweek(s.stay_date) IN (5, 6) THEN concat('Weekend-', s.segment_group)
    WHEN dayofweek(s.stay_date) IN (2, 3) THEN concat('Midweek-', s.segment_group)
    ELSE concat('Other-', s.segment_group)
  END AS color_series,
  sum(s.rooms_otb) AS rooms,
  (sum(s.rooms_otb) / NULLIF(MAX(cap.physical_capacity), 0)) * 100 AS occ_pct
 FROM vw_segment_current_snapshot s
 LEFT JOIN vw_property_current_snapshot cap 
    ON s.stay_date = cap.stay_date 
    AND s.property_name = cap.property_name
 WHERE s.property_name = '${inputs.selected_hotel.value}'
  
  /* Use COALESCE to handle the default directly in the database */
  AND date_part('year', s.stay_date) = COALESCE(${inputs.selected_year}, ${current_period[0].current_year})
  
  /* Month filter (single select) */
  AND date_part('month', s.stay_date) = COALESCE(${inputs.selected_month}, ${current_period[0].current_month})

GROUP BY 1, 2, 3
ORDER BY 1

```


<BarChart 
    data={daily_pace} 
    x=day_num 
    y=rooms 
    series=color_series
    stacked=true
    label=occ_pct
    labelFmt="#'%' "
    title="Daily Occupancy & Segment Mix"
/>
