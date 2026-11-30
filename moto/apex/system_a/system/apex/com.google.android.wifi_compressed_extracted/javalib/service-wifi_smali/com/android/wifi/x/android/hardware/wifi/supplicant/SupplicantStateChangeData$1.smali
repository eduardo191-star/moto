.class Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData$1;
.super Ljava/lang/Object;
.source "SupplicantStateChangeData.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;
    .registers 2

    .line 53
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;-><init>()V

    .line 54
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 50
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;
    .registers 2

    .line 59
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 50
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;

    move-result-object p0

    return-object p0
.end method
