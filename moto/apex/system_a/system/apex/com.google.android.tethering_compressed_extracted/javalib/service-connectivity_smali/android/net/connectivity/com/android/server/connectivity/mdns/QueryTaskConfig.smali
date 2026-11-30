.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;
.super Ljava/lang/Object;
.source "QueryTaskConfig.java"


# instance fields
.field private final alwaysAskForUnicastResponse:Z

.field final expectUnicastResponse:Z

.field final queryIndex:I

.field final queryMode:I


# direct methods
.method constructor <init>(I)V
    .registers 3

    const/4 v0, 0x0

    .line 43
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;-><init>(II)V

    return-void
.end method

.method constructor <init>(II)V
    .registers 4

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->alwaysAskForUnicastResponseInEachBurst()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->alwaysAskForUnicastResponse:Z

    .line 37
    iput p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryMode:I

    .line 38
    iput p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    .line 39
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->getExpectUnicastResponse()Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->expectUnicastResponse:Z

    return-void
.end method

.method private getExpectUnicastResponse()Z
    .registers 4

    .line 59
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryMode:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_f

    .line 60
    iget v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->isFirstQueryInBurst(II)Z

    move-result v0

    if-eqz v0, :cond_f

    return v2

    .line 64
    :cond_f
    iget v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    if-eqz v0, :cond_1a

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->alwaysAskForUnicastResponse:Z

    if-eqz p0, :cond_18

    goto :goto_1a

    :cond_18
    const/4 p0, 0x0

    return p0

    :cond_1a
    :goto_1a
    return v2
.end method


# virtual methods
.method public getConfigForNextRun(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;
    .registers 3

    .line 50
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    add-int/lit8 p0, p0, 0x1

    .line 51
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    invoke-direct {v0, p1, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;-><init>(II)V

    return-object v0
.end method

.method public getTransactionId()I
    .registers 2

    .line 55
    iget p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;->queryIndex:I

    const v0, 0xffff

    rem-int/2addr p0, v0

    add-int/lit8 p0, p0, 0x1

    return p0
.end method
