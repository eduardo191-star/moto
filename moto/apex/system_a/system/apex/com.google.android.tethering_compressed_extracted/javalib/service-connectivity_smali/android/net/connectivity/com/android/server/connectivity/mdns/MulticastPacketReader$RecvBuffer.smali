.class public final Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;
.super Ljava/lang/Object;
.source "MulticastPacketReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RecvBuffer"
.end annotation


# instance fields
.field final data:[B

.field final src:Ljava/net/InetSocketAddress;


# direct methods
.method private constructor <init>([BLjava/net/InetSocketAddress;)V
    .registers 3

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;->data:[B

    .line 60
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;->src:Ljava/net/InetSocketAddress;

    return-void
.end method

.method synthetic constructor <init>([BLjava/net/InetSocketAddress;Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MulticastPacketReader$RecvBuffer;-><init>([BLjava/net/InetSocketAddress;)V

    return-void
.end method
