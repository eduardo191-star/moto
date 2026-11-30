.class public final Landroid/ranging/wifi/rtt/RttStationRangingParams;
.super Ljava/lang/Object;
.source "RttStationRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mBssid:Ljava/lang/String;

.field private final mChannelWidth:I

.field private final mRangingUpdateRate:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttStationRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    .line 52
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    .line 53
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttStationRangingParams-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 205
    :cond_4
    instance-of v1, p1, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_22

    check-cast p1, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 206
    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    iget-object v3, p1, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    invoke-static {v1, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_22

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    iget v3, p1, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    if-ne v1, v3, :cond_22

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    iget p1, p1, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    if-ne p0, p1, :cond_22

    return v0

    :cond_22
    return v2
.end method

.method public getBssid()Ljava/lang/String;
    .registers 1

    .line 90
    iget-object p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    return-object p0
.end method

.method public getChannelWidth()I
    .registers 1

    .line 101
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    return p0
.end method

.method public getRangingUpdateRate()I
    .registers 1

    .line 115
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    return p0
.end method

.method public hashCode()I
    .registers 3

    .line 216
    iget-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttStationRangingParams{ BSS_ID= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Channel Width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mRangingUpdateRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 58
    iget-object p2, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    iget p2, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget p0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method
