.class Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest$1;
.super Ljava/lang/Object;
.source "NanInitiateDataPathRequest.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;
    .registers 2

    .line 64
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;-><init>()V

    .line 65
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;
    .registers 2

    .line 70
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanInitiateDataPathRequest;

    move-result-object p0

    return-object p0
.end method
