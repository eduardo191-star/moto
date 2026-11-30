.class public Lcom/android/server/ranging/common/DataNotificationManager;
.super Ljava/lang/Object;
.source "DataNotificationManager.java"


# instance fields
.field private mCheckProximityEdgeFlag:Z

.field private mCurrentConfig:Landroid/ranging/DataNotificationConfig;

.field private final mInitialConfig:Landroid/ranging/DataNotificationConfig;


# direct methods
.method public constructor <init>(Landroid/ranging/DataNotificationConfig;Landroid/ranging/DataNotificationConfig;)V
    .registers 4

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCheckProximityEdgeFlag:Z

    .line 36
    iput-object p1, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mInitialConfig:Landroid/ranging/DataNotificationConfig;

    .line 37
    iput-object p2, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    return-void
.end method

.method private shouldSendProximityEdgeResult(D)Z
    .registers 10

    .line 79
    iget-object v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig;->getProximityNearCm()I

    move-result v0

    div-int/lit8 v0, v0, 0x64

    .line 80
    iget-object v1, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    invoke-virtual {v1}, Landroid/ranging/DataNotificationConfig;->getProximityFarCm()I

    move-result v1

    div-int/lit8 v1, v1, 0x64

    .line 83
    iget-boolean v2, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCheckProximityEdgeFlag:Z

    const/4 v3, 0x1

    if-nez v2, :cond_22

    int-to-double v4, v0

    cmpg-double v4, p1, v4

    if-lez v4, :cond_1f

    int-to-double v4, v1

    cmpl-double v4, p1, v4

    if-ltz v4, :cond_22

    .line 85
    :cond_1f
    iput-boolean v3, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCheckProximityEdgeFlag:Z

    return v3

    :cond_22
    const/4 v4, 0x0

    if-eqz v2, :cond_32

    int-to-double v5, v0

    cmpl-double v0, p1, v5

    if-lez v0, :cond_32

    int-to-double v0, v1

    cmpg-double p1, p1, v0

    if-gez p1, :cond_32

    .line 92
    iput-boolean v4, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCheckProximityEdgeFlag:Z

    return v3

    :cond_32
    return v4
.end method


# virtual methods
.method public getCurrentConfig()Landroid/ranging/DataNotificationConfig;
    .registers 1

    .line 45
    iget-object p0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    return-object p0
.end method

.method public shouldSendResult(D)Z
    .registers 9

    .line 61
    iget-object v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig;->getNotificationConfigType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_32

    const/4 v2, 0x2

    if-eq v0, v2, :cond_15

    const/4 v1, 0x3

    if-eq v0, v1, :cond_10

    goto :goto_30

    .line 72
    :cond_10
    invoke-direct {p0, p1, p2}, Lcom/android/server/ranging/common/DataNotificationManager;->shouldSendProximityEdgeResult(D)Z

    move-result p0

    return p0

    .line 66
    :cond_15
    iget-object v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig;->getProximityFarCm()I

    move-result v0

    int-to-double v2, v0

    const-wide/high16 v4, 0x4059000000000000L    # 100.0

    div-double/2addr v2, v4

    cmpg-double v0, p1, v2

    if-gtz v0, :cond_30

    iget-object p0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    .line 67
    invoke-virtual {p0}, Landroid/ranging/DataNotificationConfig;->getProximityNearCm()I

    move-result p0

    int-to-double v2, p0

    div-double/2addr v2, v4

    cmpl-double p0, p1, v2

    if-ltz p0, :cond_30

    return v1

    :cond_30
    :goto_30
    const/4 p0, 0x0

    return p0

    :cond_32
    return v1
.end method

.method public updateConfigAppMovedToBackground()V
    .registers 3

    .line 49
    new-instance v0, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {v0}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    const/4 v1, 0x0

    .line 50
    invoke-virtual {v0, v1}, Landroid/ranging/DataNotificationConfig$Builder;->setNotificationConfigType(I)Landroid/ranging/DataNotificationConfig$Builder;

    move-result-object v0

    .line 51
    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    const/4 v0, 0x1

    .line 52
    iput-boolean v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCheckProximityEdgeFlag:Z

    return-void
.end method

.method public updateConfigAppMovedToForeground()V
    .registers 2

    .line 56
    iget-object v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mInitialConfig:Landroid/ranging/DataNotificationConfig;

    iput-object v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCurrentConfig:Landroid/ranging/DataNotificationConfig;

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lcom/android/server/ranging/common/DataNotificationManager;->mCheckProximityEdgeFlag:Z

    return-void
.end method
