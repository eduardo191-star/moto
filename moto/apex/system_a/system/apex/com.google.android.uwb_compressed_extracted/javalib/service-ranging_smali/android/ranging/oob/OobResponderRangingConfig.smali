.class public final Landroid/ranging/oob/OobResponderRangingConfig;
.super Landroid/ranging/RangingConfig;
.source "OobResponderRangingConfig.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;


# instance fields
.field private final mDeviceHandle:Landroid/ranging/oob/DeviceHandle;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 58
    new-instance v0, Landroid/ranging/oob/OobResponderRangingConfig$1;

    invoke-direct {v0}, Landroid/ranging/oob/OobResponderRangingConfig$1;-><init>()V

    sput-object v0, Landroid/ranging/oob/OobResponderRangingConfig;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
    .registers 4

    .line 45
    invoke-direct {p0}, Landroid/ranging/RangingConfig;-><init>()V

    .line 46
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/ranging/RangingConfig;->setRangingSessionType(I)V

    .line 47
    const-class v0, Landroid/ranging/oob/DeviceHandle;

    .line 48
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/ranging/oob/DeviceHandle;

    .line 47
    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/ranging/oob/DeviceHandle;

    iput-object p1, p0, Landroid/ranging/oob/OobResponderRangingConfig;->mDeviceHandle:Landroid/ranging/oob/DeviceHandle;

    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Landroid/ranging/oob/OobResponderRangingConfig-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/ranging/oob/OobResponderRangingConfig;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public describeContents()I
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public getDeviceHandle()Landroid/ranging/oob/DeviceHandle;
    .registers 1

    .line 78
    iget-object p0, p0, Landroid/ranging/oob/OobResponderRangingConfig;->mDeviceHandle:Landroid/ranging/oob/DeviceHandle;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OobResponderRangingParams{ mDeviceHandle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/ranging/oob/OobResponderRangingConfig;->mDeviceHandle:Landroid/ranging/oob/DeviceHandle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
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

    .line 53
    invoke-virtual {p0}, Landroid/ranging/RangingConfig;->getRangingSessionType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 54
    iget-object p0, p0, Landroid/ranging/oob/OobResponderRangingConfig;->mDeviceHandle:Landroid/ranging/oob/DeviceHandle;

    invoke-virtual {p1, p0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    return-void
.end method
