.class public Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;
.super Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;
.source "MtkRadioExNetworkIndication.java"


# static fields
.field private static final blacklist ENG:Z


# instance fields
.field blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 36
    const-string v0, "eng"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->ENG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 40
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/network/IMtkRadioExNetworkIndication$Stub;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 42
    return-void
.end method


# virtual methods
.method public blacklist currentSignalStrengthWithWcdmaEcioInd(ILvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/network/SignalStrengthWithWcdmaEcio;

    .line 51
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 53
    new-instance v0, Landroid/telephony/SignalStrength;

    invoke-direct {v0}, Landroid/telephony/SignalStrength;-><init>()V

    .line 55
    .local v0, "ss":Landroid/telephony/SignalStrength;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc19

    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 56
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "currentSignalStrengthWithWcdmaEcioInd SignalStrength="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 58
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSignalStrengthWithWcdmaEcioRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v1

    if-eqz v1, :cond_41

    .line 59
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mSignalStrengthWithWcdmaEcioRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 60
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 62
    :cond_41
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 391
    const-string v0, "583aefd4764eb70d99325928242c9ced29a9c0ee"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 396
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist iwlanRegistrationStateInd(II)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "state"    # I

    .line 379
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 381
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc45

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 384
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 385
    .local v0, "response":[I
    const/4 v1, 0x0

    aput p2, v0, v1

    .line 386
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v1, v1, Lcom/mediatek/internal/telephony/MtkRIL;->mIWlanStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v2, Landroid/os/AsyncResult;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 387
    return-void
.end method

.method public blacklist networkBandInfoInd(I[I)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "state"    # [I

    .line 71
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 74
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc43

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 76
    return-void
.end method

.method public blacklist networkInfoInd(I[Ljava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "networkinfo"    # [Ljava/lang/String;

    .line 85
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 88
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "networkInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbd6

    invoke-virtual {v0, v2, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogMore(ILjava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkInfoRegistrant:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_37

    .line 93
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkInfoRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 95
    :cond_37
    return-void
.end method

.method public blacklist nrCaBandChangeInd(I[I)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "bands"    # [I

    .line 104
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 107
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc46

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 109
    return-void
.end method

.method public blacklist nrSysInfoInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "nrSysInfos"    # [I

    .line 117
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 120
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc48

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNrSysInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 124
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNrSysInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 126
    :cond_24
    return-void
.end method

.method public blacklist on5GUWInfoInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "data"    # [I

    .line 145
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 147
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc47

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 149
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->m5gUWInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 150
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->m5gUWInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 152
    :cond_24
    return-void
.end method

.method public blacklist onMccMncChanged(ILjava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "mccmnc"    # Ljava/lang/String;

    .line 160
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 163
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc18

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 166
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMccMncRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 167
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMccMncRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 169
    :cond_24
    return-void
.end method

.method public blacklist onNwCfgInfoInd(IZZZ)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "mimo"    # Z
    .param p3, "qam_256"    # Z
    .param p4, "qam_ul64"    # Z

    .line 180
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 181
    return-void
.end method

.method public blacklist onNwRrcStateInd(III)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "rat"    # I
    .param p3, "state"    # I

    .line 191
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 192
    return-void
.end method

.method public blacklist onPseudoCellInfoInd(I[I)V
    .registers 13
    .param p1, "type"    # I
    .param p2, "info"    # [I

    .line 202
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 204
    sget-boolean v0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->ENG:Z

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbc9

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 207
    :cond_11
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "persist.vendor.radio.apc.mode%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 208
    .local v0, "property":Ljava/lang/String;
    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 209
    .local v1, "propStr":Ljava/lang/String;
    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 210
    .local v2, "index":I
    const/4 v3, -0x1

    const/4 v4, 0x0

    if-eq v2, v3, :cond_59

    .line 211
    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 212
    .local v3, "subStr":Ljava/lang/String;
    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 213
    .local v5, "settings":[Ljava/lang/String;
    aget-object v6, v5, v4

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 214
    .local v6, "mode":I
    const/4 v7, 0x1

    aget-object v8, v5, v7

    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 215
    .local v8, "report":I
    if-ne v8, v7, :cond_4b

    move v4, v7

    .line 216
    .local v4, "enable":Z
    :cond_4b
    const/4 v7, 0x2

    aget-object v7, v5, v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7

    .line 217
    .local v7, "interval":I
    new-instance v9, Lcom/mediatek/internal/telephony/PseudoCellInfo;

    invoke-direct {v9, v6, v4, v7, p2}, Lcom/mediatek/internal/telephony/PseudoCellInfo;-><init>(IZI[I)V

    move-object v3, v9

    .line 218
    .end local v4    # "enable":Z
    .end local v5    # "settings":[Ljava/lang/String;
    .end local v6    # "mode":I
    .end local v7    # "interval":I
    .end local v8    # "report":I
    .local v3, "cellInfo":Lcom/mediatek/internal/telephony/PseudoCellInfo;
    goto :goto_5e

    .line 219
    .end local v3    # "cellInfo":Lcom/mediatek/internal/telephony/PseudoCellInfo;
    :cond_59
    new-instance v3, Lcom/mediatek/internal/telephony/PseudoCellInfo;

    invoke-direct {v3, v4, v4, v4, p2}, Lcom/mediatek/internal/telephony/PseudoCellInfo;-><init>(IZI[I)V

    .line 222
    .restart local v3    # "cellInfo":Lcom/mediatek/internal/telephony/PseudoCellInfo;
    :goto_5e
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/MtkRIL;->mPseudoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v4, :cond_71

    .line 223
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v4, v4, Lcom/mediatek/internal/telephony/MtkRIL;->mPseudoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v5, Landroid/os/AsyncResult;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v3, v6}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 227
    :cond_71
    new-instance v4, Landroid/content/Intent;

    const-string v5, "com.mediatek.phone.ACTION_APC_INFO_NOTIFY"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 228
    .local v4, "intent":Landroid/content/Intent;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkRIL;->mInstanceId:Ljava/lang/Integer;

    const-string v6, "phoneId"

    invoke-virtual {v4, v6, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 229
    const-string v5, "info"

    invoke-virtual {v4, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 230
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v5, v5, Lcom/mediatek/internal/telephony/MtkRIL;->mMtkContext:Landroid/content/Context;

    invoke-virtual {v5, v4}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 232
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Broadcast for APC info:cellInfo="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/PseudoCellInfo;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 234
    return-void
.end method

.method public blacklist responseCsNetworkStateChangeInd(I[Ljava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "state"    # [Ljava/lang/String;

    .line 248
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 250
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "[UNSL]< UNSOL_RESPONSE_CS_NETWORK_STATE_CHANGED"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 252
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 253
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mCsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 256
    :cond_24
    return-void
.end method

.method public blacklist responseFemtocellInfo(I[Ljava/lang/String;)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "info"    # [Ljava/lang/String;

    .line 264
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 267
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbd5

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 270
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mFemtoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 271
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mFemtoCellInfoRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 273
    :cond_24
    return-void
.end method

.method public blacklist responseLteNetworkInfo(II)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "info"    # I

    .line 282
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 283
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[UNSL]< RIL_UNSOL_LTE_NETWORK_INFO "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 284
    return-void
.end method

.method public blacklist responseModulationInfoInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "modulation"    # [I

    .line 293
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 295
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbcb

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 297
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mModulationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 298
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mModulationRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 300
    :cond_24
    return-void
.end method

.method public blacklist responseNetworkEventInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "event"    # [I

    .line 309
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 311
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbca

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 313
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkEventRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 314
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkEventRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 317
    :cond_24
    return-void
.end method

.method public blacklist responsePsNetworkStateChangeInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "state"    # [I

    .line 328
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 330
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const-string v1, "[UNSL]< UNSOL_RESPONSE_PS_NETWORK_STATE_CHANGED"

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 332
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mPsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 333
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mPsNetworkStateRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 336
    :cond_24
    return-void
.end method

.method public blacklist sib16TimeInfoInd(ILjava/lang/String;J)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "sib16Time"    # Ljava/lang/String;
    .param p3, "receivedTime"    # J

    .line 346
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 347
    return-void
.end method

.method public blacklist toeInfoInd(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "type"    # I
    .param p2, "longName"    # Ljava/lang/String;
    .param p3, "shortName"    # Ljava/lang/String;
    .param p4, "numeric"    # Ljava/lang/String;

    .line 358
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 360
    const/4 v0, 0x0

    .line 361
    .local v0, "ret":Ljava/lang/Object;
    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    .line 362
    .local v1, "response":[Ljava/lang/String;
    const/4 v2, 0x0

    aput-object p2, v1, v2

    .line 363
    const/4 v2, 0x1

    aput-object p3, v1, v2

    .line 364
    const/4 v2, 0x2

    aput-object p4, v1, v2

    .line 365
    move-object v0, v1

    .line 368
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkRadioExNetworkIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v3, 0xc42

    invoke-virtual {v2, v3, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLogRet(ILjava/lang/Object;)V

    .line 370
    return-void
.end method
