.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo$1;
.super Ljava/lang/Object;
.source "ProximityRangingProtocolInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;
    .registers 2

    .line 94
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;-><init>()V

    .line 95
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 91
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;
    .registers 2

    .line 100
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 91
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/ProximityRangingProtocolInfo;

    move-result-object p0

    return-object p0
.end method
