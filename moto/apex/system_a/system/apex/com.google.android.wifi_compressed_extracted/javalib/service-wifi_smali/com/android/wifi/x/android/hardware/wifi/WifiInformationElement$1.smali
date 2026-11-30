.class Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement$1;
.super Ljava/lang/Object;
.source "WifiInformationElement.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;
    .registers 2

    .line 23
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;-><init>()V

    .line 24
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;
    .registers 2

    .line 29
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/WifiInformationElement;

    move-result-object p0

    return-object p0
.end method
