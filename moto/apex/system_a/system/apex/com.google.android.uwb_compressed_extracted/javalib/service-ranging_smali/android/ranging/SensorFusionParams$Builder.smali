.class public final Landroid/ranging/SensorFusionParams$Builder;
.super Ljava/lang/Object;
.source "SensorFusionParams.java"


# instance fields
.field private mSensorFusionEnabled:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmSensorFusionEnabled(Landroid/ranging/SensorFusionParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/SensorFusionParams$Builder;->mSensorFusionEnabled:Z

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Landroid/ranging/SensorFusionParams$Builder;->mSensorFusionEnabled:Z

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/SensorFusionParams;
    .registers 3

    .line 91
    new-instance v0, Landroid/ranging/SensorFusionParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/SensorFusionParams;-><init>(Landroid/ranging/SensorFusionParams$Builder;Landroid/ranging/SensorFusionParams-IA;)V

    return-object v0
.end method
