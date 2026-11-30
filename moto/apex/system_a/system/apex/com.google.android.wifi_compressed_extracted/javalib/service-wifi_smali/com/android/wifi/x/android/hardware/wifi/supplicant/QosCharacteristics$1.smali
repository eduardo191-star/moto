.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics$1;
.super Ljava/lang/Object;
.source "QosCharacteristics.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;
    .registers 2

    .line 83
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;-><init>()V

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;
    .registers 2

    .line 89
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosCharacteristics;

    move-result-object p0

    return-object p0
.end method
