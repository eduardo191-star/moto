.class public abstract Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;
.super Ljava/lang/Object;
.source "WifiScoreCard.java"


# instance fields
.field private final mHash:J

.field private final mL2Key:Ljava/lang/String;

.field private final mPendingReadFromStore:Ljava/util/concurrent/atomic/AtomicReference;


# direct methods
.method constructor <init>(J)V
    .registers 4

    .line 2057
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2056
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mPendingReadFromStore:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2058
    iput-wide p1, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mHash:J

    .line 2059
    invoke-direct {p0}, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->l2KeyFromLong()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mL2Key:Ljava/lang/String;

    return-void
.end method

.method private l2KeyFromLong()Ljava/lang/String;
    .registers 4

    .line 2066
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "W"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mHash:J

    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method finishPendingReadBytes()[B
    .registers 2

    .line 2090
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mPendingReadFromStore:Ljava/util/concurrent/atomic/AtomicReference;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method getL2Key()Ljava/lang/String;
    .registers 1

    .line 2062
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mL2Key:Ljava/lang/String;

    return-object p0
.end method

.method idFromLong()I
    .registers 3

    .line 2094
    iget-wide v0, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mHash:J

    long-to-int p0, v0

    const v0, 0x7fffffff

    and-int/2addr p0, v0

    return p0
.end method

.method readBackListener([B)V
    .registers 2

    if-nez p1, :cond_3

    goto :goto_14

    .line 2075
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/WifiScoreCard$MemoryStoreAccessBase;->mPendingReadFromStore:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    if-eqz p0, :cond_14

    .line 2077
    const-string p0, "WifiMemoryStoreAccessBase"

    const-string p1, "More answers than we expected!"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_14
    :goto_14
    return-void
.end method
