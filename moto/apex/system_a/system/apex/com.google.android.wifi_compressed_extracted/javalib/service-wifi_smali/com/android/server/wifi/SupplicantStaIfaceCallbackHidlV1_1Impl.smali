.class abstract Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIfaceCallback$Stub;
.source "SupplicantStaIfaceCallbackHidlV1_1Impl.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

.field private final mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private final mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    const-class v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;Ljava/lang/Object;Lcom/android/server/wifi/WifiMonitor;)V
    .registers 5

    .line 35
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_1/ISupplicantStaIfaceCallback$Stub;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;

    .line 37
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mIfaceName:Ljava/lang/String;

    .line 38
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mLock:Ljava/lang/Object;

    .line 39
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 42
    new-instance p3, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p3, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl;Ljava/lang/String;)V

    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    return-void
.end method


# virtual methods
.method public getCallbackV10()Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;
    .registers 1

    .line 46
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    return-object p0
.end method

.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V
    .registers 4

    .line 77
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantStaIfaceCallback$Hs20AnqpData;)V

    return-void
.end method

.method public onAssociationRejected([BIZ)V
    .registers 4

    .line 107
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onAssociationRejected([BIZ)V

    return-void
.end method

.method public onAuthenticationTimeout([B)V
    .registers 2

    .line 112
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onAuthenticationTimeout([B)V

    return-void
.end method

.method public onBssidChanged(B[B)V
    .registers 3

    .line 117
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onBssidChanged(B[B)V

    return-void
.end method

.method public onDisconnected([BZI)V
    .registers 4

    .line 101
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onDisconnected([BZI)V

    return-void
.end method

.method public onEapFailure()V
    .registers 1

    .line 122
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onEapFailure()V

    return-void
.end method

.method public onEapFailure_1_1(I)V
    .registers 2

    .line 127
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onEapFailure(I)V

    return-void
.end method

.method public onExtRadioWorkStart(I)V
    .registers 2

    .line 147
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onExtRadioWorkStart(I)V

    return-void
.end method

.method public onExtRadioWorkTimeout(I)V
    .registers 2

    .line 152
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onExtRadioWorkTimeout(I)V

    return-void
.end method

.method public onHs20DeauthImminentNotice([BIILjava/lang/String;)V
    .registers 5

    .line 95
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onHs20DeauthImminentNotice([BIILjava/lang/String;)V

    return-void
.end method

.method public onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V
    .registers 4

    .line 83
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onHs20IconQueryDone([BLjava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public onHs20SubscriptionRemediation([BBLjava/lang/String;)V
    .registers 4

    .line 89
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onHs20SubscriptionRemediation([BBLjava/lang/String;)V

    return-void
.end method

.method public onNetworkAdded(I)V
    .registers 2

    .line 51
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onNetworkAdded(I)V

    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 2

    .line 56
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onNetworkRemoved(I)V

    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;)V
    .registers 11

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    .line 70
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->onStateChanged(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onStateChanged(I[BILjava/util/ArrayList;Z)V
    .registers 6

    .line 64
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual/range {p0 .. p5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onStateChanged(I[BILjava/util/ArrayList;Z)V

    return-void
.end method

.method public onWpsEventFail([BSS)V
    .registers 4

    .line 137
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onWpsEventFail([BSS)V

    return-void
.end method

.method public onWpsEventPbcOverlap()V
    .registers 1

    .line 142
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onWpsEventPbcOverlap()V

    return-void
.end method

.method public onWpsEventSuccess()V
    .registers 1

    .line 132
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlV1_1Impl;->mCallbackV10:Lcom/android/server/wifi/SupplicantStaIfaceHalHidlImpl$SupplicantStaIfaceHalCallback;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackHidlImpl;->onWpsEventSuccess()V

    return-void
.end method
