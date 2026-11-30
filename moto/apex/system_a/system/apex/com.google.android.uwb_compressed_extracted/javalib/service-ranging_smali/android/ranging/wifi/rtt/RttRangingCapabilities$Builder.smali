.class public Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "RttRangingCapabilities.java"


# instance fields
.field private mHasPeriodicRangingHardwareFeature:Z

.field private mMaxSupportedBandwidth:I

.field private mMaxSupportedRxChain:I


# direct methods
.method static bridge synthetic -$$Nest$fgetmHasPeriodicRangingHardwareFeature(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mHasPeriodicRangingHardwareFeature:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxSupportedBandwidth(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mMaxSupportedBandwidth:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxSupportedRxChain(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mMaxSupportedRxChain:I

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mHasPeriodicRangingHardwareFeature:Z

    .line 120
    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mMaxSupportedBandwidth:I

    .line 122
    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mMaxSupportedRxChain:I

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/wifi/rtt/RttRangingCapabilities;
    .registers 3

    .line 157
    new-instance v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;-><init>(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;Landroid/ranging/wifi/rtt/RttRangingCapabilities-IA;)V

    return-object v0
.end method

.method public setMaxSupportedBandwidth(I)Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;
    .registers 2

    .line 126
    iput p1, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mMaxSupportedBandwidth:I

    return-object p0
.end method

.method public setMaxSupportedRxChain(I)Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;
    .registers 2

    .line 132
    iput p1, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mMaxSupportedRxChain:I

    return-object p0
.end method

.method public setPeriodicRangingHardwareFeature(Z)Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;
    .registers 2

    .line 145
    iput-boolean p1, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->mHasPeriodicRangingHardwareFeature:Z

    return-object p0
.end method
