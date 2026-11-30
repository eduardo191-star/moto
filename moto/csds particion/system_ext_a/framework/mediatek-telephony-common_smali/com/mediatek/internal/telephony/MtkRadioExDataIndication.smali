.class public Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;
.super Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;
.source "MtkRadioExDataIndication.java"


# instance fields
.field private final blacklist mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/MtkRIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/mediatek/internal/telephony/MtkRIL;

    .line 39
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/data/IMtkRadioExDataIndication$Stub;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    .line 41
    return-void
.end method


# virtual methods
.method public blacklist dedicatedBearerActivationInd(ILvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "ddcData"    # Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;

    .line 43
    return-void
.end method

.method public blacklist dedicatedBearerDeactivationInd(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "cid"    # I

    .line 45
    return-void
.end method

.method public blacklist dedicatedBearerModificationInd(ILvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "ddcData"    # Lvendor/mediatek/hardware/mtkradioex/data/DedicateDataCall;

    .line 47
    return-void
.end method

.method public blacklist getInterfaceHash()Ljava/lang/String;
    .registers 2

    .line 164
    const-string v0, "0f9b0198bf345f123790d9c279bde6bd25a2a227"

    return-object v0
.end method

.method public blacklist getInterfaceVersion()I
    .registers 2

    .line 169
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist mobileDataUsageInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "data"    # [I

    .line 50
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 53
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc3d

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 56
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMobileDataUsageRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_20

    .line 57
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMobileDataUsageRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 60
    :cond_20
    return-void
.end method

.method public blacklist networkRejectCauseInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "data"    # [I

    .line 116
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 119
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc25

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 122
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkRejectRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RegistrantList;->size()I

    move-result v0

    if-eqz v0, :cond_24

    .line 123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNetworkRejectRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 126
    :cond_24
    return-void
.end method

.method public blacklist onDsdaChangedInd(II)V
    .registers 7
    .param p1, "type"    # I
    .param p2, "mode"    # I

    .line 63
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 65
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDsdaChangedInd: mode="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 70
    if-le p2, v1, :cond_38

    .line 72
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "vendor.radio.dsda.state"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    :cond_38
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsdaStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_4f

    .line 76
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mDsdaStateRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    .line 77
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 76
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 79
    :cond_4f
    return-void
.end method

.method public blacklist onMdDataRetryCountReset(I)V
    .registers 5
    .param p1, "type"    # I

    .line 82
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 85
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xbf3

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 88
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMdDataRetryCountResetRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_20

    .line 89
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mMdDataRetryCountResetRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 92
    :cond_20
    return-void
.end method

.method public blacklist onNwLimitInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "state"    # [I

    .line 129
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 132
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc3e

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 135
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNwLimitRegistrants:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_20

    .line 136
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mNwLimitRegistrants:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 139
    :cond_20
    return-void
.end method

.method public blacklist onPlmnDataInd(ILvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;)V
    .registers 15
    .param p1, "type"    # I
    .param p2, "plmnMvnoInfo"    # Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;

    .line 96
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 98
    new-instance v0, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    iget-object v3, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->gsmPlmn:Ljava/lang/String;

    iget-object v4, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->cdmaPlmn:Ljava/lang/String;

    iget-object v5, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->gsmSpn:Ljava/lang/String;

    iget-object v6, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->cdmaSpn:Ljava/lang/String;

    iget-object v7, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->gsmImsi:Ljava/lang/String;

    iget-object v8, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->cdmaImsi:Ljava/lang/String;

    iget-object v9, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->gid1:Ljava/lang/String;

    iget-object v10, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->pnn:Ljava/lang/String;

    iget-object v11, p2, Lvendor/mediatek/hardware/mtkradioex/data/PlmnMvnoInfo;->impi:Ljava/lang/String;

    move-object v2, v0

    invoke-direct/range {v2 .. v11}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    .local v0, "response":Lcom/mediatek/internal/telephony/data/PlmnMvnoData;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v2, 0xc40

    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 106
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/MtkRIL;->notifyPlmnMvnoData(Lcom/mediatek/internal/telephony/data/PlmnMvnoData;)V

    .line 107
    return-void
.end method

.method public blacklist pcoDataAfterAttached(ILvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "pco"    # Lvendor/mediatek/hardware/mtkradioex/data/PcoDataAttachedInfo;

    .line 112
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 113
    return-void
.end method

.method public blacklist postUrspRule(IILjava/lang/String;[Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;)V
    .registers 8
    .param p1, "slotIndex"    # I
    .param p2, "type"    # I
    .param p3, "originalUrsp"    # Ljava/lang/String;
    .param p4, "urspRules"    # [Lvendor/mediatek/hardware/mtkradioex/data/UrspRule;

    .line 157
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p2}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 158
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[postUrspRule] slotIndex:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", data: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->riljLog(Ljava/lang/String;)V

    .line 160
    return-void
.end method

.method public blacklist qualifiedNetworkTypesChangedInd(I[I)V
    .registers 6
    .param p1, "type"    # I
    .param p2, "data"    # [I

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1}, Lcom/mediatek/internal/telephony/MtkRIL;->processIndication(II)V

    .line 145
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0xc3a

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->unsljLog(I)V

    .line 148
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mQualifiedNetworkTypesRegistrant:Lcom/android/internal/telephony/RegistrantList;

    if-eqz v0, :cond_20

    .line 149
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkRadioExDataIndication;->mMtkRil:Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v0, v0, Lcom/mediatek/internal/telephony/MtkRIL;->mQualifiedNetworkTypesRegistrant:Lcom/android/internal/telephony/RegistrantList;

    new-instance v1, Landroid/os/AsyncResult;

    const/4 v2, 0x0

    invoke-direct {v1, v2, p2, v2}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 152
    :cond_20
    return-void
.end method
