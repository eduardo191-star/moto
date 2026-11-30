.class public final Landroid/ranging/wifi/rtt/RttRangingParams$Builder;
.super Ljava/lang/Object;
.source "RttRangingParams.java"


# instance fields
.field private mMatchFilter:[B

.field private mPeriodicRangingHwFeatureEnabled:Z

.field private mRangingUpdateRate:I

.field private mServiceName:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMatchFilter(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mMatchFilter:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPeriodicRangingHwFeatureEnabled(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mPeriodicRangingHwFeatureEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingUpdateRate(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mRangingUpdateRate:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmServiceName(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mServiceName:Ljava/lang/String;

    return-object p0
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    const-string v0, ""

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mServiceName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 143
    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mMatchFilter:[B

    const/4 v0, 0x0

    .line 145
    iput-boolean v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mPeriodicRangingHwFeatureEnabled:Z

    const/4 v0, 0x1

    .line 146
    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mRangingUpdateRate:I

    .line 156
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    iput-object p1, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mServiceName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/wifi/rtt/RttRangingParams;
    .registers 3

    .line 212
    new-instance v0, Landroid/ranging/wifi/rtt/RttRangingParams;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/RttRangingParams;-><init>(Landroid/ranging/wifi/rtt/RttRangingParams$Builder;Landroid/ranging/wifi/rtt/RttRangingParams-IA;)V

    return-object v0
.end method

.method public setPeriodicRangingHwFeatureEnabled(Z)Landroid/ranging/wifi/rtt/RttRangingParams$Builder;
    .registers 2

    .line 201
    iput-boolean p1, p0, Landroid/ranging/wifi/rtt/RttRangingParams$Builder;->mPeriodicRangingHwFeatureEnabled:Z

    return-object p0
.end method
