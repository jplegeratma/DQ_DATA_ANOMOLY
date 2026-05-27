--drop table mega_diffs
--create table mega_diffs as

    SELECT
        enc.ID_MEDICAID,
        enc.CDE_ENC_MCO,
        enc.NUM_ICN,
        enc.NUM_DTL,
        enc.CDE_CLM_TYPE,
        enc.CDE_ENC_CLAIM_CAT,
        enc.DOS_FROM_DT,
        enc.AMT_PAID
    FROM EADM.EA_MEGA_ENC_CLAIM enc
        WHERE enc.IND_OFFSET = 'N'
        AND enc.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
        AND DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2017','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
AND enc.CDE_ENC_MCO = 'CHA'
AND NUM_ICN = 'H17123E00AA'
--
MINUS

    SELECT
        mega.ID_MEDICAID,
        mega.CDE_ENC_MCO,
        mega.NUM_ICN,
        mega.NUM_DTL,
        mega.CDE_CLM_TYPE,
        mega.CDE_ENC_CLAIM_CAT,
        mega.DOS_FROM_DT,
        mega.AMT_PAID
--    FROM EADM.EA_MEGA_ENC_CLAIM enc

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
--10               and mem.valid_from_dt_tm   <=   SYSDATE -- &report_dt 
-- extra joins to duplicate mega
--9        inner join nw_claim_service_attribute srva 
--9            on enc.attrsrv_seq = srva.attrsrv_seq
--8        inner join stg_b_mega_eligibility se 
--8            on (se.id_medicaid = mem.id_medicaid_crnt  and enc.dos_from_dt between se.dte_effective_se and se.dte_end_se )
--7        left join nw_state_eligibility_hist stateelig 
--7            on ( enc.stateelig_seq = stateelig.stateelig_seq) 
--6        left join nw_rate_cell_cur rc 
--6            on  rc.cde_rate_cell=(case when stateelig.cde_prov_type_mco='30' then stateelig.cde_rate_cell_mco
--6                                  else stateelig.cde_rate_cell_bh end)
--5        left join nw_enc_mce_pidsl_xref mce
--5            on ( enc.cde_enc_aco = mce.cde_enc_aco) and mce.cde_enc_aco not in('#','+')    
--4        left join nw.nw_encounter_dupe_ref dupeclaims
--4            on dupeclaims.clm_seq = enc.clm_seq    
--3        left join nw_b_encounter_su su on(enc.clm_seq=su.clm_seq)           
--2        where   
--       enc.dos_from_dt >= &start_dt and enc.dos_from_dt<= &end_dt 
--       and 
--2         enc.cde_clm_disposition in ('O','A','V') 
--1         and SYSDATE between enc.wh_from_dt and enc.wh_thru_dt
-- extra joins to duplicate mega
    ) mega
-- MEGA

       WHERE --12 mega.IND_OFFSET = 'N'
--11        AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
        --12 AND 
--13        DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2017','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
--AND mega.CDE_ENC_MCO = 'CHA'
--13AND 
NUM_ICN = 'H17123E00AA'

/*
select * from mega_diffs

select * from nw_encounter_hist
where ENC_CLAIM_NO = 'H17123E00AA'
and   ENC_CLAIM_SUFFIX = 1
*/

select * from nw_member_xref_medicaid where ID_MEDICAID in ('100000083236', '100219729199')

select * from nw_member_xref_medicaid where ID_MEDICAID in ('100000083236')
order by mem_seq


select * from nw_member_xref_medicaid where ID_MEDICAID in ('100219729199')
order by mem_seq


        FROM nw_encounter_hist enc
        INNER JOIN nw_enc_attribute eatt ON enc.attrenc_seq = eatt.attrenc_seq
        INNER JOIN nw_member_xref_medicaid mem ON mem.mem_seq = enc.mem_seq
--10               and mem.valid_from_dt_tm   <=   SYSDATE -- &report_dt 

select * from nw_b_encounter_hist
where ENC_CLAIM_NO = 'H17123E00AA'
--and   ENC_CLAIM_SUFFIX = 1

select * from nw_member_xref_medicaid mem where mem_seq = '60654788'

select * from nw_b_member_xref_medicaid mem where mem_seq = '60654788'


SELECT a.mem_seq,
       a.sak_recip,
       b.sak_recip_crnt,
       a.id_medicaid,
       b.id_medicaid_crnt,
       a.valid_from_dt_tm,
       a.valid_thru_dt_tm
  FROM nw_b_member_hist a
       LEFT OUTER JOIN nw_b_member_xref_medicaid b
          ON (a.sak_recip = b.sak_recip);

select * from nw_b_member_hist
where mem_seq = '60654788'

------------------------------------------

select count(1) from (
    SELECT
        enc.ID_MEDICAID,
        enc.CDE_ENC_MCO,
        enc.NUM_ICN,
        enc.NUM_DTL,
        enc.CDE_CLM_TYPE,
        enc.CDE_ENC_CLAIM_CAT,
        enc.DOS_FROM_DT,
        enc.AMT_PAID
    FROM EADM.EA_MEGA_ENC_CLAIM enc
        WHERE enc.IND_OFFSET = 'N'
        AND enc.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
        AND DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2017','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
AND enc.CDE_ENC_MCO = 'CHA'
)

