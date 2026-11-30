.class public final Landroid/health/connect/DeviceDataSourceInfo;
.super Ljava/lang/Object;
.source "DeviceDataSourceInfo.java"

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
            "Landroid/health/connect/DeviceDataSourceInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDevice:Landroid/health/connect/datatypes/Device;

.field private final blacklist mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

.field private final blacklist mDeviceDataProviderInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/health/connect/DeviceDataProviderInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mIsCurrentDevice:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 132
    new-instance v0, Landroid/health/connect/DeviceDataSourceInfo$1;

    invoke-direct {v0}, Landroid/health/connect/DeviceDataSourceInfo$1;-><init>()V

    sput-object v0, Landroid/health/connect/DeviceDataSourceInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/health/connect/datatypes/DataOrigin;Landroid/health/connect/datatypes/Device;ZLjava/util/List;)V
    .registers 6
    .param p1, "deviceDataOrigin"    # Landroid/health/connect/datatypes/DataOrigin;
    .param p2, "device"    # Landroid/health/connect/datatypes/Device;
    .param p3, "isCurrentDevice"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/health/connect/datatypes/DataOrigin;",
            "Landroid/health/connect/datatypes/Device;",
            "Z",
            "Ljava/util/List<",
            "Landroid/health/connect/DeviceDataProviderInfo;",
            ">;)V"
        }
    .end annotation

    .line 62
    .local p4, "deviceDataProviderInfos":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/DeviceDataProviderInfo;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iput-object p1, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    .line 67
    iput-object p2, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 68
    iput-boolean p3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    .line 69
    invoke-static {p4}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    .line 70
    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 160
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 161
    new-instance v0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    .line 162
    const-class v0, Landroid/health/connect/device/DeviceParcel;

    .line 163
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/health/connect/device/DeviceParcel;

    invoke-virtual {v0}, Landroid/health/connect/device/DeviceParcel;->getDevice()Landroid/health/connect/datatypes/Device;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 164
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    .line 165
    sget-object v0, Landroid/health/connect/DeviceDataProviderInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    .line 166
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/DeviceDataSourceInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/DeviceDataSourceInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 120
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 104
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 105
    :cond_4
    instance-of v1, p1, Landroid/health/connect/DeviceDataSourceInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 106
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/DeviceDataSourceInfo;

    .line 107
    .local v1, "that":Landroid/health/connect/DeviceDataSourceInfo;
    iget-boolean v3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    iget-boolean v4, v1, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    if-ne v3, v4, :cond_32

    iget-object v3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    iget-object v4, v1, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    .line 108
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    iget-object v4, v1, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    .line 109
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    iget-object v4, v1, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    .line 110
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_32

    goto :goto_33

    :cond_32
    move v0, v2

    .line 107
    :goto_33
    return v0
.end method

.method public blacklist getDevice()Landroid/health/connect/datatypes/Device;
    .registers 2

    .line 85
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    return-object v0
.end method

.method public blacklist getDeviceDataOrigin()Landroid/health/connect/datatypes/DataOrigin;
    .registers 2

    .line 79
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    return-object v0
.end method

.method public blacklist getDeviceDataProviderInfos()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/health/connect/DeviceDataProviderInfo;",
            ">;"
        }
    .end annotation

    .line 99
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 115
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    iget-object v1, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    iget-boolean v2, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-object v3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist isCurrentDevice()Z
    .registers 2

    .line 93
    iget-boolean v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    return v0
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/DeviceDataSourceInfo;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/DeviceDataSourceInfo;"
        }
    .end annotation

    .line 148
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/datatypes/DataOrigin$Builder;

    invoke-direct {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;-><init>()V

    iget-object v1, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    .line 150
    invoke-virtual {v1}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/health/connect/datatypes/DataOrigin$Builder;->setPackageName(Ljava/lang/String;)Landroid/health/connect/datatypes/DataOrigin$Builder;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin$Builder;->build()Landroid/health/connect/datatypes/DataOrigin;

    move-result-object v0

    .line 152
    .local v0, "maskedOrigin":Landroid/health/connect/datatypes/DataOrigin;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 153
    .local v1, "maskedProviderInfos":Ljava/util/List;, "Ljava/util/List<Landroid/health/connect/DeviceDataProviderInfo;>;"
    iget-object v2, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_24
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_38

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/health/connect/DeviceDataProviderInfo;

    .line 154
    .local v3, "info":Landroid/health/connect/DeviceDataProviderInfo;
    invoke-virtual {v3, p1}, Landroid/health/connect/DeviceDataProviderInfo;->toMasked(Ljava/util/function/Function;)Landroid/health/connect/DeviceDataProviderInfo;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 155
    .end local v3    # "info":Landroid/health/connect/DeviceDataProviderInfo;
    goto :goto_24

    .line 156
    :cond_38
    new-instance v2, Landroid/health/connect/DeviceDataSourceInfo;

    iget-object v3, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    iget-boolean v4, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    invoke-direct {v2, v0, v3, v4, v1}, Landroid/health/connect/DeviceDataSourceInfo;-><init>(Landroid/health/connect/datatypes/DataOrigin;Landroid/health/connect/datatypes/Device;ZLjava/util/List;)V

    return-object v2
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 125
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataOrigin:Landroid/health/connect/datatypes/DataOrigin;

    invoke-virtual {v0}, Landroid/health/connect/datatypes/DataOrigin;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 126
    new-instance v0, Landroid/health/connect/device/DeviceParcel;

    iget-object v1, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDevice:Landroid/health/connect/datatypes/Device;

    invoke-direct {v0, v1}, Landroid/health/connect/device/DeviceParcel;-><init>(Landroid/health/connect/datatypes/Device;)V

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 127
    iget-boolean v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mIsCurrentDevice:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 128
    iget-object v0, p0, Landroid/health/connect/DeviceDataSourceInfo;->mDeviceDataProviderInfos:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 129
    return-void
.end method
