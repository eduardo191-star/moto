.class public final Landroid/health/connect/device/DeviceParcel;
.super Ljava/lang/Object;
.source "DeviceParcel.java"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/device/DeviceParcel;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDevice:Landroid/health/connect/datatypes/Device;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 46
    new-instance v0, Landroid/health/connect/device/DeviceParcel$1;

    invoke-direct {v0}, Landroid/health/connect/device/DeviceParcel$1;-><init>()V

    sput-object v0, Landroid/health/connect/device/DeviceParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/datatypes/Device;)V
    .registers 2
    .param p1, "device"    # Landroid/health/connect/datatypes/Device;

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-object p1, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 36
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 7
    .param p1, "in"    # Landroid/os/Parcel;

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 76
    .local v0, "manufacturer":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 77
    .local v1, "model":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 78
    .local v2, "type":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 79
    .local v3, "displayName":Ljava/lang/String;
    new-instance v4, Landroid/health/connect/datatypes/Device$Builder;

    invoke-direct {v4}, Landroid/health/connect/datatypes/Device$Builder;-><init>()V

    .line 81
    invoke-virtual {v4, v0}, Landroid/health/connect/datatypes/Device$Builder;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v4

    .line 82
    invoke-virtual {v4, v1}, Landroid/health/connect/datatypes/Device$Builder;->setModel(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v4

    .line 83
    invoke-virtual {v4, v2}, Landroid/health/connect/datatypes/Device$Builder;->setType(I)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v4

    .line 84
    invoke-virtual {v4, v3}, Landroid/health/connect/datatypes/Device$Builder;->setDisplayName(Ljava/lang/String;)Landroid/health/connect/datatypes/Device$Builder;

    move-result-object v4

    .line 85
    invoke-virtual {v4}, Landroid/health/connect/datatypes/Device$Builder;->build()Landroid/health/connect/datatypes/Device;

    move-result-object v4

    iput-object v4, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 86
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/device/DeviceParcel-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/device/DeviceParcel;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 62
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDevice()Landroid/health/connect/datatypes/Device;
    .registers 2

    .line 41
    iget-object v0, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 68
    iget-object v0, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/Device;->getManufacturer()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 69
    iget-object v0, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/Device;->getModel()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 70
    iget-object v0, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/Device;->getType()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 71
    iget-object v0, p0, Landroid/health/connect/device/DeviceParcel;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/Device;->getDisplayName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    return-void
.end method