-- 11,592,811

-- 100000083236    CHA    H17123E00AA    1    M    2    4/25/2017    79.44
-- 100219729199    CHA    H17123E00AA    1    M    2    4/25/2017    79.44

select * from nw_member_xref_medicaid where ID_MEDICAID in ('100219729199')
order by mem_seq

----------------------------


    SELECT
        enc.ID_MEDICAID,
        enc.CDE_ENC_MCO,
        enc.NUM_ICN,
        enc.NUM_DTL,
        enc.CDE_CLM_TYPE,
        enc.CDE_ENC_CLAIM_CAT,
        enc.DOS_FROM_DT,
        enc.AMT_PAID
    FROM EADM.EA_MEGA_ENC_CLAIM enc
        WHERE enc.IND_OFFSET = 'N'
        AND enc.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
        AND DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2017','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
AND enc.CDE_ENC_MCO = 'CHA'
--AND NUM_ICN = 'H17123E00AA'
--
MINUS

    SELECT
        mega.ID_MEDICAID,
        mega.CDE_ENC_MCO,
        mega.NUM_ICN,
        mega.NUM_DTL,
        mega.CDE_CLM_TYPE,
        mega.CDE_ENC_CLAIM_CAT,
        mega.DOS_FROM_DT,
        mega.AMT_PAID
--    FROM EADM.EA_MEGA_ENC_CLAIM enc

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
-- extra joins to duplicate mega
        inner join nw_claim_service_attribute srva 
            on enc.attrsrv_seq = srva.attrsrv_seq
        inner join stg_b_mega_eligibility se 
            on (se.id_medicaid = mem.id_medicaid_crnt  and enc.dos_from_dt between se.dte_effective_se and se.dte_end_se )
        left join nw_state_eligibility_hist stateelig 
            on ( enc.stateelig_seq = stateelig.stateelig_seq) 
        left join nw_rate_cell_cur rc 
            on  rc.cde_rate_cell=(case when stateelig.cde_prov_type_mco='30' then stateelig.cde_rate_cell_mco
                                  else stateelig.cde_rate_cell_bh end)
        left join nw_enc_mce_pidsl_xref mce
            on ( enc.cde_enc_aco = mce.cde_enc_aco) and mce.cde_enc_aco not in('#','+')    
        left join nw.nw_encounter_dupe_ref dupeclaims
            on dupeclaims.clm_seq = enc.clm_seq    
        left join nw_b_encounter_su su on(enc.clm_seq=su.clm_seq)           
-- more extra
inner join nw_enc_nonconf_attribute      encatt 
        on enc.attrenc_nc_seq     =   encatt.attrenc_nc_seq
inner join nw_procedure_mfr_group        pmod 
        on enc.procmfrgrp_seq     =   pmod.procmfrgrp_seq
inner join nw_enc_provider               bprv 
        on enc.bill_encprv_seq    =   bprv.encprv_seq 
inner join nw_enc_provider               pprv 
        on enc.prs_encprv_seq     =   pprv.encprv_seq 
inner join nw_enc_provider               sprv 
        on enc.srv_encprv_seq     =   sprv.encprv_seq 
inner join nw_enc_provider               pcpprv 
        on enc.pcp_encprv_seq     =   pcpprv.encprv_seq 
inner join nw_enc_provider               ipaprv 
--        on enc.ipa_pmg_encprv_seq =   ipaprv.encprv_seq 
          on enc.pcc_encprv_seq =   ipaprv.encprv_seq
inner join nw_enc_provider               rprv 
        on enc.ref_encprv_seq     =   rprv.encprv_seq 
inner join nw_enc_provider               aprv 
        on enc.atn_encprv_seq     =   aprv.encprv_seq 
inner join nw_enc_surgical_group         srg 
        on enc.encsrggrp_seq      =   srg.encsrggrp_seq 
inner join nw_drug                       drug 
        on enc.drug_seq           =   drug.drug_seq 
inner join nw_diagnosis_group            dgrp 
        on enc.diagrp_seq         =   dgrp.diagrp_seq
inner join nw_enc_refsvc                 refsrv 
        on enc.encref_seq         =   refsrv.encref_seq 
-- more extra
        where   
--       enc.dos_from_dt >= &start_dt and enc.dos_from_dt<= &end_dt 
--       and 
         enc.cde_clm_disposition in ('O','A','V') 
         and SYSDATE between enc.wh_from_dt and enc.wh_thru_dt
-- extra joins to duplicate mega
    ) mega
-- MEGA

       WHERE  mega.IND_OFFSET = 'N'
        AND mega.CDE_CLM_DISPOSITION IN ('O','A')--LIMIT TO LATEST TRANSACTION VERSION
         AND 
        DOS_FROM_DT BETWEEN TO_DATE('01-JAN-2017','DD-MON-YYYY') AND TO_DATE('31-DEC-2017','DD-MON-YYYY')--EXAMPLE TIME PERIOD 36 MONTHS OF DATA
AND mega.CDE_ENC_MCO = 'CHA'
--AND 
--NUM_ICN = 'H17123E00AA'

