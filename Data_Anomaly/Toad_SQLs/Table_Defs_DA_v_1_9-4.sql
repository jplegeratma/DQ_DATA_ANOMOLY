DROP TABLE INF_B_DA_MNTH_MCO_CLMTYP_V1_9 CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_MCO_CLMTYP_V1_9
(
  RUN_DATE                                    DATE,
  DQ_BATCH_SEQ                                NUMBER,
  CLAIM_MCE                                   VARCHAR2(3 BYTE) NOT NULL,
  CDE_CLM_TYPE                                VARCHAR2(1 BYTE) NOT NULL,
  SERVICE_MNTH                                DATE,
  TOTAL_DISTINCT_CLAIMS                       NUMBER,
  TOTAL_UTILIZING_MEMBERS                     NUMBER,
  TOTAL_PD                                    NUMBER,
  TOTAL_REC                                   NUMBER,
  TOTAL_PD_12_MNTH_RLNG_AVG                   NUMBER,
  TOTAL_PD_12_MNTH_RLNG_STDEV                 NUMBER,
  TOTAL_CLAIMS_12_MNTH_RLNG_AVG               NUMBER,
  TOTAL_CLAIMS_12_MNTH_RLNG_STD              NUMBER,
  TOTAL_REC_12_MNTH_RLNG_AVG                  NUMBER,
  TOTAL_REC_12_MNTH_RLNG_STDEV                NUMBER,
  TOTAL_UTL_MEM_12_MNTH_RLNG_AVG              NUMBER,
  TOTAL_UTL_MEM_12_MNTH_RLNG_STD              NUMBER
);


DROP TABLE INF_B_DA_MNTH_MCO_ACO_CLMTYP_V1_9 CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_MCO_ACO_CLMTYP_V1_9
(
  RUN_DATE                                    DATE,
  DQ_BATCH_SEQ                                NUMBER,
  CLAIM_MCE                                   VARCHAR2(3 BYTE) NOT NULL,
  CLAIM_ACO_MCE                               VARCHAR2(10 BYTE),
  CDE_CLM_TYPE                                VARCHAR2(1 BYTE) NOT NULL,
  SERVICE_MNTH                                DATE,
  TOTAL_DISTINCT_CLAIMS                       NUMBER,
  TOTAL_UTILIZING_MEMBERS                     NUMBER,
  TOTAL_PD                                    NUMBER,
  TOTAL_REC                                   NUMBER,
  TOTAL_PD_12_MNTH_RLNG_AVG                   NUMBER,
  TOTAL_PD_12_MNTH_RLNG_STDEV                 NUMBER,
  TOTAL_CLAIMS_12_MNTH_RLNG_AVG               NUMBER,
  TOTAL_CLAIMS_12_MNTH_RLNG_STD               NUMBER,
  TOTAL_REC_12_MNTH_RLNG_AVG                  NUMBER,
  TOTAL_REC_12_MNTH_RLNG_STDEV                NUMBER,
  TOTAL_UTL_MEM_12_MNTH_RLNG_AVG              NUMBER,
  TOTAL_UTL_MEM_12_MNTH_RLNG_STD              NUMBER
);

DROP TABLE INF_B_DA_MNTH_CLMNUM_MCO_CLMTYP_V1_9 CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_CLMNUM_MCO_CLMTYP_V1_9
(
  RUN_DATE                    DATE,
  DQ_BATCH_SEQ                NUMBER,
  CLAIM_MCE                   VARCHAR2(3 BYTE)  NOT NULL,
  CDE_CLM_TYPE                VARCHAR2(1 BYTE)  NOT NULL,
  SERVICE_MNTH                DATE,
  AVG_TOTAL_PD                NUMBER,
  AVG_REC                     NUMBER,
  AVG_PD_12_MNTH_RLNG_AVG     NUMBER,
  AVG_PD_12_MNTH_RLNG_STDEV   NUMBER,
  AVG_REC_12_MNTH_RLNG_AVG    NUMBER,
  AVG_REC_12_MNTH_RLNG_STDEV  NUMBER
);

DROP TABLE INF_B_DA_MNTH_CLMNUM_MCO_ACO_CLMTYP_V1_9 CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_CLMNUM_MCO_ACO_CLMTYP_V1_9
(
  RUN_DATE                    DATE,
  DQ_BATCH_SEQ                NUMBER,
  CLAIM_MCE                   VARCHAR2(3 BYTE)  NOT NULL,
  CLAIM_ACO_MCE               VARCHAR2(10 BYTE),
  CDE_CLM_TYPE                VARCHAR2(1 BYTE)  NOT NULL,
  SERVICE_MNTH                DATE,
  AVG_TOTAL_PD                NUMBER,
  AVG_REC                     NUMBER,
  AVG_PD_12_MNTH_RLNG_AVG     NUMBER,
  AVG_PD_12_MNTH_RLNG_STDEV   NUMBER,
  AVG_REC_12_MNTH_RLNG_AVG    NUMBER,
  AVG_REC_12_MNTH_RLNG_STDEV  NUMBER
);

