-- INF_B_DA_MNTH_MCO_ACO_BASE_ALERT

SELECT
            TO_DATE('$DA_RUN_DATE','YYYYMMDD') AS RUN_DATE,
            TO_NUMBER('$DA_BATCH_SEQ','999999') AS DQ_BATCH_SEQ, 
            CDE_ENC_MCO AS CLAIM_MCE,
            CDE_ENC_ACO AS CLAIM_ACO_MCE,
            CDE_CLM_TYPE,
            DOS_FROM_DT,
            ENC_CLAIM_NO,
            ID_MEDICAID AS ID_MEDICAID_CRNT,
            AMT_PAID,
            AMT_BILLED,
            ENC_CLAIM_SUFFIX,
            CASE 
                WHEN (CDE_ENC_PROC IS NOT NULL
                    AND CDE_ENC_PROC NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_ENC_PROC,1,1)<>'-')
                THEN 1 ELSE 0 END AS PROC_CD_CTR,
            CASE 
                WHEN (CDE_REVENUE IS NOT NULL
                    AND CDE_REVENUE >0)
                THEN 1 ELSE 0 END AS REV_CD_CTR,
            CASE 
                WHEN 
                    (
                    CDE_SURG_PROC_25 IS NOT NULL
                    AND CDE_SURG_PROC_25 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_25,1,1)<>'-'
                    ) THEN 25 
                WHEN 
                    (
                    CDE_SURG_PROC_24 IS NOT NULL
                    AND CDE_SURG_PROC_24 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_24,1,1)<>'-'
                    ) THEN 24
                WHEN 
                    (
                    CDE_SURG_PROC_23 IS NOT NULL
                    AND CDE_SURG_PROC_23 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_23,1,1)<>'-'
                    ) THEN 23
                WHEN 
                    (
                    CDE_SURG_PROC_22 IS NOT NULL
                    AND CDE_SURG_PROC_22 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_22,1,1)<>'-'
                    ) THEN 22
                WHEN 
                    (
                    CDE_SURG_PROC_21 IS NOT NULL
                    AND CDE_SURG_PROC_21 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_21,1,1)<>'-'
                    ) THEN 21
                WHEN 
                    (
                    CDE_SURG_PROC_20 IS NOT NULL
                    AND CDE_SURG_PROC_20 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_20,1,1)<>'-'
                    ) THEN 20
                WHEN 
                    (
                    CDE_SURG_PROC_19 IS NOT NULL
                    AND CDE_SURG_PROC_19 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_19,1,1)<>'-'
                    ) THEN 19
                WHEN 
                    (
                    CDE_SURG_PROC_18 IS NOT NULL
                    AND CDE_SURG_PROC_18 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_18,1,1)<>'-'
                    ) THEN 18
                WHEN 
                    (
                    CDE_SURG_PROC_17 IS NOT NULL
                    AND CDE_SURG_PROC_17 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_17,1,1)<>'-'
                    ) THEN 17
                WHEN 
                    (
                    CDE_SURG_PROC_16 IS NOT NULL
                    AND CDE_SURG_PROC_16 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_16,1,1)<>'-'
                    ) THEN 16
                WHEN 
                    (
                    CDE_SURG_PROC_15 IS NOT NULL
                    AND CDE_SURG_PROC_15 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_15,1,1)<>'-'
                    ) THEN 15
                WHEN 
                    (
                    CDE_SURG_PROC_14 IS NOT NULL
                    AND CDE_SURG_PROC_14 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_14,1,1)<>'-'
                    ) THEN 14
                WHEN 
                    (
                    CDE_SURG_PROC_13 IS NOT NULL
                    AND CDE_SURG_PROC_13 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_13,1,1)<>'-'
                    ) THEN 13
                WHEN 
                    (
                    CDE_SURG_PROC_12 IS NOT NULL
                    AND CDE_SURG_PROC_12 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_12,1,1)<>'-'
                    ) THEN 12
                WHEN 
                    (
                    CDE_SURG_PROC_11 IS NOT NULL
                    AND CDE_SURG_PROC_11 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_11,1,1)<>'-'
                    ) THEN 11
                WHEN 
                    (
                    CDE_SURG_PROC_10 IS NOT NULL
                    AND CDE_SURG_PROC_10 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_10,1,1)<>'-'
                    ) THEN 10
                WHEN 
                    (
                    CDE_SURG_PROC_9 IS NOT NULL
                    AND CDE_SURG_PROC_9 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_9,1,1)<>'-'
                    ) THEN 9
                WHEN 
                    (
                    CDE_SURG_PROC_8 IS NOT NULL
                    AND CDE_SURG_PROC_8 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_8,1,1)<>'-'
                    ) THEN 8
                 WHEN 
                    (
                    CDE_SURG_PROC_7 IS NOT NULL
                    AND CDE_SURG_PROC_7 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_7,1,1)<>'-'
                    ) THEN 7
                 WHEN 
                    (
                    CDE_SURG_PROC_6 IS NOT NULL
                    AND CDE_SURG_PROC_6 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_6,1,1)<>'-'
                    ) THEN 6
                 WHEN 
                    (
                    CDE_SURG_PROC_5 IS NOT NULL
                    AND CDE_SURG_PROC_25 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_5,1,1)<>'-'
                    ) THEN 5
                 WHEN 
                    (
                    CDE_SURG_PROC_4 IS NOT NULL
                    AND CDE_SURG_PROC_4 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_4,1,1)<>'-'
                    ) THEN 4
                 WHEN 
                    (
                    CDE_SURG_PROC_3 IS NOT NULL
                    AND CDE_SURG_PROC_3 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_3,1,1)<>'-'
                    ) THEN 3
                 WHEN 
                    (
                    CDE_SURG_PROC_2 IS NOT NULL
                    AND CDE_SURG_PROC_2 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_2,1,1)<>'-'
                    ) THEN 2
                 WHEN 
                    (
                    CDE_SURG_PROC_1 IS NOT NULL
                    AND CDE_SURG_PROC_1 NOT IN ('-','+','#','N/A','NA')
                    AND SUBSTR(CDE_SURG_PROC_1,1,1)<>'-'
                    ) THEN 1
                END AS SURG_PROC_CT,
            CASE 
/*
                    WHEN 
                        (
                        CDE_DIAG_26 IS NOT NULL
                        AND CDE_DIAG_26 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_26,1,1)<>'-'
                        ) THEN 26 
                    WHEN 
                        (
                        CDE_DIAG_25 IS NOT NULL
                        AND CDE_DIAG_25 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_25,1,1)<>'-'
                        ) THEN 25 
                    WHEN 
                        (
                        CDE_DIAG_24 IS NOT NULL
                        AND CDE_DIAG_24 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_24,1,1)<>'-'
                        ) THEN 24
                    WHEN 
                        (
                        CDE_DIAG_23 IS NOT NULL
                        AND CDE_DIAG_23 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_23,1,1)<>'-'
                        ) THEN 23
                    WHEN 
                        (
                        CDE_DIAG_22 IS NOT NULL
                        AND CDE_DIAG_22 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_22,1,1)<>'-'
                        ) THEN 22
                    WHEN 
                        (
                        CDE_DIAG_21 IS NOT NULL
                        AND CDE_DIAG_21 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_21,1,1)<>'-'
                        ) THEN 21
                    WHEN 
                        (
                        CDE_DIAG_20 IS NOT NULL
                        AND CDE_DIAG_20 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_20,1,1)<>'-'
                        ) THEN 20
                    WHEN 
                        (
                        CDE_DIAG_19 IS NOT NULL
                        AND CDE_DIAG_19 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_19,1,1)<>'-'
                        ) THEN 19
                    WHEN 
                        (
                        CDE_DIAG_18 IS NOT NULL
                        AND CDE_DIAG_18 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_18,1,1)<>'-'
                        ) THEN 18
                    WHEN 
                        (
                        CDE_DIAG_17 IS NOT NULL
                        AND CDE_DIAG_17 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_17,1,1)<>'-'
                        ) THEN 17
                    WHEN 
                        (
                        CDE_DIAG_16 IS NOT NULL
                        AND CDE_DIAG_16 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_16,1,1)<>'-'
                        ) THEN 16
                    WHEN 
                        (
                        CDE_DIAG_15 IS NOT NULL
                        AND CDE_DIAG_15 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_15,1,1)<>'-'
                        ) THEN 15
                    WHEN 
                        (
                        CDE_DIAG_14 IS NOT NULL
                        AND CDE_DIAG_14 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_14,1,1)<>'-'
                        ) THEN 14
                    WHEN 
                        (
                        CDE_DIAG_13 IS NOT NULL
                        AND CDE_DIAG_13 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_13,1,1)<>'-'
                        ) THEN 13
                    WHEN 
                        (
                        CDE_DIAG_12 IS NOT NULL
                        AND CDE_DIAG_12 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_12,1,1)<>'-'
                        ) THEN 12
                    WHEN 
                        (
                        CDE_DIAG_11 IS NOT NULL
                        AND CDE_DIAG_11 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_11,1,1)<>'-'
                        ) THEN 11
                    WHEN 
                        (
                        CDE_DIAG_10 IS NOT NULL
                        AND CDE_DIAG_10 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_10,1,1)<>'-'
                        ) THEN 10
                    WHEN 
                        (
                        CDE_DIAG_9 IS NOT NULL
                        AND CDE_DIAG_9 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_9,1,1)<>'-'
                        ) THEN 9
                    WHEN 
                        (
                        CDE_DIAG_8 IS NOT NULL
                        AND CDE_DIAG_8 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_8,1,1)<>'-'
                        ) THEN 8
                     WHEN 
                        (
                        CDE_DIAG_7 IS NOT NULL
                        AND CDE_DIAG_7 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_7,1,1)<>'-'
                        ) THEN 7
                     WHEN 
                        (
                        CDE_DIAG_6 IS NOT NULL
                        AND CDE_DIAG_6 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_6,1,1)<>'-'
                        ) THEN 6
*/
                     WHEN 
                        (
                        CDE_DIAG_5 IS NOT NULL
                        AND CDE_DIAG_2 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_5,1,1)<>'-'
                        ) THEN 5
                     WHEN 
                        (
                        CDE_DIAG_4 IS NOT NULL
                        AND CDE_DIAG_4 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_4,1,1)<>'-'
                        ) THEN 4
                     WHEN 
                        (
                        CDE_DIAG_3 IS NOT NULL
                        AND CDE_DIAG_3 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_3,1,1)<>'-'
                        ) THEN 3
                     WHEN 
                        (
                        CDE_DIAG_2 IS NOT NULL
                        AND CDE_DIAG_2 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_2,1,1)<>'-'
                        ) THEN 2
                     WHEN 
                        (
                        CDE_DIAG_1 IS NOT NULL
                        AND CDE_DIAG_1 NOT IN ('-','+','#','N/A','NA')
                        AND SUBSTR(CDE_DIAG_1,1,1)<>'-'
                        ) THEN 1
                    END AS DX_CD_CT,
            CASE WHEN SUBSTR(CDE_REVENUE, 1, 2)='45' THEN 1 ELSE 0 END AS ED_REV_CD_CTR,
            DSC_ENC_SVC_CAT,
            SUBSTR(CDE_TYPE_OF_BILL_ENC, 1,2) AS TYPE_OF_BILL,
            DSC_PLACE_OF_SERVICE_ENC AS PLACE_OF_SERVICE            
        FROM NW.NW_ENCOUNTER_BUSINESS_VW
            WHERE CDE_CLM_DISPOSITION IN ('O','A')
            AND WH_THRU_DT=TO_DATE('31-DEC-9999','DD-MON-YYYY')
            AND DOS_FROM_DT BETWEEN TO_DATE('$DA_MIN_DOS','YYYYMMDD') AND TO_DATE('$DA_MAX_DOS','YYYYMMDD')

-- INF_B_DA_MNTH_MCO_CLMTYP_ALERT

