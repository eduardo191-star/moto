.class public abstract Lcom/android/wifi/x/android/net/IpMemoryStoreClient;
.super Ljava/lang/Object;
.source "IpMemoryStoreClient.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "IpMemoryStoreClient"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public static synthetic $r8$lambda$1rYPxRzODu3AH9NR_Rj__4z2zEc(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 4

    .line 93
    invoke-virtual {p2}, Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;->toParcelable()Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributesParcelable;

    move-result-object p2

    .line 94
    invoke-static {p3}, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;->toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;

    move-result-object p3

    .line 93
    invoke-interface {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/IIpMemoryStore;->storeNetworkAttributes(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributesParcelable;Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2gExm74VZLknOEsG9lyCc4YW4cs(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 6

    .line 119
    invoke-static {p5}, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;->toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;

    move-result-object p5

    .line 118
    invoke-interface/range {p0 .. p5}, Lcom/android/wifi/x/android/net/IIpMemoryStore;->storeBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$6KUybdaXVWL7yOzql2Hj2eSYBc4(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->lambda$deleteCluster$22(Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$M1u7xrxkbN-o25i5Cr2koe6GsKk(Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    .registers 3

    .line 217
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/Status;

    const/4 v1, -0x5

    invoke-direct {v0, v1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;-><init>(I)V

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1, v1, v1}, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;->onBlobRetrieved(Lcom/android/wifi/x/android/net/ipmemorystore/Status;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PS8v4wT9FRQHeKM-Loj05UwCo28(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->lambda$storeNetworkAttributes$1(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WmADYvM0aRwHHso0mi3WxXRw7v8(Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V
    .registers 3

    .line 277
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/Status;

    const/4 v1, -0x5

    invoke-direct {v0, v1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;-><init>(I)V

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;->onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$_u7OVN640Tq3f745aXu5N1E6oiY(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 3

    .line 123
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/Status;

    const/4 v1, -0x5

    invoke-direct {v0, v1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;-><init>(I)V

    invoke-interface {p0, v0}, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;->onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i4pVzdx1rMZKkMuFrpmvYPKXjxo(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 3

    .line 98
    new-instance v0, Lcom/android/wifi/x/android/net/ipmemorystore/Status;

    const/4 v1, -0x5

    invoke-direct {v0, v1}, Lcom/android/wifi/x/android/net/ipmemorystore/Status;-><init>(I)V

    invoke-interface {p0, v0}, Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;->onComplete(Lcom/android/wifi/x/android/net/ipmemorystore/Status;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jCvTpbgH9drvjv4DGTPajmxYw8g(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->lambda$retrieveBlob$16(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vfFAasNma5kCT5cDsxk3u8Wa5q8(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->lambda$storeBlob$4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$woXxaOaAnuGhh2J9__BMi9lcY10(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V
    .registers 4

    .line 273
    invoke-static {p3}, Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;->toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnStatusAndCountListener;

    move-result-object p3

    .line 272
    invoke-interface {p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/IIpMemoryStore;->deleteCluster(Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/IOnStatusAndCountListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$yphwM6ELf852Kj6It1Vy62d36W4(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    .registers 5

    .line 214
    invoke-static {p4}, Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;->toAIDL(Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)Lcom/android/wifi/x/android/net/ipmemorystore/IOnBlobRetrievedListener;

    move-result-object p4

    .line 213
    invoke-interface {p0, p1, p2, p3, p4}, Lcom/android/wifi/x/android/net/IIpMemoryStore;->retrieveBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/IOnBlobRetrievedListener;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_8

    .line 49
    iput-object p1, p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->mContext:Landroid/content/Context;

    return-void

    .line 48
    :cond_8
    const-string p0, "missing context"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private ignoringRemoteException(Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V
    .registers 3

    .line 61
    const-string v0, "Failed to execute remote procedure call"

    invoke-direct {p0, v0, p1}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Ljava/lang/String;Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method private ignoringRemoteException(Ljava/lang/String;Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V
    .registers 3

    .line 66
    :try_start_0
    invoke-interface {p2}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;->run()V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception p0

    .line 68
    sget-object p2, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->TAG:Ljava/lang/String;

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private synthetic lambda$deleteCluster$22(Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 6

    .line 271
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda11;

    invoke-direct {v0, p4, p1, p2, p3}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda11;-><init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method private synthetic lambda$retrieveBlob$16(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 12

    .line 212
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v1, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda2;-><init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method private synthetic lambda$storeBlob$4(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 14

    .line 117
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v1, p6

    invoke-direct/range {v0 .. v6}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda5;-><init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method private synthetic lambda$storeNetworkAttributes$1(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;Lcom/android/wifi/x/android/net/IIpMemoryStore;)V
    .registers 6

    .line 92
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;

    invoke-direct {v0, p4, p1, p2, p3}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda10;-><init>(Lcom/android/wifi/x/android/net/IIpMemoryStore;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    invoke-direct {p0, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method


# virtual methods
.method public deleteCluster(Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V
    .registers 5

    .line 271
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda8;-><init>(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;ZLcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->runWhenServiceReady(Ljava/util/function/Consumer;)V
    :try_end_8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    if-nez p3, :cond_c

    return-void

    .line 276
    :cond_c
    new-instance p1, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda9;

    invoke-direct {p1, p3}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda9;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnDeleteStatusListener;)V

    const-string p2, "Error deleting from the memory store"

    invoke-direct {p0, p2, p1}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Ljava/lang/String;Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method public retrieveBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V
    .registers 11

    .line 212
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_2} :catch_e

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    :try_start_7
    invoke-direct/range {v0 .. v5}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda0;-><init>(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V

    invoke-virtual {v1, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->runWhenServiceReady(Ljava/util/function/Consumer;)V
    :try_end_d
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_7 .. :try_end_d} :catch_10

    return-void

    :catch_e
    move-object v1, p0

    move-object v5, p4

    .line 216
    :catch_10
    new-instance p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda1;

    invoke-direct {p0, v5}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda1;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnBlobRetrievedListener;)V

    const-string p1, "Error retrieving blob"

    invoke-direct {v1, p1, p0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Ljava/lang/String;Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method protected abstract runWhenServiceReady(Ljava/util/function/Consumer;)V
.end method

.method public storeBlob(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 13

    .line 117
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda3;
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_2} :catch_f

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    :try_start_8
    invoke-direct/range {v0 .. v6}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda3;-><init>(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/Blob;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    invoke-virtual {v1, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->runWhenServiceReady(Ljava/util/function/Consumer;)V
    :try_end_e
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_8 .. :try_end_e} :catch_11

    return-void

    :catch_f
    move-object v1, p0

    move-object v6, p5

    :catch_11
    if-nez v6, :cond_14

    return-void

    .line 122
    :cond_14
    new-instance p0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda4;

    invoke-direct {p0, v6}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda4;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    const-string p1, "Error storing blob"

    invoke-direct {v1, p1, p0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Ljava/lang/String;Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method

.method public storeNetworkAttributes(Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V
    .registers 5

    .line 92
    :try_start_0
    new-instance v0, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda6;-><init>(Lcom/android/wifi/x/android/net/IpMemoryStoreClient;Ljava/lang/String;Lcom/android/wifi/x/android/net/ipmemorystore/NetworkAttributes;Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->runWhenServiceReady(Ljava/util/function/Consumer;)V
    :try_end_8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    if-nez p3, :cond_c

    return-void

    .line 97
    :cond_c
    new-instance p1, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda7;

    invoke-direct {p1, p3}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient$$ExternalSyntheticLambda7;-><init>(Lcom/android/wifi/x/android/net/ipmemorystore/OnStatusListener;)V

    const-string p2, "Error storing network attributes"

    invoke-direct {p0, p2, p1}, Lcom/android/wifi/x/android/net/IpMemoryStoreClient;->ignoringRemoteException(Ljava/lang/String;Lcom/android/wifi/x/android/net/IpMemoryStoreClient$ThrowingRunnable;)V

    return-void
.end method
