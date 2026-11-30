.class abstract Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$Stub;
.source "SupplicantStaIfaceCallbackHidlV1_4Impl.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

.field private final mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

.field private final mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 31
    const-class v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 6

    .line 43
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$Stub;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 45
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    .line 46
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mLock:Ljava/lang/Object;

    .line 47
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 48
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 51
    new-instance p3, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    .line 52
    invoke-virtual {p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->getCallbackV10()Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    return-void
.end method

.method private halToFrameworkDppFailureCode(I)I
    .registers 2

    packed-switch p1, :pswitch_data_28

    .line 221
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid DppFailureCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_c
    const/16 p0, 0xb

    return p0

    :pswitch_f
    const/16 p0, 0xa

    return p0

    :pswitch_12
    const/16 p0, 0x9

    return p0

    :pswitch_15
    const/16 p0, 0x8

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method


# virtual methods
.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
    .registers 4

    .line 86
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V

    return-void
.end method

.method public onAnqpQueryDone_1_4([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
    .registers 7

    .line 75
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 76
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onAnqpQueryDone_1_4"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    iget-object v1, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;

    invoke-virtual {p0, p1, v1, p3, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AnqpData;)V

    .line 79
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onAssociationRejected([BIZ)V
    .registers 4

    .line 124
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onAssociationRejected([BIZ)V

    return-void
.end method

.method public onAssociationRejected_1_4(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;)V
    .registers 5

    .line 115
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 116
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onAssociationRejected_1_4"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onAssociationRejected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_4/ISupplicantStaIfaceCallback$AssociationRejectionData;)V

    .line 118
    monitor-exit v0

    return-void

    :catchall_11
    move-exception p0

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw p0
.end method

.method public onAuthenticationTimeout([B)V
    .registers 2

    .line 129
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onAuthenticationTimeout([B)V

    return-void
.end method

.method public onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;)V
    .registers 2

    .line 255
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;)V

    return-void
.end method

.method public onBssidChanged(B[B)V
    .registers 3

    .line 134
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onBssidChanged(B[B)V

    return-void
.end method

.method public onDisconnected([BZI)V
    .registers 4

    .line 110
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDisconnected([BZI)V

    return-void
.end method

.method public onDppFailure(I)V
    .registers 3

    .line 228
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->halToFrameworkDppFailureCode(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppFailureInternal(I)V

    return-void
.end method

.method public onDppFailure_1_3(ILjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 6

    .line 244
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    .line 245
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->halToFrameworkDppFailureCode(I)I

    move-result p0

    .line 244
    invoke-virtual {v0, p0, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppFailureInternal_1_3(ILjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onDppProgress(I)V
    .registers 2

    .line 191
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppProgress(I)V

    return-void
.end method

.method public onDppProgress_1_3(I)V
    .registers 2

    .line 238
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppProgress_1_3(I)V

    return-void
.end method

.method public onDppSuccess(I)V
    .registers 2

    .line 250
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppSuccess(I)V

    return-void
.end method

.method public onDppSuccessConfigReceived(Ljava/util/ArrayList;Ljava/lang/String;[BI)V
    .registers 5

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppSuccessConfigReceived(Ljava/util/ArrayList;Ljava/lang/String;[BI)V

    return-void
.end method

.method public onDppSuccessConfigSent()V
    .registers 1

    .line 186
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppSuccessConfigSent()V

    return-void
.end method

.method public onEapFailure()V
    .registers 1

    .line 139
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onEapFailure()V

    return-void
.end method

.method public onEapFailure_1_1(I)V
    .registers 2

    .line 144
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onEapFailure_1_1(I)V

    return-void
.end method

.method public onEapFailure_1_3(I)V
    .registers 2

    .line 149
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onEapFailure_1_3(I)V

    return-void
.end method

.method public onExtRadioWorkStart(I)V
    .registers 2

    .line 169
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onExtRadioWorkStart(I)V

    return-void
.end method

.method public onExtRadioWorkTimeout(I)V
    .registers 2

    .line 174
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onExtRadioWorkTimeout(I)V

    return-void
.end method

.method public onHs20DeauthImminentNotice([BIILjava/lang/String;)V
    .registers 5

    .line 104
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onHs20DeauthImminentNotice([BIILjava/lang/String;)V

    return-void
.end method

.method public onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 92
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onHs20SubscriptionRemediation([BBLjava/lang/String;)V
    .registers 4

    .line 98
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onHs20SubscriptionRemediation([BBLjava/lang/String;)V

    return-void
.end method

.method public onHs20TermsAndConditionsAcceptanceRequestedNotification([BLjava/lang/String;)V
    .registers 7

    .line 267
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 268
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v2, "onHs20TermsAndConditionsAcceptanceRequestedNotification"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 269
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    .line 271
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 270
    invoke-static {v2, v3, p2}, Lcom/android/server/wifi/hotspot2/WnmData;->createTermsAndConditionsAccetanceRequiredEvent(JLjava/lang/String;)Lcom/android/server/wifi/hotspot2/WnmData;

    move-result-object p1

    .line 269
    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V

    .line 272
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public onNetworkAdded(I)V
    .registers 2

    .line 57
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onNetworkAdded(I)V

    return-void
.end method

.method public onNetworkNotFound(Ljava/util/ArrayList;)V
    .registers 5

    .line 277
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "onNetworkNotFoundNotification"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 278
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->shouldIgnoreNetworkNotFound(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_1c

    .line 281
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->connectToFallbackSsid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    :goto_1c
    return-void

    .line 284
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 286
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p1

    .line 285
    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v2, p1, p0}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    .line 286
    invoke-virtual {p0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p0

    .line 284
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkNotFoundEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 2

    .line 62
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onNetworkRemoved(I)V

    return-void
.end method

.method public onPmkCacheAdded(JLjava/util/ArrayList;)V
    .registers 4

    .line 233
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onPmkCacheAdded(JLjava/util/ArrayList;)V

    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;)V
    .registers 5

    .line 68
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onStateChanged(I[BILjava/util/ArrayList;)V

    return-void
.end method

.method public onStateChanged_1_3(I[BILjava/util/ArrayList;Z)V
    .registers 6

    .line 261
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onStateChanged_1_3(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onWpsEventFail([BSS)V
    .registers 4

    .line 159
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onWpsEventFail([BSS)V

    return-void
.end method

.method public onWpsEventPbcOverlap()V
    .registers 1

    .line 164
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onWpsEventPbcOverlap()V

    return-void
.end method

.method public onWpsEventSuccess()V
    .registers 1

    .line 154
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_4Impl;->mCallbackV13:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_3;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onWpsEventSuccess()V

    return-void
.end method
