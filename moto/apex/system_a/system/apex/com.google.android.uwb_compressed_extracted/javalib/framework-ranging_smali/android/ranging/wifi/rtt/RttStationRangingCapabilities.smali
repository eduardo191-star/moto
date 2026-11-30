.class public final Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;
.super Ljava/lang/Object;
.source "RttStationRangingCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable;
.implements Landroid/ranging/RangingCapabilities$TechnologyCapabilities;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mNumSupportedBands:I

.field private final blacklist mSupportedSecurity:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    .line 46
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->-$$Nest$fgetmNumSupportedBands(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    .line 40
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;->-$$Nest$fgetmSupportedSecurity(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    .line 41
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;Landroid/ranging/wifi/rtt/RttStationRangingCapabilities-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;-><init>(Landroid/ranging/wifi/rtt/RttStationRangingCapabilities$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 56
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getNumSupportedBands()I
    .registers 2

    .line 85
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    return v0
.end method

.method public blacklist getSupportedSecurity()I
    .registers 2

    .line 92
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    return v0
.end method

.method public blacklist getTechnology()I
    .registers 2

    .line 78
    const/4 v0, 0x4

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RttStationRangingCapabilities{ mNumSupportedBands="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mSupportedSecurity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " }"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 50
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mNumSupportedBands:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 51
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingCapabilities;->mSupportedSecurity:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 52
    return-void
.end method
