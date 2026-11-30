.class Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;
.super Ljava/lang/Object;
.source "MdnsSocketProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SocketInfo"
.end annotation


# instance fields
.field final mAddresses:Ljava/util/List;

.field final mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

.field final mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

.field final mTransports:[I


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Ljava/util/List;[ILandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 5

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 364
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocket:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;

    .line 365
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mAddresses:Ljava/util/List;

    .line 366
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mTransports:[I

    .line 367
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketInfo;->mSocketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    return-void
.end method
