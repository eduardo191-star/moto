.class Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel$1;
.super Ljava/lang/Object;
.source "DnsHealthEventParcel.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;
    .registers 2

    .line 19
    new-instance p0, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;

    invoke-direct {p0}, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;-><init>()V

    .line 20
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 16
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;
    .registers 2

    .line 25
    new-array p0, p1, [Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 16
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel$1;->newArray(I)[Landroid/net/connectivity/android/net/resolv/aidl/DnsHealthEventParcel;

    move-result-object p0

    return-object p0
.end method
