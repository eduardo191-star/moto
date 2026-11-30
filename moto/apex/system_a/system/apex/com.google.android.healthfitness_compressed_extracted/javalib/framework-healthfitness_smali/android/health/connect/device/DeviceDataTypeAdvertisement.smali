.class public final Landroid/health/connect/device/DeviceDataTypeAdvertisement;
.super Ljava/lang/Object;
.source "DeviceDataTypeAdvertisement.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/health/connect/device/DeviceDataTypeAdvertisement$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/health/connect/device/DeviceDataTypeAdvertisement;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mDataType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mIsAvailable:Z

.field private final blacklist mIsUserEnabled:Z

.field private final blacklist mIsVisibleByDefaultInMatchmaking:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 175
    new-instance v0, Landroid/health/connect/device/DeviceDataTypeAdvertisement$1;

    invoke-direct {v0}, Landroid/health/connect/device/DeviceDataTypeAdvertisement$1;-><init>()V

    sput-object v0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "in"    # Landroid/os/Parcel;

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readSerializable()Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    iput-object v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    .line 190
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    .line 191
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    .line 193
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/device/DeviceDataTypeAdvertisement-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/Class;ZZZ)V
    .registers 5
    .param p2, "isAvailable"    # Z
    .param p3, "isUserEnabled"    # Z
    .param p4, "isVisibleByDefaultInMatchmaking"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;ZZZ)V"
        }
    .end annotation

    .line 57
    .local p1, "dataType":Ljava/lang/Class;, "Ljava/lang/Class<+Landroid/health/connect/datatypes/Record;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput-object p1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    .line 59
    iput-boolean p2, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    .line 60
    iput-boolean p3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    .line 61
    iput-boolean p4, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    .line 62
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/Class;ZZZLandroid/health/connect/device/DeviceDataTypeAdvertisement-IA;)V
    .registers 6

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/health/connect/device/DeviceDataTypeAdvertisement;-><init>(Ljava/lang/Class;ZZZ)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 163
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 197
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 198
    :cond_4
    instance-of v1, p1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 199
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;

    .line 200
    .local v1, "that":Landroid/health/connect/device/DeviceDataTypeAdvertisement;
    iget-boolean v3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    iget-boolean v4, v1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    if-ne v3, v4, :cond_2a

    iget-boolean v3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    iget-boolean v4, v1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    if-ne v3, v4, :cond_2a

    iget-boolean v3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    iget-boolean v4, v1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    if-ne v3, v4, :cond_2a

    iget-object v3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    iget-object v4, v1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    .line 203
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    goto :goto_2b

    :cond_2a
    move v0, v2

    .line 200
    :goto_2b
    return v0
.end method

.method public blacklist getDataType()Ljava/lang/Class;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class<",
            "+",
            "Landroid/health/connect/datatypes/Record;",
            ">;"
        }
    .end annotation

    .line 67
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 5

    .line 208
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    iget-boolean v1, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iget-boolean v2, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iget-boolean v3, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist isAvailable()Z
    .registers 2

    .line 76
    iget-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    return v0
.end method

.method public blacklist isUserEnabled()Z
    .registers 2

    .line 81
    iget-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    return v0
.end method

.method public blacklist isVisibleByDefaultInMatchmaking()Z
    .registers 2

    .line 95
    iget-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    return v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 168
    iget-object v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mDataType:Ljava/lang/Class;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeSerializable(Ljava/io/Serializable;)V

    .line 169
    iget-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsAvailable:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 170
    iget-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsUserEnabled:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 171
    iget-boolean v0, p0, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->mIsVisibleByDefaultInMatchmaking:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 172
    return-void
.end method
