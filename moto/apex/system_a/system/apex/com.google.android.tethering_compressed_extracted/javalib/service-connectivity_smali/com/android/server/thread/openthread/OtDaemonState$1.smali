.class Lcom/android/server/thread/openthread/OtDaemonState$1;
.super Ljava/lang/Object;
.source "OtDaemonState.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/OtDaemonState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonState;
    .registers 2

    .line 39
    new-instance p0, Lcom/android/server/thread/openthread/OtDaemonState;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/OtDaemonState;-><init>()V

    .line 40
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/OtDaemonState;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/OtDaemonState$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/OtDaemonState;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/thread/openthread/OtDaemonState;
    .registers 2

    .line 45
    new-array p0, p1, [Lcom/android/server/thread/openthread/OtDaemonState;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 36
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/OtDaemonState$1;->newArray(I)[Lcom/android/server/thread/openthread/OtDaemonState;

    move-result-object p0

    return-object p0
.end method
