.class public abstract Landroid/net/connectivity/com/android/net/module/util/PacketReader;
.super Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;
.source "PacketReader.java"


# direct methods
.method protected constructor <init>(Landroid/os/Handler;)V
    .registers 3

    const/16 v0, 0x800

    .line 37
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/net/module/util/PacketReader;-><init>(Landroid/os/Handler;I)V

    return-void
.end method

.method protected constructor <init>(Landroid/os/Handler;I)V
    .registers 4

    const/16 v0, 0x800

    .line 41
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    new-array p2, p2, [B

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/FdEventsReader;-><init>(Landroid/os/Handler;Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected bridge synthetic readPacket(Ljava/io/FileDescriptor;Ljava/lang/Object;)I
    .registers 3

    .line 32
    check-cast p2, [B

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/PacketReader;->readPacket(Ljava/io/FileDescriptor;[B)I

    move-result p0

    return p0
.end method

.method protected readPacket(Ljava/io/FileDescriptor;[B)I
    .registers 4

    const/4 p0, 0x0

    .line 57
    array-length v0, p2

    invoke-static {p1, p2, p0, v0}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;[BII)I

    move-result p0

    return p0
.end method
