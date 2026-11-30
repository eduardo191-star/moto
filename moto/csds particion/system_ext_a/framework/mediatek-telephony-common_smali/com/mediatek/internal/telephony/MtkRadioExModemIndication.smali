.class public Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;
.super Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication$Stub;
.source "MtkRadioExModemIndication.java"


# static fields
.field private static final blacklist ENG:Z


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 31
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 33
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/modem/IMtkRadioExModemIndication$Stub;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 35
    return-void
.end method


# virtual methods
.method public blacklist dsbpStateChanged(II)V
    .registers 7
    .param p1, "indicationType"    # I
    .param p2, "dsbpState"    # I

    .line 37
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndicationMtk(II)V

    .line 39
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc2a

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 41
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dsbpStateChanged state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 42
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsbpStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_40

    .line 43
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsbpStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    .line 44
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 43
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 46
    :cond_40
    return-void
.end method

.method public blacklist eMBMSAtInfoIndication(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "info"    # Ljava/lang/String;

    .line 47
    return-void
.end method

.method public blacklist eMBMSSessionStatusIndication(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "status"    # I

    .line 48
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 125
    const-string v0, "2cdec96ea1c35ef811fd16a086f3b62c2811b3dd"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 130
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist oemHookRaw(I[B)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "data"    # [B

    .line 51
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 53
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 54
    invoke-static {p2}, Lcom/android/internal/telephony/uicc/IccUtils;->bytesToHexString([B)Ljava/lang/String;

    move-result-object v1

    .line 53
    const/16 v2, 0x404

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogvRet(ILjava/lang/Object;)V

    .line 57
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mUnsolOemHookRegistrant:Lcom/android/internal/telephony/Registrant;

    if-eqz v0, :cond_24

    .line 58
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mUnsolOemHookRegistrant:Lcom/android/internal/telephony/Registrant;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant(Landroid/os/AsyncResult;)V

    .line 61
    :cond_24
    return-void
.end method

.method public blacklist onCellularQualityChangedInd(I[I)V
    .registers 8
    .param p1, "type"    # I
    .param p2, "indStgs"    # [I

    .line 86
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc3c

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 92
    array-length v0, p2

    new-array v0, v0, [I

    .line 93
    .local v0, "data":[I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_11
    array-length v2, p2

    if-ge v1, v2, :cond_1b

    .line 94
    aget v2, p2, v1

    aput v2, v0, v1

    .line 93
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 98
    .end local v1    # "i":I
    :cond_1b
    const/4 v1, 0x0

    aget v1, v0, v1

    packed-switch v1, :pswitch_data_54

    .line 115
    const/4 v1, 0x0

    .local v1, "CellularQualityType":I
    goto :goto_2d

    .line 112
    .end local v1    # "CellularQualityType":I
    :pswitch_23
    const/4 v1, 0x7

    .line 113
    .restart local v1    # "CellularQualityType":I
    goto :goto_2d

    .line 109
    .end local v1    # "CellularQualityType":I
    :pswitch_25
    const/4 v1, 0x6

    .line 110
    .restart local v1    # "CellularQualityType":I
    goto :goto_2d

    .line 106
    .end local v1    # "CellularQualityType":I
    :pswitch_27
    const/4 v1, 0x2

    .line 107
    .restart local v1    # "CellularQualityType":I
    goto :goto_2d

    .line 103
    .end local v1    # "CellularQualityType":I
    :pswitch_29
    const/4 v1, 0x5

    .line 104
    .restart local v1    # "CellularQualityType":I
    goto :goto_2d

    .line 100
    .end local v1    # "CellularQualityType":I
    :pswitch_2b
    const/4 v1, 0x0

    .line 101
    .restart local v1    # "CellularQualityType":I
    nop

    .line 119
    :goto_2d
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RIL_UNSOL_IWLAN_CELLULAR_QUALITY_CHANGED_IND type:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " , value = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x1

    aget v4, v0, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 121
    return-void

    nop

    :pswitch_data_54
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_29
        :pswitch_27
        :pswitch_25
        :pswitch_23
    .end packed-switch
.end method

.method public blacklist onTxPowerIndication(I[I)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "indPower"    # [I

    .line 64
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 66
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_19

    .line 67
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 70
    :cond_19
    return-void
.end method

.method public blacklist onTxPowerStatusIndication(I[I)V
    .registers 6
    .param p1, "indicationType"    # I
    .param p2, "indPower"    # [I

    .line 73
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 75
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerStatusRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_19

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExModemIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mTxPowerStatusRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 80
    :cond_19
    return-void
.end method

.method public blacklist worldModeChangedIndication(I[I)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "modes"    # [I

    .line 83
    return-void
.end method
