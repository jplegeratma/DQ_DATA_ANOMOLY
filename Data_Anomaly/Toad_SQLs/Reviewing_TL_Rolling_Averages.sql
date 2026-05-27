select * from (


------------------------------------------------------------------
/*MONTHLY TOTALS PER ENCOUNTER WITH ANNUAL SD OF MONTHLY RESULTS*/
------------------------------------------------------------------


--TOTAL PAID AND DETAIL LINES
--MONTH MEAN, MEDIAN, SD, UPPER/LOWER LIMITS 
--ROLLING 12 MONTH SUM, MEAN, SD
--PER ENCOUNTER
--BY MCO PER MONTH BY CLAIM TYPE
 SELECT   
    CDE_ENC_MCO,
    CDE_CLM_TYPE,
    SERVICE_MONTH,
    MONTH_SUM_PAID,
    SUM(MONTH_SUM_PAID)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS R_YEAR_SUM_PAID,
    MONTH_AVG_PAID,
    AVG(MONTH_AVG_PAID)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS R_YEAR_AVG_PAID,
    STDDEV(MONTH_AVG_PAID)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS R_YEAR_STDDEV_AVG_PAID,
    MONTH_MIN_PAID,
    MONTH_MAX_PAID,
    MONTH_STDEV_PAID,
    MONTH_SUM_RECORDS,
    SUM(MONTH_SUM_RECORDS)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS R_YEAR_SUM_RECORDS,
    MONTH_AVG_RECORDS,
    AVG(MONTH_AVG_RECORDS)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS R_YEAR_AVG_RECORDS,
    STDDEV(MONTH_AVG_RECORDS)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS R_YEAR_STDDEV_AVG_RECORDS,
    MONTH_MIN_RECORDS,
    MONTH_MAX_RECORDS,
    MONTH_STDEV_RECORDS
FROM
    (
    SELECT
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH,
        SUM(TOTAL_PAID) AS MONTH_SUM_PAID,
        AVG(TOTAL_PAID) AS MONTH_AVG_PAID,
        MIN(TOTAL_PAID) AS MONTH_MIN_PAID,
        MAX(TOTAL_PAID) AS MONTH_MAX_PAID,
        STDDEV(TOTAL_PAID) AS MONTH_STDEV_PAID,
        SUM(RECORDS) AS MONTH_SUM_RECORDS,
        AVG(RECORDS) AS MONTH_AVG_RECORDS,
        MIN(RECORDS) AS MONTH_MIN_RECORDS,
        MAX(RECORDS) AS MONTH_MAX_RECORDS,
        STDDEV(RECORDS) AS MONTH_STDEV_RECORDS
    FROM
        --GROUP BY ENCOUNTER
        (
        SELECT
            a.CDE_ENC_MCO,
            a.CDE_CLM_TYPE,
            SUM(a.AMT_PAID) AS TOTAL_PAID,
            a.NUM_ICN,
            COUNT(*) AS RECORDS,
            TRUNC(a.DOS_FROM_DT,'month') AS SERVICE_MONTH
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
--            FROM EADM.EA_MEGA_ENC_CLAIM enc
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
        INNER JOIN nw_member_xref_medicaid mem ON mem.mem_seq = enc.mem_seq
               and mem.valid_from_dt_tm   <=   SYSDATE -- &report_dt 
    ) mega
-- MEGA
                WHERE mega.IND_OFFSET = 'N'
                AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
                AND DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2019','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
            ) a
            GROUP BY 
                a.CDE_ENC_MCO,
                a.CDE_CLM_TYPE,
                a.NUM_ICN,
                TRUNC(a.DOS_FROM_DT,'month')
        )
        GROUP BY
            CDE_ENC_MCO,
            CDE_CLM_TYPE,
            SERVICE_MONTH
        ORDER BY
            CDE_ENC_MCO,
            CDE_CLM_TYPE,
            SERVICE_MONTH
  )

) 
where CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'


-------------------------------

-- mega

SELECT
    CDE_ENC_MCO,
    CDE_CLM_TYPE,
    SERVICE_MONTH,
    SUM(TOTAL_PAID) AS TOTAL_PAID,
    COUNT(DISTINCT NUM_ICN) AS TOTAL_DISTINCT_CLAIMS,
    SUM(RECORDS) AS TOTAL_DISTINCT_CLAIM_LINES,
    COUNT(DISTINCT ID_MEDICAID) AS TOTAL_UTILIZING_MEMBERS,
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
        a.ID_MEDICAID,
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
        INNER JOIN nw_member_xref_medicaid mem ON mem.mem_seq = enc.mem_seq
               and mem.valid_from_dt_tm   <=   SYSDATE -- &report_dt 
        WHERE SYSDATE between enc.wh_from_dt and enc.wh_thru_dt
        
        AND CDE_ENC_MCO = 'BMC'
        AND CDE_CLM_TYPE = 'I'
--        AND TRUNC(DOS_FROM_DT,'month') = to_date('2018-06-01','YYYY-MM-DD')
        
        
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
            TRUNC(a.DOS_FROM_DT,'month'),
            a.ID_MEDICAID

    )
    GROUP BY
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH
        
order by
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH
