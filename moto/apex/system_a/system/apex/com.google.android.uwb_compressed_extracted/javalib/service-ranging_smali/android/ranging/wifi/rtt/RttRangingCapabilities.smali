.class public final Landroid/ranging/wifi/rtt/RttRangingCapabilities;
.super Ljava/lang/Object;
.source "RttRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mHasPeriodicRangingHardwareFeature:Z

.field private final mMaxSupportedBandwidth:I

.field private final mMaxSupportedRxChain:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 69
    new-instance v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mHasPeriodicRangingHardwareFeature:Z

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedBandwidth:I

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedRxChain:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->-$$Nest$fgetmHasPeriodicRangingHardwareFeature(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)Z

    move-result v0

    iput-boolean v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mHasPeriodicRangingHardwareFeature:Z

    .line 46
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->-$$Nest$fgetmMaxSupportedBandwidth(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedBandwidth:I

    .line 47
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;->-$$Nest$fgetmMaxSupportedRxChain(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedRxChain:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;Landroid/ranging/wifi/rtt/RttRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttRangingCapabilities;-><init>(Landroid/ranging/wifi/rtt/RttRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getMaxSupportedBandwidth()I
    .registers 1

    .line 103
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedBandwidth:I

    return p0
.end method

.method public getMaxSupportedRxChain()I
    .registers 1

    .line 110
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedRxChain:I

    return p0
.end method

.method public getTechnology()I
    .registers 1

    .line 0
    const/4 p0, 0x2

    return p0
.end method

.method public hasPeriodicRangingHardwareFeature()Z
    .registers 1

    .line 96
    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mHasPeriodicRangingHardwareFeature:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttRangingCapabilities{ mHasPeriodicRangingHwFeature="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mHasPeriodicRangingHardwareFeature:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 58
    iget-boolean p2, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mHasPeriodicRangingHardwareFeature:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 59
    iget p2, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedBandwidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget p0, p0, Landroid/ranging/wifi/rtt/RttRangingCapabilities;->mMaxSupportedRxChain:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
