.class Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd$1;
.super Ljava/lang/Object;
.source "NanDataPathConfirmInd.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;
    .registers 2

    .line 43
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;-><init>()V

    .line 44
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;
    .registers 2

    .line 49
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/NanDataPathConfirmInd;

    move-result-object p0

    return-object p0
.end method
