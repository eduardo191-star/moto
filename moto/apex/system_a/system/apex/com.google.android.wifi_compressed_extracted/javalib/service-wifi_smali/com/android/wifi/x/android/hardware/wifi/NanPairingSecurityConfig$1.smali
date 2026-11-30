.class Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig$1;
.super Ljava/lang/Object;
.source "NanPairingSecurityConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;
    .registers 2

    .line 44
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;-><init>()V

    .line 45
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 41
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;
    .registers 2

    .line 50
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 41
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPairingSecurityConfig;

    move-result-object p0

    return-object p0
.end method
