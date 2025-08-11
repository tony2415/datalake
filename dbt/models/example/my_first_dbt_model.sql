/*
    Welcome to your first dbt model!
    Did you know that you can also configure models directly within SQL files?
    This will override configurations stated in dbt_project.yml

    Try changing "table" to "view" below
*/

{{ config(materialized='view') }}

select 1 as id, 'Hello World' as message
union all
select 2 as id, 'Welcome to dbt' as message
