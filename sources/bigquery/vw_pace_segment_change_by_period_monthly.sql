

-- IMPORTANT: DECLAREs must be the first statements in the script.

DECLARE src_table STRING DEFAULT 'devrebel-big-query-database.dev_hotel_analytics.snap_pace_segment';
DECLARE map_table STRING DEFAULT 'devrebel-big-query-database.dev_hotel_analytics.dim_segment_mapping';

DECLARE tgt_table STRING DEFAULT 'devrebel-big-query-database.dev_hotel_analytics.vw_pace_segment_change_by_period_monthly';

DECLARE segments ARRAY<STRING>;
DECLARE pivot_cols STRING;

-- 1) Pull distinct segments (dynamic)
EXECUTE IMMEDIATE FORMAT("""
  SELECT ARRAY_AGG(DISTINCT segment ORDER BY segment)
  FROM `%s`
""", src_table)
INTO segments;

-- 2) Build pivoted columns for metrics + deltas
SET pivot_cols = (
  SELECT STRING_AGG(col_expr, ",\n  " ORDER BY metric_order, seg)
  FROM (
    SELECT
      seg,
      metric_order,
      FORMAT(
        "SUM(IF(segment = '%s', %s, %s)) AS %s__%s",
        seg,
        metric_col,
        zero_literal,
        metric_alias,
        LOWER(REGEXP_REPLACE(seg, r'[^a-zA-Z0-9]+', '_'))
      ) AS col_expr
    FROM UNNEST(segments) AS seg
    CROSS JOIN

(
  -- =========================
  -- CURRENT METRICS
  -- =========================
  SELECT  1 AS metric_order, 'rooms_otb'                   AS metric_col, 'rooms_otb'                   AS metric_alias, '0'   AS zero_literal UNION ALL
  SELECT  2,                 'rooms_stly',                               'rooms_stly',                               '0'                  UNION ALL
  SELECT  3,                 'rooms_st2y',                               'rooms_st2y',                               '0'                  UNION ALL
  SELECT  4,                 'rooms_ly_actual',                          'rooms_ly_actual',                          '0'                  UNION ALL
  SELECT  5,                 'rooms_forecast',                           'rooms_forecast',                           '0'                  UNION ALL
  SELECT  6,                 'rev_otb',                                  'rev_otb',                                  '0.0'                UNION ALL
  SELECT  7,                 'rev_stly',                                 'rev_stly',                                 '0.0'                UNION ALL
  SELECT  8,                 'rev_st2y',                                 'rev_st2y',                                 '0.0'                UNION ALL
  SELECT  9,                 'rev_ly_actual',                            'rev_ly_actual',                            '0.0'                UNION ALL
  SELECT 10,                 'rev_forecast',                             'rev_forecast',                             '0.0'                UNION ALL
  SELECT 11,                 'cancelled_rooms',                          'cancelled_rooms',                          '0'                  UNION ALL
  SELECT 12,                 'cancelled_rooms_ly_actual',                'cancelled_rooms_ly_actual',                '0'                  UNION ALL
  SELECT 13,                 'rooms_budget',                             'rooms_budget',                             '0'                  UNION ALL
  SELECT 14,                 'rev_budget',                               'rev_budget',                               '0.0'                UNION ALL
  SELECT 15,                 'noshow_rooms',                             'noshow_rooms',                             '0'                  UNION ALL
  SELECT 16,                 'noshow_rooms_ly_actual',                   'noshow_rooms_ly_actual',                   '0.0'                UNION ALL

  -- =========================
  -- CHANGE METRICS (ROOMS OTB)
  -- =========================
  SELECT 101, 'rooms_otb_change_1_day',   'rooms_otb_chg_1',    '0'   UNION ALL
  SELECT 102, 'rooms_otb_change_3_day',   'rooms_otb_chg_3',    '0'   UNION ALL
  SELECT 103, 'rooms_otb_change_7_day',   'rooms_otb_chg_7',    '0'   UNION ALL
  SELECT 104, 'rooms_otb_change_14_day',  'rooms_otb_chg_14',   '0'   UNION ALL
  SELECT 105, 'rooms_otb_change_21_day',  'rooms_otb_chg_21',   '0'   UNION ALL
  SELECT 106, 'rooms_otb_change_30_day',  'rooms_otb_chg_30',   '0'   UNION ALL
  SELECT 107, 'rooms_otb_change_60_day',  'rooms_otb_chg_60',   '0'   UNION ALL
  SELECT 108, 'rooms_otb_change_90_day',  'rooms_otb_chg_90',   '0'   UNION ALL
  SELECT 109, 'rooms_otb_change_120_day', 'rooms_otb_chg_120',  '0'   UNION ALL

  -- =========================
  -- CHANGE METRICS (ROOMS STLY)
  -- =========================
  SELECT 111, 'rooms_stly_change_1_day',   'rooms_stly_chg_1',   '0'  UNION ALL
  SELECT 112, 'rooms_stly_change_3_day',   'rooms_stly_chg_3',   '0'  UNION ALL
  SELECT 113, 'rooms_stly_change_7_day',   'rooms_stly_chg_7',   '0'  UNION ALL
  SELECT 114, 'rooms_stly_change_14_day',  'rooms_stly_chg_14',  '0'  UNION ALL
  SELECT 115, 'rooms_stly_change_21_day',  'rooms_stly_chg_21',  '0'  UNION ALL
  SELECT 116, 'rooms_stly_change_30_day',  'rooms_stly_chg_30',  '0'  UNION ALL
  SELECT 117, 'rooms_stly_change_60_day',  'rooms_stly_chg_60',  '0'  UNION ALL
  SELECT 118, 'rooms_stly_change_90_day',  'rooms_stly_chg_90',  '0'  UNION ALL
  SELECT 119, 'rooms_stly_change_120_day', 'rooms_stly_chg_120', '0'  UNION ALL

  -- =========================
  -- CHANGE METRICS (ROOMS ST2Y)
  -- =========================
  SELECT 121, 'rooms_st2y_change_1_day',   'rooms_st2y_chg_1',   '0'  UNION ALL
  SELECT 122, 'rooms_st2y_change_3_day',   'rooms_st2y_chg_3',   '0'  UNION ALL
  SELECT 123, 'rooms_st2y_change_7_day',   'rooms_st2y_chg_7',   '0'  UNION ALL
  SELECT 124, 'rooms_st2y_change_14_day',  'rooms_st2y_chg_14',  '0'  UNION ALL
  SELECT 125, 'rooms_st2y_change_21_day',  'rooms_st2y_chg_21',  '0'  UNION ALL
  SELECT 126, 'rooms_st2y_change_30_day',  'rooms_st2y_chg_30',  '0'  UNION ALL
  SELECT 127, 'rooms_st2y_change_60_day',  'rooms_st2y_chg_60',  '0'  UNION ALL
  SELECT 128, 'rooms_st2y_change_90_day',  'rooms_st2y_chg_90',  '0'  UNION ALL
  SELECT 129, 'rooms_st2y_change_120_day', 'rooms_st2y_chg_120', '0'  UNION ALL

  -- =========================
  -- CHANGE METRICS (ROOMS LY ACTUAL)
  -- =========================
  SELECT 131, 'rooms_ly_actual_change_1_day',   'rooms_ly_chg_1',    '0' UNION ALL
  SELECT 132, 'rooms_ly_actual_change_3_day',   'rooms_ly_chg_3',    '0' UNION ALL
  SELECT 133, 'rooms_ly_actual_change_7_day',   'rooms_ly_chg_7',    '0' UNION ALL
  SELECT 134, 'rooms_ly_actual_change_14_day',  'rooms_ly_chg_14',   '0' UNION ALL
  SELECT 135, 'rooms_ly_actual_change_21_day',  'rooms_ly_chg_21',   '0' UNION ALL
  SELECT 136, 'rooms_ly_actual_change_30_day',  'rooms_ly_chg_30',   '0' UNION ALL
  SELECT 137, 'rooms_ly_actual_change_60_day',  'rooms_ly_chg_60',   '0' UNION ALL
  SELECT 138, 'rooms_ly_actual_change_90_day',  'rooms_ly_chg_90',   '0' UNION ALL
  SELECT 139, 'rooms_ly_actual_change_120_day', 'rooms_ly_chg_120',  '0' UNION ALL

  -- =========================
  -- CHANGE METRICS (ROOMS FORECAST)
  -- =========================
  SELECT 141, 'rooms_forecast_change_1_day',   'rooms_fcst_chg_1',    '0' UNION ALL
  SELECT 142, 'rooms_forecast_change_3_day',   'rooms_fcst_chg_3',    '0' UNION ALL
  SELECT 143, 'rooms_forecast_change_7_day',   'rooms_fcst_chg_7',    '0' UNION ALL
  SELECT 144, 'rooms_forecast_change_14_day',  'rooms_fcst_chg_14',   '0' UNION ALL
  SELECT 145, 'rooms_forecast_change_21_day',  'rooms_fcst_chg_21',   '0' UNION ALL
  SELECT 146, 'rooms_forecast_change_30_day',  'rooms_fcst_chg_30',   '0' UNION ALL
  SELECT 147, 'rooms_forecast_change_60_day',  'rooms_fcst_chg_60',   '0' UNION ALL
  SELECT 148, 'rooms_forecast_change_90_day',  'rooms_fcst_chg_90',   '0' UNION ALL
  SELECT 149, 'rooms_forecast_change_120_day', 'rooms_fcst_chg_120',  '0' UNION ALL

  -- =========================
  -- CHANGE METRICS (REV OTB)
  -- =========================
  SELECT 201, 'rev_otb_change_1_day',   'rev_otb_chg_1',    '0.0' UNION ALL
  SELECT 202, 'rev_otb_change_3_day',   'rev_otb_chg_3',    '0.0' UNION ALL
  SELECT 203, 'rev_otb_change_7_day',   'rev_otb_chg_7',    '0.0' UNION ALL
  SELECT 204, 'rev_otb_change_14_day',  'rev_otb_chg_14',   '0.0' UNION ALL
  SELECT 205, 'rev_otb_change_21_day',  'rev_otb_chg_21',   '0.0' UNION ALL
  SELECT 206, 'rev_otb_change_30_day',  'rev_otb_chg_30',   '0.0' UNION ALL
  SELECT 207, 'rev_otb_change_60_day',  'rev_otb_chg_60',   '0.0' UNION ALL
  SELECT 208, 'rev_otb_change_90_day',  'rev_otb_chg_90',   '0.0' UNION ALL
  SELECT 209, 'rev_otb_change_120_day', 'rev_otb_chg_120',  '0.0' UNION ALL

  -- =========================
  -- CHANGE METRICS (REV STLY)
  -- =========================
  SELECT 211, 'rev_stly_change_1_day',   'rev_stly_chg_1',   '0.0' UNION ALL
  SELECT 212, 'rev_stly_change_3_day',   'rev_stly_chg_3',   '0.0' UNION ALL
  SELECT 213, 'rev_stly_change_7_day',   'rev_stly_chg_7',   '0.0' UNION ALL
  SELECT 214, 'rev_stly_change_14_day',  'rev_stly_chg_14',  '0.0' UNION ALL
  SELECT 215, 'rev_stly_change_21_day',  'rev_stly_chg_21',  '0.0' UNION ALL
  SELECT 216, 'rev_stly_change_30_day',  'rev_stly_chg_30',  '0.0' UNION ALL
  SELECT 217, 'rev_stly_change_60_day',  'rev_stly_chg_60',  '0.0' UNION ALL
  SELECT 218, 'rev_stly_change_90_day',  'rev_stly_chg_90',  '0.0' UNION ALL
  SELECT 219, 'rev_stly_change_120_day', 'rev_stly_chg_120', '0.0' UNION ALL

  -- =========================
  -- CHANGE METRICS (REV ST2Y)
  -- =========================
  SELECT 221, 'rev_st2y_change_1_day',   'rev_st2y_chg_1',   '0.0' UNION ALL
  SELECT 222, 'rev_st2y_change_3_day',   'rev_st2y_chg_3',   '0.0' UNION ALL
  SELECT 223, 'rev_st2y_change_7_day',   'rev_st2y_chg_7',   '0.0' UNION ALL
  SELECT 224, 'rev_st2y_change_14_day',  'rev_st2y_chg_14',  '0.0' UNION ALL
  SELECT 225, 'rev_st2y_change_21_day',  'rev_st2y_chg_21',  '0.0' UNION ALL
  SELECT 226, 'rev_st2y_change_30_day',  'rev_st2y_chg_30',  '0.0' UNION ALL
  SELECT 227, 'rev_st2y_change_60_day',  'rev_st2y_chg_60',  '0.0' UNION ALL
  SELECT 228, 'rev_st2y_change_90_day',  'rev_st2y_chg_90',  '0.0' UNION ALL
  SELECT 229, 'rev_st2y_change_120_day', 'rev_st2y_chg_120', '0.0' UNION ALL

  -- =========================
  -- CHANGE METRICS (REV LY ACTUAL)
  -- =========================
  SELECT 231, 'rev_ly_actual_change_1_day',   'rev_ly_chg_1',   '0.0' UNION ALL
  SELECT 232, 'rev_ly_actual_change_3_day',   'rev_ly_chg_3',   '0.0' UNION ALL
  SELECT 233, 'rev_ly_actual_change_7_day',   'rev_ly_chg_7',   '0.0' UNION ALL
  SELECT 234, 'rev_ly_actual_change_14_day',  'rev_ly_chg_14',  '0.0' UNION ALL
  SELECT 235, 'rev_ly_actual_change_21_day',  'rev_ly_chg_21',  '0.0' UNION ALL
  SELECT 236, 'rev_ly_actual_change_30_day',  'rev_ly_chg_30',  '0.0' UNION ALL
  SELECT 237, 'rev_ly_actual_change_60_day',  'rev_ly_chg_60',  '0.0' UNION ALL
  SELECT 238, 'rev_ly_actual_change_90_day',  'rev_ly_chg_90',  '0.0' UNION ALL
  SELECT 239, 'rev_ly_actual_change_120_day', 'rev_ly_chg_120', '0.0' UNION ALL

  -- =========================
  -- CHANGE METRICS (REV FORECAST)
  -- =========================
  SELECT 241, 'rev_forecast_change_1_day',   'rev_fcst_chg_1',   '0.0' UNION ALL
  SELECT 242, 'rev_forecast_change_3_day',   'rev_fcst_chg_3',   '0.0' UNION ALL
  SELECT 243, 'rev_forecast_change_7_day',   'rev_fcst_chg_7',   '0.0' UNION ALL
  SELECT 244, 'rev_forecast_change_14_day',  'rev_fcst_chg_14',  '0.0' UNION ALL
  SELECT 245, 'rev_forecast_change_21_day',  'rev_fcst_chg_21',  '0.0' UNION ALL
  SELECT 246, 'rev_forecast_change_30_day',  'rev_fcst_chg_30',  '0.0' UNION ALL
  SELECT 247, 'rev_forecast_change_60_day',  'rev_fcst_chg_60',  '0.0' UNION ALL
  SELECT 248, 'rev_forecast_change_90_day',  'rev_fcst_chg_90',  '0.0' UNION ALL
  SELECT 249, 'rev_forecast_change_120_day', 'rev_fcst_chg_120', '0.0' UNION ALL

  -- =========================
  -- CHANGE METRICS (CANCELLED ROOMS)
  -- =========================
  SELECT 301, 'cancelled_rooms_change_1_day',   'cncl_chg_1',   '0' UNION ALL
  SELECT 302, 'cancelled_rooms_change_3_day',   'cncl_chg_3',   '0' UNION ALL
  SELECT 303, 'cancelled_rooms_change_7_day',   'cncl_chg_7',   '0' UNION ALL
  SELECT 304, 'cancelled_rooms_change_14_day',  'cncl_chg_14',  '0' UNION ALL
  SELECT 305, 'cancelled_rooms_change_21_day',  'cncl_chg_21',  '0' UNION ALL
  SELECT 306, 'cancelled_rooms_change_30_day',  'cncl_chg_30',  '0' UNION ALL
  SELECT 307, 'cancelled_rooms_change_60_day',  'cncl_chg_60',  '0' UNION ALL
  SELECT 308, 'cancelled_rooms_change_90_day',  'cncl_chg_90',  '0' UNION ALL
  SELECT 309, 'cancelled_rooms_change_120_day', 'cncl_chg_120', '0' UNION ALL

  -- =========================
  -- CHANGE METRICS (CANCELLED ROOMS LY ACTUAL)
  -- =========================
  SELECT 311, 'cancelled_rooms_ly_actual_change_1_day',   'cncl_ly_chg_1',   '0' UNION ALL
  SELECT 312, 'cancelled_rooms_ly_actual_change_3_day',   'cncl_ly_chg_3',   '0' UNION ALL
  SELECT 313, 'cancelled_rooms_ly_actual_change_7_day',   'cncl_ly_chg_7',   '0' UNION ALL
  SELECT 314, 'cancelled_rooms_ly_actual_change_14_day',  'cncl_ly_chg_14',  '0' UNION ALL
  SELECT 315, 'cancelled_rooms_ly_actual_change_21_day',  'cncl_ly_chg_21',  '0' UNION ALL
  SELECT 316, 'cancelled_rooms_ly_actual_change_30_day',  'cncl_ly_chg_30',  '0' UNION ALL
  SELECT 317, 'cancelled_rooms_ly_actual_change_60_day',  'cncl_ly_chg_60',  '0' UNION ALL
  SELECT 318, 'cancelled_rooms_ly_actual_change_90_day',  'cncl_ly_chg_90',  '0' UNION ALL
  SELECT 319, 'cancelled_rooms_ly_actual_change_120_day', 'cncl_ly_chg_120', '0'


    )
  )
);

