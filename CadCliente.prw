#Include 'Protheus.ch'
#Include 'FwMVCDef.ch'

User Function CadCli()

    Local oModel := ''
    Local aErro := {}
    Local cErro := ''
    Local i := 0

    RpcSetEnv('99','01')
    
    oModel := FwLoadModel('CRMA980')
    oModel:SetOperation(MODEL_OPERATION_INSERT)
    oModel:Activate()

    oModel:SetValue('SA1MASTER', 'A1_COD', '000003')
    oModel:SetValue('SA1MASTER', 'A1_LOJA', '99')
    oModel:SetValue('SA1MASTER', 'A1_NOME', 'EXECAUTO MVC')
    oModel:SetValue('SA1MASTER', 'A1_NREDUZ', 'EXECAUTO')
    oModel:SetValue('SA1MASTER', 'A1_PESSOA', 'F')
    oModel:SetValue('SA1MASTER', 'A1_END', 'RUA TESTE MVC')
    oModel:SetValue('SA1MASTER', 'A1_TIPO', 'F')
    oModel:SetValue('SA1MASTER', 'A1_EST', 'SP')
    oModel:SetValue('SA1MASTER', 'A1_MUN', 'SAO PAULO')

    If oModel:VldData()

        oModel:CommitData()
        ConOut("Cliente incluído com sucesso!")

    Else

        aErro := oModel:GetErrorMessage()

        For i := 1 To Len(aErro)

            cErro += IIF(aErro[i] == 'C', aErro[i], '')

        Next

        ConOut(cErro)

    EndIf

    oModel:DeActivate()
    oModel:Destroy()
    oModel := NIL

    RpcClearEnv()

Return
