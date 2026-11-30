.class final Lcom/android/server/wifi/MemoryStoreImpl;
.super Ljava/lang/Object;
.source "MemoryStoreImpl.java"

# interfaces
.implements Lcom/android/server/wifi/WifiScoreCard$MemoryStore;


# instance fields
.field private mBroken:Z

.field private final mContext:Landroid/content/Context;

.field private mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

.field private final mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

.field private final mWifiInjector:Lcom/android/server/wifi/WifiInjector;

.field private final mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;


# direct methods
.method public static synthetic $r8$lambda$34iMBopTVNqawxBglQaxFdtQY8Y(Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V
    .registers 5

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Set cluster "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " for "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiMemoryStoreImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static synthetic $r8$lambda$tecXZuRiedpnT8imt3iNcL8jbxE(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Status;I)V
    .registers 5

    .line 156
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Remove cluster "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " deleted: "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiMemoryStoreImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/wifi/WifiInjector;Lcom/android/server/wifi/WifiScoreCard;Lcom/android/server/wifi/WifiHealthMonitor;)V
    .registers 6

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mBroken:Z

    .line 51
    invoke-static {p1}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/Context;

    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mContext:Landroid/content/Context;

    .line 52
    invoke-static {p3}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiScoreCard;

    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    .line 53
    invoke-static {p4}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiHealthMonitor;

    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    .line 54
    invoke-static {p2}, Lcom/android/wifi/x/com/android/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/WifiInjector;

    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    const/4 p1, 0x0

    .line 55
    iput-object p1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    return-void
.end method

.method private handleException(Ljava/lang/Exception;)V
    .registers 4

    .line 61
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getActiveModeWarden()Lcom/android/server/wifi/ActiveModeWarden;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->isShuttingDown()Z

    move-result v0

    if-nez v0, :cond_13

    .line 62
    const-string v0, "WifiMemoryStoreImpl"

    const-string v1, "Exception using IpMemoryStore - disabling WifiScoreReport persistence"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_13
    const/4 p1, 0x1

    .line 65
    iput-boolean p1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mBroken:Z

    return-void
.end method


# virtual methods
.method public read(Ljava/lang/String;Ljava/lang/String;Lcom/android/server/wifi/WifiScoreCard$BlobListener;)V
    .registers 7

    .line 71
    iget-boolean v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mBroken:Z

    if-eqz v0, :cond_5

    return-void

    .line 73
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    const-string v1, "com.android.server.wifi"

    new-instance v2, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;

    invoke-direct {v2, p1, p3}, Lcom/android/server/wifi/MemoryStoreImpl$CatchAFallingBlob;-><init>(Ljava/lang/String;Lcom/android/server/wifi/WifiScoreCard$BlobListener;)V

    invoke-virtual {v0, p1, v1, p2, v2}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->retrieveBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception p1

    .line 79
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MemoryStoreImpl;->handleException(Ljava/lang/Exception;)V

    return-void
.end method

.method public removeCluster(Ljava/lang/String;)V
    .registers 5

    .line 152
    iget-boolean v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mBroken:Z

    if-eqz v0, :cond_5

    return-void

    .line 155
    :cond_5
    :try_start_5
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    new-instance v1, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v2, v1}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->deleteCluster(Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V
    :try_end_10
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception p1

    .line 160
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MemoryStoreImpl;->handleException(Ljava/lang/Exception;)V

    return-void
.end method

.method public setCluster(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 137
    iget-boolean v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mBroken:Z

    if-eqz v0, :cond_5

    return-void

    .line 139
    :cond_5
    :try_start_5
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;

    invoke-direct {v0}, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;-><init>()V

    .line 140
    invoke-virtual {v0, p2}, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->setCluster(Ljava/lang/String;)Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;

    move-result-object v0

    .line 141
    invoke-virtual {v0}, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes$Builder;->build()Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;

    move-result-object v0

    .line 142
    iget-object v1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    new-instance v2, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;

    invoke-direct {v2, p2, p1}, Lcom/android/server/wifi/MemoryStoreImpl$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, p1, v0, v2}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->storeNetworkAttributes(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    :try_end_1c
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_1c} :catch_1d

    return-void

    :catch_1d
    move-exception p1

    .line 146
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MemoryStoreImpl;->handleException(Ljava/lang/Exception;)V

    return-void
.end method

.method public start()V
    .registers 3

    .line 168
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    const-string v1, "WifiMemoryStoreImpl"

    if-eqz v0, :cond_b

    .line 169
    const-string v0, "Reconnecting to IpMemoryStore service"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiInjector:Lcom/android/server/wifi/WifiInjector;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getIpMemoryStore()Lcom/android/wifi/x/android/net/IpMemoryStore;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    if-nez v0, :cond_1b

    .line 173
    const-string p0, "No IpMemoryStore service!"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 176
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiScoreCard;->installMemoryStore(Lcom/android/server/wifi/WifiScoreCard$MemoryStore;)V

    .line 177
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/WifiHealthMonitor;->installMemoryStoreSetUpDetectionAlarm(Lcom/android/server/wifi/WifiScoreCard$MemoryStore;)V

    return-void
.end method

.method public stop()V
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    if-nez v0, :cond_5

    return-void

    .line 185
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiScoreCard:Lcom/android/server/wifi/WifiScoreCard;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreCard;->doWrites()I

    .line 186
    iget-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mWifiHealthMonitor:Lcom/android/server/wifi/WifiHealthMonitor;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiHealthMonitor;->doWrites()V

    .line 188
    const-string v0, "WifiMemoryStoreImpl"

    const-string v1, "Disconnecting from IpMemoryStore service"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 189
    iput-object v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    return-void
.end method

.method public write(Ljava/lang/String;Ljava/lang/String;[B)V
    .registers 11

    .line 120
    iget-boolean v0, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mBroken:Z

    if-eqz v0, :cond_5

    return-void

    .line 121
    :cond_5
    new-instance v5, Lcom/android/wifi/x/android/net/ipmemorystore/Blob;

    invoke-direct {v5}, Lcom/android/wifi/x/android/net/ipmemorystore/Blob;-><init>()V

    .line 122
    iput-object p3, v5, Lcom/android/wifi/x/android/net/ipmemorystore/Blob;->data:[B

    .line 124
    :try_start_c
    iget-object v1, p0, Lcom/android/server/wifi/MemoryStoreImpl;->mIpMemoryStore:Lcom/android/wifi/x/android/net/IpMemoryStore;

    const-string v3, "com.android.server.wifi"

    const/4 v6, 0x0

    move-object v2, p1

    move-object v4, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->storeBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    move-object p1, v0

    .line 131
    invoke-direct {p0, p1}, Lcom/android/server/wifi/MemoryStoreImpl;->handleException(Ljava/lang/Exception;)V

    return-void
.end method
