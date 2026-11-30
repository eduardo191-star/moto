.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$1;
.super Ljava/lang/Object;
.source "MdnsSearchOptions.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
    .registers 11

    .line 57
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    .line 58
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v1

    .line 59
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne p0, v4, :cond_15

    move p0, v3

    move v3, v4

    goto :goto_16

    :cond_15
    move p0, v3

    :goto_16
    const/4 v5, 0x0

    .line 61
    invoke-virtual {p1, v5}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v5

    check-cast v5, Landroid/net/Network;

    move v6, v4

    move-object v4, v5

    .line 62
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    move v7, v6

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 64
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    if-ne v8, v7, :cond_2f

    goto :goto_30

    :cond_2f
    move v7, p0

    .line 65
    :goto_30
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v8

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;-><init>(Ljava/util/List;IZLandroid/net/Network;ILjava/lang/String;ZI)V

    return-object v0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 54
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
    .registers 2

    .line 70
    new-array p0, p1, [Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 54
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions$1;->newArray(I)[Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    move-result-object p0

    return-object p0
.end method
