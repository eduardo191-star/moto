.class Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities$1;
.super Ljava/lang/Object;
.source "NanCapabilities.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;
    .registers 2

    .line 87
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;-><init>()V

    .line 88
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;
    .registers 2

    .line 93
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 84
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanCapabilities;

    move-result-object p0

    return-object p0
.end method
