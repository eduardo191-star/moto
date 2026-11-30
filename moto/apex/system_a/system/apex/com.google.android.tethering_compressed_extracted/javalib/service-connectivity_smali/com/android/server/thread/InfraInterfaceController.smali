.class public Lcom/android/server/thread/InfraInterfaceController;
.super Ljava/lang/Object;
.source "InfraInterfaceController.java"


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 44
    const-string v0, "service-thread-jni"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static native nativeCreateFilteredIcmp6Socket()I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method


# virtual methods
.method public createIcmp6Socket(Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    .registers 6

    .line 57
    invoke-static {}, Lcom/android/server/thread/InfraInterfaceController;->nativeCreateFilteredIcmp6Socket()I

    move-result p0

    invoke-static {p0}, Landroid/os/ParcelFileDescriptor;->adoptFd(I)Landroid/os/ParcelFileDescriptor;

    move-result-object p0

    .line 58
    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    .line 60
    :try_start_c
    sget v1, Landroid/system/OsConstants;->IPPROTO_RAW:I

    sget v2, Landroid/system/OsConstants;->IPV6_CHECKSUM:I

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 61
    sget v1, Landroid/system/OsConstants;->IPPROTO_IPV6:I

    sget v2, Landroid/system/OsConstants;->IPV6_RECVPKTINFO:I

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 62
    sget v2, Landroid/system/OsConstants;->IPV6_RECVHOPLIMIT:I

    invoke-static {v0, v1, v2, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 63
    sget v2, Landroid/system/OsConstants;->IPV6_UNICAST_HOPS:I

    const/16 v3, 0xff

    invoke-static {v0, v1, v2, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 64
    sget v2, Landroid/system/OsConstants;->IPV6_MULTICAST_HOPS:I

    invoke-static {v0, v1, v2, v3}, Landroid/system/Os;->setsockoptInt(Ljava/io/FileDescriptor;III)V

    .line 65
    invoke-static {v0, p1}, Landroid/net/util/SocketUtils;->bindSocketToInterface(Ljava/io/FileDescriptor;Ljava/lang/String;)V
    :try_end_30
    .catch Landroid/system/ErrnoException; {:try_start_c .. :try_end_30} :catch_31

    return-object p0

    :catch_31
    move-exception p0

    .line 67
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Failed to setsockopt for the ICMPv6 socket"

    invoke-direct {p1, v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method
