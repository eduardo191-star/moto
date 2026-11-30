.class Landroid/net/connectivity/android/net/EthernetPortState$1;
.super Ljava/lang/Object;
.source "EthernetPortState.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/EthernetPortState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/net/connectivity/android/net/EthernetPortState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 189
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/EthernetPortState;
    .registers 9
    .param p1, "in"    # Landroid/os/Parcel;

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v5

    .line 193
    .local v5, "role":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v6

    .line 194
    .local v6, "state":I
    const-class v0, Landroid/net/connectivity/android/net/EthernetConfiguration;

    .line 195
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 194
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/net/connectivity/android/net/EthernetConfiguration;

    .line 196
    .local v4, "config":Landroid/net/connectivity/android/net/EthernetConfiguration;
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 197
    .local v1, "ifname":Ljava/lang/String;
    const-class v0, Landroid/net/MacAddress;

    .line 198
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 197
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/net/MacAddress;

    .line 199
    .local v2, "hwaddr":Landroid/net/MacAddress;
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 200
    .local v3, "index":I
    new-instance v0, Landroid/net/connectivity/android/net/EthernetPortState;

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/android/net/EthernetPortState;-><init>(Ljava/lang/String;Landroid/net/MacAddress;ILandroid/net/connectivity/android/net/EthernetConfiguration;II)V

    return-object v0
.end method

.method public bridge synthetic whitelist createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 189
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/EthernetPortState$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/EthernetPortState;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/net/connectivity/android/net/EthernetPortState;
    .registers 3
    .param p1, "size"    # I

    .line 206
    new-array v0, p1, [Landroid/net/connectivity/android/net/EthernetPortState;

    return-object v0
.end method

.method public bridge synthetic whitelist newArray(I)[Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 189
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/EthernetPortState$1;->newArray(I)[Landroid/net/connectivity/android/net/EthernetPortState;

    move-result-object p1

    return-object p1
.end method
