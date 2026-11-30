.class Lcom/android/wifi/x/android/hardware/wifi/TwtSession$1;
.super Ljava/lang/Object;
.source "TwtSession.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/TwtSession;
    .registers 2

    .line 46
    new-instance p0, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;

    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;-><init>()V

    .line 47
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/TwtSession;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/TwtSession$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/hardware/wifi/TwtSession;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/TwtSession;
    .registers 2

    .line 52
    new-array p0, p1, [Lcom/android/wifi/x/android/hardware/wifi/TwtSession;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 43
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/TwtSession$1;->newArray(I)[Lcom/android/wifi/x/android/hardware/wifi/TwtSession;

    move-result-object p0

    return-object p0
.end method
