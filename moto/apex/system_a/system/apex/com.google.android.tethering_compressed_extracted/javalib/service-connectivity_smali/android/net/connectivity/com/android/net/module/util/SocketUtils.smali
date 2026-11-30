.class public abstract Landroid/net/connectivity/com/android/net/module/util/SocketUtils;
.super Ljava/lang/Object;
.source "SocketUtils.java"


# direct methods
.method public static closeSocketQuietly(Ljava/io/FileDescriptor;)V
    .registers 1

    .line 57
    :try_start_0
    invoke-static {p0}, Landroid/net/util/SocketUtils;->closeSocket(Ljava/io/FileDescriptor;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_3} :catch_3

    :catch_3
    return-void
.end method

.method public static makeNetlinkSocketAddress(II)Ljava/net/SocketAddress;
    .registers 3

    .line 49
    new-instance v0, Landroid/system/NetlinkSocketAddress;

    invoke-direct {v0, p0, p1}, Landroid/system/NetlinkSocketAddress;-><init>(II)V

    return-object v0
.end method
