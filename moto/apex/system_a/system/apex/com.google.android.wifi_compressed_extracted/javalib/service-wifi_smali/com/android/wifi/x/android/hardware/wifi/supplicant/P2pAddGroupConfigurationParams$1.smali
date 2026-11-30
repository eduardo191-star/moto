.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams$1;
.super Ljava/lang/Object;
.source "P2pAddGroupConfigurationParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;
    .registers 2

    .line 56
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;-><init>()V

    .line 57
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 53
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;
    .registers 2

    .line 62
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 53
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pAddGroupConfigurationParams;

    move-result-object p0

    return-object p0
.end method
