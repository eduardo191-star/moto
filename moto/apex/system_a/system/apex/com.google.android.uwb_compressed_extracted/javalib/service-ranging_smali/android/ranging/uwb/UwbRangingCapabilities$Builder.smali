.class public Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
.super Ljava/lang/Object;
.source "UwbRangingCapabilities.java"


# instance fields
.field private mCountryCode:Ljava/lang/String;

.field private mHasBackgroundRangingSupport:Z

.field private mMinRangingInterval:Ljava/time/Duration;

.field private mSupportedChannels:Ljava/util/List;

.field private mSupportedConfigIds:Ljava/util/List;

.field private mSupportedNtfConfigs:Ljava/util/List;

.field private mSupportedPreambleIndexes:Ljava/util/List;

.field private mSupportedRangingUpdateRates:Ljava/util/List;

.field private mSupportedSlotDurations:Ljava/util/List;

.field private mSupportsAzimuthalAngle:Z

.field private mSupportsDistance:Z

.field private mSupportsDlTdoa:Z

.field private mSupportsElevationAngle:Z

.field private mSupportsRangingIntervalReconfigure:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetmCountryCode(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasBackgroundRangingSupport(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mHasBackgroundRangingSupport:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMinRangingInterval(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/time/Duration;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mMinRangingInterval:Ljava/time/Duration;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedChannels(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedChannels:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedConfigIds(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedConfigIds:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedNtfConfigs(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedNtfConfigs:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedPreambleIndexes(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedPreambleIndexes:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedRangingUpdateRates(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedRangingUpdateRates:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportedSlotDurations(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedSlotDurations:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsAzimuthalAngle(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsAzimuthalAngle:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsDistance(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsDistance:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsDlTdoa(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsDlTdoa:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsElevationAngle(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsElevationAngle:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmSupportsRangingIntervalReconfigure(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsRangingIntervalReconfigure:Z

    return p0
.end method

.method public constructor <init>()V
    .registers 2

    .line 300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 314
    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsDlTdoa:Z

    return-void
.end method


# virtual methods
.method public build()Landroid/ranging/uwb/UwbRangingCapabilities;
    .registers 3

    .line 496
    new-instance v0, Landroid/ranging/uwb/UwbRangingCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/ranging/uwb/UwbRangingCapabilities;-><init>(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;Landroid/ranging/uwb/UwbRangingCapabilities-IA;)V

    return-object v0
.end method

.method public setCountryCode(Ljava/lang/String;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 474
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public setDlTdoaSupported(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 485
    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsDlTdoa:Z

    return-object p0
.end method

.method public setHasBackgroundRangingSupport(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 464
    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mHasBackgroundRangingSupport:Z

    return-object p0
.end method

.method public setMinRangingInterval(Ljava/time/Duration;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 373
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mMinRangingInterval:Ljava/time/Duration;

    return-object p0
.end method

.method public setSupportedChannels(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 386
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedChannels:Ljava/util/List;

    return-object p0
.end method

.method public setSupportedConfigIds(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 425
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedConfigIds:Ljava/util/List;

    return-object p0
.end method

.method public setSupportedNtfConfigs(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 412
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedNtfConfigs:Ljava/util/List;

    return-object p0
.end method

.method public setSupportedPreambleIndexes(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 399
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedPreambleIndexes:Ljava/util/List;

    return-object p0
.end method

.method public setSupportedRangingUpdateRates(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 452
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedRangingUpdateRates:Ljava/util/List;

    return-object p0
.end method

.method public setSupportedSlotDurations(Ljava/util/List;)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 438
    iput-object p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportedSlotDurations:Ljava/util/List;

    return-object p0
.end method

.method public setSupportsAzimuthalAngle(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 336
    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsAzimuthalAngle:Z

    return-object p0
.end method

.method public setSupportsDistance(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 324
    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsDistance:Z

    return-object p0
.end method

.method public setSupportsElevationAngle(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 348
    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsElevationAngle:Z

    return-object p0
.end method

.method public setSupportsRangingIntervalReconfigure(Z)Landroid/ranging/uwb/UwbRangingCapabilities$Builder;
    .registers 2

    .line 361
    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->mSupportsRangingIntervalReconfigure:Z

    return-object p0
.end method
