-- ======================
-- Cleaning & Preparation 
-- ======================

create table ukraine_economics.ipi_silver as
select "Base" as base
	, b."Region" as region
	, b."Breakdown" as breakdown 
	, b."Timeseries notes" as timeseries_notes
	, b."Observation notes" as observation_notes
	, to_date(replace(j.key, '-M', '-') || '-01', 'YYYY-MM-DD') as date
    , nullif(j.value, '')::numeric as value
from ukraine_economics.pip_bronze b
cross join lateral jsonb_each_text(to_jsonb(b)) as j(key, value)
where j.key ~ '^\d{4}-M\d{2}$' and b."Observation notes" != 'Not available.';

select *
from ukraine_economics.pip_bronze;

-- Check Base
select "Base" as base
from ukraine_economics.pip_bronze
where "Base" != TRIM("Base");

select "Base" as base
from ukraine_economics.pip_bronze
group by 1;

select "Base" as base
	, count(*) as cnt
from ukraine_economics.pip_bronze
group by 1;

select *
from ukraine_economics.pip_bronze
where "Base" = 'Non-seasonally adjusted';

-- Check Region
select "Region" as region
from ukraine_economics.pip_bronze
where "Base" != TRIM("Base");

select "Region" as region
from ukraine_economics.pip_bronze
group by 1
order by 1 asc;

select "Region" as region
	, count(*) as cnt
from ukraine_economics.pip_bronze
group by 1;

select *
from ukraine_economics.pip_bronze
where "Region" = 'Odeska' or "Region" = 'Chernihivska' or "Region" = 'Lvivska';

-- Check Breakdown category
select "Breakdown category" as breakdown_category
from ukraine_economics.pip_bronze
where "Breakdown category" != TRIM("Breakdown category");

select "Breakdown category" as breakdown_category
from ukraine_economics.pip_bronze
group by 1;

-- Check Breakdown
select "Breakdown" as breakdown
from ukraine_economics.pip_bronze
where "Breakdown" != TRIM("Breakdown");

select "Breakdown" as breakdown
	, count(*)
from ukraine_economics.pip_bronze
group by 1
order by 1 asc;

select *
from ukraine_economics.pip_bronze
where "Breakdown" = 'Industry (B+C+D)';

-- Check Frequency
select "Frequency" as frequency
from ukraine_economics.pip_bronze
where "Frequency" != TRIM("Frequency");

select "Frequency" as frequency
from ukraine_economics.pip_bronze
group by 1;

-- Check Unit of measure
select "Unit of measure" as unit_of_measure
from ukraine_economics.pip_bronze
where "Unit of measure" != TRIM("Unit of measure");

select "Unit of measure" as unit_of_measure
from ukraine_economics.pip_bronze
group by 1;

-- Check Scaling
select "Scaling" as scaling
from ukraine_economics.pip_bronze
where "Scaling" != TRIM("Scaling");

select "Scaling" as scaling
from ukraine_economics.pip_bronze
group by 1;

-- Check Decimals displayed
select "Decimals displayed" as decimals_displayed
from ukraine_economics.pip_bronze
where "Decimals displayed" != TRIM("Decimals displayed");

select "Decimals displayed" as decimals_displayed
from ukraine_economics.pip_bronze
group by 1;

-- Check Observation flag
select "Observation flag" as observation_flag
from ukraine_economics.pip_bronze
where "Observation flag" != TRIM("Observation flag");

select "Observation flag" as observation_flag
	, count(*) as cnt
from ukraine_economics.pip_bronze
group by 1;

select *
from ukraine_economics.pip_bronze
where "Observation flag" = 'Not observed'

-- Check Timeseries notes
select "Timeseries notes" as timeseries_notes
from ukraine_economics.pip_bronze
where "Timeseries notes" != TRIM("Timeseries notes");

select "Timeseries notes" as observation_flag
	, count(*) as cnt
from ukraine_economics.pip_bronze
group by 1;

-- Check Observation notes
select "Observation notes" as observation_notes
from ukraine_economics.pip_bronze
where "Observation notes" != TRIM("Observation notes");

select "Observation notes" as observation_notes
	, count(*) as cnt
from ukraine_economics.pip_bronze
group by 1;

select *
from ukraine_economics.pip_bronze
where "Observation notes" = 'Not available.'





