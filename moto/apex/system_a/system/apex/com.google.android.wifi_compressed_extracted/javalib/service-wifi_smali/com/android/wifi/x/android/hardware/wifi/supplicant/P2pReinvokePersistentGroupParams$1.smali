.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams$1;
.super Ljava/lang/Object;
.source "P2pReinvokePersistentGroupParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;
    .registers 2

    .line 28
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;-><init>()V

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;
    .registers 2

    .line 34
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 25
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pReinvokePersistentGroupParams;

    move-result-object p0

    return-object p0
.end method
