select * from (SELECT  CASE
    WHEN INSTR(NVL(ASSEMBLY_DESCRIPTION,''), '[') = 0
         AND INSTR(NVL(WO_DESCRIPTION,''), '[') = 0
    THEN 'No Pipe Found'
 
    WHEN INSTR(NVL(ASSEMBLY_DESCRIPTION,''), '[') = 0
    THEN SUBSTR(
             WO_DESCRIPTION,
             INSTR(WO_DESCRIPTION, '[') + 1,
             3
         )
 
    ELSE SUBSTR(
             ASSEMBLY_DESCRIPTION,
             INSTR(ASSEMBLY_DESCRIPTION, '[') + 1,
             3
         )
END AS PIPE_CODE,ROWNUM,a.* FROM PRD_DW.WC_PACKING_LIST_ACU a  ) where PROJ_NUM_DOC = <Parameters.Project Number [DOC]>