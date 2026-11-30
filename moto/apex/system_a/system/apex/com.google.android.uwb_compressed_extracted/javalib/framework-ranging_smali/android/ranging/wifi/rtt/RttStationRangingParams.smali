.class public final Landroid/ranging/wifi/rtt/RttStationRangingParams;
.super Ljava/lang/Object;
.source "RttStationRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CHANNEL_WIDTH_DEFAULT:I = 0xff

.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/ranging/wifi/rtt/RttStationRangingParams;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mBssid:Ljava/lang/String;

.field private final blacklist mChannelWidth:I

.field private final blacklist mRangingUpdateRate:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    new-instance v0, Landroid/ranging/wifi/rtt/RttStationRangingParams$1;

    invoke-direct {v0}, Landroid/ranging/wifi/rtt/RttStationRangingParams$1;-><init>()V

    sput-object v0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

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

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    .line 54
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/ranging/wifi/rtt/RttStationRangingParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)V
    .registers 3
    .param p1, "builder"    # Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->-$$Nest$fgetmBssid(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    .line 46
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->-$$Nest$fgetmChannelWidth(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    .line 47
    invoke-static {p1}, Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;->-$$Nest$fgetmRangingUpdateRate(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)I

    move-result v0

    iput v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    .line 48
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;Landroid/ranging/wifi/rtt/RttStationRangingParams-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/ranging/wifi/rtt/RttStationRangingParams;-><init>(Landroid/ranging/wifi/rtt/RttStationRangingParams$Builder;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 79
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 204
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 205
    :cond_4
    instance-of v1, p1, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    const/4 v2, 0x0

    if-eqz v1, :cond_25

    move-object v1, p1

    check-cast v1, Landroid/ranging/wifi/rtt/RttStationRangingParams;

    .line 206
    .local v1, "that":Landroid/ranging/wifi/rtt/RttStationRangingParams;
    iget-object v3, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    iget-object v4, v1, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    iget v3, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    iget v4, v1, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    if-ne v3, v4, :cond_23

    iget v3, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    iget v4, v1, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    if-ne v3, v4, :cond_23

    goto :goto_24

    :cond_23
    move v0, v2

    :goto_24
    return v0

    .line 205
    .end local v1    # "that":Landroid/ranging/wifi/rtt/RttStationRangingParams;
    :cond_25
    return v2
.end method

.method public whitelist getBssid()Ljava/lang/String;
    .registers 2

    .line 90
    iget-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getChannelWidth()I
    .registers 2

    .line 101
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    return v0
.end method

.method public whitelist getRangingUpdateRate()I
    .registers 2

    .line 115
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 216
    iget-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "RttStationRangingParams{ BSS_ID= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", Channel Width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRangingUpdateRate="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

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

    .line 58
    iget-object v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mBssid:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mChannelWidth:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 60
    iget v0, p0, Landroid/ranging/wifi/rtt/RttStationRangingParams;->mRangingUpdateRate:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 61
    return-void
.end method
