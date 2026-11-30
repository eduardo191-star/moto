.class final Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;
.super Ljava/lang/Object;
.source "PrivateAddressCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Ipv4PrefixRequest"
.end annotation


# instance fields
.field private final mRequest:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V
    .registers 2

    .line 416
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 417
    iput-object p1, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;->mRequest:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p0, 0x1

    return p0

    .line 427
    :cond_4
    instance-of v0, p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return p0

    .line 428
    :cond_a
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;->mRequest:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    .line 429
    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;->mRequest:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    invoke-interface {p1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    .line 428
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public getRequest()Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;
    .registers 1

    .line 421
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;->mRequest:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    return-object p0
.end method

.method public hashCode()I
    .registers 1

    .line 434
    iget-object p0, p0, Landroid/net/connectivity/com/android/net/module/util/PrivateAddressCoordinator$Ipv4PrefixRequest;->mRequest:Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
