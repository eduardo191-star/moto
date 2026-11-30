.class Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd$1;
.super Ljava/lang/Object;
.source "NanFollowupReceivedInd.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;
    .registers 2

    .line 50
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;-><init>()V

    .line 51
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 47
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;
    .registers 2

    .line 56
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 47
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanFollowupReceivedInd;

    move-result-object p0

    return-object p0
.end method
