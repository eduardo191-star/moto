.class public Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;
.super Ljava/lang/Object;
.source "WifiAwareDiscoverySessionState.java"


# static fields
.field private static sNextPeerIdToBeAllocated:I = 0x64


# instance fields
.field private mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

.field private final mCreationTime:J

.field private mDbg:Z

.field private mInstantModeBand:I

.field private mInstantModeEnabled:Z

.field private mIsPublishSession:Z

.field private mIsRangingEnabled:Z

.field private mIsSuspendable:Z

.field private mIsSuspended:Z

.field private final mNdpIdByPeerId:Landroid/util/SparseIntArray;

.field private final mPairedPeers:Ljava/util/HashSet;

.field private mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

.field private final mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

.field private mPubSubId:B

.field private mSessionId:I

.field private mUpdateTime:J

.field private final mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/aware/WifiAwareNativeApi;IBLandroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;ZZJZIZLandroid/net/wifi/aware/AwarePairingConfig;)V
    .registers 14

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 72
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mDbg:Z

    .line 90
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairedPeers:Ljava/util/HashSet;

    .line 91
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    .line 112
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    .line 119
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    .line 120
    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mSessionId:I

    .line 121
    iput-byte p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    .line 122
    iput-object p4, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 123
    iput-boolean p5, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    .line 124
    iput-boolean p6, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsRangingEnabled:Z

    .line 125
    iput-wide p7, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCreationTime:J

    .line 126
    iput-wide p7, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mUpdateTime:J

    .line 127
    iput-boolean p9, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mInstantModeEnabled:Z

    .line 128
    iput p10, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mInstantModeBand:I

    .line 129
    iput-boolean p11, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsSuspendable:Z

    .line 130
    iput-object p12, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    return-void
.end method

.method private static getMatchingBootstrappingMethod(I)I
    .registers 9

    .line 0
    const/16 v0, 0x20

    const/4 v1, 0x2

    if-eq p0, v1, :cond_26

    const/16 v2, 0x40

    const/4 v3, 0x4

    if-eq p0, v3, :cond_25

    const/16 v4, 0x80

    const/16 v5, 0x8

    if-eq p0, v5, :cond_24

    const/16 v6, 0x100

    const/16 v7, 0x10

    if-eq p0, v7, :cond_23

    if-eq p0, v0, :cond_22

    if-eq p0, v2, :cond_21

    if-eq p0, v4, :cond_20

    if-eq p0, v6, :cond_1f

    return p0

    :cond_1f
    return v7

    :cond_20
    return v5

    :cond_21
    return v3

    :cond_22
    return v1

    :cond_23
    return v6

    :cond_24
    return v4

    :cond_25
    return v2

    :cond_26
    return v0
.end method


