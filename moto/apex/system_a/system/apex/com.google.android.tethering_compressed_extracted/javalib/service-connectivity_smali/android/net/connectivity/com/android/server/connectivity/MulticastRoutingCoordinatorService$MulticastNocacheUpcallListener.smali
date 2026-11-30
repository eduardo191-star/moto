.class final Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;
.super Landroid/net/connectivity/com/android/net/module/util/PacketReader;
.source "MulticastRoutingCoordinatorService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "MulticastNocacheUpcallListener"
.end annotation


# instance fields
.field private final mFd:Ljava/io/FileDescriptor;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;


# direct methods
.method public constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;Landroid/os/Handler;Ljava/io/FileDescriptor;)V
    .registers 4

    .line 743
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;

    .line 744
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/PacketReader;-><init>(Landroid/os/Handler;)V

    .line 745
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;->mFd:Ljava/io/FileDescriptor;

    return-void
.end method


# virtual methods
.method protected createFd()Ljava/io/FileDescriptor;
    .registers 1

    .line 750
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;->mFd:Ljava/io/FileDescriptor;

    return-object p0
.end method

.method protected bridge synthetic handlePacket(Ljava/lang/Object;I)V
    .registers 3

    .line 740
    check-cast p1, [B

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;->handlePacket([BI)V

    return-void
.end method

.method protected handlePacket([BI)V
    .registers 4

    .line 755
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 756
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->parse(Ljava/nio/ByteBuffer;)Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;

    move-result-object p1

    .line 757
    iget-byte p2, p1, Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;->msgType:B

    const/4 v0, 0x1

    if-eq p2, v0, :cond_e

    return-void

    .line 760
    :cond_e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService$MulticastNocacheUpcallListener;->this$0:Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;->handleMulticastNocacheUpcall(Landroid/net/connectivity/com/android/net/module/util/structs/StructMrt6Msg;)V

    return-void
.end method
