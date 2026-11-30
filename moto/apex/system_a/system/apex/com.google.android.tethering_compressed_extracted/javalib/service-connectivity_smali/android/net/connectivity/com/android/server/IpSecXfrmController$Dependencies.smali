.class public Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;
.super Ljava/lang/Object;
.source "IpSecXfrmController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/IpSecXfrmController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public newNetlinkSocket()Ljava/io/FileDescriptor;
    .registers 2

    const/4 p0, 0x6

    const/high16 v0, 0x10000

    .line 111
    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->netlinkSocketForProto(II)Ljava/io/FileDescriptor;

    move-result-object p0

    .line 112
    invoke-static {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->connectToKernel(Ljava/io/FileDescriptor;)V

    return-object p0
.end method

.method public recvMessage(Ljava/io/FileDescriptor;)Ljava/nio/ByteBuffer;
    .registers 4

    const/16 p0, 0x2000

    const-wide/16 v0, 0x1f4

    .line 134
    invoke-static {p1, p0, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->recvMessage(Ljava/io/FileDescriptor;IJ)Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method public sendMessage(Ljava/io/FileDescriptor;[B)V
    .registers 9

    .line 128
    array-length v3, p2

    const-wide/16 v4, 0x1f4

    const/4 v2, 0x0

    move-object v0, p1

    move-object v1, p2

    invoke-static/range {v0 .. v5}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendMessage(Ljava/io/FileDescriptor;[BIIJ)I

    return-void
.end method
