.class public final Landroid/health/connect/device/DeviceDataAdvertisement;
.super Ljava/lang/Object;
.source "DeviceDataAdvertisement.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/device/DeviceDataAdvertisement;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDevice:Landroid/health/connect/datatypes/Device;

.field private final blacklist mDeviceDataTypeAdvertisements:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/health/connect/device/DeviceDataTypeAdvertisement;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDeviceId:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 105
    new-instance v0, Landroid/health/connect/device/DeviceDataAdvertisement$1;

    invoke-direct {v0}, Landroid/health/connect/device/DeviceDataAdvertisement$1;-><init>()V

    sput-object v0, Landroid/health/connect/device/DeviceDataAdvertisement;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/datatypes/Device;Ljava/lang/String;Ljava/util/Set;)V
    .registers 5
    .param p1, "device"    # Landroid/health/connect/datatypes/Device;
    .param p2, "deviceId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/Device;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Landroid/health/connect/device/DeviceDataTypeAdvertisement;",
            ">;)V"
        }
    .end annotation

    .line 62
    .local p3, "deviceDataTypeAdvertisements":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/device/DeviceDataTypeAdvertisement;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    iput-object p1, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 68
    iput-object p2, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    .line 69
    invoke-static {p3}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    .line 70
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 6
    .param p1, "in"    # Landroid/os/Parcel;

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    const-class v0, Landroid/health/connect/device/DeviceParcel;

    .line 131
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const-class v1, Landroid/health/connect/device/DeviceParcel;

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/health/connect/device/DeviceParcel;

    .line 132
    invoke-virtual {v0}, Landroid/health/connect/device/DeviceParcel;->getDevice()Landroid/health/connect/datatypes/Device;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 133
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    .line 134
    new-instance v0, Ljava/util/HashSet;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-class v2, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    .line 138
    invoke-virtual {v2}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    const-class v3, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    .line 136
    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Parcel;->readParcelableList(Ljava/util/List;Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    .line 140
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/device/DeviceDataAdvertisement-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/device/DeviceDataAdvertisement;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 93
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 144
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 145
    :cond_4
    instance-of v1, p1, Landroid/health/connect/device/DeviceDataAdvertisement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 146
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/device/DeviceDataAdvertisement;

    .line 147
    .local v1, "that":Landroid/health/connect/device/DeviceDataAdvertisement;
    iget-object v3, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    iget-object v4, v1, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-virtual {v3, v4}, Landroid/health/connect/datatypes/Device;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    .line 148
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    iget-object v3, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    iget-object v4, v1, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    .line 149
    invoke-interface {v3, v4}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    goto :goto_2d

    :cond_2c
    move v0, v2

    .line 147
    :goto_2d
    return v0
.end method

.method public blacklist getDevice()Landroid/health/connect/datatypes/Device;
    .registers 2

    .line 75
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    return-object v0
.end method

.method public blacklist getDeviceDataTypeAdvertisements()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Landroid/health/connect/device/DeviceDataTypeAdvertisement;",
            ">;"
        }
    .end annotation

    .line 87
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getDeviceId()Ljava/lang/String;
    .registers 2

    .line 81
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 4

    .line 154
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    iget-object v1, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toUnmasked(Ljava/util/function/Function;)Landroid/health/connect/device/DeviceDataAdvertisement;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/device/DeviceDataAdvertisement;"
        }
    .end annotation

    .line 125
    .local p1, "deviceIdUnmasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/device/DeviceDataAdvertisement;

    iget-object v1, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    iget-object v2, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    .line 126
    invoke-interface {p1, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    invoke-direct {v0, v1, v2, v3}, Landroid/health/connect/device/DeviceDataAdvertisement;-><init>(Landroid/health/connect/datatypes/Device;Ljava/lang/String;Ljava/util/Set;)V

    .line 125
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 99
    new-instance v0, Landroid/health/connect/device/DeviceParcel;

    iget-object v1, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-direct {v0, v1}, Landroid/health/connect/device/DeviceParcel;-><init>(Landroid/health/connect/datatypes/Device;)V

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 100
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataAdvertisement;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelableList(Ljava/util/List;I)V

    .line 102
    return-void
.end method
