.class Lcom/android/wifi/x/android/hardware/wifi/TwtRequest$1;
.super Ljava/lang/Object;
.source "TwtRequest.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;
    .registers 2

    .line 38
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;-><init>()V

    .line 39
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;
    .registers 2

    .line 44
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 35
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/TwtRequest$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/TwtRequest;

    move-result-object p0

    return-object p0
.end method
