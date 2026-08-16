SELECT
    a.mmx_storenumber, 
    b.mmx_storename,
    a.OPERATIONDATE as businessday,
    b.mmx_opendate,
    TO_TIME(Hour(a.OPERATIONTIME) || ':00' )as Heure,
    APPROX_COUNT_DISTINCT(a.ID_INVOICE) as Transaction,
    SUM(a.ITEMNETVALUE_HT) as Revenue,
    (CASE 
        WHEN (DATEDIFF(month, b.mmx_opendate, businessday)) < 12 THEN  'NO MDA'
        ELSE 'MDA'
    END) as "Perimetre",
    (CASE WHEN (DATEDIFF(month, b.mmx_opendate, businessday)) < 24 THEN  'NO MDA 2y'
        ELSE 'MDA 2y'
    END) as "Perimetre 2y",
    (CASE WHEN (DATEDIFF(month, b.mmx_opendate, businessday)) < 36 THEN  'NO MDA 3y'
        ELSE 'MDA 3y'
    END) as "Perimetre 3y", 
    CASE
        When c.id_servicetypemmx in (0,11) Then 'Take Away'
        When c.id_servicetypemmx in (2,20,21,25) Then 'Delivery'
        When c.id_servicetypemmx in (3,10) Then 'Dine In'
        When c.id_servicetypemmx in (4) Then 'Drive Thru'
        When c.id_servicetypemmx in (18) Then 'Custom1'
        When c.id_servicetypemmx in (24) Then 'C&C'
        When c.id_servicetypemmx in (24) Then 'C&S'
        Else 'Verify'
    End as "Channel 1"
FROM
    KFC_FRANCE_DW_DEV.DWH.F_AMREST_INVOICE_LINE_ITEM a
    LEFT JOIN KFC_FRANCE_DW_DEV.DWH.dim_store b ON a.mmx_storenumber = b.mmx_storenumber
    LEFT JOIN KFC_FRANCE_DW_DEV.DWH.DIM_SERVICETYPEMMX c ON a.id_servicetypemmx = c.id_servicetypemmx
WHERE 
    businessday >= '2021-12-31'
GROUP BY 
    a.mmx_storenumber,
    b.mmx_storename,
    businessday, 
    b.mmx_opendate,
    Heure, 
    Case
        When c.id_servicetypemmx in (0,11) Then 'Take Away'
        When c.id_servicetypemmx in (2,20,21,25) Then 'Delivery'
        When c.id_servicetypemmx in (3,10) Then 'Dine In'
        When c.id_servicetypemmx in (4) Then 'Drive Thru'
        When c.id_servicetypemmx in (18) Then 'Custom1'
        When c.id_servicetypemmx in (24) Then 'C&C'
        When c.id_servicetypemmx in (24) Then 'C&S'
        Else 'Verify'
    End

UNION 

SELECT
    a.mmx_storenumber, 
    b.mmx_storename,
    a.businessday,
    b.mmx_opendate, 
    TO_TIME(Hour(a.saledatetime) || ':00' )as Heure,
    APPROX_COUNT_DISTINCT(a.transactionsaleid) as Transaction,
    SUM(a.Amount) as Revenue,
    (CASE 
        WHEN (DATEDIFF(month, b.mmx_opendate, a.businessday)) < 12 THEN  'NO MDA'
        ELSE 'MDA'
    END) as "Perimetre",
    (CASE WHEN (DATEDIFF(month, b.mmx_opendate, a.businessday)) < 24 THEN  'NO MDA 2y'
        ELSE 'MDA 2y'
    END) as "Perimetre 2y",
    (CASE WHEN (DATEDIFF(month, b.mmx_opendate, a.businessday)) < 36 THEN  'NO MDA 3y'
        ELSE 'MDA 3y'
    END) as "Perimetre 3y", 
    CASE
        When c.id_servicetypemmx in (0,11) Then 'Take Away'
        When c.id_servicetypemmx in (2,20,21,25) Then 'Delivery'
        When c.id_servicetypemmx in (3,10) Then 'Dine In'
        When c.id_servicetypemmx in (4) Then 'Drive Thru'
        When c.id_servicetypemmx in (18) Then 'Custom1'
        When c.id_servicetypemmx in (24) Then 'C&C'
        When c.id_servicetypemmx in (24) Then 'C&S'
        Else 'Verify'
    End as "Channel 1"
FROM
    KFC_FRANCE_DW_DEV.DWH.F_MMX_INVOICE_LINE_ITEM a
    LEFT JOIN KFC_FRANCE_DW_DEV.DWH.dim_store b ON a.ncr_storeid = b.id_store
    LEFT JOIN KFC_FRANCE_DW_DEV.DWH.DIM_SERVICETYPEMMX c ON a.id_servicetypeidmmx = c.id_servicetypemmx
WHERE 
    a.businessday >= '2021-12-31'
GROUP BY 
    a.mmx_storenumber,
    b.mmx_storename,
    a.businessday, 
    b.mmx_opendate,
    Heure, 
    Case
        When c.id_servicetypemmx in (0,11) Then 'Take Away'
        When c.id_servicetypemmx in (2,20,21,25) Then 'Delivery'
        When c.id_servicetypemmx in (3,10) Then 'Dine In'
        When c.id_servicetypemmx in (4) Then 'Drive Thru'
        When c.id_servicetypemmx in (18) Then 'Custom1'
        When c.id_servicetypemmx in (24) Then 'C&C'
        When c.id_servicetypemmx in (24) Then 'C&S'
        Else 'Verify'
    End
ORDER BY
    businessday, 
    Heure ASC