.class Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable$1;
.super Ljava/lang/Object;
.source "ProvisioningConfigurationParcelable.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;
    .registers 2

    .line 41
    new-instance p0, Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;-><init>()V

    .line 42
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 38
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;
    .registers 2

    .line 47
    new-array p0, p1, [Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 38
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable$1;->newArray(I)[Landroid/net/connectivity/android/net/ProvisioningConfigurationParcelable;

    move-result-object p0

    return-object p0
.end method
