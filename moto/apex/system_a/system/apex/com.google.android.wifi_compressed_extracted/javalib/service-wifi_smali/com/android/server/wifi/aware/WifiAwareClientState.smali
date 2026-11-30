.class public Lcom/android/server/wifi/aware/WifiAwareClientState;
.super Ljava/lang/Object;
.source "WifiAwareClientState.java"


# static fields
.field private static final ALL_ZERO_MAC:[B


# instance fields
.field private final mAppOps:Landroid/app/AppOpsManager;

.field private final mAttributionSource:Ljava/lang/Object;

.field private final mAwareOffload:Z

.field private final mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

.field public final mCallerType:I

.field public final mCallingFeatureId:Ljava/lang/String;

.field private final mCallingPackage:Ljava/lang/String;

.field private final mClientId:I

.field private mConfigRequest:Landroid/net/wifi/aware/ConfigRequest;

.field private final mContext:Landroid/content/Context;

.field private final mCreationTime:J

.field private mDbg:Z

.field private mLastClusterId:[B

.field private mLastDiscoveryInterfaceMac:[B

.field private final mNotifyIdentityChange:Z

.field private final mPid:I

.field private final mSessions:Landroid/util/SparseArray;

.field private final mUid:I

.field private mVdbg:Z

.field private final mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x6

    .line 73
    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->ALL_ZERO_MAC:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;IIILjava/lang/String;Ljava/lang/String;Landroid/net/wifi/aware/IWifiAwareEventCallback;Landroid/net/wifi/aware/ConfigRequest;ZJLcom/android/server/wifi/util/WifiPermissionsUtil;Ljava/lang/Object;ZI)V
    .registers 17

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mVdbg:Z

    .line 52
    iput-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mDbg:Z

    .line 56
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    .line 74
    sget-object v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->ALL_ZERO_MAC:[B

    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    .line 75
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastClusterId:[B

    .line 83
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mContext:Landroid/content/Context;

    .line 84
    iput p2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mClientId:I

    .line 85
    iput p3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mUid:I

    .line 86
    iput p4, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mPid:I

    .line 87
    iput-object p5, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingPackage:Ljava/lang/String;

    .line 88
    iput-object p6, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    .line 89
    iput-object p7, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

    .line 90
    iput-object p8, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mConfigRequest:Landroid/net/wifi/aware/ConfigRequest;

    .line 91
    iput-boolean p9, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    .line 92
    iput-boolean p14, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mAwareOffload:Z

    .line 94
    const-string p2, "appops"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/AppOpsManager;

    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mAppOps:Landroid/app/AppOpsManager;

    .line 95
    iput-wide p10, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCreationTime:J

    .line 96
    iput-object p12, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 97
    iput-object p13, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mAttributionSource:Ljava/lang/Object;

    move/from16 p1, p15

    .line 98
    iput p1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallerType:I

    return-void
.end method


# virtual methods
.method public addSession(Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;)V
    .registers 5

    .line 190
    invoke-virtual {p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v0

    .line 191
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_1f

    .line 192
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createSession: sessionId already exists (replaced) - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WifiAwareClientState"

    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    :cond_1f
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public destroy()V
    .registers 5

    .line 114
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mDbg:Z

    const-string v1, "WifiAwareClientState"

    if-eqz v0, :cond_19

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onAwareSessionTerminated, ClientId:"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mClientId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19
    const/4 v0, 0x0

    .line 117
    :goto_1a
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    .line 120
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    if-ge v0, v2, :cond_30

    .line 118
    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->terminate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 120
    :cond_30
    invoke-virtual {v3}, Landroid/util/SparseArray;->clear()V

    const/4 v0, 0x0

    .line 121
    iput-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mConfigRequest:Landroid/net/wifi/aware/ConfigRequest;

    .line 124
    :try_start_36
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

    invoke-interface {p0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onAttachTerminate()V
    :try_end_3b
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_3b} :catch_3c

    return-void

    .line 126
    :catch_3c
    const-string p0, "Error on onSessionTerminate()"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 367
    const-string v0, "AwareClientState:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 368
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mClientId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mClientId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 369
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mConfigRequest: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mConfigRequest:Landroid/net/wifi/aware/ConfigRequest;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mNotifyIdentityChange: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 371
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mCallback: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 372
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mSessions: ["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 373
    :goto_6a
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_80

    .line 374
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v1, p1, p2, p3}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6a

    :cond_80
    return-void
.end method

.method public enableVerboseLogging(ZZ)V
    .registers 3

    .line 105
    iput-boolean p1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mDbg:Z

    .line 106
    iput-boolean p2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mVdbg:Z

    return-void
.end method

.method public getAttributionSource()Ljava/lang/Object;
    .registers 1

    .line 159
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mAttributionSource:Ljava/lang/Object;

    return-object p0
.end method

.method public getAwareSessionStateForPubSubId(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;
    .registers 5

    const/4 v0, 0x0

    .line 174
    :goto_1
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 175
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 176
    invoke-virtual {v1, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isPubSubIdSession(I)Z

    move-result v2

    if-eqz v2, :cond_18

    return-object v1

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method public getCallingPackage()Ljava/lang/String;
    .registers 1

    .line 143
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingPackage:Ljava/lang/String;

    return-object p0
.end method

.method public getClientId()I
    .registers 1

    .line 135
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mClientId:I

    return p0
.end method

.method public getConfigRequest()Landroid/net/wifi/aware/ConfigRequest;
    .registers 1

    .line 131
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mConfigRequest:Landroid/net/wifi/aware/ConfigRequest;

    return-object p0
.end method

.method public getCreationTime()J
    .registers 3

    .line 151
    iget-wide v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCreationTime:J

    return-wide v0
.end method

.method public getInstantMode(J)I
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    .line 351
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_21

    .line 352
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v2, p1, p2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getInstantMode(J)I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1a

    return v3

    :cond_1a
    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    move v1, v2

    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_21
    return v1
.end method

.method public getNotifyIdentityChange()Z
    .registers 1

    .line 147
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    return p0
.end method

.method public getSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;
    .registers 2

    .line 241
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    return-object p0
.end method

.method public getSessions()Landroid/util/SparseArray;
    .registers 1

    .line 155
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    return-object p0
.end method

.method public getUid()I
    .registers 1

    .line 139
    iget p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mUid:I

    return p0
.end method

.method public isAwareOffload()Z
    .registers 1

    .line 163
    iget-boolean p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mAwareOffload:Z

    return p0
.end method

.method public isRangingEnabled()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 336
    :goto_2
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 337
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    invoke-virtual {v2}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->isRangingEnabled()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method

.method public onClusterChange(I[B[B)V
    .registers 12

    .line 288
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mDbg:Z

    const-string v1, "WifiAwareClientState"

    if-eqz v0, :cond_67

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onClusterChange: mClientId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mClientId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mNotifyIdentityChange="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", clusterId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    invoke-static {p2}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    .line 291
    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", currentDiscoveryInterfaceMac="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    invoke-static {p3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mLastDiscoveryInterfaceMac="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    .line 295
    invoke-static {v2}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    .line 294
    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", mLastClusterId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastClusterId:[B

    .line 297
    invoke-static {v2}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 289
    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    :cond_67
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    if-nez v0, :cond_70

    .line 300
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    .line 301
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastClusterId:[B

    return-void

    .line 304
    :cond_70
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingPackage:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    iget v5, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mUid:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result v2

    .line 307
    iget-boolean v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mVdbg:Z

    if-eqz v0, :cond_93

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "hasPermission="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    :cond_93
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    invoke-static {p3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_b9

    .line 310
    :try_start_9b
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

    if-eqz v2, :cond_a1

    move-object v3, p3

    goto :goto_a3

    .line 311
    :cond_a1
    sget-object v3, Lcom/android/server/wifi/aware/WifiAwareClientState;->ALL_ZERO_MAC:[B

    .line 310
    :goto_a3
    invoke-interface {v0, v3}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onIdentityChanged([B)V
    :try_end_a6
    .catch Landroid/os/RemoteException; {:try_start_9b .. :try_end_a6} :catch_a7

    goto :goto_b9

    :catch_a7
    move-exception v0

    .line 313
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onIdentityChanged: RemoteException - ignored: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 317
    :cond_b9
    :goto_b9
    iput-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    .line 319
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastClusterId:[B

    invoke-static {p2, p3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p3

    if-nez p3, :cond_e2

    .line 321
    :try_start_c3
    iget-object p3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

    if-eqz v2, :cond_c9

    move-object v0, p2

    goto :goto_cb

    .line 322
    :cond_c9
    sget-object v0, Lcom/android/server/wifi/aware/WifiAwareClientState;->ALL_ZERO_MAC:[B

    .line 321
    :goto_cb
    invoke-interface {p3, p1, v0}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onClusterIdChanged(I[B)V
    :try_end_ce
    .catch Landroid/os/RemoteException; {:try_start_c3 .. :try_end_ce} :catch_cf

    goto :goto_e2

    :catch_cf
    move-exception v0

    move-object p1, v0

    .line 324
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "onClusterIdChanged: RemoteException - ignored: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    :cond_e2
    :goto_e2
    iput-object p2, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastClusterId:[B

    return-void
.end method

.method public onInterfaceAddressChange([B)V
    .registers 11

    .line 253
    const-string v0, "hasPermission="

    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mDbg:Z

    const-string v2, "WifiAwareClientState"

    if-eqz v1, :cond_47

    .line 254
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onInterfaceAddressChange: mClientId="

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mClientId:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", mNotifyIdentityChange="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", mac="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 256
    invoke-static {p1}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", mLastDiscoveryInterfaceMac="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    .line 258
    invoke-static {v3}, Landroid/net/wifi/util/HexEncoding;->encode([B)[C

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf([C)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 254
    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    :cond_47
    iget-boolean v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mNotifyIdentityChange:Z

    if-eqz v1, :cond_94

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    invoke-static {p1, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-nez v1, :cond_94

    .line 261
    iget-object v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingPackage:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallingFeatureId:Ljava/lang/String;

    iget v6, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mUid:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result v1

    .line 265
    :try_start_61
    iget-boolean v3, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mVdbg:Z

    if-eqz v3, :cond_77

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_77

    :catch_75
    move-exception v0

    goto :goto_83

    .line 266
    :cond_77
    :goto_77
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mCallback:Landroid/net/wifi/aware/IWifiAwareEventCallback;

    if-eqz v1, :cond_7d

    move-object v1, p1

    goto :goto_7f

    :cond_7d
    sget-object v1, Lcom/android/server/wifi/aware/WifiAwareClientState;->ALL_ZERO_MAC:[B

    :goto_7f
    invoke-interface {v0, v1}, Landroid/net/wifi/aware/IWifiAwareEventCallback;->onIdentityChanged([B)V
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_61 .. :try_end_82} :catch_75

    goto :goto_94

    .line 268
    :goto_83
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onIdentityChanged: RemoteException - ignored: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 272
    :cond_94
    :goto_94
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mLastDiscoveryInterfaceMac:[B

    return-void
.end method

.method public removeSession(I)V
    .registers 3

    .line 206
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1c

    .line 207
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "removeSession: sessionId doesn\'t exist - "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareClientState"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 211
    :cond_1c
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->delete(I)V

    return-void
.end method

.method public terminateSession(I)Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;
    .registers 3

    .line 221
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    if-nez v0, :cond_1f

    .line 223
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "terminateSession: sessionId doesn\'t exist - "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiAwareClientState"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0

    .line 227
    :cond_1f
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->terminate()V

    .line 228
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareClientState;->mSessions:Landroid/util/SparseArray;

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->delete(I)V

    return-object v0
.end method