# virtual methods
.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 1052
    const-string p1, "AwareSessionState:"

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1053
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mSessionId: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mSessionId:I

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1054
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mIsPublishSession: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1055
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mPubSubId: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-byte p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1056
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mPeerInfoByRequestorInstanceId: ["

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "]"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 137
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mDbg:Z

    return-void
.end method

.method public endDataPath(SII)Z
    .registers 6

    .line 721
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p3}, Landroid/util/SparseIntArray;->delete(I)V

    .line 723
    :try_start_5
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {v0, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onDataPathDisconnected(I)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_a} :catch_b

    goto :goto_1f

    :catch_b
    move-exception p3

    .line 725
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "endDataPath: RemoteException (FYI): "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "WifiAwareDiscSessState"

    invoke-static {v0, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 727
    :goto_1f
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->endDataPath(SI)Z

    move-result p0

    return p0
.end method

.method public getCallback()Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;
    .registers 1

    .line 261
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    return-object p0
.end method

.method public getCreationTime()J
    .registers 3

    .line 257
    iget-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCreationTime:J

    return-wide v0
.end method

.method public getInstantMode(J)I
    .registers 7

    .line 247
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mUpdateTime:J

    sub-long/2addr v0, v2

    cmp-long p1, v0, p1

    if-gtz p1, :cond_19

    iget-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mInstantModeEnabled:Z

    if-nez p1, :cond_10

    goto :goto_19

    .line 250
    :cond_10
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mInstantModeBand:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_17

    const/4 p0, 0x3

    return p0

    :cond_17
    const/4 p0, 0x1

    return p0

    :cond_19
    :goto_19
    const/4 p0, 0x0

    return p0
.end method

.method public getMatchedBootstrappingMethod(I)I
    .registers 5

    .line 205
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 208
    :cond_6
    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getMatchingBootstrappingMethod(I)I

    move-result v0

    .line 209
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    invoke-virtual {v2}, Landroid/net/wifi/aware/AwarePairingConfig;->getBootstrappingMethods()I

    move-result v2

    and-int/2addr v2, v0

    if-eqz v2, :cond_14

    return v0

    .line 212
    :cond_14
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    invoke-virtual {p0}, Landroid/net/wifi/aware/AwarePairingConfig;->getBootstrappingMethods()I

    move-result p0

    and-int/2addr p0, p1

    if-eqz p0, :cond_1e

    return p1

    :cond_1e
    return v1
.end method

.method public getNdpId(I)I
    .registers 2

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p0

    return p0
.end method

.method public getPeerHandleFromPeerMac([B)Landroid/net/wifi/aware/PeerHandle;
    .registers 5

    const/4 v0, 0x0

    .line 1039
    :goto_1
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 1040
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    .line 1041
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    invoke-static {p1, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 1042
    iget-object p0, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    return-object p0

    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1f
    const/4 p0, 0x0

    return-object p0
.end method

.method public getPeerId(I)I
    .registers 3

    .line 194
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfValue(I)I

    move-result p1

    if-gez p1, :cond_a

    const/4 p0, 0x0

    return p0

    .line 198
    :cond_a
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result p0

    return p0
.end method

.method public getPeerIdOrAddIfNew(I[B)I
    .registers 6

    const/4 v0, 0x0

    .line 1013
    :goto_1
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_2b

    .line 1014
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    .line 1015
    iget-object v2, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    invoke-static {p2, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 1016
    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    if-nez v2, :cond_1f

    .line 1018
    iput p1, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    .line 1020
    :cond_1f
    iget v2, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    if-ne v2, p1, :cond_28

    .line 1021
    iget-object p0, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mPeerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget p0, p0, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    return p0

    :cond_28
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1026
    :cond_2b
    sget v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->sNextPeerIdToBeAllocated:I

    add-int/lit8 v1, v0, 0x1

    sput v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->sNextPeerIdToBeAllocated:I

    .line 1027
    new-instance v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    new-instance v2, Landroid/net/wifi/aware/PeerHandle;

    invoke-direct {v2, v0}, Landroid/net/wifi/aware/PeerHandle;-><init>(I)V

    invoke-direct {v1, p1, p2, v2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;-><init>(I[BLandroid/net/wifi/aware/PeerHandle;)V

    .line 1029
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1030
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "New peer info: peerId="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", peerInfo="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public getPeerInfo(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;
    .registers 2

    .line 269
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    return-object p0
.end method

.method public getPubSubId()I
    .registers 1

    .line 145
    iget-byte p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    return p0
.end method

.method public getSessionId()I
    .registers 1

    .line 141
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mSessionId:I

    return p0
.end method

.method public initiateBootstrapping(SII[BZ[B)Z
    .registers 21

    move/from16 v0, p2

    move/from16 v5, p3

    .line 600
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    .line 601
    const-string v10, "initiateBootstrapping: RemoteException="

    const/4 v11, 0x0

    const-string v12, "WifiAwareDiscSessState"

    const/4 v13, 0x0

    if-nez v1, :cond_31

    .line 602
    const-string v1, "initiateBootstrapping: attempting to send pairing request to an address which didn\'t match/contact us"

    invoke-static {v12, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 605
    :try_start_19
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v0, v13, v5, v11}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onBootstrappingVerificationConfirmed(IZI[B)V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_1e} :catch_1f

    goto :goto_30

    :catch_1f
    move-exception v0

    move-object p0, v0

    .line 607
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v12, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_30
    return v13

    .line 612
    :cond_31
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget v3, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    iget-object v4, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    iget-byte v7, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    move-object/from16 v6, p4

    move/from16 v8, p5

    move-object/from16 v9, p6

    move-object v1, v2

    move v2, p1

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->initiateBootstrapping(SI[BI[BBZ[B)Z

    move-result v1

    if-nez v1, :cond_5f

    .line 616
    :try_start_47
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v0, v13, v5, v11}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onBootstrappingVerificationConfirmed(IZI[B)V
    :try_end_4c
    .catch Landroid/os/RemoteException; {:try_start_47 .. :try_end_4c} :catch_4d

    goto :goto_5e

    :catch_4d
    move-exception v0

    move-object p0, v0

    .line 618
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v12, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5e
    return v13

    :cond_5f
    const/4 p0, 0x1

    return p0
.end method

.method public initiateDataPath(SIIILjava/lang/String;[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;Z)Z
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p2

    const/4 v2, 0x0

    .line 659
    const-string v3, "WifiAwareDiscSessState"

    if-nez p5, :cond_15

    if-nez p9, :cond_15

    .line 660
    const-string v4, "initiateDataPath: no interface"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v3, 0x1

    .line 661
    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    return v2

    .line 664
    :cond_15
    iget-object v4, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    if-nez v4, :cond_2b

    .line 666
    const-string v4, "initiateDataPath: unknown peer id"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p9, :cond_2a

    const/4 v3, 0x2

    .line 668
    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    :cond_2a
    return v2

    .line 672
    :cond_2b
    iget-object v9, v4, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    .line 673
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget v6, v4, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    iget-byte v15, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    .line 675
    invoke-virtual {v0, v9}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPeerPaired([B)Z

    move-result v16

    const/4 v11, 0x0

    move/from16 v5, p1

    move/from16 v7, p3

    move/from16 v8, p4

    move-object/from16 v10, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p7

    move-object/from16 v14, p8

    move-object v4, v2

    .line 673
    invoke-virtual/range {v4 .. v16}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->initiateDataPath(SIII[BLjava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result v2

    if-nez v2, :cond_53

    if-nez p9, :cond_53

    const/4 v3, 0x5

    .line 677
    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    :cond_53
    return v2
.end method

.method public initiatePairing(SILjava/lang/String;I[B[BII)Z
    .registers 25

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v8, p4

    .line 501
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    .line 502
    const-string v13, "initiatePairing: RemoteException="

    const/4 v14, 0x0

    const-string v15, "WifiAwareDiscSessState"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_36

    .line 503
    const-string v2, "initiatePairing: attempting to send pairing request to an address whichdidn\'t match/contact us"

    invoke-static {v15, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v8, v3, :cond_1f

    return v4

    .line 509
    :cond_1f
    :try_start_1f
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {v0, v1, v4, v14}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingSetupConfirmed(IZLjava/lang/String;)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_24} :catch_25

    goto :goto_35

    :catch_25
    move-exception v0

    .line 511
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_35
    return v4

    .line 516
    :cond_36
    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    move v6, v4

    iget v4, v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    iget-object v2, v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    iget-object v7, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    if-eqz v7, :cond_59

    .line 518
    invoke-virtual {v7}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingCacheEnabled()Z

    move-result v7

    if-eqz v7, :cond_59

    move-object v6, v5

    move-object v5, v2

    move-object v2, v6

    move v7, v3

    move v14, v7

    move-object/from16 v10, p3

    move-object/from16 v6, p5

    move-object/from16 v9, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move/from16 v3, p1

    goto :goto_6a

    :cond_59
    move-object v7, v5

    move-object v5, v2

    move-object v2, v7

    move v14, v3

    move v7, v6

    move-object/from16 v10, p3

    move-object/from16 v9, p6

    move/from16 v11, p7

    move/from16 v12, p8

    move/from16 v3, p1

    move-object/from16 v6, p5

    .line 516
    :goto_6a
    invoke-virtual/range {v2 .. v12}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->initiatePairing(SI[B[BZI[BLjava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_8d

    if-ne v8, v14, :cond_74

    const/4 v6, 0x0

    return v6

    :cond_74
    const/4 v6, 0x0

    .line 525
    :try_start_75
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v6, v2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingSetupConfirmed(IZLjava/lang/String;)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_75 .. :try_end_7b} :catch_7c

    goto :goto_8c

    :catch_7c
    move-exception v0

    .line 527
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8c
    return v6

    :cond_8d
    return v14
.end method

.method public isPeerPaired([B)Z
    .registers 2

    .line 180
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairedPeers:Ljava/util/HashSet;

    invoke-static {p1}, Landroid/net/wifi/util/HexEncoding;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public isPubSubIdSession(I)Z
    .registers 2

    .line 300
    iget-byte p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    if-ne p0, p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public isPublishSession()Z
    .registers 1

    .line 149
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    return p0
.end method

.method public isRangingEnabled()Z
    .registers 1

    .line 153
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsRangingEnabled:Z

    return p0
.end method

.method public isSessionSuspended()Z
    .registers 1

    .line 173
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsSuspended:Z

    return p0
.end method

.method public isSuspendable()Z
    .registers 1

    .line 169
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsSuspendable:Z

    return p0
.end method

.method public onBootStrappingConfirmReceived(IZI)V
    .registers 5

    .line 883
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    const/4 v0, 0x0

    invoke-interface {p0, p1, p2, p3, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onBootstrappingVerificationConfirmed(IZI[B)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_6} :catch_7

    return-void

    :catch_7
    move-exception p0

    .line 885
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onBootStrappingConfirmReceived: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onBootstrappingResponseConfirmed(II[B)V
    .registers 5

    .line 895
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 896
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getMatchedBootstrappingMethod(I)I

    move-result p0

    const/4 p2, 0x1

    .line 895
    invoke-interface {v0, p1, p2, p0, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onBootstrappingVerificationConfirmed(IZI[B)V
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return-void

    :catch_b
    move-exception p0

    .line 898
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onBootstrappingResponseConfirmed: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDataPathConfirm(I[BZI[BLjava/util/List;)Z
    .registers 10

    .line 948
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerId(I)I

    move-result p1

    const/4 p4, 0x0

    .line 949
    const-string v0, "WifiAwareDiscSessState"

    if-nez p1, :cond_f

    .line 950
    const-string p0, "onDataPathConfirm: unknown peer id"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return p4

    :cond_f
    if-eqz p3, :cond_6c

    .line 958
    iget-boolean p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    const/4 v1, 0x0

    if-nez p3, :cond_23

    .line 960
    invoke-static {p5}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData;->parseTlv([B)Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;

    move-result-object p3

    if-eqz p3, :cond_23

    .line 962
    iget p4, p3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->port:I

    .line 963
    iget p5, p3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->transportProtocol:I

    .line 964
    iget-object p3, p3, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager$NetworkInformationData$ParsedResults;->ipv6Override:[B

    goto :goto_25

    :cond_23
    const/4 p5, -0x1

    move-object p3, v1

    :goto_25
    if-nez p3, :cond_33

    .line 968
    invoke-static {p2}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/MacAddress;->getLinkLocalIpv6FromEui48Mac()Ljava/net/Inet6Address;

    move-result-object p2

    invoke-virtual {p2}, Ljava/net/Inet6Address;->getAddress()[B

    move-result-object p3

    .line 971
    :cond_33
    :try_start_33
    invoke-static {v1, p3, v1}, Ljava/net/Inet6Address;->getByAddress(Ljava/lang/String;[BLjava/net/NetworkInterface;)Ljava/net/Inet6Address;

    move-result-object v1
    :try_end_37
    .catch Ljava/net/UnknownHostException; {:try_start_33 .. :try_end_37} :catch_38

    goto :goto_4e

    :catch_38
    move-exception p2

    .line 973
    iget-boolean p3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mDbg:Z

    if-eqz p3, :cond_4e

    .line 974
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "onDataPathConfirm: error obtaining scoped IPv6 address -- "

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 978
    :cond_4e
    :goto_4e
    new-instance p2, Landroid/net/wifi/aware/WifiAwareNetworkInfo;

    invoke-direct {p2, v1, p4, p5, p6}, Landroid/net/wifi/aware/WifiAwareNetworkInfo;-><init>(Ljava/net/Inet6Address;IILjava/util/List;)V

    .line 981
    :try_start_53
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onDatapathConnected(ILandroid/net/wifi/aware/WifiAwareNetworkInfo;)V
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_58} :catch_59

    goto :goto_75

    :catch_59
    move-exception p0

    .line 983
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onDatapathConnected: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_75

    .line 986
    :cond_6c
    iget-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {p2, p1}, Landroid/util/SparseIntArray;->delete(I)V

    const/4 p2, 0x3

    .line 987
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    :goto_75
    const/4 p0, 0x1

    return p0
.end method

.method public onDataPathRequestFailure(II)V
    .registers 3

    if-nez p1, :cond_3

    return-void

    .line 910
    :cond_3
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onDataPathRequestFailure(II)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 912
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onDatapathRequestFailure: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDataPathRequestReceived([BI[B)I
    .registers 4

    .line 928
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerHandleFromPeerMac([B)Landroid/net/wifi/aware/PeerHandle;

    move-result-object p2

    if-nez p2, :cond_c

    const/4 p2, 0x0

    .line 931
    invoke-virtual {p0, p2, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerIdOrAddIfNew(I[B)I

    move-result p1

    goto :goto_e

    .line 933
    :cond_c
    iget p1, p2, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    .line 936
    :goto_e
    :try_start_e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onDataPathRequestReceived(I)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_13} :catch_14

    return p1

    :catch_14
    move-exception p0

    .line 938
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onDataPathRequestReceived: RemoteException (FYI): "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p2, "WifiAwareDiscSessState"

    invoke-static {p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method public onDataPathRequestSuccess(II)Z
    .registers 3

    .line 920
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {p0, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    const/4 p0, 0x1

    return p0
.end method

.method public onDataPathTerminated(I)V
    .registers 4

    .line 996
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerId(I)I

    move-result p1

    .line 997
    const-string v0, "WifiAwareDiscSessState"

    if-nez p1, :cond_e

    .line 998
    const-string p0, "onDataPathTerminated: unknown peer id"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1001
    :cond_e
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mNdpIdByPeerId:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1003
    :try_start_13
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onDataPathDisconnected(I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 1005
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "onDataPathTerminated: RemoteException (FYI): "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onMatch(I[B[B[BIII[BLjava/lang/String;Landroid/net/wifi/aware/AwarePairingConfig;Ljava/util/List;)I
    .registers 22

    .line 749
    invoke-virtual/range {p0 .. p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerIdOrAddIfNew(I[B)I

    move-result v1

    .line 751
    invoke-interface/range {p11 .. p11}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_17

    .line 752
    invoke-interface/range {p11 .. p11}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Landroid/net/wifi/OuiKeyedData;

    move-object/from16 p2, p11

    .line 753
    invoke-interface {p2, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    :goto_15
    move-object v8, p1

    goto :goto_19

    :cond_17
    const/4 p1, 0x0

    goto :goto_15

    .line 761
    :goto_19
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    if-nez p5, :cond_2e

    move-object v2, p3

    move-object v3, p4

    move/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    move-object/from16 v7, p10

    .line 758
    :try_start_27
    invoke-interface/range {v0 .. v8}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMatch(I[B[BI[BLjava/lang/String;Landroid/net/wifi/aware/AwarePairingConfig;[Landroid/net/wifi/OuiKeyedData;)V

    return v1

    :catch_2b
    move-exception v0

    move-object p0, v0

    goto :goto_3f

    :cond_2e
    move-object v2, p3

    move-object v3, p4

    move/from16 v4, p6

    move/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object v9, v8

    move-object/from16 v8, p10

    .line 761
    invoke-interface/range {v0 .. v9}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMatchWithDistance(I[B[BII[BLjava/lang/String;Landroid/net/wifi/aware/AwarePairingConfig;[Landroid/net/wifi/OuiKeyedData;)V
    :try_end_3e
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_3e} :catch_2b

    return v1

    .line 765
    :goto_3f
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onMatch: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method public onMatchExpired(I)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v0

    .line 779
    :goto_3
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_26

    .line 780
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    .line 781
    iget v3, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    if-ne v3, p1, :cond_23

    .line 782
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v0

    .line 783
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->delete(I)V

    goto :goto_26

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_26
    :goto_26
    if-nez v0, :cond_29

    return-void

    .line 790
    :cond_29
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairedPeers:Ljava/util/HashSet;

    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    invoke-static {v1}, Landroid/net/wifi/util/HexEncoding;->encodeToString([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 793
    :try_start_34
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMatchExpired(I)V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_34 .. :try_end_39} :catch_3a

    return-void

    :catch_3a
    move-exception p0

    .line 795
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onMatch: RemoteException (FYI): "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onMessageReceived(I[B[B)V
    .registers 4

    .line 810
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerIdOrAddIfNew(I[B)I

    move-result p1

    .line 813
    :try_start_4
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMessageReceived(I[B)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_a

    return-void

    :catch_a
    move-exception p0

    .line 815
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onMessageReceived: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onPairingConfirmReceived(IZLjava/lang/String;I)V
    .registers 6

    .line 844
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    if-nez p4, :cond_a

    .line 842
    :try_start_4
    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingSetupConfirmed(IZLjava/lang/String;)V

    goto :goto_21

    :catch_8
    move-exception p3

    goto :goto_e

    .line 844
    :cond_a
    invoke-interface {v0, p1, p2, p3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingVerificationConfirmed(IZLjava/lang/String;)V
    :try_end_d
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_d} :catch_8

    goto :goto_21

    .line 847
    :goto_e
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "onPairingConfirmReceived: RemoteException (FYI): "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p4, "WifiAwareDiscSessState"

    invoke-static {p4, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 849
    :goto_21
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerInfo(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    move-result-object p1

    if-eqz p2, :cond_32

    .line 851
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairedPeers:Ljava/util/HashSet;

    iget-object p1, p1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    invoke-static {p1}, Landroid/net/wifi/util/HexEncoding;->encodeToString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_32
    return-void
.end method

.method public onPairingRequestReceived([BI)V
    .registers 4

    .line 823
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerHandleFromPeerMac([B)Landroid/net/wifi/aware/PeerHandle;

    move-result-object p1

    .line 824
    const-string v0, "WifiAwareDiscSessState"

    if-nez p1, :cond_e

    .line 825
    const-string p0, "Could not find Peer Handle for the pairing request"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 829
    :cond_e
    :try_start_e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    iget p1, p1, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-interface {p0, p1, p2}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingSetupRequestReceived(II)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_e .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    .line 831
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "onPairingRequestReceived: RemoteException (FYI): "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onRangingResultsReceived(Ljava/util/List;)V
    .registers 7

    .line 859
    const-string v0, "WifiAwareDiscSessState"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 861
    :try_start_7
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/RangingResult;

    .line 863
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerHandleFromPeerMac([B)Landroid/net/wifi/aware/PeerHandle;

    move-result-object v3

    if-nez v3, :cond_2d

    .line 865
    const-string v2, "Could not find Peer Handle for the ranging result"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :catch_2b
    move-exception p0

    goto :goto_44

    .line 868
    :cond_2d
    new-instance v4, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v4, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>(Landroid/net/wifi/rtt/RangingResult;)V

    .line 869
    invoke-virtual {v4, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v2

    .line 870
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 872
    :cond_3e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onRangingResultsReceived(Ljava/util/List;)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_43} :catch_2b

    return-void

    .line 874
    :goto_44
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "onRangingResultsReceived: RemoteException (FYI): "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResumeFail(I)V
    .registers 3

    .line 479
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionResumeFail(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 481
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onResumeFail: RemoteException="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onResumeSuccess()V
    .registers 3

    const/4 v0, 0x0

    .line 464
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsSuspended:Z

    .line 466
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionResumeSucceeded()V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 468
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onResumeSuccess: RemoteException="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiAwareDiscSessState"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuspendFail(I)V
    .registers 3

    .line 440
    :try_start_0
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionSuspendFail(I)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception p0

    .line 442
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "onSuspendFail: RemoteException="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareDiscSessState"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSuspendSuccess()V
    .registers 3

    const/4 v0, 0x1

    .line 425
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsSuspended:Z

    .line 427
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionSuspendSucceeded()V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 429
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onSuspendSuccess: RemoteException="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiAwareDiscSessState"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public respondToBootstrapping(SIIZI)Z
    .registers 12

    .line 639
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    if-nez p2, :cond_13

    .line 641
    const-string p0, "WifiAwareDiscSessState"

    const-string p1, "initiateBootstrapping: attempting to send pairing request to an address which didn\'t match/contact us"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 646
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v4, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    move v1, p1

    move v2, p3

    move v3, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->respondToBootstrappingRequest(SIZBI)Z

    move-result p0

    return p0
.end method

.method public respondToDataPathRequest(SIZILjava/lang/String;Lcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;Z[B[B)Z
    .registers 25

    move/from16 v0, p2

    if-nez p8, :cond_28

    const/4 v1, 0x0

    if-nez p5, :cond_c

    const/4 p1, 0x1

    .line 694
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    return v1

    .line 697
    :cond_c
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    if-nez v2, :cond_22

    .line 699
    const-string p1, "WifiAwareDiscSessState"

    const-string v2, "respondToDataPathRequest: unknown peer id"

    invoke-static {p1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x2

    .line 700
    invoke-virtual {p0, v0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    return v1

    .line 704
    :cond_22
    iget-object v2, v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    .line 705
    new-array v1, v1, [B

    move-object v8, v1

    goto :goto_2c

    :cond_28
    move-object/from16 v8, p9

    move-object/from16 v2, p10

    .line 707
    :goto_2c
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v12, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    .line 709
    invoke-virtual {p0, v2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPeerPaired([B)Z

    move-result v13

    const/4 v9, 0x0

    move v4, p1

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    .line 707
    invoke-virtual/range {v3 .. v13}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result p1

    if-nez p1, :cond_4c

    if-nez p8, :cond_4c

    const/4 v1, 0x5

    .line 711
    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    :cond_4c
    return p1
.end method

.method public respondToPairingRequest(SIIZ[BI[BLjava/lang/String;II)Z
    .registers 27

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v8, p6

    .line 553
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    .line 554
    const-string v13, "respondToPairingRequest: RemoteException="

    const/4 v14, 0x0

    const-string v15, "WifiAwareDiscSessState"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_36

    .line 555
    const-string v2, "respondToPairingRequest: attempting to response to message to an address which didn\'t match/contact us"

    invoke-static {v15, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    if-ne v8, v3, :cond_1f

    return v4

    .line 561
    :cond_1f
    :try_start_1f
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {v0, v1, v4, v14}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingSetupConfirmed(IZLjava/lang/String;)V
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_24} :catch_25

    goto :goto_35

    :catch_25
    move-exception v0

    .line 563
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_35
    return v4

    .line 568
    :cond_36
    iget-object v2, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-object v5, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    if-eqz v5, :cond_55

    .line 569
    invoke-virtual {v5}, Landroid/net/wifi/aware/AwarePairingConfig;->isPairingCacheEnabled()Z

    move-result v5

    if-eqz v5, :cond_55

    move v7, v3

    move v14, v7

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v3, p1

    goto :goto_67

    :cond_55
    move v14, v3

    move v7, v4

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    move/from16 v3, p1

    move/from16 v4, p3

    .line 568
    :goto_67
    invoke-virtual/range {v2 .. v12}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z

    move-result v2

    if-nez v2, :cond_8a

    if-ne v8, v14, :cond_71

    const/4 v2, 0x0

    return v2

    :cond_71
    const/4 v2, 0x0

    .line 576
    :try_start_72
    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onPairingSetupConfirmed(IZLjava/lang/String;)V
    :try_end_78
    .catch Landroid/os/RemoteException; {:try_start_72 .. :try_end_78} :catch_79

    goto :goto_89

    :catch_79
    move-exception v0

    .line 578
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_89
    return v2

    :cond_8a
    return v14
.end method

.method public resume(S)Z
    .registers 4

    .line 453
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->resumeRequest(SB)Z

    move-result p1

    if-nez p1, :cond_10

    const/4 p1, 0x2

    .line 454
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onResumeFail(I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    const/4 p0, 0x1

    return p0
.end method

.method public sendMessage(SI[BI)Z
    .registers 16

    .line 381
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPeerInfoByRequestorInstanceId:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;

    const/4 v1, 0x0

    .line 382
    const-string v2, "sendMessage: RemoteException="

    const/4 v0, 0x1

    const-string v3, "WifiAwareDiscSessState"

    if-nez p2, :cond_2d

    .line 383
    const-string p1, "sendMessage: attempting to send a message to an address which didn\'t match/contact us"

    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    :try_start_15
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, p4, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMessageSendFail(II)V
    :try_end_1a
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_1a} :catch_1b

    goto :goto_2c

    :catch_1b
    move-exception v0

    move-object p0, v0

    .line 388
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2c
    return v1

    .line 393
    :cond_2d
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v6, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    iget v7, p2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mInstanceId:I

    iget-object v8, p2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState$PeerInfo;->mMac:[B

    move v5, p1

    move-object v9, p3

    move v10, p4

    invoke-virtual/range {v4 .. v10}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->sendMessage(SBI[B[BI)Z

    move-result p1

    if-nez p1, :cond_56

    .line 397
    :try_start_3e
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v10, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onMessageSendFail(II)V
    :try_end_43
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_43} :catch_44

    goto :goto_55

    :catch_44
    move-exception v0

    move-object p0, v0

    .line 399
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_55
    return v1

    :cond_56
    return p1
.end method

.method public setInstantModeBand(I)V
    .registers 2

    .line 165
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mInstantModeBand:I

    return-void
.end method

.method public setInstantModeEnabled(Z)V
    .registers 2

    .line 161
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mInstantModeEnabled:Z

    return-void
.end method

.method public setRangingEnabled(Z)V
    .registers 2

    .line 157
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsRangingEnabled:Z

    return-void
.end method

.method public suspend(S)Z
    .registers 4

    .line 414
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->suspendRequest(SB)Z

    move-result p1

    if-nez p1, :cond_10

    const/4 p1, 0x3

    .line 415
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onSuspendFail(I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    const/4 p0, 0x1

    return p0
.end method

.method public terminate()V
    .registers 5

    const/4 v0, 0x0

    .line 278
    :try_start_1
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {v1, v0}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionTerminated(I)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_6} :catch_7

    goto :goto_1b

    :catch_7
    move-exception v1

    .line 280
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onSessionTerminatedLocal onSessionTerminated(): RemoteException (FYI): "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiAwareDiscSessState"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1b
    const/4 v1, 0x0

    .line 283
    iput-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    .line 285
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    .line 288
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    if-eqz v1, :cond_2a

    .line 286
    iget-byte p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {v2, v0, p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->stopPublish(SB)Z

    goto :goto_2f

    .line 288
    :cond_2a
    iget-byte p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {v2, v0, p0}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->stopSubscribe(SB)Z

    :goto_2f
    return-void
.end method

.method public updatePublish(SLandroid/net/wifi/aware/PublishConfig;[B)Z
    .registers 9

    .line 311
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    const/4 v1, 0x1

    const-string v2, "WifiAwareDiscSessState"

    if-nez v0, :cond_26

    .line 312
    const-string p1, "A SUBSCRIBE session is being used to publish"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 314
    :try_start_c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_12

    goto :goto_24

    :catch_12
    move-exception p0

    .line 316
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "updatePublish: RemoteException="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_24
    const/4 p0, 0x0

    return p0

    .line 321
    :cond_26
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mUpdateTime:J

    .line 322
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {v0, p1, v3, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->publish(SBLandroid/net/wifi/aware/PublishConfig;[B)Z

    move-result p1

    if-nez p1, :cond_4f

    .line 325
    :try_start_36
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3b} :catch_3c

    return p1

    :catch_3c
    move-exception p0

    .line 327
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "updatePublish onSessionConfigFail(): RemoteException (FYI): "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 330
    :cond_4f
    invoke-virtual {p2}, Landroid/net/wifi/aware/PublishConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    return p1
.end method

.method public updateSubscribe(SLandroid/net/wifi/aware/SubscribeConfig;[B)Z
    .registers 9

    .line 344
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mIsPublishSession:Z

    const/4 v1, 0x1

    const-string v2, "WifiAwareDiscSessState"

    if-eqz v0, :cond_26

    .line 345
    const-string p1, "A PUBLISH session is being used to subscribe"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    :try_start_c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_c .. :try_end_11} :catch_12

    goto :goto_24

    :catch_12
    move-exception p0

    .line 349
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "updateSubscribe: RemoteException="

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_24
    const/4 p0, 0x0

    return p0

    .line 354
    :cond_26
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    iput-wide v3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mUpdateTime:J

    .line 355
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mWifiAwareNativeApi:Lcom/android/server/wifi/aware/WifiAwareNativeApi;

    iget-byte v3, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPubSubId:B

    invoke-virtual {v0, p1, v3, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareNativeApi;->subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B)Z

    move-result p1

    if-nez p1, :cond_4f

    .line 358
    :try_start_36
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mCallback:Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;

    invoke-interface {p0, v1}, Landroid/net/wifi/aware/IWifiAwareDiscoverySessionCallback;->onSessionConfigFail(I)V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3b} :catch_3c

    return p1

    :catch_3c
    move-exception p0

    .line 360
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "updateSubscribe onSessionConfigFail(): RemoteException (FYI): "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p1

    .line 363
    :cond_4f
    invoke-virtual {p2}, Landroid/net/wifi/aware/SubscribeConfig;->getPairingConfig()Landroid/net/wifi/aware/AwarePairingConfig;

    move-result-object p2

    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->mPairingConfig:Landroid/net/wifi/aware/AwarePairingConfig;

    return p1
.end method
