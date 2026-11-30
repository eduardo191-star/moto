.class Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd$1;
.super Ljava/lang/Object;
.source "NanDataPathScheduleUpdateInd.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;
    .registers 2

    .line 30
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;-><init>()V

    .line 31
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 27
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;
    .registers 2

    .line 36
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 27
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathScheduleUpdateInd;

    move-result-object p0

    return-object p0
.end method
