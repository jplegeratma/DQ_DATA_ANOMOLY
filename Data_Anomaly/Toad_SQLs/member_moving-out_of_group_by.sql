select * from (


SELECT
    CDE_ENC_MCO,
    CDE_CLM_TYPE,
    SERVICE_MONTH,
    SUM(TOTAL_PAID) AS TOTAL_PAID,
    COUNT(DISTINCT NUM_ICN) AS TOTAL_DISTINCT_CLAIMS,
    SUM(RECORDS) AS TOTAL_DISTINCT_CLAIM_LINES,
    SUM(TOTAL_UTILIZING_MEMBERS),
    AVG(TOTAL_PAID) AS AVG_TOTAL_PAID,
    MIN(TOTAL_PAID) AS MIN_TOTAL_PAID,
    MAX(TOTAL_PAID) AS MAX_TOTAL_PAID,
    STDDEV(TOTAL_PAID) AS STDEV_TOTAL_PAID
FROM



    --GROUP BY ENCOUNTER - and MEDICAID ID
    (
    SELECT
        a.CDE_ENC_MCO,
        a.CDE_CLM_TYPE,
        a.NUM_ICN,
        COUNT(*) AS RECORDS,
        TRUNC(a.DOS_FROM_DT,'month') AS SERVICE_MONTH,
--        a.ID_MEDICAID,
        COUNT(DISTINCT ID_MEDICAID) AS TOTAL_UTILIZING_MEMBERS,
        SUM(a.AMT_PAID) AS TOTAL_PAID
    FROM       
    --PULL ENCOUNTER DATA
        (
        SELECT
            mega.ID_MEDICAID,
            mega.CDE_ENC_MCO,
            mega.NUM_ICN,
            mega.NUM_DTL,
            mega.CDE_CLM_TYPE,
            mega.CDE_ENC_CLAIM_CAT,
            mega.DOS_FROM_DT,
            mega.AMT_PAID
--        FROM EADM.EA_MEGA_ENC_CLAIM enc
-- MEGA
        FROM ( 
          SELECT 
        mem.ID_MEDICAID,
        enc.CDE_ENC_MCO,
        enc.ENC_CLAIM_NO  AS NUM_ICN,
        enc.ENC_CLAIM_SUFFIX  AS NUM_DTL,
        enc.CDE_CLM_TYPE,
        eatt.CDE_ENC_CLAIM_CAT,
        enc.DOS_FROM_DT,
        enc.AMT_PAID,
        enc.CDE_CLM_DISPOSITION,
        enc.IND_OFFSET
        FROM nw_encounter_hist enc
        INNER JOIN nw_enc_attribute eatt ON enc.attrenc_seq = eatt.attrenc_seq
        LEFT OUTER JOIN NW_MEMBER MEM ON ENC.MEM_SEQ = MEM.MEM_SEQ 
AND CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'

    ) mega
-- MEGA
            WHERE mega.IND_OFFSET = 'N'
            AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
AND DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2019','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
--        AND DOS_FROM_DT BETWEEN TO_DATE('$DOS_START','DD-MON-YYYY') AND --TO_DATE('$DOS_END','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA



        ) a
        GROUP BY 
            a.CDE_ENC_MCO,
            a.CDE_CLM_TYPE,
            a.NUM_ICN,
            TRUNC(a.DOS_FROM_DT,'month')--,
--            a.ID_MEDICAID
--order by
--num_icn

    )
    GROUP BY
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH
)        
where CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'
order by 
cde_enc_mco,
cde_clm_type,
service_month

----------------
-- From IDQ
select * from (


SELECT
    CDE_ENC_MCO,
    CDE_CLM_TYPE,
    SERVICE_MONTH,
    SUM(TOTAL_PAID) AS TOTAL_PAID,
    COUNT(DISTINCT NUM_ICN) AS TOTAL_DISTINCT_CLAIMS,
    SUM(RECORDS) AS TOTAL_DISTINCT_CLAIM_LINES,
--    COUNT(DISTINCT ID_MEDICAID) AS TOTAL_UTILIZING_MEMBERS,
    AVG(TOTAL_PAID) AS AVG_TOTAL_PAID,
    MIN(TOTAL_PAID) AS MIN_TOTAL_PAID,
    MAX(TOTAL_PAID) AS MAX_TOTAL_PAID,
    STDDEV(TOTAL_PAID) AS STDEV_TOTAL_PAID
FROM
    --GROUP BY ENCOUNTER
    (
    SELECT
        a.CDE_ENC_MCO,
        a.CDE_CLM_TYPE,
        a.NUM_ICN,
        COUNT(*) AS RECORDS,
        TRUNC(a.DOS_FROM_DT,'month') AS SERVICE_MONTH,
--        a.ID_MEDICAID,
        SUM(a.AMT_PAID) AS TOTAL_PAID
    FROM       
    --PULL ENCOUNTER DATA
        (
        SELECT
            mega.ID_MEDICAID,
            mega.CDE_ENC_MCO,
            mega.NUM_ICN,
            mega.NUM_DTL,
            mega.CDE_CLM_TYPE,
            mega.CDE_ENC_CLAIM_CAT,
            mega.DOS_FROM_DT,
            mega.AMT_PAID
--        FROM EADM.EA_MEGA_ENC_CLAIM enc
-- MEGA
        FROM ( 
          SELECT 
        mem.ID_MEDICAID,
        enc.CDE_ENC_MCO,
        enc.ENC_CLAIM_NO  AS NUM_ICN,
        enc.ENC_CLAIM_SUFFIX  AS NUM_DTL,
        enc.CDE_CLM_TYPE,
        eatt.CDE_ENC_CLAIM_CAT,
        enc.DOS_FROM_DT,
        enc.AMT_PAID,
        enc.CDE_CLM_DISPOSITION,
        enc.IND_OFFSET
        FROM nw_encounter_hist enc
        INNER JOIN nw_enc_attribute eatt ON enc.attrenc_seq = eatt.attrenc_seq
        LEFT OUTER JOIN NW_MEMBER MEM ON ENC.MEM_SEQ = MEM.MEM_SEQ 
AND CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'

    ) mega
-- MEGA
            WHERE mega.IND_OFFSET = 'N'
            AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
AND DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2019','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
--        AND DOS_FROM_DT BETWEEN TO_DATE('$DOS_START','DD-MON-YYYY') AND --TO_DATE('$DOS_END','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA



        ) a
        GROUP BY 
            a.CDE_ENC_MCO,
            a.CDE_CLM_TYPE,
            a.NUM_ICN,
            TRUNC(a.DOS_FROM_DT,'month')--,
--            a.ID_MEDICAID
--order by
--num_icn

    )
    GROUP BY
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH
)        
where CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'
order by 
cde_enc_mco,
cde_clm_type,
service_month

--------------
select * from (

SELECT
    a.CDE_ENC_MCO,
    a.CDE_CLM_TYPE,
    SUM(a.AMT_PAID) AS TOTAL_PAID,
    COUNT(DISTINCT a.NUM_ICN) AS ENCOUNTERS,
    COUNT(*) AS RECORDS,
--    COUNT(DISTINCT a.ID_MEDICAID) AS UTILIZING_MEMBERS,
    TRUNC(a.DOS_FROM_DT,'month') AS SERVICE_MONTH
FROM       
    --PULL ENCOUNTER DATA
    (

    SELECT
        --mega.ID_MEDICAID,
        mega.CDE_ENC_MCO,
        mega.NUM_ICN,
        mega.NUM_DTL,
        mega.CDE_CLM_TYPE,
        mega.CDE_ENC_CLAIM_CAT,
        mega.DOS_FROM_DT,
        mega.AMT_PAID
--      FROM EADM.EA_MEGA_ENC_CLAIM enc
-- MEGA
        FROM ( 
          SELECT 
        --mem.ID_MEDICAID,
        enc.CDE_ENC_MCO,
        enc.ENC_CLAIM_NO  AS NUM_ICN,
        enc.ENC_CLAIM_SUFFIX  AS NUM_DTL,
        enc.CDE_CLM_TYPE,
        eatt.CDE_ENC_CLAIM_CAT,
        enc.DOS_FROM_DT,
        enc.AMT_PAID,
        enc.CDE_CLM_DISPOSITION,
        enc.IND_OFFSET
        FROM nw_encounter_hist enc
        INNER JOIN nw_enc_attribute eatt ON enc.attrenc_seq = eatt.attrenc_seq
        LEFT OUTER JOIN NW_MEMBER MEM ON ENC.MEM_SEQ = MEM.MEM_SEQ 
    ) mega
-- MEGA
--TL filters
        WHERE mega.IND_OFFSET = 'N' --WHERE IND_OFFSET = 'N'
        AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
        AND mega.DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2019','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
    ) a
    GROUP BY 
        a.CDE_ENC_MCO,
        a.CDE_CLM_TYPE,
        TRUNC(a.DOS_FROM_DT,'month')
ORDER BY
        a.CDE_ENC_MCO,
        a.CDE_CLM_TYPE,
        TRUNC(a.DOS_FROM_DT,'month')

)
where CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'
order by 
cde_enc_mco,
cde_clm_type,
service_month

-----------------------------
--vs

select * from (

SELECT
    a.CDE_ENC_MCO,
    a.CDE_CLM_TYPE,
    SUM(a.AMT_PAID) AS TOTAL_PAID,
    COUNT(DISTINCT a.NUM_ICN) AS ENCOUNTERS,
    COUNT(*) AS RECORDS,
--    COUNT(DISTINCT a.ID_MEDICAID) AS UTILIZING_MEMBERS,
    TRUNC(a.DOS_FROM_DT,'month') AS SERVICE_MONTH
FROM       
    --PULL ENCOUNTER DATA
    (

    SELECT
--        mega.ID_MEDICAID,
        mega.CDE_ENC_MCO,
        mega.NUM_ICN,
        mega.NUM_DTL,
        mega.CDE_CLM_TYPE,
        mega.CDE_ENC_CLAIM_CAT,
        mega.DOS_FROM_DT,
        mega.AMT_PAID
      FROM EADM.EA_MEGA_ENC_CLAIM mega
--TL filters
        WHERE mega.IND_OFFSET = 'N' --WHERE IND_OFFSET = 'N'
        AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
        AND mega.DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2019','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
    ) a
    GROUP BY 
        a.CDE_ENC_MCO,
        a.CDE_CLM_TYPE,
        TRUNC(a.DOS_FROM_DT,'month')
ORDER BY
        a.CDE_ENC_MCO,
        a.CDE_CLM_TYPE,
        TRUNC(a.DOS_FROM_DT,'month')

)
where CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'
order by 
cde_enc_mco,
cde_clm_type,
service_month



        