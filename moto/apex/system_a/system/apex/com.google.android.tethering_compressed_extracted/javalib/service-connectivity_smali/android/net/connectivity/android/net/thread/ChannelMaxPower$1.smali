.class Landroid/net/connectivity/android/net/thread/ChannelMaxPower$1;
.super Ljava/lang/Object;
.source "ChannelMaxPower.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/thread/ChannelMaxPower;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/thread/ChannelMaxPower;
    .registers 2

    .line 23
    new-instance p0, Landroid/net/connectivity/android/net/thread/ChannelMaxPower;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/thread/ChannelMaxPower;-><init>()V

    .line 24
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/thread/ChannelMaxPower;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/thread/ChannelMaxPower$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/thread/ChannelMaxPower;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/android/net/thread/ChannelMaxPower;
    .registers 2

    .line 29
    new-array p0, p1, [Landroid/net/connectivity/android/net/thread/ChannelMaxPower;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 20
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/thread/ChannelMaxPower$1;->newArray(I)[Landroid/net/connectivity/android/net/thread/ChannelMaxPower;

    move-result-object p0

    return-object p0
.end method
