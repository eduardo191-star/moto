.class Lcom/android/server/thread/openthread/Ipv6AddressInfo$1;
.super Ljava/lang/Object;
.source "Ipv6AddressInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/openthread/Ipv6AddressInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/Ipv6AddressInfo;
    .registers 2

    .line 32
    new-instance p0, Lcom/android/server/thread/openthread/Ipv6AddressInfo;

    invoke-direct {p0}, Lcom/android/server/thread/openthread/Ipv6AddressInfo;-><init>()V

    .line 33
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/Ipv6AddressInfo;->readFromParcel(Landroid/os/Parcel;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/Ipv6AddressInfo$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/server/thread/openthread/Ipv6AddressInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/server/thread/openthread/Ipv6AddressInfo;
    .registers 2

    .line 38
    new-array p0, p1, [Lcom/android/server/thread/openthread/Ipv6AddressInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 29
    invoke-virtual {p0, p1}, Lcom/android/server/thread/openthread/Ipv6AddressInfo$1;->newArray(I)[Lcom/android/server/thread/openthread/Ipv6AddressInfo;

    move-result-object p0

    return-object p0
.end method
