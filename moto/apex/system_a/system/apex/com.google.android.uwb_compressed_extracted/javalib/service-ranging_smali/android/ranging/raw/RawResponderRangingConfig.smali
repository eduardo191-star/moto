.class public final Landroid/ranging/raw/RawResponderRangingConfig;
.super Landroid/ranging/RangingConfig;
.source "RawResponderRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mRawRangingDevice:Landroid/ranging/raw/RawRangingDevice;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 51
    new-instance v0, Landroid/ranging/raw/RawResponderRangingConfig$1;

    invoke-direct {v0}, Landroid/ranging/raw/RawResponderRangingConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/raw/RawResponderRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 45
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/ranging/RangingConfig;->setRangingSessionType(I)V

    .line 46
    const-class v0, Landroid/ranging/raw/RawRangingDevice;

    .line 47
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 46
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/ranging/raw/RawRangingDevice;

    iput-object p1, p0, Landroid/ranging/raw/RawResponderRangingConfig;->mRawRangingDevice:Landroid/ranging/raw/RawRangingDevice;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/raw/RawResponderRangingConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/raw/RawResponderRangingConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getRawRangingDevice()Landroid/ranging/raw/RawRangingDevice;
    .registers 1

    .line 72
    iget-object p0, p0, Landroid/ranging/raw/RawResponderRangingConfig;->mRawRangingDevice:Landroid/ranging/raw/RawRangingDevice;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 120
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RawResponderRangingParams{ mRawRangingDevice="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/raw/RawResponderRangingConfig;->mRawRangingDevice:Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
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
    .registers 4

    .line 82
    invoke-virtual {p0}, Landroid/ranging/RangingConfig;->getRangingSessionType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 83
    iget-object p0, p0, Landroid/ranging/raw/RawResponderRangingConfig;->mRawRangingDevice:Landroid/ranging/raw/RawRangingDevice;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