SELECT
    RUN_DATE,
    DQ_BATCH_SEQ,
    CLAIM_MCE,
    CDE_CLM_TYPE,
    SERVICE_MNTH,
    TOTAL_DISTINCT_CLAIMS,
    TOTAL_UTILIZING_MEMBERS,
    TOTAL_PD,
    TOTAL_BILLED,
    TOTAL_REC,
    TOTAL_PROC_CD,
    TOTAL_REV_CD,
    TOTAL_DX_CD,
    TOTAL_SURG_PROC,
    TOTAL_ED_REV_CD,
    TOTAL_PD_12_MNTH_RLNG_AV,
    TOTAL_PD_12_MNTH_RLNG_SD,
    TOTAL_PD_12_MNTH_RA_P_SD,
    TOTAL_PD_12_MNTH_RA_M_SD,
    TOTAL_PD_PERC_DIFF,
    0 AS TOTAL_PD_CLST,
    TOTAL_BILL_12_MNTH_RLNG_AV,
    TOTAL_BILL_12_MNTH_RLNG_SD,
    TOTAL_BILL_12_MNTH_RA_P_SD,
    TOTAL_BILL_12_MNTH_RA_M_SD,
    TOTAL_BILL_PERC_DIFF,
    0 AS TOTAL_BILL_CLST,
    TOTAL_CLM_12_MNTH_RLNG_AV,
    TOTAL_CLM_12_MNTH_RLNG_SD,
    TOTAL_CLM_12_MNTH_RA_P_SD,
    TOTAL_CLM_12_MNTH_RA_M_SD,
    TOTAL_CLM_PERC_DIFF,
    0 AS TOTAL_CLM_CLST,
    TOTAL_REC_12_MNTH_RLNG_AV,
    TOTAL_REC_12_MNTH_RLNG_SD,
    TOTAL_REC_12_MNTH_RA_P_SD,
    TOTAL_REC_12_MNTH_RA_M_SD,
    TOTAL_REC_PERC_DIFF,
    0 AS TOTAL_REC_CLST,
    TOTAL_UTIL_MEM_12_MNTH_RLNG_AV,
    TOTAL_UTIL_MEM_12_MNTH_RLNG_SD,
    TOTAL_UTIL_MEM_12_MNTH_RA_P_SD,
    TOTAL_UTIL_MEM_12_MNTH_RA_M_SD,
    TOTAL_UTIL_MEM_PERC_DIFF,
    0 AS TOTAL_UTIL_MEM_CLST,
    TOTAL_PROC_CD_12_MNTH_RLNG_AV,
    TOTAL_PROC_CD_12_MNTH_RLNG_SD,
    TOTAL_PROC_CD_12_MNTH_RA_P_SD,
    TOTAL_PROC_CD_12_MNTH_RA_M_SD,
    TOTAL_PROC_CD_PERC_DIFF,
    0 AS TOTAL_PROC_CD_CLST,
    TOTAL_REV_CD_12_MNTH_RLNG_AV,
    TOTAL_REV_CD_12_MNTH_RLNG_SD,
    TOTAL_REV_CD_12_MNTH_RA_P_SD,
    TOTAL_REV_CD_12_MNTH_RA_M_SD,
    TOTAL_REV_CD_PERC_DIFF,
    0 AS TOTAL_REV_CD_CLST,
    TOTAL_SURG_PRC_12_MNTH_RLNG_AV,
    TOTAL_SURG_PRC_12_MNTH_RLNG_SD,
    TOTAL_SURG_PRC_12_MNTH_RA_P_SD,
    TOTAL_SURG_PRC_12_MNTH_RA_M_SD,
    TOTAL_SURG_PRC_PERC_DIFF,
    0 AS TOTAL_SURG_PRC_CLST,
    TOTAL_DX_CD_12_MNTH_RLNG_AV,
    TOTAL_DX_CD_12_MNTH_RLNG_SD,
    TOTAL_DX_CD_12_MNTH_RA_P_SD,
    TOTAL_DX_CD_12_MNTH_RA_M_SD,
    TOTAL_DX_CD_PERC_DIFF,
    0AS TOTAL_DX_CD_CLST,
    TOTAL_ED_REVCD_12_MNTH_RLNG_AV,
    TOTAL_ED_REVCD_12_MNTH_RLNG_SD,
    TOTAL_ED_REVCD_12_MNTH_RA_P_SD,
    TOTAL_ED_REVCD_12_MNTH_RA_M_SD,
    TOTAL_ED_REVCD_PERC_DIFF,
    0 AS TOTAL_ED_REVCD_CLST
