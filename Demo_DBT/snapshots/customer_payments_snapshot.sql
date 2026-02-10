{% snapshot customer_payments_snapshot %}

{{
  config(
    target_schema = 'snapshots',
    unique_key = 'payment_id',
    strategy = 'timestamp',
    updated_at = 'last_updated'
  )
}}

select * from {{ source('demo_snst','customer_payments') }}

{% endsnapshot %}