DROP TABLE INF_B_DA_MNTH_UTIL_MEM_MCO_CLMTYP_V1_9 CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_UTIL_MEM_MCO_CLMTYP_V1_9
(
  RUN_DATE                       DATE,
  DQ_BATCH_SEQ                   NUMBER,
  CLAIM_MCE                      VARCHAR2(3 BYTE) NOT NULL,
  CDE_CLM_TYPE                   VARCHAR2(1 BYTE) NOT NULL,
  SERVICE_MNTH                   DATE,
  AVG_TOTAL_PD                   NUMBER,
  AVG_DISTINCT_CLAIMS            NUMBER,
  AVG_REC                        NUMBER,
  AVG_PD_12_MNTH_RLNG_AVG        NUMBER,
  AVG_PD_12_MNTH_RLNG_STDEV      NUMBER,
  AVG_REC_12_MNTH_RLNG_AVG       NUMBER,
  AVG_REC_12_MNTH_RLNG_STDEV     NUMBER,
  AVG_CLAIMS_12_MNTH_RLNG_AVG    NUMBER,
  AVG_CLAIMS_12_MNTH_RLNG_STDEV  NUMBER
);

DROP TABLE INF_B_DA_MNTH_UTIL_MEM_MCO_ACO_CLMTYP_V1_9 CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_UTIL_MEM_MCO_ACO_CLMTYP_V1_9
(
  RUN_DATE                       DATE,
  DQ_BATCH_SEQ                   NUMBER,
  CLAIM_MCE                      VARCHAR2(3 BYTE) NOT NULL,
  CLAIM_ACO_MCE                  VARCHAR2(10 BYTE),
  CDE_CLM_TYPE                   VARCHAR2(1 BYTE) NOT NULL,
  SERVICE_MNTH                   DATE,
  AVG_TOTAL_PD                   NUMBER,
  AVG_DISTINCT_CLAIMS            NUMBER,
  AVG_REC                        NUMBER,
  AVG_PD_12_MNTH_RLNG_AVG        NUMBER,
  AVG_PD_12_MNTH_RLNG_STDEV      NUMBER,
  AVG_REC_12_MNTH_RLNG_AVG       NUMBER,
  AVG_REC_12_MNTH_RLNG_STDEV     NUMBER,
  AVG_CLAIMS_12_MNTH_RLNG_AVG    NUMBER,
  AVG_CLAIMS_12_MNTH_RLNG_STDEV  NUMBER
);

