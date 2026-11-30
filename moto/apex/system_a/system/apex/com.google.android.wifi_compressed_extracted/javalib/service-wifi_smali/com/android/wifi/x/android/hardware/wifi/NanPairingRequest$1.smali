.class Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest$1;
.super Ljava/lang/Object;
.source "NanPairingRequest.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;
    .registers 2

    .line 47
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;-><init>()V

    .line 48
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;
    .registers 2

    .line 53
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPairingRequest;

    move-result-object p0

    return-object p0
.end method
