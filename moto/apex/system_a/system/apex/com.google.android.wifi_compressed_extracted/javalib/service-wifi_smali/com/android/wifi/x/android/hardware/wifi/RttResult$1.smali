.class Lcom/android/wifi/x/android/hardware/wifi/RttResult$1;
.super Ljava/lang/Object;
.source "RttResult.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/RttResult;
    .registers 2

    .line 203
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;-><init>()V

    .line 204
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 200
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/RttResult;
    .registers 2

    .line 209
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 200
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/RttResult$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    move-result-object p0

    return-object p0
.end method
