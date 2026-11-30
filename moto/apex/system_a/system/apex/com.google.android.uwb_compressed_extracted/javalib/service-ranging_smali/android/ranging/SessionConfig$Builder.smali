.class public final Landroid/ranging/SessionConfig$Builder;
.super Ljava/lang/Object;
.source "SessionConfig.java"


# instance fields
.field private mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

.field private mFusionParams:Landroid/ranging/SensorFusionParams;

.field private mIsAngleOfArrivalNeeded:Z

.field private mRangingMeasurementsLimit:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmDataNotificationConfig(Landroid/ranging/SessionConfig$Builder;)Landroid/ranging/DataNotificationConfig;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/SessionConfig$Builder;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFusionParams(Landroid/ranging/SessionConfig$Builder;)Landroid/ranging/SensorFusionParams;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/SessionConfig$Builder;->mFusionParams:Landroid/ranging/SensorFusionParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsAngleOfArrivalNeeded(Landroid/ranging/SessionConfig$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/SessionConfig$Builder;->mIsAngleOfArrivalNeeded:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingMeasurementsLimit(Landroid/ranging/SessionConfig$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/SessionConfig$Builder;->mRangingMeasurementsLimit:I

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    new-instance v0, Landroid/ranging/DataNotificationConfig$Builder;

    invoke-direct {v0}, Landroid/ranging/DataNotificationConfig$Builder;-><init>()V

    .line 125
    invoke-virtual {v0}, Landroid/ranging/DataNotificationConfig$Builder;->build()Landroid/ranging/DataNotificationConfig;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/SessionConfig$Builder;->mDataNotificationConfig:Landroid/ranging/DataNotificationConfig;

    .line 126
    new-instance v0, Landroid/ranging/SensorFusionParams$Builder;

    invoke-direct {v0}, Landroid/ranging/SensorFusionParams$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/ranging/SensorFusionParams$Builder;->build()Landroid/ranging/SensorFusionParams;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/SessionConfig$Builder;->mFusionParams:Landroid/ranging/SensorFusionParams;

    const/4 v0, 0x0

    .line 127
    iput-boolean v0, p0, Landroid/ranging/SessionConfig$Builder;->mIsAngleOfArrivalNeeded:Z

    .line 128
    iput v0, p0, Landroid/ranging/SessionConfig$Builder;->mRangingMeasurementsLimit:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/SessionConfig;
    .registers 3

    .line 204
    new-instance v0, Landroid/ranging/SessionConfig;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/SessionConfig;-><init>(Landroid/ranging/SessionConfig$Builder;Landroid/ranging/SessionConfig-IA;)V

    return-object v0
.end method
