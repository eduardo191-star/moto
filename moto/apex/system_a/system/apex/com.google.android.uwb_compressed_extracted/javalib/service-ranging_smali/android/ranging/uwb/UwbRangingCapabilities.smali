.class public final Landroid/ranging/uwb/UwbRangingCapabilities;
.super Ljava/lang/Object;
.source "UwbRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mCountryCode:Ljava/lang/String;

.field private final mHasBackgroundRangingSupport:Z

.field private final mMinRangingInterval:Ljava/time/Duration;

.field private final mSupportedChannels:Ljava/util/List;

.field private final mSupportedConfigIds:Ljava/util/List;

.field private final mSupportedNtfConfigs:Ljava/util/List;

.field private final mSupportedPreambleIndexes:Ljava/util/List;

.field private final mSupportedRangingUpdateRates:Ljava/util/List;

.field private final mSupportedSlotDurations:Ljava/util/List;

.field private final mSupportsAzimuthalAngle:Z

.field private final mSupportsDistance:Z

.field private final mSupportsDlTdoa:Z

.field private final mSupportsElevationAngle:Z

.field private final mSupportsRangingIntervalReconfigure:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 104
    new-instance v0, Landroid/ranging/uwb/UwbRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/uwb/UwbRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/uwb/UwbRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 7

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    move v0, v1

    :goto_e
    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDistance:Z

    .line 82
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, v1

    :goto_19
    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsAzimuthalAngle:Z

    .line 83
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_23

    move v0, v2

    goto :goto_24

    :cond_23
    move v0, v1

    :goto_24
    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsElevationAngle:Z

    .line 84
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_2e

    move v0, v2

    goto :goto_2f

    :cond_2e
    move v0, v1

    :goto_2f
    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsRangingIntervalReconfigure:Z

    .line 85
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mMinRangingInterval:Ljava/time/Duration;

    .line 86
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedChannels:Ljava/util/List;

    .line 87
    const-class v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v0, v4, v3}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 88
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedNtfConfigs:Ljava/util/List;

    .line 89
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v0, v4, v3}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    .line 91
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v0, v4, v3}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    .line 93
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v0, v4, v3}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedRangingUpdateRates:Ljava/util/List;

    .line 95
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v0, v4, v3}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    .line 97
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-virtual {p1, v0, v4, v3}, Landroid/os/Parcel;->readList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)V

    .line 98
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_98

    move v1, v2

    :cond_98
    iput-boolean v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mHasBackgroundRangingSupport:Z

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mCountryCode:Ljava/lang/String;

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDlTdoa:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/uwb/UwbRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)V
    .registers 3

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportsDistance(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDistance:Z

    .line 65
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportsAzimuthalAngle(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsAzimuthalAngle:Z

    .line 66
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportsElevationAngle(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsElevationAngle:Z

    .line 67
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportsRangingIntervalReconfigure(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsRangingIntervalReconfigure:Z

    .line 68
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmMinRangingInterval(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/time/Duration;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mMinRangingInterval:Ljava/time/Duration;

    .line 69
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportedChannels(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedChannels:Ljava/util/List;

    .line 70
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportedNtfConfigs(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedNtfConfigs:Ljava/util/List;

    .line 71
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportedConfigIds(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    .line 72
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportedSlotDurations(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    .line 73
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportedRangingUpdateRates(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedRangingUpdateRates:Ljava/util/List;

    .line 74
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportedPreambleIndexes(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    .line 75
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmHasBackgroundRangingSupport(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mHasBackgroundRangingSupport:Z

    .line 76
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmCountryCode(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mCountryCode:Ljava/lang/String;

    .line 77
    invoke-static {p1}, Landroid/ranging/uwb/UwbRangingCapabilities$Builder;->-$$Nest$fgetmSupportsDlTdoa(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDlTdoa:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;Landroid/ranging/uwb/UwbRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/uwb/UwbRangingCapabilities;-><init>(Landroid/ranging/uwb/UwbRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getCountryCode()Ljava/lang/String;
    .registers 1

    .line 256
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mCountryCode:Ljava/lang/String;

    return-object p0
.end method

.method public getMinimumRangingInterval()Ljava/time/Duration;
    .registers 1

    .line 168
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mMinRangingInterval:Ljava/time/Duration;

    return-object p0
.end method

.method public getSupportedChannels()Ljava/util/List;
    .registers 1

    .line 179
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedChannels:Ljava/util/List;

    invoke-static {p0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedConfigIds()Ljava/util/List;
    .registers 1

    .line 215
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    invoke-static {p0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedPreambleIndexes()Ljava/util/List;
    .registers 1

    .line 192
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    invoke-static {p0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSupportedSlotDurations()Ljava/util/List;
    .registers 1

    .line 226
    iget-object p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    invoke-static {p0}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getTechnology()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public isBackgroundRangingSupported()Z
    .registers 1

    .line 246
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mHasBackgroundRangingSupport:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 502
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "UwbRangingCapabilities{ mSupportsDistance="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDistance:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportsAzimuthalAngle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsAzimuthalAngle:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportsElevationAngle="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsElevationAngle:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportsRangingIntervalReconfigure="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsRangingIntervalReconfigure:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mMinRangingInterval="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mMinRangingInterval:Ljava/time/Duration;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedChannels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedChannels:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedNtfConfigs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedNtfConfigs:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedConfigIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedSlotDurations="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedRangingUpdateRates="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedRangingUpdateRates:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportedPreambleIndexes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mHasBackgroundRangingSupport="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mHasBackgroundRangingSupport:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mCountryCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mCountryCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mSupportsDlTdoa="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDlTdoa:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 5

    .line 279
    iget-boolean p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDistance:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 280
    iget-boolean p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsAzimuthalAngle:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 281
    iget-boolean p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsElevationAngle:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 282
    iget-boolean p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsRangingIntervalReconfigure:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 283
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mMinRangingInterval:Ljava/time/Duration;

    invoke-virtual {p2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 284
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedChannels:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 285
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedNtfConfigs:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 286
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedConfigIds:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 287
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedSlotDurations:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 288
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedRangingUpdateRates:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 289
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportedPreambleIndexes:Ljava/util/List;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeList(Ljava/util/List;)V

    .line 290
    iget-boolean p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mHasBackgroundRangingSupport:Z

    int-to-byte p2, p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    .line 291
    iget-object p2, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mCountryCode:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 292
    iget-boolean p0, p0, Landroid/ranging/uwb/UwbRangingCapabilities;->mSupportsDlTdoa:Z

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBoolean(Z)V

    return-void
.end method
