WITH 
s1 AS (select * from INF_B_DA_MNTH_MCO_CLMTYP where DQ_BATCH_SEQ = (select MAX(DQ_BATCH_SEQ )   from INF_B_DA_MNTH_MCO_CLMTYP)),
s2 AS (select * from INF_B_DA_MNTH_MCO_CLMTYP where DQ_BATCH_SEQ = (select MAX(DQ_BATCH_SEQ -1)   from INF_B_DA_MNTH_MCO_CLMTYP)),
s3 AS (select * from INF_B_DA_MNTH_MCO_CLMTYP where DQ_BATCH_SEQ = (select MAX(DQ_BATCH_SEQ -2)   from INF_B_DA_MNTH_MCO_CLMTYP))

SELECT s1.cde_enc_mco, s1.cde_clm_type, s1.service_month, s1.run_date, s1.total_rec, s2.run_date, s2.total_rec, s3.run_date, s3.total_rec 
FROM s1
join s2 on s1.cde_enc_mco = s2.cde_enc_mco and s1.cde_clm_type = s2.cde_clm_type and s1.service_month = s2.service_month
join s3 on s1.cde_enc_mco = s3.cde_enc_mco and s1.cde_clm_type = s3.cde_clm_type and s1.service_month = s3.service_month
ORDER BY s1.cde_enc_mco,s1.cde_clm_type,s1.service_month,s1.run_date



select distinct run_date, dq_batch_seq from INF_B_DA_MNTH_MCO_CLMTYP
order by run_date desc

select MAX(DQ_BATCH_SEQ ) from INF_B_DA_MNTH_MCO_CLMTYP
where DQ_BATCH_SEQ < (select MAX(DQ_BATCH_SEQ ) FROM INF_B_DA_MNTH_MCO_CLMTYP)

select * from (
select distinct DQ_BATCH_SEQ from INF_B_DA_MNTH_MCO_CLMTYP 
order by DQ_BATCH_SEQ desc
) where rownum < 4



-----------------------------

--SELECT INF_DQ_BATCH_SEQ.NEXTVAL FROM DUAL

--select * from INF_B_DA_MNTH_MCO_CLMTYP

commit


INSERT INTO INF_B_DA_MNTH_MCO_CLMTYP
SELECT * FROM (
    SELECT 
        SYSDATE AS RUN_DATE,
        12 AS DQ_BATCH_SEQ,
--        ~RUN_DATE~ AS RUN_DATE,
--        ~DQ_BATCH_SEQ~ AS BATCH_NUM,
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        MIN_TOTAL_PD,
        MAX_TOTAL_PD,
        STDEV_TOTAL_PD,
        MED_TOTAL_PD,
        TOTAL_REC,
    SUM(TOTAL_PD)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PD_12_MNTH_RLNG_SUM,
    AVG(AVG_TOTAL_PD)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_AVG,
    STDDEV(AVG_TOTAL_PD)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_STDEV,
    AVG(MED_TOTAL_PD)
        OVER (
        PARTITION BY CDE_ENC_MCO, CDE_CLM_TYPE
        ORDER BY SERVICE_MONTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS MED_PD_12_MNTH_RLNG_AVG
  FROM (
    SELECT 
        enc.CDE_ENC_MCO,
        enc.CDE_CLM_TYPE,
        TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MONTH,
        COUNT(DISTINCT enc.ENC_CLAIM_NO) AS TOTAL_DISTINCT_CLAIMS,
        COUNT(DISTINCT mem.ID_MEDICAID_CRNT) AS TOTAL_UTILIZING_MEMBERS,
        SUM(enc.AMT_PAID) AS TOTAL_PD,
        AVG(enc.AMT_PAID) AS AVG_TOTAL_PD,
        MIN(enc.AMT_PAID) AS MIN_TOTAL_PD,
        MAX(enc.AMT_PAID) AS MAX_TOTAL_PD,
        STDDEV(enc.AMT_PAID) AS STDEV_TOTAL_PD,
        MEDIAN(enc.AMT_PAID) AS MED_TOTAL_PD,
        COUNT(enc.ENC_CLAIM_SUFFIX) AS TOTAL_REC        
    FROM nw_encounter_hist enc
--    INNER JOIN nw_enc_attribute eatt ON enc.attrenc_seq = eatt.attrenc_seq
    INNER JOIN nw_member_xref_medicaid mem ON mem.mem_seq = enc.mem_seq
           and mem.valid_from_dt_tm   <=   SYSDATE -- &report_dt 
    WHERE SYSDATE between enc.wh_from_dt and enc.wh_thru_dt
--    INNER JOIN nw_member_xref_medicaid mem ON mem.mem_seq = enc.mem_seq
--           and mem.valid_from_dt_tm   <=   ~RUN_DATE~ -- &report_dt 
--    WHERE ~RUN_DATE~ between enc.wh_from_dt and enc.wh_thru_dt
    AND enc.IND_OFFSET = 'N'
    AND enc.CDE_CLM_DISPOSITION IN ('O','A')
    AND enc.DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2019','DD-MON-YYYY')
    --AND DOS_FROM_DT BETWEEN TO_DATE('$DOS_START','DD-MON-YYYY') AND --TO_DATE('$DOS_END','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
    GROUP BY
        enc.CDE_ENC_MCO,
        enc.CDE_CLM_TYPE,
        TRUNC(enc.DOS_FROM_DT,'month')
  )
  GROUP BY 
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH,
        TOTAL_PD,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        AVG_TOTAL_PD,
        MIN_TOTAL_PD,
        MAX_TOTAL_PD,
        STDEV_TOTAL_PD,
        MED_TOTAL_PD,
        TOTAL_REC
  ORDER BY
        CDE_ENC_MCO,
        CDE_CLM_TYPE,
        SERVICE_MONTH

)
WHERE
    CDE_ENC_MCO = 'BMC'
AND CDE_CLM_TYPE = 'I'
AND SERVICE_MONTH = to_date('01-JAN-2017','DD-MON-YYYY')



--SELECT * FROM INF_B_DA_MNTH_MCO_CLMTYP
