.class Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest$1;
.super Ljava/lang/Object;
.source "NanPublishRequest.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;
    .registers 2

    .line 49
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;-><init>()V

    .line 50
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 46
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;
    .registers 2

    .line 55
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 46
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanPublishRequest;

    move-result-object p0

    return-object p0
.end method