FROM
    (
    SELECT
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        TOTAL_BILLED,
        TOTAL_REC,
        TOTAL_PROC_CD,
        TOTAL_REV_CD,
        TOTAL_DX_CD,
        TOTAL_SURG_PROC,
        TOTAL_ED_REV_CD,
        TOTAL_PD_12_MNTH_RLNG_AV,
        TOTAL_PD_12_MNTH_RLNG_SD,
        TOTAL_PD_12_MNTH_RLNG_AV + TOTAL_PD_12_MNTH_RLNG_SD AS TOTAL_PD_12_MNTH_RA_P_SD,
        TOTAL_PD_12_MNTH_RLNG_AV - TOTAL_PD_12_MNTH_RLNG_SD AS TOTAL_PD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_PD>TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_PD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PD-(TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_PD_12_MNTH_RLNG_SD))
                /((TOTAL_PD+(TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_PD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_PD<TOTAL_PD_12_MNTH_RLNG_AV-TOTAL_PD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PD-(TOTAL_PD_12_MNTH_RLNG_AV-TOTAL_PD_12_MNTH_RLNG_SD))
                /((TOTAL_PD+(TOTAL_PD_12_MNTH_RLNG_AV-TOTAL_PD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_PD_PERC_DIFF,
        TOTAL_BILL_12_MNTH_RLNG_AV,
        TOTAL_BILL_12_MNTH_RLNG_SD,
        TOTAL_BILL_12_MNTH_RLNG_AV + TOTAL_BILL_12_MNTH_RLNG_SD AS TOTAL_BILL_12_MNTH_RA_P_SD,
        TOTAL_BILL_12_MNTH_RLNG_AV - TOTAL_BILL_12_MNTH_RLNG_SD AS TOTAL_BILL_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_BILLED>TOTAL_BILL_12_MNTH_RLNG_AV+TOTAL_BILL_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_BILLED-(TOTAL_BILL_12_MNTH_RLNG_AV+TOTAL_BILL_12_MNTH_RLNG_SD))
                /((TOTAL_BILLED+(TOTAL_BILL_12_MNTH_RLNG_AV+TOTAL_BILL_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_BILLED<TOTAL_BILL_12_MNTH_RLNG_AV-TOTAL_BILL_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_BILLED-(TOTAL_BILL_12_MNTH_RLNG_AV-TOTAL_BILL_12_MNTH_RLNG_SD))
                /((TOTAL_BILLED+(TOTAL_BILL_12_MNTH_RLNG_AV-TOTAL_BILL_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_BILL_PERC_DIFF,
        TOTAL_CLM_12_MNTH_RLNG_AV,
        TOTAL_CLM_12_MNTH_RLNG_SD,
        TOTAL_CLM_12_MNTH_RLNG_AV + TOTAL_CLM_12_MNTH_RLNG_SD AS TOTAL_CLM_12_MNTH_RA_P_SD,
        TOTAL_CLM_12_MNTH_RLNG_AV - TOTAL_CLM_12_MNTH_RLNG_SD AS TOTAL_CLM_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_DISTINCT_CLAIMS>TOTAL_CLM_12_MNTH_RLNG_AV+TOTAL_CLM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DISTINCT_CLAIMS-(TOTAL_CLM_12_MNTH_RLNG_AV+TOTAL_CLM_12_MNTH_RLNG_SD))
                /((TOTAL_DISTINCT_CLAIMS+(TOTAL_CLM_12_MNTH_RLNG_AV+TOTAL_CLM_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_DISTINCT_CLAIMS<TOTAL_CLM_12_MNTH_RLNG_AV-TOTAL_CLM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DISTINCT_CLAIMS-(TOTAL_CLM_12_MNTH_RLNG_AV-TOTAL_CLM_12_MNTH_RLNG_SD))
                /((TOTAL_DISTINCT_CLAIMS+(TOTAL_CLM_12_MNTH_RLNG_AV-TOTAL_CLM_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_CLM_PERC_DIFF,
        TOTAL_REC_12_MNTH_RLNG_AV,
        TOTAL_REC_12_MNTH_RLNG_SD,
        TOTAL_REC_12_MNTH_RLNG_AV + TOTAL_REC_12_MNTH_RLNG_SD AS TOTAL_REC_12_MNTH_RA_P_SD,
        TOTAL_REC_12_MNTH_RLNG_AV - TOTAL_REC_12_MNTH_RLNG_SD AS TOTAL_REC_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_REC>TOTAL_REC_12_MNTH_RLNG_AV+TOTAL_REC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REC-(TOTAL_REC_12_MNTH_RLNG_AV+TOTAL_REC_12_MNTH_RLNG_SD))
                /((TOTAL_REC+(TOTAL_REC_12_MNTH_RLNG_AV+TOTAL_REC_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_REC<TOTAL_REC_12_MNTH_RLNG_AV-TOTAL_REC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REC-(TOTAL_REC_12_MNTH_RLNG_AV-TOTAL_REC_12_MNTH_RLNG_SD))
                /((TOTAL_REC+(TOTAL_REC_12_MNTH_RLNG_AV-TOTAL_REC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_REC_PERC_DIFF,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_AV,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_SD,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_AV + TOTAL_UTIL_MEM_12_MNTH_RLNG_SD AS TOTAL_UTIL_MEM_12_MNTH_RA_P_SD,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_AV - TOTAL_UTIL_MEM_12_MNTH_RLNG_SD AS TOTAL_UTIL_MEM_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_UTILIZING_MEMBERS>TOTAL_UTIL_MEM_12_MNTH_RLNG_AV+TOTAL_UTIL_MEM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_UTILIZING_MEMBERS-(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV+TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))
                /((TOTAL_UTILIZING_MEMBERS+(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV+TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_UTILIZING_MEMBERS<TOTAL_UTIL_MEM_12_MNTH_RLNG_AV-TOTAL_UTIL_MEM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_UTILIZING_MEMBERS-(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV-TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))
                /((TOTAL_UTILIZING_MEMBERS+(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV-TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_UTIL_MEM_PERC_DIFF,
        TOTAL_PROC_CD_12_MNTH_RLNG_AV,
        TOTAL_PROC_CD_12_MNTH_RLNG_SD,
        TOTAL_PROC_CD_12_MNTH_RLNG_AV + TOTAL_PROC_CD_12_MNTH_RLNG_SD AS TOTAL_PROC_CD_12_MNTH_RA_P_SD,
        TOTAL_PROC_CD_12_MNTH_RLNG_AV - TOTAL_PROC_CD_12_MNTH_RLNG_SD AS TOTAL_PROC_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_PROC_CD>TOTAL_PROC_CD_12_MNTH_RLNG_AV+TOTAL_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PROC_CD-(TOTAL_PROC_CD_12_MNTH_RLNG_AV+TOTAL_PROC_CD_12_MNTH_RLNG_SD))
                /((TOTAL_PROC_CD+(TOTAL_PROC_CD_12_MNTH_RLNG_AV+TOTAL_PROC_CD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_PROC_CD<TOTAL_PROC_CD_12_MNTH_RLNG_AV-TOTAL_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PROC_CD-(TOTAL_PROC_CD_12_MNTH_RLNG_AV-TOTAL_PROC_CD_12_MNTH_RLNG_SD))
                /((TOTAL_PROC_CD+(TOTAL_PROC_CD_12_MNTH_RLNG_AV-TOTAL_PROC_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_PROC_CD_PERC_DIFF,
        TOTAL_REV_CD_12_MNTH_RLNG_AV,
        TOTAL_REV_CD_12_MNTH_RLNG_SD,
        TOTAL_REV_CD_12_MNTH_RLNG_AV + TOTAL_REV_CD_12_MNTH_RLNG_SD AS TOTAL_REV_CD_12_MNTH_RA_P_SD,
        TOTAL_REV_CD_12_MNTH_RLNG_AV - TOTAL_REV_CD_12_MNTH_RLNG_SD AS TOTAL_REV_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_REV_CD>TOTAL_REV_CD_12_MNTH_RLNG_AV+TOTAL_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REV_CD-(TOTAL_REV_CD_12_MNTH_RLNG_AV+TOTAL_REV_CD_12_MNTH_RLNG_SD))
                /((TOTAL_REV_CD+(TOTAL_REV_CD_12_MNTH_RLNG_AV+TOTAL_REV_CD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_REV_CD<TOTAL_REV_CD_12_MNTH_RLNG_AV-TOTAL_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REV_CD-(TOTAL_REV_CD_12_MNTH_RLNG_AV-TOTAL_REV_CD_12_MNTH_RLNG_SD))
                /((TOTAL_REV_CD+(TOTAL_REV_CD_12_MNTH_RLNG_AV-TOTAL_REV_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_REV_CD_PERC_DIFF,
        TOTAL_SURG_PRC_12_MNTH_RLNG_AV,
        TOTAL_SURG_PRC_12_MNTH_RLNG_SD,
        TOTAL_SURG_PRC_12_MNTH_RLNG_AV + TOTAL_SURG_PRC_12_MNTH_RLNG_SD AS TOTAL_SURG_PRC_12_MNTH_RA_P_SD,
        TOTAL_SURG_PRC_12_MNTH_RLNG_AV - TOTAL_SURG_PRC_12_MNTH_RLNG_SD AS TOTAL_SURG_PRC_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_SURG_PROC>TOTAL_SURG_PRC_12_MNTH_RLNG_AV+TOTAL_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_SURG_PROC-(TOTAL_SURG_PRC_12_MNTH_RLNG_AV+TOTAL_SURG_PRC_12_MNTH_RLNG_SD))
                /((TOTAL_SURG_PROC+(TOTAL_SURG_PRC_12_MNTH_RLNG_AV+TOTAL_SURG_PRC_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_SURG_PROC<TOTAL_SURG_PRC_12_MNTH_RLNG_AV-TOTAL_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_SURG_PROC-(TOTAL_SURG_PRC_12_MNTH_RLNG_AV-TOTAL_SURG_PRC_12_MNTH_RLNG_SD))
                /((TOTAL_SURG_PROC+(TOTAL_SURG_PRC_12_MNTH_RLNG_AV-TOTAL_SURG_PRC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_SURG_PRC_PERC_DIFF,
        TOTAL_DX_CD_12_MNTH_RLNG_AV,
        TOTAL_DX_CD_12_MNTH_RLNG_SD,
        TOTAL_DX_CD_12_MNTH_RLNG_AV + TOTAL_DX_CD_12_MNTH_RLNG_SD AS TOTAL_DX_CD_12_MNTH_RA_P_SD,
        TOTAL_DX_CD_12_MNTH_RLNG_AV - TOTAL_DX_CD_12_MNTH_RLNG_SD AS TOTAL_DX_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_DX_CD>TOTAL_DX_CD_12_MNTH_RLNG_AV+TOTAL_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DX_CD-(TOTAL_DX_CD_12_MNTH_RLNG_AV+TOTAL_DX_CD_12_MNTH_RLNG_SD))
                /((TOTAL_DX_CD+(TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_DX_CD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_DX_CD<TOTAL_DX_CD_12_MNTH_RLNG_AV-TOTAL_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DX_CD-(TOTAL_DX_CD_12_MNTH_RLNG_AV-TOTAL_DX_CD_12_MNTH_RLNG_SD))
                /((TOTAL_DX_CD+(TOTAL_DX_CD_12_MNTH_RLNG_AV-TOTAL_DX_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_DX_CD_PERC_DIFF,
        TOTAL_ED_REVCD_12_MNTH_RLNG_AV,
        TOTAL_ED_REVCD_12_MNTH_RLNG_SD,
        TOTAL_ED_REVCD_12_MNTH_RLNG_AV + TOTAL_ED_REVCD_12_MNTH_RLNG_SD AS TOTAL_ED_REVCD_12_MNTH_RA_P_SD,
        TOTAL_ED_REVCD_12_MNTH_RLNG_AV - TOTAL_ED_REVCD_12_MNTH_RLNG_SD AS TOTAL_ED_REVCD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_ED_REV_CD>TOTAL_ED_REVCD_12_MNTH_RLNG_AV+TOTAL_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_ED_REV_CD-(TOTAL_ED_REVCD_12_MNTH_RLNG_AV+TOTAL_ED_REVCD_12_MNTH_RLNG_SD))
                /((TOTAL_ED_REV_CD+(TOTAL_ED_REVCD_12_MNTH_RLNG_AV+TOTAL_ED_REVCD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_ED_REV_CD<TOTAL_ED_REVCD_12_MNTH_RLNG_AV-TOTAL_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_ED_REV_CD-(TOTAL_ED_REVCD_12_MNTH_RLNG_AV-TOTAL_ED_REVCD_12_MNTH_RLNG_SD))
                /((TOTAL_ED_REV_CD+(TOTAL_ED_REVCD_12_MNTH_RLNG_AV-TOTAL_ED_REVCD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_ED_REVCD_PERC_DIFF
     FROM
--    DQ.INF_B_DA_MNTH_MCO_CLMTYP_TL
 (
 SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        TOTAL_BILLED,
        TOTAL_REC,
        TOTAL_PROC_CD,
        TOTAL_REV_CD,
        TOTAL_DX_CD,
        TOTAL_SURG_PROC,
        TOTAL_ED_REV_CD,
    AVG(TOTAL_PD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_PD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PD_12_MNTH_RLNG_SD,
    AVG(TOTAL_BILLED)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_BILL_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_BILLED)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_BILL_12_MNTH_RLNG_SD,
    AVG(TOTAL_DISTINCT_CLAIMS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_CLM_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_DISTINCT_CLAIMS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_CLM_12_MNTH_RLNG_SD,
    AVG(TOTAL_REC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REC_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_REC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REC_12_MNTH_RLNG_SD,
    AVG(TOTAL_UTILIZING_MEMBERS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_UTIL_MEM_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_UTILIZING_MEMBERS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_UTIL_MEM_12_MNTH_RLNG_SD,
    AVG(TOTAL_PROC_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PROC_CD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_PROC_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PROC_CD_12_MNTH_RLNG_SD,
    AVG(TOTAL_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REV_CD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REV_CD_12_MNTH_RLNG_SD,
    AVG(TOTAL_SURG_PROC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_SURG_PRC_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_SURG_PROC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_SURG_PRC_12_MNTH_RLNG_SD,
    AVG(TOTAL_DX_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_DX_CD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_DX_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_DX_CD_12_MNTH_RLNG_SD,
    AVG(TOTAL_ED_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_ED_REVCD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_ED_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_ED_REVCD_12_MNTH_RLNG_SD
  FROM (
    SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        enc.CDE_CLM_TYPE,
        TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MNTH,
        COUNT(DISTINCT enc.ENC_CLAIM_NO) AS TOTAL_DISTINCT_CLAIMS,
        COUNT(DISTINCT ID_MEDICAID_CRNT) AS TOTAL_UTILIZING_MEMBERS,
        SUM(enc.AMT_PAID) AS TOTAL_PD,
        SUM(enc.AMT_BILLED) AS TOTAL_BILLED,
        AVG(enc.AMT_PAID) AS AVG_TOTAL_PD,
        AVG(enc.AMT_BILLED) AS AVG_TOTAL_BILLED,
        MIN(enc.AMT_PAID) AS MIN_TOTAL_PD,
        MAX(enc.AMT_PAID) AS MAX_TOTAL_PD,
        STDDEV(enc.AMT_PAID) AS STDEV_TOTAL_PD,
        MEDIAN(enc.AMT_PAID) AS MED_TOTAL_PD,
        COUNT(DISTINCT enc.ENC_CLAIM_NO||enc.ENC_CLAIM_SUFFIX) AS TOTAL_REC,
        SUM(PROC_CD_CTR) AS TOTAL_PROC_CD,
        SUM(REV_CD_CTR) AS TOTAL_REV_CD,
        SUM(SURG_PROC_CT) AS TOTAL_SURG_PROC,
        SUM(DX_CD_CT) AS TOTAL_DX_CD,
        SUM(ED_REV_CD_CTR) AS TOTAL_ED_REV_CD      
    FROM INF_B_DA_MNTH_MCO_ACO_BASE_ALERT enc
    WHERE DQ_BATCH_SEQ = TO_NUMBER('$DA_BATCH_SEQ','999999')
    GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,    
        enc.CLAIM_MCE,
        enc.CDE_CLM_TYPE,
        TRUNC(enc.DOS_FROM_DT,'month')
  )
  GROUP BY 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_PD,
        TOTAL_BILLED,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        MED_TOTAL_PD,
        TOTAL_REC,
        TOTAL_PROC_CD,
        TOTAL_REV_CD,
        TOTAL_DX_CD,
        TOTAL_SURG_PROC,
        TOTAL_ED_REV_CD
        
 )
)
    ORDER BY CLAIM_MCE, CDE_CLM_TYPE, SERVICE_MNTH
        

-- INF_B_DA_MNTH_MCO_ACO_CLMTYP_ALERT

SELECT
    RUN_DATE,
    DQ_BATCH_SEQ,
    CLAIM_MCE,
    CLAIM_ACO_MCE,
    CDE_CLM_TYPE,
    SERVICE_MNTH,
    TOTAL_CLM,
    TOTAL_UTIL_MEM,
    TOTAL_PD,
    TOTAL_BILLED,
    TOTAL_REC,
    TOTAL_PROC_CD,
    TOTAL_REV_CD,
    TOTAL_DX_CD,
    TOTAL_SURG_PROC,
    TOTAL_ED_REV_CD,
    TOTAL_PD_12_MNTH_RLNG_AV,
    TOTAL_PD_12_MNTH_RLNG_SD,
    TOTAL_PD_12_MNTH_RA_P_SD,
    TOTAL_PD_12_MNTH_RA_M_SD,
    TOTAL_PD_PERC_DIFF,
    0 AS TOTAL_PD_CLST,
    TOTAL_BILL_12_MNTH_RLNG_AV,
    TOTAL_BILL_12_MNTH_RLNG_SD,
    TOTAL_BILL_12_MNTH_RA_P_SD,
    TOTAL_BILL_12_MNTH_RA_M_SD,
    TOTAL_BILL_PERC_DIFF,
    0 AS TOTAL_BILL_CLST,
    TOTAL_CLM_12_MNTH_RLNG_AV,
    TOTAL_CLM_12_MNTH_RLNG_SD,
    TOTAL_CLM_12_MNTH_RA_P_SD,
    TOTAL_CLM_12_MNTH_RA_M_SD,
    TOTAL_CLM_PERC_DIFF,
    0 AS TOTAL_CLM_CLST,
    TOTAL_REC_12_MNTH_RLNG_AV,
    TOTAL_REC_12_MNTH_RLNG_SD,
    TOTAL_REC_12_MNTH_RA_P_SD,
    TOTAL_REC_12_MNTH_RA_M_SD,
    TOTAL_REC_PERC_DIFF,
    0 AS TOTAL_REC_CLST,
    TOTAL_UTIL_MEM_12_MNTH_RLNG_AV,
    TOTAL_UTIL_MEM_12_MNTH_RLNG_SD,
    TOTAL_UTIL_MEM_12_MNTH_RA_P_SD,
    TOTAL_UTIL_MEM_12_MNTH_RA_M_SD,
    TOTAL_UTIL_MEM_PERC_DIFF,
    0  AS TOTAL_UTIL_MEM_CLST,
    TOTAL_PROC_CD_12_MNTH_RLNG_AV,
    TOTAL_PROC_CD_12_MNTH_RLNG_SD,
    TOTAL_PROC_CD_12_MNTH_RA_P_SD,
    TOTAL_PROC_CD_12_MNTH_RA_M_SD,
    TOTAL_PROC_CD_PERC_DIFF,
    0 AS TOTAL_PROC_CD_CLST,
    TOTAL_REV_CD_12_MNTH_RLNG_AV,
    TOTAL_REV_CD_12_MNTH_RLNG_SD,
    TOTAL_REV_CD_12_MNTH_RA_P_SD,
    TOTAL_REV_CD_12_MNTH_RA_M_SD,
    TOTAL_REV_CD_PERC_DIFF,
    0 AS TOTAL_REV_CD_CLST,
    TOTAL_SURG_PRC_12_MNTH_RLNG_AV,
    TOTAL_SURG_PRC_12_MNTH_RLNG_SD,
    TOTAL_SURG_PRC_12_MNTH_RA_P_SD,
    TOTAL_SURG_PRC_12_MNTH_RA_M_SD,
    TOTAL_SURG_PRC_PERC_DIFF,
    0 AS TOTAL_SURG_PRC_CLST,
    TOTAL_DX_CD_12_MNTH_RLNG_AV,
    TOTAL_DX_CD_12_MNTH_RLNG_SD,
    TOTAL_DX_CD_12_MNTH_RA_P_SD,
    TOTAL_DX_CD_12_MNTH_RA_M_SD,
    TOTAL_DX_CD_PERC_DIFF,
    0 AS TOTAL_DX_CD_CLST,
    TOTAL_ED_REVCD_12_MNTH_RLNG_AV,
    TOTAL_ED_REVCD_12_MNTH_RLNG_SD,
    TOTAL_ED_REVCD_12_MNTH_RA_P_SD,
    TOTAL_ED_REVCD_12_MNTH_RA_M_SD,
    TOTAL_ED_REVCD_PERC_DIFF,
    0 AS TOTAL_ED_REVCD_CLST
FROM
    (
    SELECT
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS AS TOTAL_CLM,
        TOTAL_UTILIZING_MEMBERS AS TOTAL_UTIL_MEM,
        TOTAL_PD,
        TOTAL_BILLED,
        TOTAL_REC,
        TOTAL_PROC_CD,
        TOTAL_REV_CD,
        TOTAL_DX_CD,
        TOTAL_SURG_PROC,
        TOTAL_ED_REV_CD,
        TOTAL_PD_12_MNTH_RLNG_AV,
        TOTAL_PD_12_MNTH_RLNG_SD,
        TOTAL_PD_12_MNTH_RLNG_AV + TOTAL_PD_12_MNTH_RLNG_SD AS TOTAL_PD_12_MNTH_RA_P_SD,
        TOTAL_PD_12_MNTH_RLNG_AV - TOTAL_PD_12_MNTH_RLNG_SD AS TOTAL_PD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_PD>TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_PD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PD-(TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_PD_12_MNTH_RLNG_SD))
                /((TOTAL_PD+(TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_PD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_PD<TOTAL_PD_12_MNTH_RLNG_AV-TOTAL_PD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PD-(TOTAL_PD_12_MNTH_RLNG_AV-TOTAL_PD_12_MNTH_RLNG_SD))
                /((TOTAL_PD+(TOTAL_PD_12_MNTH_RLNG_AV-TOTAL_PD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_PD_PERC_DIFF,
        TOTAL_BILL_12_MNTH_RLNG_AV,
        TOTAL_BILL_12_MNTH_RLNG_SD,
        TOTAL_BILL_12_MNTH_RLNG_AV + TOTAL_BILL_12_MNTH_RLNG_SD AS TOTAL_BILL_12_MNTH_RA_P_SD,
        TOTAL_BILL_12_MNTH_RLNG_AV - TOTAL_BILL_12_MNTH_RLNG_SD AS TOTAL_BILL_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_BILLED>TOTAL_BILL_12_MNTH_RLNG_AV+TOTAL_BILL_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_BILLED-(TOTAL_BILL_12_MNTH_RLNG_AV+TOTAL_BILL_12_MNTH_RLNG_SD))
                /((TOTAL_BILLED+(TOTAL_BILL_12_MNTH_RLNG_AV+TOTAL_BILL_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_BILLED<TOTAL_BILL_12_MNTH_RLNG_AV-TOTAL_BILL_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_BILLED-(TOTAL_BILL_12_MNTH_RLNG_AV-TOTAL_BILL_12_MNTH_RLNG_SD))
                /((TOTAL_BILLED+(TOTAL_BILL_12_MNTH_RLNG_AV-TOTAL_BILL_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_BILL_PERC_DIFF,
        TOTAL_CLM_12_MNTH_RLNG_AV,
        TOTAL_CLM_12_MNTH_RLNG_SD,
        TOTAL_CLM_12_MNTH_RLNG_AV + TOTAL_CLM_12_MNTH_RLNG_SD AS TOTAL_CLM_12_MNTH_RA_P_SD,
        TOTAL_CLM_12_MNTH_RLNG_AV - TOTAL_CLM_12_MNTH_RLNG_SD AS TOTAL_CLM_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_DISTINCT_CLAIMS>TOTAL_CLM_12_MNTH_RLNG_AV+TOTAL_CLM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DISTINCT_CLAIMS-(TOTAL_CLM_12_MNTH_RLNG_AV+TOTAL_CLM_12_MNTH_RLNG_SD))
                /((TOTAL_DISTINCT_CLAIMS+(TOTAL_CLM_12_MNTH_RLNG_AV+TOTAL_CLM_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_DISTINCT_CLAIMS<TOTAL_CLM_12_MNTH_RLNG_AV-TOTAL_CLM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DISTINCT_CLAIMS-(TOTAL_CLM_12_MNTH_RLNG_AV-TOTAL_CLM_12_MNTH_RLNG_SD))
                /((TOTAL_DISTINCT_CLAIMS+(TOTAL_CLM_12_MNTH_RLNG_AV-TOTAL_CLM_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_CLM_PERC_DIFF,
        TOTAL_REC_12_MNTH_RLNG_AV,
        TOTAL_REC_12_MNTH_RLNG_SD,
        TOTAL_REC_12_MNTH_RLNG_AV + TOTAL_REC_12_MNTH_RLNG_SD AS TOTAL_REC_12_MNTH_RA_P_SD,
        TOTAL_REC_12_MNTH_RLNG_AV - TOTAL_REC_12_MNTH_RLNG_SD AS TOTAL_REC_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_REC>TOTAL_REC_12_MNTH_RLNG_AV+TOTAL_REC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REC-(TOTAL_REC_12_MNTH_RLNG_AV+TOTAL_REC_12_MNTH_RLNG_SD))
                /((TOTAL_REC+(TOTAL_REC_12_MNTH_RLNG_AV+TOTAL_REC_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_REC<TOTAL_REC_12_MNTH_RLNG_AV-TOTAL_REC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REC-(TOTAL_REC_12_MNTH_RLNG_AV-TOTAL_REC_12_MNTH_RLNG_SD))
                /((TOTAL_REC+(TOTAL_REC_12_MNTH_RLNG_AV-TOTAL_REC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_REC_PERC_DIFF,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_AV,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_SD,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_AV + TOTAL_UTIL_MEM_12_MNTH_RLNG_SD AS TOTAL_UTIL_MEM_12_MNTH_RA_P_SD,
        TOTAL_UTIL_MEM_12_MNTH_RLNG_AV - TOTAL_UTIL_MEM_12_MNTH_RLNG_SD AS TOTAL_UTIL_MEM_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_UTILIZING_MEMBERS>TOTAL_UTIL_MEM_12_MNTH_RLNG_AV+TOTAL_UTIL_MEM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_UTILIZING_MEMBERS-(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV+TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))
                /((TOTAL_UTILIZING_MEMBERS+(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV+TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_UTILIZING_MEMBERS<TOTAL_UTIL_MEM_12_MNTH_RLNG_AV-TOTAL_UTIL_MEM_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_UTILIZING_MEMBERS-(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV-TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))
                /((TOTAL_UTILIZING_MEMBERS+(TOTAL_UTIL_MEM_12_MNTH_RLNG_AV-TOTAL_UTIL_MEM_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_UTIL_MEM_PERC_DIFF,
        TOTAL_PROC_CD_12_MNTH_RLNG_AV,
        TOTAL_PROC_CD_12_MNTH_RLNG_SD,
        TOTAL_PROC_CD_12_MNTH_RLNG_AV + TOTAL_PROC_CD_12_MNTH_RLNG_SD AS TOTAL_PROC_CD_12_MNTH_RA_P_SD,
        TOTAL_PROC_CD_12_MNTH_RLNG_AV - TOTAL_PROC_CD_12_MNTH_RLNG_SD AS TOTAL_PROC_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_PROC_CD>TOTAL_PROC_CD_12_MNTH_RLNG_AV+TOTAL_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PROC_CD-(TOTAL_PROC_CD_12_MNTH_RLNG_AV+TOTAL_PROC_CD_12_MNTH_RLNG_SD))
                /((TOTAL_PROC_CD+(TOTAL_PROC_CD_12_MNTH_RLNG_AV+TOTAL_PROC_CD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_PROC_CD<TOTAL_PROC_CD_12_MNTH_RLNG_AV-TOTAL_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_PROC_CD-(TOTAL_PROC_CD_12_MNTH_RLNG_AV-TOTAL_PROC_CD_12_MNTH_RLNG_SD))
                /((TOTAL_PROC_CD+(TOTAL_PROC_CD_12_MNTH_RLNG_AV-TOTAL_PROC_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_PROC_CD_PERC_DIFF,
        TOTAL_REV_CD_12_MNTH_RLNG_AV,
        TOTAL_REV_CD_12_MNTH_RLNG_SD,
        TOTAL_REV_CD_12_MNTH_RLNG_AV + TOTAL_REV_CD_12_MNTH_RLNG_SD AS TOTAL_REV_CD_12_MNTH_RA_P_SD,
        TOTAL_REV_CD_12_MNTH_RLNG_AV - TOTAL_REV_CD_12_MNTH_RLNG_SD AS TOTAL_REV_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_REV_CD>TOTAL_REV_CD_12_MNTH_RLNG_AV+TOTAL_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REV_CD-(TOTAL_REV_CD_12_MNTH_RLNG_AV+TOTAL_REV_CD_12_MNTH_RLNG_SD))
                /((TOTAL_REV_CD+(TOTAL_REV_CD_12_MNTH_RLNG_AV+TOTAL_REV_CD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_REV_CD<TOTAL_REV_CD_12_MNTH_RLNG_AV-TOTAL_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_REV_CD-(TOTAL_REV_CD_12_MNTH_RLNG_AV-TOTAL_REV_CD_12_MNTH_RLNG_SD))
                /((TOTAL_REV_CD+(TOTAL_REV_CD_12_MNTH_RLNG_AV-TOTAL_REV_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_REV_CD_PERC_DIFF,
        TOTAL_SURG_PRC_12_MNTH_RLNG_AV,
        TOTAL_SURG_PRC_12_MNTH_RLNG_SD,
        TOTAL_SURG_PRC_12_MNTH_RLNG_AV + TOTAL_SURG_PRC_12_MNTH_RLNG_SD AS TOTAL_SURG_PRC_12_MNTH_RA_P_SD,
        TOTAL_SURG_PRC_12_MNTH_RLNG_AV - TOTAL_SURG_PRC_12_MNTH_RLNG_SD AS TOTAL_SURG_PRC_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_SURG_PROC>TOTAL_SURG_PRC_12_MNTH_RLNG_AV+TOTAL_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_SURG_PROC-(TOTAL_SURG_PRC_12_MNTH_RLNG_AV+TOTAL_SURG_PRC_12_MNTH_RLNG_SD))
                /((TOTAL_SURG_PROC+(TOTAL_SURG_PRC_12_MNTH_RLNG_AV+TOTAL_SURG_PRC_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_SURG_PROC<TOTAL_SURG_PRC_12_MNTH_RLNG_AV-TOTAL_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_SURG_PROC-(TOTAL_SURG_PRC_12_MNTH_RLNG_AV-TOTAL_SURG_PRC_12_MNTH_RLNG_SD))
                /((TOTAL_SURG_PROC+(TOTAL_SURG_PRC_12_MNTH_RLNG_AV-TOTAL_SURG_PRC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_SURG_PRC_PERC_DIFF,
        TOTAL_DX_CD_12_MNTH_RLNG_AV,
        TOTAL_DX_CD_12_MNTH_RLNG_SD,
        TOTAL_DX_CD_12_MNTH_RLNG_AV + TOTAL_DX_CD_12_MNTH_RLNG_SD AS TOTAL_DX_CD_12_MNTH_RA_P_SD,
        TOTAL_DX_CD_12_MNTH_RLNG_AV - TOTAL_DX_CD_12_MNTH_RLNG_SD AS TOTAL_DX_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_DX_CD>TOTAL_DX_CD_12_MNTH_RLNG_AV+TOTAL_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DX_CD-(TOTAL_DX_CD_12_MNTH_RLNG_AV+TOTAL_DX_CD_12_MNTH_RLNG_SD))
                /((TOTAL_DX_CD+(TOTAL_PD_12_MNTH_RLNG_AV+TOTAL_DX_CD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_DX_CD<TOTAL_DX_CD_12_MNTH_RLNG_AV-TOTAL_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_DX_CD-(TOTAL_DX_CD_12_MNTH_RLNG_AV-TOTAL_DX_CD_12_MNTH_RLNG_SD))
                /((TOTAL_DX_CD+(TOTAL_DX_CD_12_MNTH_RLNG_AV-TOTAL_DX_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_DX_CD_PERC_DIFF,
        TOTAL_ED_REVCD_12_MNTH_RLNG_AV,
        TOTAL_ED_REVCD_12_MNTH_RLNG_SD,
        TOTAL_ED_REVCD_12_MNTH_RLNG_AV + TOTAL_ED_REVCD_12_MNTH_RLNG_SD AS TOTAL_ED_REVCD_12_MNTH_RA_P_SD,
        TOTAL_ED_REVCD_12_MNTH_RLNG_AV - TOTAL_ED_REVCD_12_MNTH_RLNG_SD AS TOTAL_ED_REVCD_12_MNTH_RA_M_SD,
        CASE 
            WHEN TOTAL_ED_REV_CD>TOTAL_ED_REVCD_12_MNTH_RLNG_AV+TOTAL_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_ED_REV_CD-(TOTAL_ED_REVCD_12_MNTH_RLNG_AV+TOTAL_ED_REVCD_12_MNTH_RLNG_SD))
                /((TOTAL_ED_REV_CD+(TOTAL_ED_REVCD_12_MNTH_RLNG_AV+TOTAL_ED_REVCD_12_MNTH_RLNG_SD))/2))
            WHEN TOTAL_ED_REV_CD<TOTAL_ED_REVCD_12_MNTH_RLNG_AV-TOTAL_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((TOTAL_ED_REV_CD-(TOTAL_ED_REVCD_12_MNTH_RLNG_AV-TOTAL_ED_REVCD_12_MNTH_RLNG_SD))
                /((TOTAL_ED_REV_CD+(TOTAL_ED_REVCD_12_MNTH_RLNG_AV-TOTAL_ED_REVCD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS TOTAL_ED_REVCD_PERC_DIFF
    FROM 
--    DQ.INF_B_DA_MNTH_MCO_ACO_CLMTYP_TL
 (
 SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        TOTAL_BILLED,
        TOTAL_REC,
        TOTAL_PROC_CD,
        TOTAL_REV_CD,
        TOTAL_DX_CD,
        TOTAL_SURG_PROC,
        TOTAL_ED_REV_CD,
    AVG(TOTAL_PD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_PD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PD_12_MNTH_RLNG_SD,
    AVG(TOTAL_BILLED)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_BILL_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_BILLED)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_BILL_12_MNTH_RLNG_SD,
    AVG(TOTAL_DISTINCT_CLAIMS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_CLM_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_DISTINCT_CLAIMS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_CLM_12_MNTH_RLNG_SD,
    AVG(TOTAL_REC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REC_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_REC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REC_12_MNTH_RLNG_SD,
    AVG(TOTAL_UTILIZING_MEMBERS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_UTIL_MEM_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_UTILIZING_MEMBERS)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_UTIL_MEM_12_MNTH_RLNG_SD,
    AVG(TOTAL_PROC_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PROC_CD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_PROC_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_PROC_CD_12_MNTH_RLNG_SD,
    AVG(TOTAL_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REV_CD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_REV_CD_12_MNTH_RLNG_SD,
    AVG(TOTAL_SURG_PROC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_SURG_PRC_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_SURG_PROC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_SURG_PRC_12_MNTH_RLNG_SD,
    AVG(TOTAL_DX_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_DX_CD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_DX_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_DX_CD_12_MNTH_RLNG_SD,
    AVG(TOTAL_ED_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_ED_REVCD_12_MNTH_RLNG_AV,
    STDDEV(TOTAL_ED_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS TOTAL_ED_REVCD_12_MNTH_RLNG_SD
  FROM (
    SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        enc.CLAIM_MCE,
        CLAIM_ACO_MCE,
        enc.CDE_CLM_TYPE,
        TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MNTH,
        COUNT(DISTINCT enc.ENC_CLAIM_NO) AS TOTAL_DISTINCT_CLAIMS,
        COUNT(DISTINCT ID_MEDICAID_CRNT) AS TOTAL_UTILIZING_MEMBERS,
        SUM(enc.AMT_PAID) AS TOTAL_PD,
        SUM(enc.AMT_BILLED) AS TOTAL_BILLED,
        AVG(enc.AMT_PAID) AS AVG_TOTAL_PD,
        AVG(enc.AMT_BILLED) AS AVG_TOTAL_BILLED,
        MIN(enc.AMT_PAID) AS MIN_TOTAL_PD,
        MAX(enc.AMT_PAID) AS MAX_TOTAL_PD,
        STDDEV(enc.AMT_PAID) AS STDEV_TOTAL_PD,
        MEDIAN(enc.AMT_PAID) AS MED_TOTAL_PD,
        COUNT(DISTINCT enc.ENC_CLAIM_NO||enc.ENC_CLAIM_SUFFIX) AS TOTAL_REC,
        SUM(PROC_CD_CTR) AS TOTAL_PROC_CD,
        SUM(REV_CD_CTR) AS TOTAL_REV_CD,
        SUM(SURG_PROC_CT) AS TOTAL_SURG_PROC,
        SUM(DX_CD_CT) AS TOTAL_DX_CD,
        SUM(ED_REV_CD_CTR) AS TOTAL_ED_REV_CD    
    FROM INF_B_DA_MNTH_MCO_ACO_BASE_ALERT enc
    WHERE DQ_BATCH_SEQ = TO_NUMBER('$DA_BATCH_SEQ','999999')
    GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,
        enc.CLAIM_MCE,
        enc.CLAIM_ACO_MCE,
        enc.CDE_CLM_TYPE,
        TRUNC(enc.DOS_FROM_DT,'month')
  )
  GROUP BY 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_PD,
        TOTAL_BILLED,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        MED_TOTAL_PD,
        TOTAL_REC,
        TOTAL_PROC_CD,
        TOTAL_REV_CD,
        TOTAL_DX_CD,
        TOTAL_SURG_PROC,
        TOTAL_ED_REV_CD
        
 )
)
    ORDER BY CLAIM_MCE, CLAIM_ACO_MCE, CDE_CLM_TYPE, SERVICE_MNTH
    
-- INF_B_DA_MNTH_CLMNUM_MCO_CLMTYP_ALERT

SELECT
    RUN_DATE,
    DQ_BATCH_SEQ,
    CLAIM_MCE,
    CDE_CLM_TYPE,
    SERVICE_MNTH,
    AVG_TOTAL_PD,
    AVG_TOTAL_BILLED,
    AVG_REC,
    AVG_PROC_CD,
    AVG_REV_CD,
    AVG_DX_CD,
    AVG_SURG_PROC,
    AVG_ED_REV_CD,
    AVG_PD_12_MNTH_RLNG_AV,
    AVG_PD_12_MNTH_RLNG_SD,
    AVG_PD_12_MNTH_RA_P_SD,
    AVG_PD_12_MNTH_RA_M_SD,
    AVG_PD_PERC_DIFF,
    0 AS AVG_PD_CLST,
    AVG_BILL_12_MNTH_RLNG_AV,
    AVG_BILL_12_MNTH_RLNG_SD,
    AVG_BILL_12_MNTH_RA_P_SD,
    AVG_BILL_12_MNTH_RA_M_SD,
    AVG_BILL_PERC_DIFF,
    0 AS AVG_BILL_CLST,
    AVG_REC_12_MNTH_RLNG_AV,
    AVG_REC_12_MNTH_RLNG_SD,
    AVG_REC_12_MNTH_RA_P_SD,
    AVG_REC_12_MNTH_RA_M_SD,
    AVG_REC_PERC_DIFF,
    0 AS AVG_REC_CLST,
    AVG_PROC_CD_12_MNTH_RLNG_AV,
    AVG_PROC_CD_12_MNTH_RLNG_SD,
    AVG_PROC_CD_12_MNTH_RA_P_SD,
    AVG_PROC_CD_12_MNTH_RA_M_SD,
    AVG_PROC_CD_PERC_DIFF,
    0 AS AVG_PROC_CD_CLST,
    AVG_REV_CD_12_MNTH_RLNG_AV,
    AVG_REV_CD_12_MNTH_RLNG_SD,
    AVG_REV_CD_12_MNTH_RA_P_SD,
    AVG_REV_CD_12_MNTH_RA_M_SD,
    AVG_REV_CD_PERC_DIFF,
    0 AS AVG_REV_CD_CLST,
    AVG_SURG_PRC_12_MNTH_RLNG_AV,
    AVG_SURG_PRC_12_MNTH_RLNG_SD,
    AVG_SURG_PRC_12_MNTH_RA_P_SD,
    AVG_SURG_PRC_12_MNTH_RA_M_SD,
    AVG_SURG_PRC_PERC_DIFF,
    0 AS AVG_SURG_PRC_CLST,
    AVG_DX_CD_12_MNTH_RLNG_AV,
    AVG_DX_CD_12_MNTH_RLNG_SD,
    AVG_DX_CD_12_MNTH_RA_P_SD,
    AVG_DX_CD_12_MNTH_RA_M_SD,
    AVG_DX_CD_PERC_DIFF,
    0 AS AVG_DX_CD_CLST,
    AVG_ED_REVCD_12_MNTH_RLNG_AV,
    AVG_ED_REVCD_12_MNTH_RLNG_SD,
    AVG_ED_REVCD_12_MNTH_RA_P_SD,
    AVG_ED_REVCD_12_MNTH_RA_M_SD,
    AVG_ED_REVCD_PERC_DIFF,
    0 AS AVG_ED_REVCD_CLST
FROM
    (
    SELECT
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        AVG_TOTAL_PD,
        AVG_TOTAL_BILLED,
        AVG_REC,
        AVG_PROC_CD,
        AVG_REV_CD,
        AVG_DX_CD,
        AVG_SURG_PROC,
        AVG_ED_REV_CD,
        AVG_PD_12_MNTH_RLNG_AV,
        AVG_PD_12_MNTH_RLNG_SD,
        AVG_PD_12_MNTH_RLNG_AV + AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_P_SD,
        AVG_PD_12_MNTH_RLNG_AV - AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_PD>AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_PD<AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_PD_PERC_DIFF,
        AVG_BILL_12_MNTH_RLNG_AV,
        AVG_BILL_12_MNTH_RLNG_SD,
        AVG_BILL_12_MNTH_RLNG_AV + AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_P_SD,
        AVG_BILL_12_MNTH_RLNG_AV - AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_BILLED>AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_BILLED<AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_BILL_PERC_DIFF,
        AVG_REC_12_MNTH_RLNG_AV,
        AVG_REC_12_MNTH_RLNG_SD,
        AVG_REC_12_MNTH_RLNG_AV + AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_P_SD,
        AVG_REC_12_MNTH_RLNG_AV - AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_REC>AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))/2))
            WHEN AVG_REC<AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_REC_PERC_DIFF,
        AVG_PROC_CD_12_MNTH_RLNG_AV,
        AVG_PROC_CD_12_MNTH_RLNG_SD,
        AVG_PROC_CD_12_MNTH_RLNG_AV + AVG_PROC_CD_12_MNTH_RLNG_SD AS AVG_PROC_CD_12_MNTH_RA_P_SD,
        AVG_PROC_CD_12_MNTH_RLNG_AV - AVG_PROC_CD_12_MNTH_RLNG_SD AS AVG_PROC_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_PROC_CD>AVG_PROC_CD_12_MNTH_RLNG_AV+AVG_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_PROC_CD-(AVG_PROC_CD_12_MNTH_RLNG_AV+AVG_PROC_CD_12_MNTH_RLNG_SD))
                /((AVG_PROC_CD+(AVG_PROC_CD_12_MNTH_RLNG_AV+AVG_PROC_CD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_PROC_CD<AVG_PROC_CD_12_MNTH_RLNG_AV-AVG_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_PROC_CD-(AVG_PROC_CD_12_MNTH_RLNG_AV-AVG_PROC_CD_12_MNTH_RLNG_SD))
                /((AVG_PROC_CD+(AVG_PROC_CD_12_MNTH_RLNG_AV-AVG_PROC_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_PROC_CD_PERC_DIFF,
        AVG_REV_CD_12_MNTH_RLNG_AV,
        AVG_REV_CD_12_MNTH_RLNG_SD,
        AVG_REV_CD_12_MNTH_RLNG_AV + AVG_REV_CD_12_MNTH_RLNG_SD AS AVG_REV_CD_12_MNTH_RA_P_SD,
        AVG_REV_CD_12_MNTH_RLNG_AV - AVG_REV_CD_12_MNTH_RLNG_SD AS AVG_REV_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_REV_CD>AVG_REV_CD_12_MNTH_RLNG_AV+AVG_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_REV_CD-(AVG_REV_CD_12_MNTH_RLNG_AV+AVG_REV_CD_12_MNTH_RLNG_SD))
                /((AVG_REV_CD+(AVG_REV_CD_12_MNTH_RLNG_AV+AVG_REV_CD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_REV_CD<AVG_REV_CD_12_MNTH_RLNG_AV-AVG_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_REV_CD-(AVG_REV_CD_12_MNTH_RLNG_AV-AVG_REV_CD_12_MNTH_RLNG_SD))
                /((AVG_REV_CD+(AVG_REV_CD_12_MNTH_RLNG_AV-AVG_REV_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_REV_CD_PERC_DIFF,
        AVG_SURG_PRC_12_MNTH_RLNG_AV,
        AVG_SURG_PRC_12_MNTH_RLNG_SD,
        AVG_SURG_PRC_12_MNTH_RLNG_AV + AVG_SURG_PRC_12_MNTH_RLNG_SD AS AVG_SURG_PRC_12_MNTH_RA_P_SD,
        AVG_SURG_PRC_12_MNTH_RLNG_AV - AVG_SURG_PRC_12_MNTH_RLNG_SD AS AVG_SURG_PRC_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_SURG_PROC>AVG_SURG_PRC_12_MNTH_RLNG_AV+AVG_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((AVG_SURG_PROC-(AVG_SURG_PRC_12_MNTH_RLNG_AV+AVG_SURG_PRC_12_MNTH_RLNG_SD))
                /((AVG_SURG_PROC+(AVG_SURG_PRC_12_MNTH_RLNG_AV+AVG_SURG_PRC_12_MNTH_RLNG_SD))/2))
            WHEN AVG_SURG_PROC<AVG_SURG_PRC_12_MNTH_RLNG_AV-AVG_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((AVG_SURG_PROC-(AVG_SURG_PRC_12_MNTH_RLNG_AV-AVG_SURG_PRC_12_MNTH_RLNG_SD))
                /((AVG_SURG_PROC+(AVG_SURG_PRC_12_MNTH_RLNG_AV-AVG_SURG_PRC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_SURG_PRC_PERC_DIFF,
        AVG_DX_CD_12_MNTH_RLNG_AV,
        AVG_DX_CD_12_MNTH_RLNG_SD,
        AVG_DX_CD_12_MNTH_RLNG_AV + AVG_DX_CD_12_MNTH_RLNG_SD AS AVG_DX_CD_12_MNTH_RA_P_SD,
        AVG_DX_CD_12_MNTH_RLNG_AV - AVG_DX_CD_12_MNTH_RLNG_SD AS AVG_DX_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_DX_CD>AVG_DX_CD_12_MNTH_RLNG_AV+AVG_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_DX_CD-(AVG_DX_CD_12_MNTH_RLNG_AV+AVG_DX_CD_12_MNTH_RLNG_SD))
                /((AVG_DX_CD+(AVG_PD_12_MNTH_RLNG_AV+AVG_DX_CD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_DX_CD<AVG_DX_CD_12_MNTH_RLNG_AV-AVG_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_DX_CD-(AVG_DX_CD_12_MNTH_RLNG_AV-AVG_DX_CD_12_MNTH_RLNG_SD))
                /((AVG_DX_CD+(AVG_DX_CD_12_MNTH_RLNG_AV-AVG_DX_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_DX_CD_PERC_DIFF,
        AVG_ED_REVCD_12_MNTH_RLNG_AV,
        AVG_ED_REVCD_12_MNTH_RLNG_SD,
        AVG_ED_REVCD_12_MNTH_RLNG_AV + AVG_ED_REVCD_12_MNTH_RLNG_SD AS AVG_ED_REVCD_12_MNTH_RA_P_SD,
        AVG_ED_REVCD_12_MNTH_RLNG_AV - AVG_ED_REVCD_12_MNTH_RLNG_SD AS AVG_ED_REVCD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_ED_REV_CD>AVG_ED_REVCD_12_MNTH_RLNG_AV+AVG_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((AVG_ED_REV_CD-(AVG_ED_REVCD_12_MNTH_RLNG_AV+AVG_ED_REVCD_12_MNTH_RLNG_SD))
                /((AVG_ED_REV_CD+(AVG_ED_REVCD_12_MNTH_RLNG_AV+AVG_ED_REVCD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_ED_REV_CD<AVG_ED_REVCD_12_MNTH_RLNG_AV-AVG_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((AVG_ED_REV_CD-(AVG_ED_REVCD_12_MNTH_RLNG_AV-AVG_ED_REVCD_12_MNTH_RLNG_SD))
                /((AVG_ED_REV_CD+(AVG_ED_REVCD_12_MNTH_RLNG_AV-AVG_ED_REVCD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_ED_REVCD_PERC_DIFF
    FROM   
--   DQ.INF_B_DA_MNTH_CLMNUM_MCO_CLMTYP_TL
 (
  SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_BILLED,
        TOTAL_REC,
        AVG_REC,
        AVG_PROC_CD,
        AVG_REV_CD,
        AVG_DX_CD,
        AVG_SURG_PROC,
        AVG_ED_REV_CD,
    AVG(AVG_TOTAL_PD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_AV,
    STDDEV(AVG_TOTAL_PD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_SD,
    AVG(AVG_TOTAL_BILLED)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_AV,
    STDDEV(AVG_TOTAL_BILLED)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_SD,
    AVG(AVG_REC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_AV,
    STDDEV(AVG_REC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_SD,
    AVG(AVG_PROC_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PROC_CD_12_MNTH_RLNG_AV,
    STDDEV(AVG_PROC_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PROC_CD_12_MNTH_RLNG_SD,
    AVG(AVG_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REV_CD_12_MNTH_RLNG_AV,
    STDDEV(AVG_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REV_CD_12_MNTH_RLNG_SD,
    AVG(AVG_SURG_PROC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_SURG_PRC_12_MNTH_RLNG_AV,
    STDDEV(AVG_SURG_PROC)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_SURG_PRC_12_MNTH_RLNG_SD,
    AVG(AVG_DX_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_DX_CD_12_MNTH_RLNG_AV,
    STDDEV(AVG_DX_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_DX_CD_12_MNTH_RLNG_SD,
    AVG(AVG_ED_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_ED_REVCD_12_MNTH_RLNG_AV,
    STDDEV(AVG_ED_REV_CD)
        OVER (
        PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
        ORDER BY SERVICE_MNTH 
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_ED_REVCD_12_MNTH_RLNG_SD
  FROM (
    SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        COUNT(DISTINCT ENC_CLAIM_NO) AS TOTAL_DISTINCT_CLAIMS,
        SUM(CLAIM_TOTAL_PAID) AS TOTAL_PD,
        SUM(CLAIM_TOTAL_BILLED) AS TOTAL_BILLED,
        AVG(CLAIM_TOTAL_PAID) AS AVG_TOTAL_PD,
        AVG(CLAIM_TOTAL_BILLED) AS AVG_TOTAL_BILLED,
        SUM(CLAIM_RECORDS) AS TOTAL_REC,
        AVG(CLAIM_RECORDS) AS AVG_REC,
        AVG(CLAIM_TOTAL_PROC_CD) AS AVG_PROC_CD,
        AVG(CLAIM_TOTAL_REV_CD) AS AVG_REV_CD,
        AVG(CLAIM_TOTAL_SURG_PROC)AS AVG_SURG_PROC,
        AVG(CLAIM_TOTAL_DX_CD) AS AVG_DX_CD,
        AVG(CLAIM_ED_REV_CD) AS AVG_ED_REV_CD
    FROM (
-- group by encounter and month
        SELECT 
            RUN_DATE,
            DQ_BATCH_SEQ,
            enc.CLAIM_MCE,
            enc.ENC_CLAIM_NO,
            COUNT(enc.ENC_CLAIM_SUFFIX) AS CLAIM_RECORDS,
            enc.CDE_CLM_TYPE,
            TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MNTH,
            SUM(enc.AMT_PAID) AS CLAIM_TOTAL_PAID,
            SUM(enc.AMT_BILLED) AS CLAIM_TOTAL_BILLED,
            SUM(enc.PROC_CD_CTR) AS CLAIM_TOTAL_PROC_CD,
            SUM(enc.REV_CD_CTR)AS CLAIM_TOTAL_REV_CD,
            SUM(enc.SURG_PROC_CT) AS CLAIM_TOTAL_SURG_PROC,
            SUM(enc.DX_CD_CT) AS CLAIM_TOTAL_DX_CD,
            SUM(enc.ED_REV_CD_CTR) AS CLAIM_ED_REV_CD
    FROM INF_B_DA_MNTH_MCO_ACO_BASE_ALERT enc
    WHERE DQ_BATCH_SEQ = TO_NUMBER('$DA_BATCH_SEQ','999999')
        GROUP BY 
            RUN_DATE,
            DQ_BATCH_SEQ,
            enc.CLAIM_MCE,
            enc.ENC_CLAIM_NO,
            TRUNC(enc.DOS_FROM_DT,'month'),
            enc.CDE_CLM_TYPE           
    )
    GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH
  )
  GROUP BY 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_PD,
        AVG_TOTAL_BILLED,
        TOTAL_REC,
        AVG_REC,
        AVG_PROC_CD,
        AVG_REV_CD,
        AVG_DX_CD,
        AVG_SURG_PROC,
        AVG_ED_REV_CD     
        
  )
)
    ORDER BY CLAIM_MCE, CDE_CLM_TYPE, SERVICE_MNTH

-- INF_B_DA_MNTH_CLMNUM_MCO_ACO_CLMTYP_ALERT

SELECT
    RUN_DATE,
    DQ_BATCH_SEQ,
    CLAIM_MCE,
    CLAIM_ACO_MCE,
    CDE_CLM_TYPE,
    SERVICE_MNTH,
    AVG_TOTAL_PD,
    AVG_TOTAL_BILLED,
    AVG_REC,
    AVG_PROC_CD,
    AVG_REV_CD,
    AVG_DX_CD,
    AVG_SURG_PROC,
    AVG_ED_REV_CD,
    AVG_PD_12_MNTH_RLNG_AV,
    AVG_PD_12_MNTH_RLNG_SD,
    AVG_PD_12_MNTH_RA_P_SD,
    AVG_PD_12_MNTH_RA_M_SD,
    AVG_PD_PERC_DIFF,
    0 AS AVG_PD_CLST,
    AVG_BILL_12_MNTH_RLNG_AV,
    AVG_BILL_12_MNTH_RLNG_SD,
    AVG_BILL_12_MNTH_RA_P_SD,
    AVG_BILL_12_MNTH_RA_M_SD,
    AVG_BILL_PERC_DIFF,
    0 AS AVG_BILL_CLST,
    AVG_REC_12_MNTH_RLNG_AV,
    AVG_REC_12_MNTH_RLNG_SD,
    AVG_REC_12_MNTH_RA_P_SD,
    AVG_REC_12_MNTH_RA_M_SD,
    AVG_REC_PERC_DIFF,
    0 AS AVG_REC_CLST,
    AVG_PROC_CD_12_MNTH_RLNG_AV,
    AVG_PROC_CD_12_MNTH_RLNG_SD,
    AVG_PROC_CD_12_MNTH_RA_P_SD,
    AVG_PROC_CD_12_MNTH_RA_M_SD,
    AVG_PROC_CD_PERC_DIFF,
    0 AS AVG_PROC_CD_CLST,
    AVG_REV_CD_12_MNTH_RLNG_AV,
    AVG_REV_CD_12_MNTH_RLNG_SD,
    AVG_REV_CD_12_MNTH_RA_P_SD,
    AVG_REV_CD_12_MNTH_RA_M_SD,
    AVG_REV_CD_PERC_DIFF,
    0 AS AVG_REV_CD_CLST,
    AVG_SURG_PRC_12_MNTH_RLNG_AV,
    AVG_SURG_PRC_12_MNTH_RLNG_SD,
    AVG_SURG_PRC_12_MNTH_RA_P_SD,
    AVG_SURG_PRC_12_MNTH_RA_M_SD,
    AVG_SURG_PRC_PERC_DIFF,
    0 AS AVG_SURG_PRC_CLST,
    AVG_DX_CD_12_MNTH_RLNG_AV,
    AVG_DX_CD_12_MNTH_RLNG_SD,
    AVG_DX_CD_12_MNTH_RA_P_SD,
    AVG_DX_CD_12_MNTH_RA_M_SD,
    AVG_DX_CD_PERC_DIFF,
    0 AS AVG_DX_CD_CLST,
    AVG_ED_REVCD_12_MNTH_RLNG_AV,
    AVG_ED_REVCD_12_MNTH_RLNG_SD,
    AVG_ED_REVCD_12_MNTH_RA_P_SD,
    AVG_ED_REVCD_12_MNTH_RA_M_SD,
    AVG_ED_REVCD_PERC_DIFF,
    0 AS AVG_ED_REVCD_CLST
FROM
    (
    SELECT
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        AVG_TOTAL_PD,
        AVG_TOTAL_BILLED,
        AVG_REC,
        AVG_PROC_CD,
        AVG_REV_CD,
        AVG_DX_CD,
        AVG_SURG_PROC,
        AVG_ED_REV_CD,
        AVG_PD_12_MNTH_RLNG_AV,
        AVG_PD_12_MNTH_RLNG_SD,
        AVG_PD_12_MNTH_RLNG_AV + AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_P_SD,
        AVG_PD_12_MNTH_RLNG_AV - AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_PD>AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_PD<AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_PD_PERC_DIFF,
        AVG_BILL_12_MNTH_RLNG_AV,
        AVG_BILL_12_MNTH_RLNG_SD,
        AVG_BILL_12_MNTH_RLNG_AV + AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_P_SD,
        AVG_BILL_12_MNTH_RLNG_AV - AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_BILLED>AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_BILLED<AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_BILL_PERC_DIFF,
        AVG_REC_12_MNTH_RLNG_AV,
        AVG_REC_12_MNTH_RLNG_SD,
        AVG_REC_12_MNTH_RLNG_AV + AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_P_SD,
        AVG_REC_12_MNTH_RLNG_AV - AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_REC>AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))/2))
            WHEN AVG_REC<AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_REC_PERC_DIFF,
        AVG_PROC_CD_12_MNTH_RLNG_AV,
        AVG_PROC_CD_12_MNTH_RLNG_SD,
        AVG_PROC_CD_12_MNTH_RLNG_AV + AVG_PROC_CD_12_MNTH_RLNG_SD AS AVG_PROC_CD_12_MNTH_RA_P_SD,
        AVG_PROC_CD_12_MNTH_RLNG_AV - AVG_PROC_CD_12_MNTH_RLNG_SD AS AVG_PROC_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_PROC_CD>AVG_PROC_CD_12_MNTH_RLNG_AV+AVG_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_PROC_CD-(AVG_PROC_CD_12_MNTH_RLNG_AV+AVG_PROC_CD_12_MNTH_RLNG_SD))
                /((AVG_PROC_CD+(AVG_PROC_CD_12_MNTH_RLNG_AV+AVG_PROC_CD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_PROC_CD<AVG_PROC_CD_12_MNTH_RLNG_AV-AVG_PROC_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_PROC_CD-(AVG_PROC_CD_12_MNTH_RLNG_AV-AVG_PROC_CD_12_MNTH_RLNG_SD))
                /((AVG_PROC_CD+(AVG_PROC_CD_12_MNTH_RLNG_AV-AVG_PROC_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_PROC_CD_PERC_DIFF,
        AVG_REV_CD_12_MNTH_RLNG_AV,
        AVG_REV_CD_12_MNTH_RLNG_SD,
        AVG_REV_CD_12_MNTH_RLNG_AV + AVG_REV_CD_12_MNTH_RLNG_SD AS AVG_REV_CD_12_MNTH_RA_P_SD,
        AVG_REV_CD_12_MNTH_RLNG_AV - AVG_REV_CD_12_MNTH_RLNG_SD AS AVG_REV_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_REV_CD>AVG_REV_CD_12_MNTH_RLNG_AV+AVG_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_REV_CD-(AVG_REV_CD_12_MNTH_RLNG_AV+AVG_REV_CD_12_MNTH_RLNG_SD))
                /((AVG_REV_CD+(AVG_REV_CD_12_MNTH_RLNG_AV+AVG_REV_CD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_REV_CD<AVG_REV_CD_12_MNTH_RLNG_AV-AVG_REV_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_REV_CD-(AVG_REV_CD_12_MNTH_RLNG_AV-AVG_REV_CD_12_MNTH_RLNG_SD))
                /((AVG_REV_CD+(AVG_REV_CD_12_MNTH_RLNG_AV-AVG_REV_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_REV_CD_PERC_DIFF,
        AVG_SURG_PRC_12_MNTH_RLNG_AV,
        AVG_SURG_PRC_12_MNTH_RLNG_SD,
        AVG_SURG_PRC_12_MNTH_RLNG_AV + AVG_SURG_PRC_12_MNTH_RLNG_SD AS AVG_SURG_PRC_12_MNTH_RA_P_SD,
        AVG_SURG_PRC_12_MNTH_RLNG_AV - AVG_SURG_PRC_12_MNTH_RLNG_SD AS AVG_SURG_PRC_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_SURG_PROC>AVG_SURG_PRC_12_MNTH_RLNG_AV+AVG_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((AVG_SURG_PROC-(AVG_SURG_PRC_12_MNTH_RLNG_AV+AVG_SURG_PRC_12_MNTH_RLNG_SD))
                /((AVG_SURG_PROC+(AVG_SURG_PRC_12_MNTH_RLNG_AV+AVG_SURG_PRC_12_MNTH_RLNG_SD))/2))
            WHEN AVG_SURG_PROC<AVG_SURG_PRC_12_MNTH_RLNG_AV-AVG_SURG_PRC_12_MNTH_RLNG_SD
            THEN ABS((AVG_SURG_PROC-(AVG_SURG_PRC_12_MNTH_RLNG_AV-AVG_SURG_PRC_12_MNTH_RLNG_SD))
                /((AVG_SURG_PROC+(AVG_SURG_PRC_12_MNTH_RLNG_AV-AVG_SURG_PRC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_SURG_PRC_PERC_DIFF,
        AVG_DX_CD_12_MNTH_RLNG_AV,
        AVG_DX_CD_12_MNTH_RLNG_SD,
        AVG_DX_CD_12_MNTH_RLNG_AV + AVG_DX_CD_12_MNTH_RLNG_SD AS AVG_DX_CD_12_MNTH_RA_P_SD,
        AVG_DX_CD_12_MNTH_RLNG_AV - AVG_DX_CD_12_MNTH_RLNG_SD AS AVG_DX_CD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_DX_CD>AVG_DX_CD_12_MNTH_RLNG_AV+AVG_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_DX_CD-(AVG_DX_CD_12_MNTH_RLNG_AV+AVG_DX_CD_12_MNTH_RLNG_SD))
                /((AVG_DX_CD+(AVG_PD_12_MNTH_RLNG_AV+AVG_DX_CD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_DX_CD<AVG_DX_CD_12_MNTH_RLNG_AV-AVG_DX_CD_12_MNTH_RLNG_SD
            THEN ABS((AVG_DX_CD-(AVG_DX_CD_12_MNTH_RLNG_AV-AVG_DX_CD_12_MNTH_RLNG_SD))
                /((AVG_DX_CD+(AVG_DX_CD_12_MNTH_RLNG_AV-AVG_DX_CD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_DX_CD_PERC_DIFF,
        AVG_ED_REVCD_12_MNTH_RLNG_AV,
        AVG_ED_REVCD_12_MNTH_RLNG_SD,
        AVG_ED_REVCD_12_MNTH_RLNG_AV + AVG_ED_REVCD_12_MNTH_RLNG_SD AS AVG_ED_REVCD_12_MNTH_RA_P_SD,
        AVG_ED_REVCD_12_MNTH_RLNG_AV - AVG_ED_REVCD_12_MNTH_RLNG_SD AS AVG_ED_REVCD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_ED_REV_CD>AVG_ED_REVCD_12_MNTH_RLNG_AV+AVG_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((AVG_ED_REV_CD-(AVG_ED_REVCD_12_MNTH_RLNG_AV+AVG_ED_REVCD_12_MNTH_RLNG_SD))
                /((AVG_ED_REV_CD+(AVG_ED_REVCD_12_MNTH_RLNG_AV+AVG_ED_REVCD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_ED_REV_CD<AVG_ED_REVCD_12_MNTH_RLNG_AV-AVG_ED_REVCD_12_MNTH_RLNG_SD
            THEN ABS((AVG_ED_REV_CD-(AVG_ED_REVCD_12_MNTH_RLNG_AV-AVG_ED_REVCD_12_MNTH_RLNG_SD))
                /((AVG_ED_REV_CD+(AVG_ED_REVCD_12_MNTH_RLNG_AV-AVG_ED_REVCD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_ED_REVCD_PERC_DIFF
    FROM 
--    DQ.INF_B_DA_MNTH_CLMNUM_MCO_ACO_CLMTYP_TL
 (
SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_BILLED,
        TOTAL_REC,
        AVG_REC,
        AVG_PROC_CD,
        AVG_REV_CD,
        AVG_DX_CD,
        AVG_SURG_PROC,
        AVG_ED_REV_CD,
        AVG(AVG_TOTAL_PD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_AV,
        STDDEV(AVG_TOTAL_PD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_SD,
        AVG(AVG_TOTAL_BILLED)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_AV,
        STDDEV(AVG_TOTAL_BILLED)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_SD,
        AVG(AVG_REC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_AV,
        STDDEV(AVG_REC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_SD,
        AVG(AVG_PROC_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PROC_CD_12_MNTH_RLNG_AV,
        STDDEV(AVG_PROC_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PROC_CD_12_MNTH_RLNG_SD,
        AVG(AVG_REV_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REV_CD_12_MNTH_RLNG_AV,
        STDDEV(AVG_REV_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REV_CD_12_MNTH_RLNG_SD,
        AVG(AVG_SURG_PROC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_SURG_PRC_12_MNTH_RLNG_AV,
        STDDEV(AVG_SURG_PROC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_SURG_PRC_12_MNTH_RLNG_SD,
        AVG(AVG_DX_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_DX_CD_12_MNTH_RLNG_AV,
        STDDEV(AVG_DX_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_DX_CD_12_MNTH_RLNG_SD,
        AVG(AVG_ED_REV_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_ED_REVCD_12_MNTH_RLNG_AV,
        STDDEV(AVG_ED_REV_CD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_ED_REVCD_12_MNTH_RLNG_SD
  FROM (
    SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        COUNT(DISTINCT ENC_CLAIM_NO) AS TOTAL_DISTINCT_CLAIMS,
        SUM(CLAIM_TOTAL_PAID) AS TOTAL_PD,
        SUM(CLAIM_TOTAL_BILLED) AS TOTAL_BILLED,
        AVG(CLAIM_TOTAL_PAID) AS AVG_TOTAL_PD,
        AVG(CLAIM_TOTAL_BILLED) AS AVG_TOTAL_BILLED,
        SUM(CLAIM_RECORDS) AS TOTAL_REC,
        AVG(CLAIM_RECORDS) AS AVG_REC,
        AVG(CLAIM_TOTAL_PROC_CD) AS AVG_PROC_CD,
        AVG(CLAIM_TOTAL_REV_CD) AS AVG_REV_CD,
        AVG(CLAIM_TOTAL_SURG_PROC)AS AVG_SURG_PROC,
        AVG(CLAIM_TOTAL_DX_CD) AS AVG_DX_CD,
        AVG(CLAIM_ED_REV_CD) AS AVG_ED_REV_CD
    FROM (
-- group by encounter and month
        SELECT 
            RUN_DATE,
            DQ_BATCH_SEQ,
            enc.CLAIM_MCE,
            CLAIM_ACO_MCE,
            enc.ENC_CLAIM_NO,
            COUNT(enc.ENC_CLAIM_SUFFIX) AS CLAIM_RECORDS,
            enc.CDE_CLM_TYPE,
            TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MNTH,
            SUM(enc.AMT_PAID) AS CLAIM_TOTAL_PAID,
            SUM(enc.AMT_BILLED) AS CLAIM_TOTAL_BILLED,
            SUM(enc.PROC_CD_CTR) AS CLAIM_TOTAL_PROC_CD,
            SUM(enc.REV_CD_CTR)AS CLAIM_TOTAL_REV_CD,
            SUM(enc.SURG_PROC_CT) AS CLAIM_TOTAL_SURG_PROC,
            SUM(enc.DX_CD_CT) AS CLAIM_TOTAL_DX_CD,
            SUM(enc.ED_REV_CD_CTR) AS CLAIM_ED_REV_CD
    FROM INF_B_DA_MNTH_MCO_ACO_BASE_ALERT enc
    WHERE DQ_BATCH_SEQ = TO_NUMBER('$DA_BATCH_SEQ','999999')
        GROUP BY 
            RUN_DATE,
            DQ_BATCH_SEQ,
            enc.CLAIM_MCE,
            enc.CLAIM_ACO_MCE,
            enc.ENC_CLAIM_NO,
            TRUNC(enc.DOS_FROM_DT,'month'),
            enc.CDE_CLM_TYPE           
    )
    GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH
  )
  GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_PD,
        AVG_TOTAL_BILLED,
        TOTAL_REC,
        AVG_REC,
        AVG_PROC_CD,
        AVG_REV_CD,
        AVG_DX_CD,
        AVG_SURG_PROC,
        AVG_ED_REV_CD     
 )
)
    ORDER BY CLAIM_MCE, CLAIM_ACO_MCE, CDE_CLM_TYPE, SERVICE_MNTH

-- INF_B_DA_MNTH_UTIL_MEM_MCO_CLMTYP_ALERT

SELECT
    RUN_DATE,
    DQ_BATCH_SEQ,  
    CLAIM_MCE,
    CDE_CLM_TYPE,
    SERVICE_MNTH,
    AVG_TOTAL_PD,
    AVG_TOTAL_BILLED,
    AVG_CLAIMS,
    AVG_REC,
    AVG_PD_12_MNTH_RLNG_AV,
    AVG_PD_12_MNTH_RLNG_SD,
    AVG_PD_12_MNTH_RA_P_SD,
    AVG_PD_12_MNTH_RA_M_SD,
    AVG_PD_PERC_DIFF,
    0 AS AVG_PD_CLST,
    AVG_BILL_12_MNTH_RLNG_AV,
    AVG_BILL_12_MNTH_RLNG_SD,
    AVG_BILL_12_MNTH_RA_P_SD,
    AVG_BILL_12_MNTH_RA_M_SD,
    AVG_BILL_PERC_DIFF,
    0 AS AVG_BILL_CLST,
    AVG_CLM_12_MNTH_RLNG_AV,
    AVG_CLM_12_MNTH_RLNG_SD,
    AVG_CLM_12_MNTH_RA_P_SD,
    AVG_CLM_12_MNTH_RA_M_SD,
    AVG_CLM_PERC_DIFF,
    0 AS AVG_CLM_CLST,
    AVG_REC_12_MNTH_RLNG_AV,
    AVG_REC_12_MNTH_RLNG_SD,
    AVG_REC_12_MNTH_RA_P_SD,
    AVG_REC_12_MNTH_RA_M_SD,
    AVG_REC_PERC_DIFF,
    0 AS AVG_REC_CLST
FROM
    (
    SELECT
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        AVG_TOTAL_PD,
        AVG_TOTAL_BILLED,
        AVG_REC,
        AVG_CLAIMS,
        AVG_PD_12_MNTH_RLNG_AV,
        AVG_PD_12_MNTH_RLNG_SD,
        AVG_PD_12_MNTH_RLNG_AV + AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_P_SD,
        AVG_PD_12_MNTH_RLNG_AV - AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_PD>AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_PD<AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_PD_PERC_DIFF,
        AVG_BILL_12_MNTH_RLNG_AV,
        AVG_BILL_12_MNTH_RLNG_SD,
        AVG_BILL_12_MNTH_RLNG_AV + AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_P_SD,
        AVG_BILL_12_MNTH_RLNG_AV - AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_BILLED>AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_BILLED<AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_BILL_PERC_DIFF,
        AVG_REC_12_MNTH_RLNG_AV,
        AVG_REC_12_MNTH_RLNG_SD,
        AVG_REC_12_MNTH_RLNG_AV + AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_P_SD,
        AVG_REC_12_MNTH_RLNG_AV - AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_REC>AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))/2))
            WHEN AVG_REC<AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_REC_PERC_DIFF,
        AVG_CLM_12_MNTH_RLNG_AV,
        AVG_CLM_12_MNTH_RLNG_SD,
        AVG_CLM_12_MNTH_RLNG_AV + AVG_CLM_12_MNTH_RLNG_SD AS AVG_CLM_12_MNTH_RA_P_SD,
        AVG_CLM_12_MNTH_RLNG_AV - AVG_CLM_12_MNTH_RLNG_SD AS AVG_CLM_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_CLAIMS>AVG_CLM_12_MNTH_RLNG_AV+AVG_CLM_12_MNTH_RLNG_SD
            THEN ABS((AVG_CLAIMS-(AVG_CLM_12_MNTH_RLNG_AV+AVG_CLM_12_MNTH_RLNG_SD))
                /((AVG_CLAIMS+(AVG_CLM_12_MNTH_RLNG_AV+AVG_CLM_12_MNTH_RLNG_SD))/2))
            WHEN AVG_CLAIMS<AVG_CLM_12_MNTH_RLNG_AV-AVG_CLM_12_MNTH_RLNG_SD
            THEN ABS((AVG_CLAIMS-(AVG_CLM_12_MNTH_RLNG_AV-AVG_CLM_12_MNTH_RLNG_SD))
                /((AVG_CLAIMS+(AVG_CLM_12_MNTH_RLNG_AV-AVG_CLM_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_CLM_PERC_DIFF
    FROM 
    
--    DQ.INF_B_DA_MNTH_UTIL_MEM_MCO_CLMTYP_TL
 (
SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        AVG_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_BILLED,
        TOTAL_REC,
        AVG_REC,
        AVG(AVG_TOTAL_PD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_AV,
        STDDEV(AVG_TOTAL_PD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_SD,
        AVG(AVG_TOTAL_BILLED)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_AV,
        STDDEV(AVG_TOTAL_BILLED)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_SD,
        AVG(AVG_REC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_AV,
        STDDEV(AVG_REC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_SD,
        AVG(AVG_CLAIMS)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_CLM_12_MNTH_RLNG_AV,
        STDDEV(AVG_CLAIMS)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_CLM_12_MNTH_RLNG_SD 
  FROM (
    SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        SUM(MEMBER_CLAIMS) AS TOTAL_DISTINCT_CLAIMS,
        AVG(MEMBER_CLAIMS) AS AVG_CLAIMS,
        MIN(MEMBER_CLAIMS) AS MIN_CLAIMS,
        MAX(MEMBER_CLAIMS) AS MAX_CLAIMS,
        STDDEV(MEMBER_CLAIMS) AS STDEV_CLAIMS,
        MEDIAN(MEMBER_CLAIMS) AS MED_CLAIMS,
        COUNT(DISTINCT ID_MEDICAID) AS TOTAL_UTILIZING_MEMBERS,
        SUM(MEMBER_TOTAL_PAID) AS TOTAL_PD,
        AVG(MEMBER_TOTAL_PAID) AS AVG_TOTAL_PD,
        SUM(MEMBER_TOTAL_BILLED) AS TOTAL_BILLED,
        AVG(MEMBER_TOTAL_BILLED) AS AVG_TOTAL_BILLED,
        MIN(MEMBER_TOTAL_PAID) AS MIN_TOTAL_PD,
        MAX(MEMBER_TOTAL_PAID) AS MAX_TOTAL_PD,
        STDDEV(MEMBER_TOTAL_PAID) AS STDEV_TOTAL_PD,
        MEDIAN(MEMBER_TOTAL_PAID) AS MED_TOTAL_PD,
        SUM(MEMBER_RECORDS) AS TOTAL_REC,
        AVG(MEMBER_RECORDS) AS AVG_REC,
        MIN(MEMBER_RECORDS) AS MIN_REC,
        MAX(MEMBER_RECORDS) AS MAX_REC,
        STDDEV(MEMBER_RECORDS) AS STDEV_REC,
        MEDIAN(MEMBER_RECORDS) AS MED_REC
    FROM (
-- group by member and month
        SELECT 
            RUN_DATE,
            DQ_BATCH_SEQ,  
            enc.CLAIM_MCE,
            COUNT(DISTINCT enc.ENC_CLAIM_NO) AS MEMBER_CLAIMS,
            COUNT(DISTINCT enc.ENC_CLAIM_NO||enc.ENC_CLAIM_SUFFIX) AS MEMBER_RECORDS,
            ID_MEDICAID_CRNT AS ID_MEDICAID,
            enc.CDE_CLM_TYPE,
            TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MNTH,
            SUM(enc.AMT_PAID) AS MEMBER_TOTAL_PAID,
            SUM(enc.AMT_BILLED) AS MEMBER_TOTAL_BILLED
    FROM INF_B_DA_MNTH_MCO_ACO_BASE_ALERT enc
    WHERE DQ_BATCH_SEQ = TO_NUMBER('$DA_BATCH_SEQ','999999')
        GROUP BY 
            RUN_DATE,
            DQ_BATCH_SEQ,  
            enc.CLAIM_MCE,
            enc.CDE_CLM_TYPE,
            TRUNC(enc.DOS_FROM_DT,'month'),
            ID_MEDICAID_CRNT           
    )
    GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH
  )
  GROUP BY 
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_BILLED,
        MIN_TOTAL_PD,
        MAX_TOTAL_PD,
        STDEV_TOTAL_PD,
        MED_TOTAL_PD,
        AVG_CLAIMS,
        TOTAL_REC,
        AVG_REC,
        MIN_REC,
        MAX_REC,
        STDEV_REC,
        MED_REC        
 )
)
    ORDER BY CLAIM_MCE, CDE_CLM_TYPE, SERVICE_MNTH

-- INF_B_DA_MNTH_UTIL_MEM_MCO_ACO_CLMTYP_ALERT

SELECT
    RUN_DATE,
    DQ_BATCH_SEQ,  
    CLAIM_MCE,
    CLAIM_ACO_MCE, 
    CDE_CLM_TYPE,
    SERVICE_MNTH,
    AVG_TOTAL_PD,
    AVG_TOTAL_BILLED,
    AVG_CLAIMS,
    AVG_REC,
    AVG_PD_12_MNTH_RLNG_AV,
    AVG_PD_12_MNTH_RLNG_SD,
    AVG_PD_12_MNTH_RA_P_SD,
    AVG_PD_12_MNTH_RA_M_SD,
    AVG_PD_PERC_DIFF,
    0 AS AVG_PD_CLST,
    AVG_BILL_12_MNTH_RLNG_AV,
    AVG_BILL_12_MNTH_RLNG_SD,
    AVG_BILL_12_MNTH_RA_P_SD,
    AVG_BILL_12_MNTH_RA_M_SD,
    AVG_BILL_PERC_DIFF,
    0 AS AVG_BILL_CLST,
    AVG_CLM_12_MNTH_RLNG_AV,
    AVG_CLM_12_MNTH_RLNG_SD,
    AVG_CLM_12_MNTH_RA_P_SD,
    AVG_CLM_12_MNTH_RA_M_SD,
    AVG_CLM_PERC_DIFF,
    0 AS AVG_CLM_CLST,
    AVG_REC_12_MNTH_RLNG_AV,
    AVG_REC_12_MNTH_RLNG_SD,
    AVG_REC_12_MNTH_RA_P_SD,
    AVG_REC_12_MNTH_RA_M_SD,
    AVG_REC_PERC_DIFF,
    0 AS AVG_REC_CLST
FROM
    (
    SELECT
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CLAIM_ACO_MCE, 
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        AVG_TOTAL_PD,
        AVG_TOTAL_BILLED,
        AVG_REC,
        AVG_CLAIMS,
        AVG_PD_12_MNTH_RLNG_AV,
        AVG_PD_12_MNTH_RLNG_SD,
        AVG_PD_12_MNTH_RLNG_AV + AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_P_SD,
        AVG_PD_12_MNTH_RLNG_AV - AVG_PD_12_MNTH_RLNG_SD AS AVG_PD_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_PD>AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV+AVG_PD_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_PD<AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_PD-(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_PD+(AVG_PD_12_MNTH_RLNG_AV-AVG_PD_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_PD_PERC_DIFF,
        AVG_BILL_12_MNTH_RLNG_AV,
        AVG_BILL_12_MNTH_RLNG_SD,
        AVG_BILL_12_MNTH_RLNG_AV + AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_P_SD,
        AVG_BILL_12_MNTH_RLNG_AV - AVG_BILL_12_MNTH_RLNG_SD AS AVG_BILL_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_TOTAL_BILLED>AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV+AVG_BILL_12_MNTH_RLNG_SD))/2))
            WHEN AVG_TOTAL_BILLED<AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD
            THEN ABS((AVG_TOTAL_BILLED-(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))
                /((AVG_TOTAL_BILLED+(AVG_BILL_12_MNTH_RLNG_AV-AVG_BILL_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_BILL_PERC_DIFF,
        AVG_REC_12_MNTH_RLNG_AV,
        AVG_REC_12_MNTH_RLNG_SD,
        AVG_REC_12_MNTH_RLNG_AV + AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_P_SD,
        AVG_REC_12_MNTH_RLNG_AV - AVG_REC_12_MNTH_RLNG_SD AS AVG_REC_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_REC>AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV+AVG_REC_12_MNTH_RLNG_SD))/2))
            WHEN AVG_REC<AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD
            THEN ABS((AVG_REC-(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))
                /((AVG_REC+(AVG_REC_12_MNTH_RLNG_AV-AVG_REC_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_REC_PERC_DIFF,
        AVG_CLM_12_MNTH_RLNG_AV,
        AVG_CLM_12_MNTH_RLNG_SD,
        AVG_CLM_12_MNTH_RLNG_AV + AVG_CLM_12_MNTH_RLNG_SD AS AVG_CLM_12_MNTH_RA_P_SD,
        AVG_CLM_12_MNTH_RLNG_AV - AVG_CLM_12_MNTH_RLNG_SD AS AVG_CLM_12_MNTH_RA_M_SD,
        CASE 
            WHEN AVG_CLAIMS>AVG_CLM_12_MNTH_RLNG_AV+AVG_CLM_12_MNTH_RLNG_SD
            THEN ABS((AVG_CLAIMS-(AVG_CLM_12_MNTH_RLNG_AV+AVG_CLM_12_MNTH_RLNG_SD))
                /((AVG_CLAIMS+(AVG_CLM_12_MNTH_RLNG_AV+AVG_CLM_12_MNTH_RLNG_SD))/2))
            WHEN AVG_CLAIMS<AVG_CLM_12_MNTH_RLNG_AV-AVG_CLM_12_MNTH_RLNG_SD
            THEN ABS((AVG_CLAIMS-(AVG_CLM_12_MNTH_RLNG_AV-AVG_CLM_12_MNTH_RLNG_SD))
                /((AVG_CLAIMS+(AVG_CLM_12_MNTH_RLNG_AV-AVG_CLM_12_MNTH_RLNG_SD))/2))
            ELSE 0
            END AS AVG_CLM_PERC_DIFF
    FROM 

--    DQ.INF_B_DA_MNTH_UTIL_MEM_MCO_ACO_CLMTYP_TL
 (
SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        AVG_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_BILLED,
        TOTAL_REC,
        AVG_REC,
        AVG(AVG_TOTAL_PD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_AV,
        STDDEV(AVG_TOTAL_PD)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_PD_12_MNTH_RLNG_SD,
        AVG(AVG_TOTAL_BILLED)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_AV,
        STDDEV(AVG_TOTAL_BILLED)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_BILL_12_MNTH_RLNG_SD,
        AVG(AVG_REC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_AV,
        STDDEV(AVG_REC)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_REC_12_MNTH_RLNG_SD,
        AVG(AVG_CLAIMS)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_CLM_12_MNTH_RLNG_AV,
        STDDEV(AVG_CLAIMS)
            OVER (
            PARTITION BY CLAIM_MCE, CDE_CLM_TYPE
            ORDER BY SERVICE_MNTH 
            ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS AVG_CLM_12_MNTH_RLNG_SD 
  FROM (
    SELECT 
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        SUM(MEMBER_CLAIMS) AS TOTAL_DISTINCT_CLAIMS,
        AVG(MEMBER_CLAIMS) AS AVG_CLAIMS,
        MIN(MEMBER_CLAIMS) AS MIN_CLAIMS,
        MAX(MEMBER_CLAIMS) AS MAX_CLAIMS,
        STDDEV(MEMBER_CLAIMS) AS STDEV_CLAIMS,
        MEDIAN(MEMBER_CLAIMS) AS MED_CLAIMS,
        COUNT(DISTINCT ID_MEDICAID) AS TOTAL_UTILIZING_MEMBERS,
        SUM(MEMBER_TOTAL_PAID) AS TOTAL_PD,
        AVG(MEMBER_TOTAL_PAID) AS AVG_TOTAL_PD,
        SUM(MEMBER_TOTAL_BILLED) AS TOTAL_BILLED,
        AVG(MEMBER_TOTAL_BILLED) AS AVG_TOTAL_BILLED,
        MIN(MEMBER_TOTAL_PAID) AS MIN_TOTAL_PD,
        MAX(MEMBER_TOTAL_PAID) AS MAX_TOTAL_PD,
        STDDEV(MEMBER_TOTAL_PAID) AS STDEV_TOTAL_PD,
        MEDIAN(MEMBER_TOTAL_PAID) AS MED_TOTAL_PD,
        SUM(MEMBER_RECORDS) AS TOTAL_REC,
        AVG(MEMBER_RECORDS) AS AVG_REC,
        MIN(MEMBER_RECORDS) AS MIN_REC,
        MAX(MEMBER_RECORDS) AS MAX_REC,
        STDDEV(MEMBER_RECORDS) AS STDEV_REC,
        MEDIAN(MEMBER_RECORDS) AS MED_REC
    FROM (
-- group by member and month
        SELECT 
            RUN_DATE,
            DQ_BATCH_SEQ,  
            enc.CLAIM_MCE,
            enc.CLAIM_ACO_MCE,
            COUNT(DISTINCT enc.ENC_CLAIM_NO) AS MEMBER_CLAIMS,
            COUNT(DISTINCT enc.ENC_CLAIM_NO||enc.ENC_CLAIM_SUFFIX) AS MEMBER_RECORDS,
            ID_MEDICAID_CRNT AS ID_MEDICAID,
            enc.CDE_CLM_TYPE,
            TRUNC(enc.DOS_FROM_DT,'month') AS SERVICE_MNTH,
            SUM(enc.AMT_PAID) AS MEMBER_TOTAL_PAID,
            SUM(enc.AMT_BILLED) AS MEMBER_TOTAL_BILLED
    FROM INF_B_DA_MNTH_MCO_ACO_BASE_ALERT enc
    WHERE DQ_BATCH_SEQ = TO_NUMBER('$DA_BATCH_SEQ','999999')
        GROUP BY 
            RUN_DATE,
            DQ_BATCH_SEQ,  
            enc.CLAIM_MCE,
            enc.CLAIM_ACO_MCE,
            enc.CDE_CLM_TYPE,
            TRUNC(enc.DOS_FROM_DT,'month'),
            ID_MEDICAID_CRNT           
    )
    GROUP BY
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH
  )
  GROUP BY 
        RUN_DATE,
        DQ_BATCH_SEQ,  
        CLAIM_MCE,
        CLAIM_ACO_MCE,
        CDE_CLM_TYPE,
        SERVICE_MNTH,
        TOTAL_DISTINCT_CLAIMS,
        TOTAL_UTILIZING_MEMBERS,
        TOTAL_PD,
        AVG_TOTAL_PD,
        TOTAL_BILLED,
        AVG_TOTAL_BILLED,
        MIN_TOTAL_PD,
        MAX_TOTAL_PD,
        STDEV_TOTAL_PD,
        MED_TOTAL_PD,
        AVG_CLAIMS,
        TOTAL_REC,
        AVG_REC,
        MIN_REC,
        MAX_REC,
        STDEV_REC,
        MED_REC        
 )
)
    ORDER BY CLAIM_MCE, CLAIM_ACO_MCE, CDE_CLM_TYPE, SERVICE_MNTH

