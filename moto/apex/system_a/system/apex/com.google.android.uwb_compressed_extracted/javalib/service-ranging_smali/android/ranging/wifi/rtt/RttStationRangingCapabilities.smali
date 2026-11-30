.class public final Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
.super Ljava/lang/Object;
.source "RttStationRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mNumSupportedBands:I

.field private final mSupportedSecurity:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor <init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->-$$Nest$fgetmNumSupportedBands(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    .line 40
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->-$$Nest$fgetmSupportedSecurity(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getNumSupportedBands()I
    .registers 1

    .line 85
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    return p0
.end method

.method public getTechnology()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttStationRangingCapabilities{ mNumSupportedBands="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "mSupportedSecurity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 50
    iget p2, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
