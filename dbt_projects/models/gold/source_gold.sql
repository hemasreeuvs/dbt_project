with dedup_query as
(

    Select
        *,
        ROW_NUMBER() OVER (PARTITION BY id Order by updateDate DESC) as duplication_id
    from
)

