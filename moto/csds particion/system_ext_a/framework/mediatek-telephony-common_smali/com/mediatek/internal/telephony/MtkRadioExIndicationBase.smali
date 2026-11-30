.class public Lcom/mediatek/internal/telephony/MtkRadioExIndicationBase;
.super Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioExIndication$Stub;
.source "MtkRadioExIndicationBase.java"


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/RIL;)V
    .registers 2
    .param p1, "ril"    # Lcom/android/internal/telephony/RIL;

    .line 91
    invoke-direct {p0}, Lvendor/mediatek/hardware/mtkradioex/V3_0/IMtkRadioExIndication$Stub;-><init>()V

    .line 92
    return-void
.end method


# virtual methods
.method public blacklist bipProactiveCommand(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "cmd"    # Ljava/lang/String;

    .line 268
    return-void
.end method

.method public blacklist callAdditionalInfoInd(IILjava/util/ArrayList;)V
    .registers 4
    .param p1, "indicationType"    # I
    .param p2, "ciType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 109
    .local p3, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    return-void
.end method

.method public blacklist cdmaCallAccepted(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 124
    return-void
.end method

.method public blacklist cfuStatusNotify(ILvendor/mediatek/hardware/mtkradioex/V3_0/CfuStatusNotification;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "cfuStatus"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/CfuStatusNotification;

    .line 100
    return-void
.end method

.method public blacklist cipherIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "cipherNotify"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/CipherNotification;

    .line 113
    return-void
.end method

.method public blacklist confSRVCC(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 332
    .local p2, "callIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist crssIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "crssNotification"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/CrssNotification;

    .line 120
    return-void
.end method

.method public blacklist currentSignalStrengthWithWcdmaEcioInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "signalStrength"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/SignalStrengthWithWcdmaEcio;

    .line 96
    return-void
.end method

.method public blacklist dedicatedBearerActivationInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/DedicateDataCall;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "ddcResult"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/DedicateDataCall;

    .line 341
    return-void
.end method

.method public blacklist dedicatedBearerDeactivationInd(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "ddcResult"    # I

    .line 345
    return-void
.end method

.method public blacklist dedicatedBearerModificationInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/DedicateDataCall;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "ddcResult"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/DedicateDataCall;

    .line 343
    return-void
.end method

.method public blacklist dsbpStateChanged(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "dsbpState"    # I

    .line 371
    return-void
.end method

.method public blacklist eMBMSAtInfoIndication(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "info"    # Ljava/lang/String;

    .line 202
    return-void
.end method

.method public blacklist eMBMSSessionStatusIndication(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "status"    # I

    .line 203
    return-void
.end method

.method public blacklist eccNumIndication(ILjava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p1, "indicationType"    # I
    .param p2, "eccListWithCard"    # Ljava/lang/String;
    .param p3, "eccListNoCard"    # Ljava/lang/String;

    .line 128
    return-void
.end method

.method public blacklist esnMeidChangeInd(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "esnMeid"    # Ljava/lang/String;

    .line 261
    return-void
.end method

.method public blacklist gmssRatChangedIndication(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 229
    .local p2, "gmsss":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist iccidChanged(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "iccid"    # Ljava/lang/String;

    .line 401
    return-void
.end method

.method public blacklist incomingCallIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "inCallNotify"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/IncomingCallNotification;

    .line 105
    return-void
.end method

.method public blacklist iwlanRegistrationStateInd(II)V
    .registers 3
    .param p1, "type"    # I
    .param p2, "state"    # I

    .line 422
    return-void
.end method

.method public blacklist mdChangedApnInd(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "apnClassType"    # I

    .line 252
    return-void
.end method

.method public blacklist meSmsStorageFullInd(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 186
    return-void
.end method

.method public blacklist mobileDataUsageInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 389
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist networkBandInfoInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 374
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist networkInfoInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 317
    .local p2, "networkinfo":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    return-void
.end method

.method public blacklist networkRejectCauseInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 363
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist newEtwsInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/EtwsNotification;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "etws"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/EtwsNotification;

    .line 183
    return-void
.end method

.method public blacklist nrCaBandChangeInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 425
    .local p2, "bands":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist nrSysInfoInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 436
    .local p2, "nrSysInfos":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist oemHookRaw(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Byte;",
            ">;)V"
        }
    .end annotation

    .line 349
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Byte;>;"
    return-void
.end method

.method public blacklist on5GUWInfoInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 428
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onCardDetectedInd(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 178
    return-void
.end method

.method public blacklist onCellularQualityChangedInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 386
    .local p2, "indStgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onDsdaChangedInd(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "mode"    # I

    .line 380
    return-void
.end method

.method public blacklist onImeiLock(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 172
    return-void
.end method

.method public blacklist onImsiRefreshDone(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 175
    return-void
.end method

.method public blacklist onMccMncChanged(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "mccmnc"    # Ljava/lang/String;

    .line 158
    return-void
.end method

.method public blacklist onMdDataRetryCountReset(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 280
    return-void
.end method

.method public blacklist onNwCfgInfoInd(IZZZ)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "mimo"    # Z
    .param p3, "qam_256"    # Z
    .param p4, "qam_ul64"    # Z

    .line 416
    return-void
.end method

.method public blacklist onNwLimitInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 392
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onNwRrcStateInd(III)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "rat"    # I
    .param p3, "state"    # I

    .line 419
    return-void
.end method

.method public blacklist onPlmnDataInd(ILvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "plmnMvnoInfo"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/PlmnMvnoInfo;

    .line 404
    return-void
.end method

.method public blacklist onPseudoCellInfoInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 194
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onRemoveRestrictEutran(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 282
    return-void
.end method

.method public blacklist onRsuEvent(IILjava/lang/String;)V
    .registers 4
    .param p1, "type"    # I
    .param p2, "eventId"    # I
    .param p3, "eventString"    # Ljava/lang/String;

    .line 407
    return-void
.end method

.method public blacklist onRsuSimLockEvent(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "eventId"    # I

    .line 309
    return-void
.end method

.method public blacklist onSimHotSwapInd(IILjava/lang/String;)V
    .registers 4
    .param p1, "indicationType"    # I
    .param p2, "event"    # I
    .param p3, "info"    # Ljava/lang/String;

    .line 291
    return-void
.end method

.method public blacklist onSimMeLockEvent(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 320
    return-void
.end method

.method public blacklist onSimPowerChangedInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 300
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onStkMenuReset(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 277
    return-void
.end method

.method public blacklist onTxPowerIndication(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 357
    .local p2, "txPower":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onTxPowerStatusIndication(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 360
    .local p2, "indPower":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist onVirtualSimOff(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "simInserted"    # I

    .line 166
    return-void
.end method

.method public blacklist onVirtualSimOn(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "simInserted"    # I

    .line 163
    return-void
.end method

.method public blacklist onVirtualSimStatusChanged(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "simInserted"    # I

    .line 169
    return-void
.end method

.method public blacklist onVsimEventIndication(ILvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "event"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/VsimOperationEvent;

    .line 336
    return-void
.end method

.method public blacklist pcoDataAfterAttached(ILvendor/mediatek/hardware/mtkradioex/V3_0/PcoDataAttachedInfo;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "pco"    # Lvendor/mediatek/hardware/mtkradioex/V3_0/PcoDataAttachedInfo;

    .line 325
    return-void
.end method

.method public blacklist phbReadyNotification(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "isPhbReady"    # I

    .line 264
    return-void
.end method

.method public blacklist plmnChangedIndication(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 213
    .local p2, "plmns":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    return-void
.end method

.method public blacklist qualifiedNetworkTypesChangedInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 383
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist registrationSuspendedIndication(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 221
    .local p2, "sessionIds":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist resetAttachApnInd(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 244
    return-void
.end method

.method public blacklist responseCsNetworkStateChangeInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 133
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    return-void
.end method

.method public blacklist responseFemtocellInfo(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 152
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    return-void
.end method

.method public blacklist responseInvalidSimInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 149
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    return-void
.end method

.method public blacklist responseLteNetworkInfo(II)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "info"    # I

    .line 155
    return-void
.end method

.method public blacklist responseModulationInfoInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 145
    .local p2, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist responseNetworkEventInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 141
    .local p2, "event":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist responsePsNetworkStateChangeInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 137
    .local p2, "state":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist sib16TimeInfoInd(ILjava/lang/String;J)V
    .registers 5
    .param p1, "type"    # I
    .param p2, "data"    # Ljava/lang/String;
    .param p3, "arg2"    # J

    .line 413
    return-void
.end method

.method public blacklist smlSlotLockInfoChangedInd(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 313
    .local p2, "info":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method

.method public blacklist smsInfoExtInd(ILjava/lang/String;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "info"    # Ljava/lang/String;

    .line 377
    return-void
.end method

.method public blacklist smsReadyInd(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 189
    return-void
.end method

.method public blacklist suppSvcNotifyEx(ILandroid/hardware/radio/V1_0/SuppSvcNotification;)V
    .registers 3
    .param p1, "indicationType"    # I
    .param p2, "suppSvc"    # Landroid/hardware/radio/V1_0/SuppSvcNotification;

    .line 117
    return-void
.end method

.method public blacklist toeInfoInd(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .param p1, "indicationType"    # I
    .param p2, "longName"    # Ljava/lang/String;
    .param p3, "shortName"    # Ljava/lang/String;
    .param p4, "numeric"    # Ljava/lang/String;

    .line 410
    return-void
.end method

.method public blacklist triggerOtaSP(I)V
    .registers 2
    .param p1, "indicationType"    # I

    .line 272
    return-void
.end method

.method public blacklist worldModeChangedIndication(ILjava/util/ArrayList;)V
    .registers 3
    .param p1, "indicationType"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 237
    .local p2, "modes":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    return-void
.end method
