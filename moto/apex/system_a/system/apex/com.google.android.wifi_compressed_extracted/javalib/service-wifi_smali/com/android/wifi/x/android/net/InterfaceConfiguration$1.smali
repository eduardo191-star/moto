.class Lcom/android/wifi/x/android/net/InterfaceConfiguration$1;
.super Ljava/lang/Object;
.source "InterfaceConfiguration.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;
    .registers 6

    .line 167
    new-instance p0, Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;-><init>()V

    .line 168
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->-$$Nest$fputmHwAddr(Lcom/android/wifi/x/android/net/InterfaceConfiguration;Ljava/lang/String;)V

    .line 169
    invoke-virtual {p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1d

    const/4 v0, 0x0

    .line 170
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/LinkAddress;

    invoke-static {p0, v0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->-$$Nest$fputmAddr(Lcom/android/wifi/x/android/net/InterfaceConfiguration;Landroid/net/LinkAddress;)V

    .line 172
    :cond_1d
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    const/4 v1, 0x0

    :goto_22
    if-ge v1, v0, :cond_32

    .line 174
    invoke-static {p0}, Lcom/android/wifi/x/android/net/InterfaceConfiguration;->-$$Nest$fgetmFlags(Lcom/android/wifi/x/android/net/InterfaceConfiguration;)Ljava/util/HashSet;

    move-result-object v2

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_22

    :cond_32
    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 165
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/InterfaceConfiguration$1;->createFromParcel(Landroid/os/Parcel;)Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Lcom/android/wifi/x/android/net/InterfaceConfiguration;
    .registers 2

    .line 180
    new-array p0, p1, [Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 165
    invoke-virtual {p0, p1}, Lcom/android/wifi/x/android/net/InterfaceConfiguration$1;->newArray(I)[Lcom/android/wifi/x/android/net/InterfaceConfiguration;

    move-result-object p0

    return-object p0
.end method
