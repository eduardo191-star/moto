.class abstract Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$Stub;
.source "SupplicantStaIfaceCallbackHidlV1_3Impl.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

.field private final mIfaceName:Ljava/lang/String;

.field private final mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 32
    const-class v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$Stub;-><init>()V

    .line 41
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 42
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mIfaceName:Ljava/lang/String;

    .line 43
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 46
    new-instance p3, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    return-void
.end method

.method private halToFrameworkBssTmDataFlagsMask(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x2

    :cond_d
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_19

    or-int/lit8 p0, p0, 0x8

    :cond_19
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_1f

    or-int/lit8 p0, p0, 0x10

    :cond_1f
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_25

    or-int/lit8 p0, p0, 0x20

    :cond_25
    and-int/lit8 v0, p1, 0x40

    if-eqz v0, :cond_2b

    or-int/lit8 p0, p0, 0x40

    :cond_2b
    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_31

    or-int/lit16 p0, p0, 0x80

    :cond_31
    return p0
.end method

.method private halToFrameworkBtmResponseStatus(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_1a

    const/16 p0, 0xfe

    return p0

    :pswitch_6
    const/16 p0, 0x8

    return p0

    :pswitch_9
    const/4 p0, 0x7

    return p0

    :pswitch_b
    const/4 p0, 0x6

    return p0

    :pswitch_d
    const/4 p0, 0x5

    return p0

    :pswitch_f
    const/4 p0, 0x4

    return p0

    :pswitch_11
    const/4 p0, 0x3

    return p0

    :pswitch_13
    const/4 p0, 0x2

    return p0

    :pswitch_15
    const/4 p0, 0x1

    return p0

    :pswitch_17
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private halToFrameworkDppEventType(I)I
    .registers 2

    if-eqz p1, :cond_e

    const/4 p0, 0x1

    if-eq p1, p0, :cond_d

    .line 369
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid DppEventType received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_d
    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkDppFailureCode(I)I
    .registers 2

    packed-switch p1, :pswitch_data_26

    .line 399
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid DppFailureCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_c
    const/16 p0, 0xa

    return p0

    :pswitch_f
    const/16 p0, 0x9

    return p0

    :pswitch_12
    const/16 p0, 0x8

    return p0

    :pswitch_15
    const/4 p0, 0x7

    return p0

    :pswitch_17
    const/4 p0, 0x6

    return p0

    :pswitch_19
    const/4 p0, 0x5

    return p0

    :pswitch_1b
    const/4 p0, 0x4

    return p0

    :pswitch_1d
    const/4 p0, 0x3

    return p0

    :pswitch_1f
    const/4 p0, 0x2

    return p0

    :pswitch_21
    const/4 p0, 0x1

    return p0

    :pswitch_23
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_26
    .packed-switch 0x0
        :pswitch_23
        :pswitch_21
        :pswitch_1f
        :pswitch_1d
        :pswitch_1b
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method private halToFrameworkDppProgressCode(I)I
    .registers 2

    if-eqz p1, :cond_14

    const/4 p0, 0x1

    if-eq p1, p0, :cond_13

    const/4 p0, 0x2

    if-eq p1, p0, :cond_13

    const/4 p0, 0x3

    if-eq p1, p0, :cond_13

    .line 415
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    const-string p1, "Invalid DppProgressCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_13
    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkMboCellularDataConnectionPreference(I)I
    .registers 2

    .line 0
    const/4 p0, -0x1

    if-eq p1, p0, :cond_d

    if-eqz p1, :cond_b

    const/4 p0, 0x1

    if-eq p1, p0, :cond_a

    const/16 p0, 0xfe

    :cond_a
    return p0

    :cond_b
    const/4 p0, 0x0

    return p0

    :cond_d
    const/16 p0, 0xff

    return p0
.end method

.method private halToFrameworkMboTransitionReason(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_1a

    const/16 p0, 0xfe

    return p0

    :pswitch_6
    const/16 p0, 0x8

    return p0

    :pswitch_9
    const/4 p0, 0x7

    return p0

    :pswitch_b
    const/4 p0, 0x6

    return p0

    :pswitch_d
    const/4 p0, 0x5

    return p0

    :pswitch_f
    const/4 p0, 0x4

    return p0

    :pswitch_11
    const/4 p0, 0x3

    return p0

    :pswitch_13
    const/4 p0, 0x2

    return p0

    :pswitch_15
    const/4 p0, 0x1

    return p0

    :pswitch_17
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public getCallbackV10()Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;
    .registers 1

    .line 50
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->getCallbackV10()Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    move-result-object p0

    return-object p0
.end method

.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
    .registers 4

    .line 73
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V

    return-void
.end method

.method public onAssociationRejected([BIZ)V
    .registers 4

    .line 103
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onAssociationRejected([BIZ)V

    return-void
.end method

.method public onAuthenticationTimeout([B)V
    .registers 2

    .line 108
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onAuthenticationTimeout([B)V

    return-void
.end method

.method public onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;)V
    .registers 5

    .line 248
    new-instance v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;

    invoke-direct {v0}, Lcom/android/server/wifi/MboOceController$BtmFrameData;-><init>()V

    .line 250
    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->status:B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkBtmResponseStatus(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mStatus:I

    .line 251
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->flags:I

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkBssTmDataFlagsMask(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBssTmDataFlagsMask:I

    .line 252
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->assocRetryDelayMs:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBlockListDurationMs:J

    .line 253
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->flags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_28

    .line 254
    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->mboTransitionReason:B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkMboTransitionReason(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mTransitionReason:I

    .line 257
    :cond_28
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->flags:I

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_36

    .line 259
    iget-byte p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_3/ISupplicantStaIfaceCallback$BssTmData;->mboCellPreference:B

    .line 260
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkMboCellularDataConnectionPreference(I)I

    move-result p1

    iput p1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mCellPreference:I

    .line 262
    :cond_36
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    const-string v1, "onBssTmHandlingDone: Handle BTM handling event"

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    .line 264
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/WifiMonitor;->broadcastBssTmHandlingDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/MboOceController$BtmFrameData;)V

    return-void
.end method

.method public onBssidChanged(B[B)V
    .registers 3

    .line 113
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onBssidChanged(B[B)V

    return-void
.end method

.method public onDisconnected([BZI)V
    .registers 4

    .line 97
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDisconnected([BZI)V

    return-void
.end method

.method public onDppFailure(I)V
    .registers 2

    .line 176
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkDppFailureCode(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppFailureInternal(I)V

    return-void
.end method

.method protected onDppFailureInternal(I)V
    .registers 2

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppFailureInternal(I)V

    return-void
.end method

.method protected onDppFailureInternal_1_3(ILjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 8

    .line 219
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_31

    if-eqz p4, :cond_26

    .line 224
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 226
    :goto_11
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_27

    .line 227
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Short;

    invoke-virtual {v2}, Ljava/lang/Short;->intValue()I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    :cond_26
    const/4 v0, 0x0

    .line 230
    :cond_27
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2, p3, v0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V

    return-void

    .line 233
    :cond_31
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    const-string p1, "onDppFailure callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppFailure_1_3(ILjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 5

    .line 214
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkDppFailureCode(I)I

    move-result p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->onDppFailureInternal_1_3(ILjava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onDppProgress(I)V
    .registers 3

    .line 170
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkDppProgressCode(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppProgressInternal(I)V

    return-void
.end method

.method public onDppProgress_1_3(I)V
    .registers 3

    .line 203
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 204
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkDppProgressCode(I)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onProgress(I)V

    return-void

    .line 206
    :cond_16
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    const-string p1, "onDppProgress callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppSuccess(I)V
    .registers 3

    .line 239
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 240
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->halToFrameworkDppEventType(I)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onSuccess(I)V

    return-void

    .line 242
    :cond_16
    sget-object p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->TAG:Ljava/lang/String;

    const-string p1, "onDppSuccess callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppSuccessConfigReceived(Ljava/util/ArrayList;Ljava/lang/String;[BI)V
    .registers 5

    .line 159
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppSuccessConfigReceived(Ljava/util/ArrayList;Ljava/lang/String;[BI)V

    return-void
.end method

.method public onDppSuccessConfigSent()V
    .registers 1

    .line 165
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onDppSuccessConfigSent()V

    return-void
.end method

.method public onEapFailure()V
    .registers 1

    .line 118
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onEapFailure()V

    return-void
.end method

.method public onEapFailure_1_1(I)V
    .registers 2

    .line 123
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onEapFailure_1_1(I)V

    return-void
.end method

.method public onEapFailure_1_3(I)V
    .registers 2

    .line 128
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onEapFailure_1_1(I)V

    return-void
.end method

.method public onExtRadioWorkStart(I)V
    .registers 2

    .line 148
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onExtRadioWorkStart(I)V

    return-void
.end method

.method public onExtRadioWorkTimeout(I)V
    .registers 2

    .line 153
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onExtRadioWorkTimeout(I)V

    return-void
.end method

.method public onHs20DeauthImminentNotice([BIILjava/lang/String;)V
    .registers 5

    .line 91
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onHs20DeauthImminentNotice([BIILjava/lang/String;)V

    return-void
.end method

.method public onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 79
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onHs20SubscriptionRemediation([BBLjava/lang/String;)V
    .registers 4

    .line 85
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onHs20SubscriptionRemediation([BBLjava/lang/String;)V

    return-void
.end method

.method public onNetworkAdded(I)V
    .registers 2

    .line 55
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onNetworkAdded(I)V

    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 2

    .line 60
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onNetworkRemoved(I)V

    return-void
.end method

.method public onPmkCacheAdded(JLjava/util/ArrayList;)V
    .registers 12

    .line 185
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_47

    .line 189
    :cond_b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_47

    const/4 v2, 0x2

    .line 190
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_47

    .line 192
    :cond_1d
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mIfaceName:Ljava/lang/String;

    iget v4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    move-wide v5, p1

    move-object v7, p3

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->addPmkCacheEntry(Ljava/lang/String;IJLjava/util/ArrayList;)V

    .line 194
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onPmkCacheAdded: update pmk cache for config id "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " on "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;->logCallback(Ljava/lang/String;)V

    :cond_47
    :goto_47
    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;)V
    .registers 5

    .line 66
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onStateChanged(I[BILjava/util/ArrayList;)V

    return-void
.end method

.method public onStateChanged_1_3(I[BILjava/util/ArrayList;Z)V
    .registers 6

    .line 423
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onStateChanged(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onWpsEventFail([BSS)V
    .registers 4

    .line 138
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onWpsEventFail([BSS)V

    return-void
.end method

.method public onWpsEventPbcOverlap()V
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onWpsEventPbcOverlap()V

    return-void
.end method

.method public onWpsEventSuccess()V
    .registers 1

    .line 133
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_3Impl;->mCallbackV12:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallbackV1_2;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_2Impl;->onWpsEventSuccess()V

    return-void
.end method
