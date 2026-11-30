.class Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd$1;
.super Ljava/lang/Object;
.source "NanPairingConfirmInd.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;
    .registers 2

    .line 39
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;-><init>()V

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;
    .registers 2

    .line 45
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPairingConfirmInd;

    move-result-object p0

    return-object p0
.end method
