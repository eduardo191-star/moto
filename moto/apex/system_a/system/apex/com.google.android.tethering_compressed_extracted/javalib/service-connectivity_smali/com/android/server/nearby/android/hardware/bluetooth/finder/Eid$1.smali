.class Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid$1;
.super Ljava/lang/Object;
.source "Eid.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;
    .registers 2

    .line 18
    new-instance p0, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    invoke-direct {p0}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;-><init>()V

    .line 19
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 15
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;
    .registers 2

    .line 24
    new-array p0, p1, [Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 15
    invoke-virtual {p0, p1}, Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid$1;->newArray(I)[Lcom/android/server/nearby/android/hardware/bluetooth/finder/Eid;

    move-result-object p0

    return-object p0
.end method