-- 3) Materialize the table (partition + cluster)
EXECUTE IMMEDIATE FORMAT("""
  CREATE OR REPLACE TABLE `%s`
  PARTITION BY snapshot_date
  CLUSTER BY stay_date, property_code
  AS
  WITH base_data AS (
    SELECT
      f.property_code,
      f.property_name,
      f.stay_date,
      f.segment,
      f.snapshot_date,

      SAFE_CAST(f.rooms_otb AS INT64) AS rooms_otb,
      SAFE_CAST(f.rooms_stly AS INT64) AS rooms_stly,
      SAFE_CAST(f.rooms_st2y AS INT64) AS rooms_st2y,
      SAFE_CAST(f.rooms_ly_actual AS INT64) AS rooms_ly_actual,
      SAFE_CAST(f.rooms_forecast AS INT64) AS rooms_forecast,
      SAFE_CAST(f.rev_otb AS FLOAT64) AS rev_otb,
      SAFE_CAST(f.rev_stly AS FLOAT64) AS rev_stly,
      SAFE_CAST(f.rev_st2y AS FLOAT64) AS rev_st2y,
      SAFE_CAST(f.rev_ly_actual AS FLOAT64) AS rev_ly_actual,
      SAFE_CAST(f.rev_forecast AS FLOAT64) AS rev_forecast,
      SAFE_CAST(f.cancelled_rooms AS INT64) AS cancelled_rooms,
      SAFE_CAST(f.cancelled_rooms_ly_actual AS INT64) AS cancelled_rooms_ly_actual,
      SAFE_CAST(f.rooms_budget AS INT64) AS rooms_budget,
      SAFE_CAST(f.rev_budget AS FLOAT64) AS rev_budget,
      SAFE_CAST(f.noshow_rooms AS INT64) AS noshow_rooms,
      SAFE_CAST(f.noshow_rooms_ly_actual AS FLOAT64) AS noshow_rooms_ly_actual

    FROM `%s` f
  ),
  calc AS (
    SELECT
      property_code,
      property_name,
      stay_date,
      segment,
      snapshot_date,

      rooms_otb,
      rooms_stly,
      rooms_st2y,
      rooms_ly_actual,
      rooms_forecast,
      rev_otb,
      rev_stly,
      rev_st2y,
      rev_ly_actual,
      rev_forecast,
      cancelled_rooms,
      cancelled_rooms_ly_actual,
      rooms_budget,
      rev_budget,
      noshow_rooms,
      noshow_rooms_ly_actual,

      (rooms_otb - LAG(rooms_otb, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_1_day,
      (rooms_otb - LAG(rooms_otb, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_3_day,
      (rooms_otb - LAG(rooms_otb, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_7_day,
      (rooms_otb - LAG(rooms_otb, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_14_day,
      (rooms_otb - LAG(rooms_otb, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_21_day,
      (rooms_otb - LAG(rooms_otb, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_30_day,
      (rooms_otb - LAG(rooms_otb, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_60_day,
      (rooms_otb - LAG(rooms_otb, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_90_day,
      (rooms_otb - LAG(rooms_otb, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_otb_change_120_day,

      (rev_otb - LAG(rev_otb, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_1_day,
      (rev_otb - LAG(rev_otb, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_3_day,
      (rev_otb - LAG(rev_otb, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_7_day,
      (rev_otb - LAG(rev_otb, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_14_day,
      (rev_otb - LAG(rev_otb, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_21_day,
      (rev_otb - LAG(rev_otb, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_30_day,
      (rev_otb - LAG(rev_otb, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_60_day,
      (rev_otb - LAG(rev_otb, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_90_day,
      (rev_otb - LAG(rev_otb, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_otb_change_120_day,

      -- =========================
      -- ROOMS STLY
      -- =========================
      (rooms_stly - LAG(rooms_stly, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_1_day,
      (rooms_stly - LAG(rooms_stly, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_3_day,
      (rooms_stly - LAG(rooms_stly, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_7_day,
      (rooms_stly - LAG(rooms_stly, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_14_day,
      (rooms_stly - LAG(rooms_stly, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_21_day,
      (rooms_stly - LAG(rooms_stly, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_30_day,
      (rooms_stly - LAG(rooms_stly, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_60_day,
      (rooms_stly - LAG(rooms_stly, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_90_day,
      (rooms_stly - LAG(rooms_stly, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_stly_change_120_day,

      -- =========================
      -- ROOMS ST2Y
      -- =========================
      (rooms_st2y - LAG(rooms_st2y, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_1_day,
      (rooms_st2y - LAG(rooms_st2y, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_3_day,
      (rooms_st2y - LAG(rooms_st2y, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_7_day,
      (rooms_st2y - LAG(rooms_st2y, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_14_day,
      (rooms_st2y - LAG(rooms_st2y, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_21_day,
      (rooms_st2y - LAG(rooms_st2y, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_30_day,
      (rooms_st2y - LAG(rooms_st2y, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_60_day,
      (rooms_st2y - LAG(rooms_st2y, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_90_day,
      (rooms_st2y - LAG(rooms_st2y, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_st2y_change_120_day,

      -- =========================
      -- ROOMS LY ACTUAL
      -- =========================
      (rooms_ly_actual - LAG(rooms_ly_actual, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_1_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_3_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_7_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_14_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_21_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_30_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_60_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_90_day,
      (rooms_ly_actual - LAG(rooms_ly_actual, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_ly_actual_change_120_day,

            -- =========================
      -- ROOMS FORECAST
      -- =========================
      (rooms_forecast - LAG(rooms_forecast, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_1_day,
      (rooms_forecast - LAG(rooms_forecast, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_3_day,
      (rooms_forecast - LAG(rooms_forecast, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_7_day,
      (rooms_forecast - LAG(rooms_forecast, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_14_day,
      (rooms_forecast - LAG(rooms_forecast, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_21_day,
      (rooms_forecast - LAG(rooms_forecast, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_30_day,
      (rooms_forecast - LAG(rooms_forecast, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_60_day,
      (rooms_forecast - LAG(rooms_forecast, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_90_day,
      (rooms_forecast - LAG(rooms_forecast, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rooms_forecast_change_120_day,

      -- =========================
      -- REV STLY
      -- =========================
      (rev_stly - LAG(rev_stly, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_1_day,
      (rev_stly - LAG(rev_stly, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_3_day,
      (rev_stly - LAG(rev_stly, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_7_day,
      (rev_stly - LAG(rev_stly, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_14_day,
      (rev_stly - LAG(rev_stly, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_21_day,
      (rev_stly - LAG(rev_stly, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_30_day,
      (rev_stly - LAG(rev_stly, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_60_day,
      (rev_stly - LAG(rev_stly, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_90_day,
      (rev_stly - LAG(rev_stly, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_stly_change_120_day,

      -- =========================
      -- REV ST2Y
      -- =========================
      (rev_st2y - LAG(rev_st2y, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_1_day,
      (rev_st2y - LAG(rev_st2y, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_3_day,
      (rev_st2y - LAG(rev_st2y, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_7_day,
      (rev_st2y - LAG(rev_st2y, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_14_day,
      (rev_st2y - LAG(rev_st2y, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_21_day,
      (rev_st2y - LAG(rev_st2y, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_30_day,
      (rev_st2y - LAG(rev_st2y, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_60_day,
      (rev_st2y - LAG(rev_st2y, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_90_day,
      (rev_st2y - LAG(rev_st2y, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_st2y_change_120_day,

      -- =========================
      -- REV LY ACTUAL
      -- =========================
      (rev_ly_actual - LAG(rev_ly_actual, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_1_day,
      (rev_ly_actual - LAG(rev_ly_actual, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_3_day,
      (rev_ly_actual - LAG(rev_ly_actual, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_7_day,
      (rev_ly_actual - LAG(rev_ly_actual, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_14_day,
      (rev_ly_actual - LAG(rev_ly_actual, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_21_day,
      (rev_ly_actual - LAG(rev_ly_actual, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_30_day,
      (rev_ly_actual - LAG(rev_ly_actual, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_60_day,
      (rev_ly_actual - LAG(rev_ly_actual, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_90_day,
      (rev_ly_actual - LAG(rev_ly_actual, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_ly_actual_change_120_day,

      -- =========================
      -- REV FORECAST
      -- =========================
      (rev_forecast - LAG(rev_forecast, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_1_day,
      (rev_forecast - LAG(rev_forecast, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_3_day,
      (rev_forecast - LAG(rev_forecast, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_7_day,
      (rev_forecast - LAG(rev_forecast, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_14_day,
      (rev_forecast - LAG(rev_forecast, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_21_day,
      (rev_forecast - LAG(rev_forecast, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_30_day,
      (rev_forecast - LAG(rev_forecast, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_60_day,
      (rev_forecast - LAG(rev_forecast, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_90_day,
      (rev_forecast - LAG(rev_forecast, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS rev_forecast_change_120_day,

      -- =========================
      -- CANCELLED ROOMS
      -- =========================
      (cancelled_rooms - LAG(cancelled_rooms, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_1_day,
      (cancelled_rooms - LAG(cancelled_rooms, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_3_day,
      (cancelled_rooms - LAG(cancelled_rooms, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_7_day,
      (cancelled_rooms - LAG(cancelled_rooms, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_14_day,
      (cancelled_rooms - LAG(cancelled_rooms, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_21_day,
      (cancelled_rooms - LAG(cancelled_rooms, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_30_day,
      (cancelled_rooms - LAG(cancelled_rooms, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_60_day,
      (cancelled_rooms - LAG(cancelled_rooms, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_90_day,
      (cancelled_rooms - LAG(cancelled_rooms, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_change_120_day,

      -- =========================
      -- CANCELLED ROOMS LY ACTUAL
      -- =========================
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 1)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_1_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 3)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_3_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 7)  OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_7_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 14) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_14_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 21) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_21_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 30) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_30_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 60) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_60_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 90) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_90_day,
      (cancelled_rooms_ly_actual - LAG(cancelled_rooms_ly_actual, 120) OVER (PARTITION BY property_code, stay_date, segment ORDER BY snapshot_date)) AS cancelled_rooms_ly_actual_change_120_day


    FROM base_data
  )
  SELECT
    snapshot_date,
    DATE_TRUNC(stay_date, MONTH) AS stay_month,
    stay_date,
    property_code,
    property_name,
    %s
  FROM calc
  GROUP BY snapshot_date, stay_month, stay_date, property_code, property_name
""",
  tgt_table,
  src_table,
  pivot_cols
);


