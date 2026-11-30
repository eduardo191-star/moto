.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry$1;
.super Ljava/lang/Object;
.source "MdnsServiceInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 358
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
    .registers 3

    .line 361
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;-><init>(Landroid/os/Parcel;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo-IA;)V

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 358
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;
    .registers 2

    .line 366
    new-array p0, p1, [Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 358
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry$1;->newArray(I)[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;

    move-result-object p0

    return-object p0
.end method
