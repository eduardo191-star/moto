.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$1;
.super Ljava/lang/Object;
.source "MdnsServiceInfo.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;
    .registers 16

    .line 53
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    .line 54
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 55
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v2

    .line 56
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v3

    .line 57
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArray()[Ljava/lang/String;

    move-result-object v4

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v6

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v7

    sget-object p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$TextEntry;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 61
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v8

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    const-class p0, Landroid/net/Network;

    .line 63
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object p0

    move-object v10, p0

    check-cast v10, Landroid/net/Network;

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object v11

    .line 65
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v12

    invoke-direct/range {v0 .. v13}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;-><init>(Ljava/lang/String;[Ljava/lang/String;Ljava/util/List;[Ljava/lang/String;ILjava/util/List;Ljava/util/List;Ljava/util/List;ILandroid/net/Network;Ljava/time/Instant;J)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;
    .registers 2

    .line 70
    new-array p0, p1, [Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 49
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo$1;->newArray(I)[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    move-result-object p0

    return-object p0
.end method
