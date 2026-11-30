.class public final Landroid/health/connect/DeviceDataProviderInfo;
.super Ljava/lang/Object;
.source "DeviceDataProviderInfo.java"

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
            "Landroid/health/connect/DeviceDataProviderInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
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

.field private final blacklist mManagementActivityLabel:Ljava/lang/String;

.field private final blacklist mOnboardingActivityLabel:Ljava/lang/String;

.field private final blacklist mPackageName:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 157
    new-instance v0, Landroid/health/connect/DeviceDataProviderInfo$1;

    invoke-direct {v0}, Landroid/health/connect/DeviceDataProviderInfo$1;-><init>()V

    sput-object v0, Landroid/health/connect/DeviceDataProviderInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 181
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 182
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    .line 183
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    .line 184
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    .line 185
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    .line 186
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Landroid/health/connect/device/DeviceDataTypeAdvertisement;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 187
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    .line 188
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/health/connect/DeviceDataProviderInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/health/connect/DeviceDataProviderInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V
    .registers 7
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "deviceId"    # Ljava/lang/String;
    .param p3, "onboardingActivityLabel"    # Ljava/lang/String;
    .param p4, "managementActivityLabel"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Landroid/health/connect/device/DeviceDataTypeAdvertisement;",
            ">;)V"
        }
    .end annotation

    .line 72
    .local p5, "deviceDataTypeAdvertisements":Ljava/util/Set;, "Ljava/util/Set<Landroid/health/connect/device/DeviceDataTypeAdvertisement;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    invoke-static {p5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    iput-object p1, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    .line 79
    iput-object p2, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    .line 80
    iput-object p3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    .line 81
    iput-object p4, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    .line 82
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, p5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    .line 83
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 144
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 121
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 122
    :cond_4
    instance-of v1, p1, Landroid/health/connect/DeviceDataProviderInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 123
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/health/connect/DeviceDataProviderInfo;

    .line 124
    .local v1, "that":Landroid/health/connect/DeviceDataProviderInfo;
    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    .line 125
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    .line 126
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    iget-object v4, v1, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    .line 127
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    iget-object v4, v1, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    .line 128
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    goto :goto_41

    :cond_40
    move v0, v2

    .line 124
    :goto_41
    return v0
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

    .line 116
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    return-object v0
.end method

.method public blacklist getDeviceId()Ljava/lang/String;
    .registers 2

    .line 98
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getManagementActivityLabel()Ljava/lang/String;
    .registers 2

    .line 110
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getOnboardingActivityLabel()Ljava/lang/String;
    .registers 2

    .line 104
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getPackageName()Ljava/lang/String;
    .registers 2

    .line 88
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 134
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    iget-object v1, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    iget-object v4, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist toMasked(Ljava/util/function/Function;)Landroid/health/connect/DeviceDataProviderInfo;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/health/connect/DeviceDataProviderInfo;"
        }
    .end annotation

    .line 173
    .local p1, "packageMasker":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Landroid/health/connect/DeviceDataProviderInfo;

    iget-object v1, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    iget-object v2, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    .line 175
    invoke-interface {p1, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    iget-object v4, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    iget-object v5, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    invoke-direct/range {v0 .. v5}, Landroid/health/connect/DeviceDataProviderInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)V

    .line 173
    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 149
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 150
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mOnboardingActivityLabel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 152
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mManagementActivityLabel:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 153
    iget-object v0, p0, Landroid/health/connect/DeviceDataProviderInfo;->mDeviceDataTypeAdvertisements:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 154
    return-void
.end method
