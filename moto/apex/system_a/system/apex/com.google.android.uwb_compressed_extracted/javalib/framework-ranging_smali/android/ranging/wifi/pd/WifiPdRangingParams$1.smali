.class Landroid/ranging/wifi/pd/WifiPdRangingParams$1;
.super Ljava/lang/Object;
.source "WifiPdRangingParams.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/ranging/wifi/pd/WifiPdRangingParams;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/ranging/wifi/pd/WifiPdRangingParams;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 13
    .param p1, "in"    # Landroid/os/Parcel;

    .line 167
    new-instance v0, Landroid/ranging/wifi/pd/WifiPdRangingParams;

    const-class v1, Landroid/net/MacAddress;

    .line 168
    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    const-class v2, Landroid/net/MacAddress;

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/MacAddress;

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 170
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 171
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 172
    invoke-virtual {p1}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 173
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v6

    .line 174
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v7

    .line 175
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v8

    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    const/4 v10, 0x0

    invoke-direct/range {v0 .. v10}, Landroid/ranging/wifi/pd/WifiPdRangingParams;-><init>(Landroid/net/MacAddress;III[BLjava/lang/String;IZILandroid/ranging/wifi/pd/WifiPdRangingParams-IA;)V

    .line 167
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

    .line 164
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$1;->createFromParcel(Landroid/os/Parcel;)Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newArray(I)[Landroid/ranging/wifi/pd/WifiPdRangingParams;
    .registers 3
    .param p1, "size"    # I

    .line 181
    new-array v0, p1, [Landroid/ranging/wifi/pd/WifiPdRangingParams;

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

    .line 164
    invoke-virtual {p0, p1}, Landroid/ranging/wifi/pd/WifiPdRangingParams$1;->newArray(I)[Landroid/ranging/wifi/pd/WifiPdRangingParams;

    move-result-object p1

    return-object p1
.end method
