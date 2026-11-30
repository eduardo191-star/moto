.class public Landroid/net/connectivity/com/android/server/IpSecXfrmController;
.super Ljava/lang/Object;
.source "IpSecXfrmController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "IpSecXfrmController"


# instance fields
.field private final mDependencies:Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;

.field private mNetlinkSocket:Ljava/io/FileDescriptor;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 2

    .line 74
    new-instance v0, Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;-><init>()V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;-><init>(Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;)V
    .registers 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mDependencies:Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;

    return-void
.end method

.method private static logD(Ljava/lang/String;)V
    .registers 2

    .line 198
    sget-object v0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static logV(Ljava/lang/String;)V
    .registers 1

    .line 0
    return-void
.end method

.method private sendRequestAndGetResponse(Ljava/lang/String;[B)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;
    .registers 6

    .line 141
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->openNetlinkSocketIfNeeded()V

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":  send request "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " bytes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->logD(Ljava/lang/String;)V

    .line 144
    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->dumpHexString([B)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->logV(Ljava/lang/String;)V

    .line 145
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mDependencies:Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mNetlinkSocket:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v2, p2}, Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;->sendMessage(Ljava/io/FileDescriptor;[B)V

    .line 147
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mDependencies:Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mNetlinkSocket:Ljava/io/FileDescriptor;

    invoke-virtual {p2, p0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;->recvMessage(Ljava/io/FileDescriptor;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 148
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": receive response "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->logD(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    invoke-static {p2, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/HexDump;->dumpHexString([BII)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->logV(Ljava/lang/String;)V

    const/4 p2, 0x6

    .line 151
    invoke-static {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->parse(Ljava/nio/ByteBuffer;I)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object p0

    if-eqz p0, :cond_83

    .line 156
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p2

    iget-short p2, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/4 v0, 0x2

    if-eq p2, v0, :cond_75

    return-object p0

    .line 158
    :cond_75
    check-cast p0, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;

    .line 159
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkErrorMessage;->getNlMsgError()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;

    move-result-object p0

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgErr;->error:I

    .line 160
    new-instance p2, Landroid/system/ErrnoException;

    invoke-direct {p2, p1, p0}, Landroid/system/ErrnoException;-><init>(Ljava/lang/String;I)V

    throw p2

    .line 153
    :cond_83
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Fail to parse the response message"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public declared-synchronized getNetlinkSocket()Ljava/io/FileDescriptor;
    .registers 2

    monitor-enter p0

    .line 102
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mNetlinkSocket:Ljava/io/FileDescriptor;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public declared-synchronized ipSecGetSa(Ljava/net/InetAddress;J)Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;
    .registers 8

    const-string v0, "Failed to parse the response "

    const-string v1, "unexpected response type "

    const-string v2, "ipSecGetSa: destAddress="

    monitor-enter p0

    .line 171
    :try_start_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " spi="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->logD(Ljava/lang/String;)V

    const/16 v2, 0x32

    .line 174
    invoke-static {p1, p2, p3, v2}, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkGetSaMessage;->newXfrmNetlinkGetSaMessage(Ljava/net/InetAddress;JS)[B

    move-result-object p1
    :try_end_24
    .catchall {:try_start_7 .. :try_end_24} :catchall_38

    .line 177
    :try_start_24
    const-string p2, "ipSecGetSa"

    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->sendRequestAndGetResponse(Ljava/lang/String;[B)Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;

    move-result-object p1

    .line 179
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkMessage;->getHeader()Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;

    move-result-object p2

    iget-short p2, p2, Landroid/net/connectivity/com/android/net/module/util/netlink/StructNlMsgHdr;->nlmsg_type:S

    const/16 p3, 0x10

    if-ne p2, p3, :cond_3c

    .line 184
    check-cast p1, Landroid/net/connectivity/com/android/net/module/util/netlink/xfrm/XfrmNetlinkNewSaMessage;
    :try_end_36
    .catch Ljava/lang/IllegalArgumentException; {:try_start_24 .. :try_end_36} :catch_3a
    .catchall {:try_start_24 .. :try_end_36} :catchall_38

    monitor-exit p0

    return-object p1

    :catchall_38
    move-exception p1

    goto :goto_60

    :catch_3a
    move-exception p1

    goto :goto_4e

    .line 181
    :cond_3c
    :try_start_3c
    new-instance p1, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4e
    .catch Ljava/lang/IllegalArgumentException; {:try_start_3c .. :try_end_4e} :catch_3a
    .catchall {:try_start_3c .. :try_end_4e} :catchall_38

    .line 187
    :goto_4e
    :try_start_4e
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :goto_60
    monitor-exit p0
    :try_end_61
    .catchall {:try_start_4e .. :try_end_61} :catchall_38

    throw p1
.end method

.method public declared-synchronized openNetlinkSocketIfNeeded()V
    .registers 2

    monitor-enter p0

    .line 83
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mNetlinkSocket:Ljava/io/FileDescriptor;

    if-nez v0, :cond_10

    .line 84
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mDependencies:Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/IpSecXfrmController$Dependencies;->newNetlinkSocket()Ljava/io/FileDescriptor;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/IpSecXfrmController;->mNetlinkSocket:Ljava/io/FileDescriptor;
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    goto :goto_10

    :catchall_e
    move-exception v0

    goto :goto_12

    .line 86
    :cond_10
    :goto_10
    monitor-exit p0

    return-void

    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_e

    throw v0
.end method
