.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams$1;
.super Ljava/lang/Object;
.source "P2pPeerClientDisconnectedEventParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;
    .registers 2

    .line 29
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;-><init>()V

    .line 30
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 26
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;
    .registers 2

    .line 35
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 26
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;

    move-result-object p0

    return-object p0
.end method
