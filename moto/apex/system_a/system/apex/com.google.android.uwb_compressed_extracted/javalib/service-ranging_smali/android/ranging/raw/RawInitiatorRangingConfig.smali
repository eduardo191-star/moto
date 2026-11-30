.class public final Landroid/ranging/raw/RawInitiatorRangingConfig;
.super Landroid/ranging/RangingConfig;
.source "RawInitiatorRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mRawRangingDevices:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 63
    new-instance v0, Landroid/ranging/raw/RawInitiatorRangingConfig$1;

    invoke-direct {v0}, Landroid/ranging/raw/RawInitiatorRangingConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/raw/RawInitiatorRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 47
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/ranging/RangingConfig;->setRangingSessionType(I)V

    .line 48
    sget-object v0, Landroid/ranging/raw/RawRangingDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Landroid/ranging/raw/RawInitiatorRangingConfig;->mRawRangingDevices:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/raw/RawInitiatorRangingConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/raw/RawInitiatorRangingConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getRawRangingDevices()Ljava/util/List;
    .registers 1

    .line 84
    iget-object p0, p0, Landroid/ranging/raw/RawInitiatorRangingConfig;->mRawRangingDevices:Ljava/util/List;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RawInitiatorRangingConfig{ mRawRangingDevices="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/raw/RawInitiatorRangingConfig;->mRawRangingDevices:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-super {p0}, Landroid/ranging/RangingConfig;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ",  }"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    .line 53
    invoke-virtual {p0}, Landroid/ranging/RangingConfig;->getRangingSessionType()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget-object p0, p0, Landroid/ranging/raw/RawInitiatorRangingConfig;->mRawRangingDevices:Ljava/util/List;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    return-void
.end method
