.class Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest$1;
.super Ljava/lang/Object;
.source "NanRespondToDataPathIndicationRequest.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;
    .registers 2

    .line 56
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;-><init>()V

    .line 57
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 53
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;
    .registers 2

    .line 62
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 53
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanRespondToDataPathIndicationRequest;

    move-result-object p0

    return-object p0
.end method
