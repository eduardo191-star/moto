.class Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable$1;
.super Ljava/lang/Object;
.source "ProvisioningConfigurationParcelable.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;
    .registers 2

    .line 41
    new-instance p0, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;-><init>()V

    .line 42
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;
    .registers 2

    .line 47
    new-array p0, p1, [Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable$1;->newArray(I)[Lcom/android/wifi/x/android/net/ProvisioningConfigurationParcelable;

    move-result-object p0

    return-object p0
.end method
