.class Landroid/net/connectivity/android/net/NativeNetworkConfig$1;
.super Ljava/lang/Object;
.source "NativeNetworkConfig.java"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/NativeNetworkConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/NativeNetworkConfig;
    .registers 2

    .line 58
    invoke-static {p1}, Landroid/net/connectivity/android/net/NativeNetworkConfig;->-$$Nest$sminternalCreateFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 2

    .line 55
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/NativeNetworkConfig$1;->createFromParcel(Landroid/os/Parcel;)Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/net/connectivity/android/net/NativeNetworkConfig;
    .registers 2

    .line 62
    new-array p0, p1, [Landroid/net/connectivity/android/net/NativeNetworkConfig;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .registers 2

    .line 55
    invoke-virtual {p0, p1}, Landroid/net/connectivity/android/net/NativeNetworkConfig$1;->newArray(I)[Landroid/net/connectivity/android/net/NativeNetworkConfig;

    move-result-object p0

    return-object p0
.end method