DROP TABLE INF_B_DA_MNTH_MCO_ACO_BASE CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_MCO_ACO_BASE
(
  RUN_DATE                      DATE,
  DQ_BATCH_SEQ                  NUMBER,
  CDE_ENC_MCO                   VARCHAR2(3 BYTE) NOT NULL,
  ACO                           VARCHAR2(10 BYTE),
  CDE_CLM_TYPE                  VARCHAR2(1 BYTE) NOT NULL,
  SERVICE_MNTH                  DATE,
  DOS_FROM_DT                   DATE,
  DOS_TO_DT                     DATE,
  REMIT_FROM_DT                 DATE,
  REMIT_THRU_DT                 DATE,
  ENC_CLAIM_NO                  VARCHAR2(20 BYTE) NOT NULL,
  ENC_CLAIM_SUFFIX              VARCHAR2(4 BYTE) NOT NULL,
  AMT_BILLED                    NUMBER(9,2),
  AMT_PAID                      NUMBER(9,2),
  WH_FROM_DT                    DATE,
  WH_THRU_DT                    DATE,
  IND_OFFSET                    VARCHAR2(1 BYTE) NOT NULL,
  CDE_CLM_DISPOSITION           VARCHAR2(1 BYTE) NOT NULL,
  MEM_SEQ                       NUMBER(10)      NOT NULL,
  ID_MEDICAID_CRNT              VARCHAR2(12 BYTE),
  ID_MEDICAID_VALID_FROM_DT_TM  DATE            NOT NULL
)
;
DROP TABLE INF_B_DA_MNTH_MCO_ACO_BASE_PURGE CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_MCO_ACO_BASE_PURGE
(
  RUN_DATE                      DATE,
  DQ_BATCH_SEQ                  NUMBER,
  CDE_ENC_MCO                   VARCHAR2(3 BYTE) NOT NULL,
  ACO                           VARCHAR2(10 BYTE),
  CDE_CLM_TYPE                  VARCHAR2(1 BYTE) NOT NULL,
  SERVICE_MNTH                  DATE,
  DOS_FROM_DT                   DATE,
  DOS_TO_DT                     DATE,
  REMIT_FROM_DT                 DATE,
  REMIT_THRU_DT                 DATE,
  ENC_CLAIM_NO                  VARCHAR2(20 BYTE) NOT NULL,
  ENC_CLAIM_SUFFIX              VARCHAR2(4 BYTE) NOT NULL,
  AMT_BILLED                    NUMBER(9,2),
  AMT_PAID                      NUMBER(9,2),
  WH_FROM_DT                    DATE,
  WH_THRU_DT                    DATE,
  IND_OFFSET                    VARCHAR2(1 BYTE) NOT NULL,
  CDE_CLM_DISPOSITION           VARCHAR2(1 BYTE) NOT NULL,
  MEM_SEQ                       NUMBER(10)      NOT NULL,
  ID_MEDICAID_CRNT              VARCHAR2(12 BYTE),
  ID_MEDICAID_VALID_FROM_DT_TM  DATE            NOT NULL
)
;
DROP TABLE INF_B_DA_MNTH_MCO_ACO_REVCDE_BASE CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_MCO_ACO_REVCDE_BASE
(
  RUN_DATE                      DATE,
  DQ_BATCH_SEQ                  NUMBER,
  CLM_SEQ                       NUMBER(10)      NOT NULL,
  CLAIM_MCE                     VARCHAR2(3 BYTE) NOT NULL,
  CLAIM_ACO_MCE                 VARCHAR2(10 BYTE),
  ENROLL_MCE                    VARCHAR2(30 BYTE),
  ENROLL_ACO_MCE                VARCHAR2(30 BYTE),
  SERVICE_MNTH                  DATE,
  CDE_CLM_TYPE                  VARCHAR2(1 BYTE) NOT NULL,
  DOS_FROM_DT                   DATE,
  DOS_TO_DT                     DATE,
  REMIT_FROM_DT                 DATE,
  REMIT_THRU_DT                 DATE,
  ENC_CLAIM_NO                  VARCHAR2(20 BYTE) NOT NULL,
  ENC_CLAIM_SUFFIX              VARCHAR2(4 BYTE) NOT NULL,
  AMT_BILLED                    NUMBER(9,2),
  AMT_PAID                      NUMBER(9,2),
  ATTRSRV_SEQ                   NUMBER(10)      NOT NULL,
  ATTRENC_SEQ                   NUMBER(10)      NOT NULL,
  CDE_CLM_DISPOSITION           VARCHAR2(1 BYTE) NOT NULL,
  CDE_REVENUE                   NUMBER(4)       NOT NULL,
  MEM_SEQ                       NUMBER(10)      NOT NULL,
  ID_MEDICAID_CRNT              VARCHAR2(12 BYTE),
  ID_MEDICAID_VALID_FROM_DT_TM  DATE            NOT NULL,
  ENC_PROV_ID                   VARCHAR2(15 BYTE) NOT NULL,
  CDE_ENC_PROV_ID_TYPE          VARCHAR2(10 BYTE),
  CDE_ENC_PROV_ID_LOC           VARCHAR2(20 BYTE) NOT NULL,
  PROV_NAM_LAST                 VARCHAR2(200 BYTE) NOT NULL,
  PROV_NAM_FIRST                VARCHAR2(100 BYTE) NOT NULL
)
;
DROP TABLE INF_B_DA_MNTH_MCO_ACO_REVCDE_BASE_PURGE CASCADE CONSTRAINTS;

CREATE TABLE INF_B_DA_MNTH_MCO_ACO_REVCDE_BASE_PURGE
(
  RUN_DATE                      DATE,
  DQ_BATCH_SEQ                  NUMBER,
  CLM_SEQ                       NUMBER(10)      NOT NULL,
  CLAIM_MCE                     VARCHAR2(3 BYTE) NOT NULL,
  CLAIM_ACO_MCE                 VARCHAR2(10 BYTE),
  ENROLL_MCE                    VARCHAR2(30 BYTE),
  ENROLL_ACO_MCE                VARCHAR2(30 BYTE),
  SERVICE_MNTH                  DATE,
  CDE_CLM_TYPE                  VARCHAR2(1 BYTE) NOT NULL,
  DOS_FROM_DT                   DATE,
  DOS_TO_DT                     DATE,
  REMIT_FROM_DT                 DATE,
  REMIT_THRU_DT                 DATE,
  ENC_CLAIM_NO                  VARCHAR2(20 BYTE) NOT NULL,
  ENC_CLAIM_SUFFIX              VARCHAR2(4 BYTE) NOT NULL,
  AMT_BILLED                    NUMBER(9,2),
  AMT_PAID                      NUMBER(9,2),
  ATTRSRV_SEQ                   NUMBER(10)      NOT NULL,
  ATTRENC_SEQ                   NUMBER(10)      NOT NULL,
  CDE_CLM_DISPOSITION           VARCHAR2(1 BYTE) NOT NULL,
  CDE_REVENUE                   NUMBER(4)       NOT NULL,
  MEM_SEQ                       NUMBER(10)      NOT NULL,
  ID_MEDICAID_CRNT              VARCHAR2(12 BYTE),
  ID_MEDICAID_VALID_FROM_DT_TM  DATE            NOT NULL,
  ENC_PROV_ID                   VARCHAR2(15 BYTE) NOT NULL,
  CDE_ENC_PROV_ID_TYPE          VARCHAR2(10 BYTE),
  CDE_ENC_PROV_ID_LOC           VARCHAR2(20 BYTE) NOT NULL,
  PROV_NAM_LAST                 VARCHAR2(200 BYTE) NOT NULL,
  PROV_NAM_FIRST                VARCHAR2(100 BYTE) NOT NULL
)
;