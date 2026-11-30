.class public Ljava/net/MulticastSocket;
.super Ljava/net/DatagramSocket;
.source "MulticastSocket.java"


# static fields
.field private static blacklist options:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/net/SocketOption<",
            "*>;>;"
        }
    .end annotation
.end field

.field private static blacklist optionsSet:Z


# instance fields
.field private greylist-max-o infAddress:Ljava/net/InetAddress;

.field private greylist-max-o infLock:Ljava/lang/Object;

.field private greylist-max-o interfaceSet:Z

.field private greylist-max-o ttlLock:Ljava/lang/Object;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 721
    const/4 v0, 0x0

    sput-boolean v0, Ljava/net/MulticastSocket;->optionsSet:Z

    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/net/InetSocketAddress;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-direct {p0, v0}, Ljava/net/MulticastSocket;-><init>(Ljava/net/SocketAddress;)V

    .line 117
    return-void
.end method

.method public constructor whitelist test-api <init>(I)V
    .registers 3
    .param p1, "port"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-direct {v0, p1}, Ljava/net/InetSocketAddress;-><init>(I)V

    invoke-direct {p0, v0}, Ljava/net/MulticastSocket;-><init>(Ljava/net/SocketAddress;)V

    .line 142
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/net/SocketAddress;)V
    .registers 4
    .param p1, "bindaddr"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/net/DatagramSocket;-><init>(Ljava/net/SocketAddress;)V

    .line 190
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Ljava/net/MulticastSocket;->ttlLock:Ljava/lang/Object;

    .line 196
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Ljava/net/MulticastSocket;->infLock:Ljava/lang/Object;

    .line 201
    iput-object v0, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;

    .line 173
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/net/DatagramSocket;->setReuseAddress(Z)V

    .line 175
    if-eqz p1, :cond_32

    .line 177
    :try_start_1a
    invoke-virtual {p0, p1}, Ljava/net/DatagramSocket;->bind(Ljava/net/SocketAddress;)V
    :try_end_1d
    .catchall {:try_start_1a .. :try_end_1d} :catchall_27

    .line 179
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isBound()Z

    move-result v0

    if-nez v0, :cond_32

    .line 180
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->close()V

    goto :goto_32

    .line 179
    :catchall_27
    move-exception v0

    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isBound()Z

    move-result v1

    if-nez v1, :cond_31

    .line 180
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->close()V

    .line 182
    :cond_31
    throw v0

    .line 184
    :cond_32
    :goto_32
    return-void
.end method


# virtual methods
.method public whitelist test-api getInterface()Ljava/net/InetAddress;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .line 499
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_56

    .line 502
    iget-object v0, p0, Ljava/net/MulticastSocket;->infLock:Ljava/lang/Object;

    monitor-enter v0

    .line 503
    nop

    .line 504
    :try_start_a
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    const/16 v2, 0x10

    invoke-interface {v1, v2}, Ljava/net/SocketOptions;->getOption(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/net/InetAddress;

    .line 510
    .local v1, "ia":Ljava/net/InetAddress;
    iget-object v2, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;

    if-nez v2, :cond_1e

    .line 511
    monitor-exit v0

    return-object v1

    .line 545
    .end local v1    # "ia":Ljava/net/InetAddress;
    :catchall_1c
    move-exception v1

    goto :goto_54

    .line 517
    .restart local v1    # "ia":Ljava/net/InetAddress;
    :cond_1e
    iget-object v2, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;

    invoke-virtual {v1, v2}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 518
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_a .. :try_end_27} :catchall_1c

    return-object v1

    .line 527
    :cond_28
    :try_start_28
    invoke-static {v1}, Ljava/net/NetworkInterface;->getByInetAddress(Ljava/net/InetAddress;)Ljava/net/NetworkInterface;

    move-result-object v2

    .line 528
    .local v2, "ni":Ljava/net/NetworkInterface;
    invoke-virtual {v2}, Ljava/net/NetworkInterface;->getInetAddresses()Ljava/util/Enumeration;

    move-result-object v3

    .line 529
    .local v3, "addrs":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/InetAddress;>;"
    :goto_30
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_4c

    .line 530
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    .line 531
    .local v4, "addr":Ljava/net/InetAddress;
    iget-object v5, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;

    invoke-virtual {v4, v5}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4a

    .line 532
    iget-object v5, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_46} :catch_48
    .catchall {:try_start_28 .. :try_end_46} :catchall_1c

    :try_start_46
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_1c

    return-object v5

    .line 542
    .end local v2    # "ni":Ljava/net/NetworkInterface;
    .end local v3    # "addrs":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/InetAddress;>;"
    .end local v4    # "addr":Ljava/net/InetAddress;
    :catch_48
    move-exception v2

    goto :goto_51

    .line 531
    .restart local v2    # "ni":Ljava/net/NetworkInterface;
    .restart local v3    # "addrs":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/InetAddress;>;"
    .restart local v4    # "addr":Ljava/net/InetAddress;
    :cond_4a
    nop

    .line 534
    .end local v4    # "addr":Ljava/net/InetAddress;
    goto :goto_30

    .line 540
    :cond_4c
    const/4 v4, 0x0

    :try_start_4d
    iput-object v4, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;
    :try_end_4f
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_4f} :catch_48
    .catchall {:try_start_4d .. :try_end_4f} :catchall_1c

    .line 541
    :try_start_4f
    monitor-exit v0

    return-object v1

    .line 542
    .end local v2    # "ni":Ljava/net/NetworkInterface;
    .end local v3    # "addrs":Ljava/util/Enumeration;, "Ljava/util/Enumeration<Ljava/net/InetAddress;>;"
    :goto_51
    nop

    .line 543
    .local v2, "e":Ljava/lang/Exception;
    monitor-exit v0

    return-object v1

    .line 545
    .end local v1    # "ia":Ljava/net/InetAddress;
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_54
    monitor-exit v0
    :try_end_55
    .catchall {:try_start_4f .. :try_end_55} :catchall_1c

    throw v1

    .line 500
    :cond_56
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getLoopbackMode()Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .line 618
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Ljava/net/SocketOptions;->getOption(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public whitelist test-api getNetworkInterface()Ljava/net/NetworkInterface;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .line 580
    nop

    .line 581
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    const/16 v1, 0x1f

    invoke-interface {v0, v1}, Ljava/net/SocketOptions;->getOption(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 582
    .local v0, "niIndex":Ljava/lang/Integer;
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_29

    .line 583
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/net/InetAddress;

    .line 584
    .local v1, "addrs":[Ljava/net/InetAddress;
    invoke-static {}, Ljava/net/InetAddress;->anyLocalAddress()Ljava/net/InetAddress;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 585
    new-instance v2, Ljava/net/NetworkInterface;

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/net/InetAddress;->getHostName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4, v3, v1}, Ljava/net/NetworkInterface;-><init>(Ljava/lang/String;I[Ljava/net/InetAddress;)V

    return-object v2

    .line 587
    .end local v1    # "addrs":[Ljava/net/InetAddress;
    :cond_29
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-static {v1}, Ljava/net/NetworkInterface;->getByIndex(I)Ljava/net/NetworkInterface;

    move-result-object v1

    return-object v1
.end method

.method public whitelist test-api getTTL()B
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 267
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_f

    .line 269
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/DatagramSocketImpl;->getTTL()B

    move-result v0

    return v0

    .line 268
    :cond_f
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api getTimeToLive()I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 281
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_f

    .line 283
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/DatagramSocketImpl;->getTimeToLive()I

    move-result v0

    return v0

    .line 282
    :cond_f
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api joinGroup(Ljava/net/InetAddress;)V
    .registers 5
    .param p1, "mcastaddr"    # Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 306
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_37

    .line 310
    const-string v0, "joinGroup"

    invoke-virtual {p0, p1, v0}, Ljava/net/DatagramSocket;->checkAddress(Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 311
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 312
    .local v0, "security":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_14

    .line 313
    invoke-virtual {v0, p1}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;)V

    .line 316
    :cond_14
    invoke-virtual {p1}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 324
    invoke-static {}, Ljava/net/NetworkInterface;->getDefault()Ljava/net/NetworkInterface;

    move-result-object v1

    .line 326
    .local v1, "defaultInterface":Ljava/net/NetworkInterface;
    iget-boolean v2, p0, Ljava/net/MulticastSocket;->interfaceSet:Z

    if-nez v2, :cond_27

    if-eqz v1, :cond_27

    .line 327
    invoke-virtual {p0, v1}, Ljava/net/MulticastSocket;->setNetworkInterface(Ljava/net/NetworkInterface;)V

    .line 330
    :cond_27
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/net/DatagramSocketImpl;->join(Ljava/net/InetAddress;)V

    .line 331
    return-void

    .line 317
    .end local v1    # "defaultInterface":Ljava/net/NetworkInterface;
    :cond_2f
    new-instance v1, Ljava/net/SocketException;

    const-string v2, "Not a multicast address"

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 307
    .end local v0    # "security":Ljava/lang/SecurityManager;
    :cond_37
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api joinGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    .registers 6
    .param p1, "mcastaddr"    # Ljava/net/SocketAddress;
    .param p2, "netIf"    # Ljava/net/NetworkInterface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 395
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_57

    .line 398
    if-eqz p1, :cond_4f

    instance-of v0, p1, Ljava/net/InetSocketAddress;

    if-eqz v0, :cond_4f

    .line 401
    iget-boolean v0, p0, Ljava/net/DatagramSocket;->oldImpl:Z

    if-nez v0, :cond_49

    .line 404
    move-object v0, p1

    check-cast v0, Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    const-string v1, "joinGroup"

    invoke-virtual {p0, v0, v1}, Ljava/net/DatagramSocket;->checkAddress(Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 405
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 406
    .local v0, "security":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_2c

    .line 407
    move-object v1, p1

    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;)V

    .line 410
    :cond_2c
    move-object v1, p1

    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 414
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/net/DatagramSocketImpl;->joinGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V

    .line 415
    return-void

    .line 411
    :cond_41
    new-instance v1, Ljava/net/SocketException;

    const-string v2, "Not a multicast address"

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 402
    .end local v0    # "security":Ljava/lang/SecurityManager;
    :cond_49
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 399
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported address type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 396
    :cond_57
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api leaveGroup(Ljava/net/InetAddress;)V
    .registers 5
    .param p1, "mcastaddr"    # Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 351
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 355
    const-string v0, "leaveGroup"

    invoke-virtual {p0, p1, v0}, Ljava/net/DatagramSocket;->checkAddress(Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 356
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 357
    .local v0, "security":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_14

    .line 358
    invoke-virtual {v0, p1}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;)V

    .line 361
    :cond_14
    invoke-virtual {p1}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 365
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/net/DatagramSocketImpl;->leave(Ljava/net/InetAddress;)V

    .line 366
    return-void

    .line 362
    :cond_22
    new-instance v1, Ljava/net/SocketException;

    const-string v2, "Not a multicast address"

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 352
    .end local v0    # "security":Ljava/lang/SecurityManager;
    :cond_2a
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api leaveGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V
    .registers 6
    .param p1, "mcastaddr"    # Ljava/net/SocketAddress;
    .param p2, "netIf"    # Ljava/net/NetworkInterface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 442
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_57

    .line 445
    if-eqz p1, :cond_4f

    instance-of v0, p1, Ljava/net/InetSocketAddress;

    if-eqz v0, :cond_4f

    .line 448
    iget-boolean v0, p0, Ljava/net/DatagramSocket;->oldImpl:Z

    if-nez v0, :cond_49

    .line 451
    move-object v0, p1

    check-cast v0, Ljava/net/InetSocketAddress;

    invoke-virtual {v0}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    const-string v1, "leaveGroup"

    invoke-virtual {p0, v0, v1}, Ljava/net/DatagramSocket;->checkAddress(Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 452
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 453
    .local v0, "security":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_2c

    .line 454
    move-object v1, p1

    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;)V

    .line 457
    :cond_2c
    move-object v1, p1

    check-cast v1, Ljava/net/InetSocketAddress;

    invoke-virtual {v1}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object v1

    invoke-virtual {v1}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v1

    if-eqz v1, :cond_41

    .line 461
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/net/DatagramSocketImpl;->leaveGroup(Ljava/net/SocketAddress;Ljava/net/NetworkInterface;)V

    .line 462
    return-void

    .line 458
    :cond_41
    new-instance v1, Ljava/net/SocketException;

    const-string v2, "Not a multicast address"

    invoke-direct {v1, v2}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 449
    .end local v0    # "security":Ljava/lang/SecurityManager;
    :cond_49
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .line 446
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported address type"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 443
    :cond_57
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api send(Ljava/net/DatagramPacket;B)V
    .registers 7
    .param p1, "p"    # Ljava/net/DatagramPacket;
    .param p2, "ttl"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 671
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_a0

    .line 673
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v0

    const-string v1, "send"

    invoke-virtual {p0, v0, v1}, Ljava/net/DatagramSocket;->checkAddress(Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 674
    iget-object v0, p0, Ljava/net/MulticastSocket;->ttlLock:Ljava/lang/Object;

    monitor-enter v0

    .line 675
    :try_start_12
    monitor-enter p1
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_87

    .line 676
    :try_start_13
    iget v1, p0, Ljava/net/DatagramSocket;->connectState:I

    if-nez v1, :cond_41

    .line 680
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v1

    .line 681
    .local v1, "security":Ljava/lang/SecurityManager;
    if-eqz v1, :cond_40

    .line 682
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->isMulticastAddress()Z

    move-result v2

    if-eqz v2, :cond_31

    .line 683
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v1, v2, p2}, Ljava/lang/SecurityManager;->checkMulticast(Ljava/net/InetAddress;B)V

    goto :goto_40

    .line 716
    .end local v1    # "security":Ljava/lang/SecurityManager;
    :catchall_2f
    move-exception v1

    goto :goto_9c

    .line 685
    .restart local v1    # "security":Ljava/lang/SecurityManager;
    :cond_31
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    invoke-virtual {v2}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object v2

    .line 686
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getPort()I

    move-result v3

    .line 685
    invoke-virtual {v1, v2, v3}, Ljava/lang/SecurityManager;->checkConnect(Ljava/lang/String;I)V

    .line 689
    .end local v1    # "security":Ljava/lang/SecurityManager;
    :cond_40
    :goto_40
    goto :goto_64

    .line 691
    :cond_41
    const/4 v1, 0x0

    .line 692
    .local v1, "packetAddress":Ljava/net/InetAddress;
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getAddress()Ljava/net/InetAddress;

    move-result-object v2

    .line 693
    .end local v1    # "packetAddress":Ljava/net/InetAddress;
    .local v2, "packetAddress":Ljava/net/InetAddress;
    if-nez v2, :cond_53

    .line 694
    iget-object v1, p0, Ljava/net/DatagramSocket;->connectedAddress:Ljava/net/InetAddress;

    invoke-virtual {p1, v1}, Ljava/net/DatagramPacket;->setAddress(Ljava/net/InetAddress;)V

    .line 695
    iget v1, p0, Ljava/net/DatagramSocket;->connectedPort:I

    invoke-virtual {p1, v1}, Ljava/net/DatagramPacket;->setPort(I)V

    goto :goto_64

    .line 696
    :cond_53
    iget-object v1, p0, Ljava/net/DatagramSocket;->connectedAddress:Ljava/net/InetAddress;

    invoke-virtual {v2, v1}, Ljava/net/InetAddress;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_94

    .line 697
    invoke-virtual {p1}, Ljava/net/DatagramPacket;->getPort()I

    move-result v1

    iget v3, p0, Ljava/net/DatagramSocket;->connectedPort:I

    nop

    if-ne v1, v3, :cond_94

    .line 702
    .end local v2    # "packetAddress":Ljava/net/InetAddress;
    :goto_64
    invoke-virtual {p0}, Ljava/net/MulticastSocket;->getTTL()B

    move-result v1
    :try_end_68
    .catchall {:try_start_13 .. :try_end_68} :catchall_2f

    .line 704
    .local v1, "dttl":B
    if-eq p2, v1, :cond_74

    .line 706
    :try_start_6a
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/net/DatagramSocketImpl;->setTTL(B)V

    goto :goto_74

    .line 712
    :catchall_72
    move-exception v2

    goto :goto_89

    .line 709
    :cond_74
    :goto_74
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/net/DatagramSocketImpl;->send(Ljava/net/DatagramPacket;)V
    :try_end_7b
    .catchall {:try_start_6a .. :try_end_7b} :catchall_72

    .line 712
    if-eq p2, v1, :cond_84

    .line 713
    :try_start_7d
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/net/DatagramSocketImpl;->setTTL(B)V

    .line 716
    .end local v1    # "dttl":B
    :cond_84
    monitor-exit p1
    :try_end_85
    .catchall {:try_start_7d .. :try_end_85} :catchall_2f

    .line 717
    :try_start_85
    monitor-exit v0
    :try_end_86
    .catchall {:try_start_85 .. :try_end_86} :catchall_87

    .line 718
    return-void

    .line 717
    :catchall_87
    move-exception v1

    goto :goto_9e

    .line 712
    .restart local v1    # "dttl":B
    :goto_89
    if-eq p2, v1, :cond_92

    .line 713
    :try_start_8b
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/net/DatagramSocketImpl;->setTTL(B)V

    .line 715
    :cond_92
    nop

    .end local p0    # "this":Ljava/net/MulticastSocket;
    .end local p1    # "p":Ljava/net/DatagramPacket;
    .end local p2    # "ttl":B
    throw v2

    .line 698
    .end local v1    # "dttl":B
    .restart local v2    # "packetAddress":Ljava/net/InetAddress;
    .restart local p0    # "this":Ljava/net/MulticastSocket;
    .restart local p1    # "p":Ljava/net/DatagramPacket;
    .restart local p2    # "ttl":B
    :cond_94
    new-instance v1, Ljava/lang/SecurityException;

    const-string v3, "connected address and packet address differ"

    invoke-direct {v1, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/net/MulticastSocket;
    .end local p1    # "p":Ljava/net/DatagramPacket;
    .end local p2    # "ttl":B
    throw v1

    .line 716
    .end local v2    # "packetAddress":Ljava/net/InetAddress;
    .restart local p0    # "this":Ljava/net/MulticastSocket;
    .restart local p1    # "p":Ljava/net/DatagramPacket;
    .restart local p2    # "ttl":B
    :goto_9c
    monitor-exit p1
    :try_end_9d
    .catchall {:try_start_8b .. :try_end_9d} :catchall_2f

    .end local p0    # "this":Ljava/net/MulticastSocket;
    .end local p1    # "p":Ljava/net/DatagramPacket;
    .end local p2    # "ttl":B
    :try_start_9d
    throw v1

    .line 717
    .restart local p0    # "this":Ljava/net/MulticastSocket;
    .restart local p1    # "p":Ljava/net/DatagramPacket;
    .restart local p2    # "ttl":B
    :goto_9e
    monitor-exit v0
    :try_end_9f
    .catchall {:try_start_9d .. :try_end_9f} :catchall_87

    throw v1

    .line 672
    :cond_a0
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setInterface(Ljava/net/InetAddress;)V
    .registers 5
    .param p1, "inf"    # Ljava/net/InetAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .line 474
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_21

    .line 477
    const-string v0, "setInterface"

    invoke-virtual {p0, p1, v0}, Ljava/net/DatagramSocket;->checkAddress(Ljava/net/InetAddress;Ljava/lang/String;)V

    .line 478
    iget-object v0, p0, Ljava/net/MulticastSocket;->infLock:Ljava/lang/Object;

    monitor-enter v0

    .line 479
    :try_start_e
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    const/16 v2, 0x10

    invoke-interface {v1, v2, p1}, Ljava/net/SocketOptions;->setOption(ILjava/lang/Object;)V

    .line 480
    iput-object p1, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;

    .line 481
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljava/net/MulticastSocket;->interfaceSet:Z

    .line 482
    monitor-exit v0

    .line 483
    return-void

    .line 482
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_e .. :try_end_20} :catchall_1e

    throw v1

    .line 475
    :cond_21
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setLoopbackMode(Z)V
    .registers 5
    .param p1, "disable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .line 606
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    const/16 v1, 0x12

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/net/SocketOptions;->setOption(ILjava/lang/Object;)V

    .line 607
    return-void
.end method

.method public whitelist test-api setNetworkInterface(Ljava/net/NetworkInterface;)V
    .registers 5
    .param p1, "netIf"    # Ljava/net/NetworkInterface;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/SocketException;
        }
    .end annotation

    .line 561
    iget-object v0, p0, Ljava/net/MulticastSocket;->infLock:Ljava/lang/Object;

    monitor-enter v0

    .line 562
    :try_start_3
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    const/16 v2, 0x1f

    invoke-interface {v1, v2, p1}, Ljava/net/SocketOptions;->setOption(ILjava/lang/Object;)V

    .line 563
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/net/MulticastSocket;->infAddress:Ljava/net/InetAddress;

    .line 564
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljava/net/MulticastSocket;->interfaceSet:Z

    .line 565
    monitor-exit v0

    .line 566
    return-void

    .line 565
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public whitelist test-api setTTL(B)V
    .registers 4
    .param p1, "ttl"    # B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 221
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_e

    .line 223
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/DatagramSocketImpl;->setTTL(B)V

    .line 224
    return-void

    .line 222
    :cond_e
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setTimeToLive(I)V
    .registers 4
    .param p1, "ttl"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 246
    if-ltz p1, :cond_1c

    const/16 v0, 0xff

    if-gt p1, v0, :cond_1c

    .line 249
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->isClosed()Z

    move-result v0

    if-nez v0, :cond_14

    .line 251
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/net/DatagramSocketImpl;->setTimeToLive(I)V

    .line 252
    return-void

    .line 250
    :cond_14
    new-instance v0, Ljava/net/SocketException;

    const-string v1, "Socket is closed"

    invoke-direct {v0, v1}, Ljava/net/SocketException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 247
    :cond_1c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "ttl out of range"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api supportedOptions()Ljava/util/Set;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/net/SocketOption<",
            "*>;>;"
        }
    .end annotation

    .line 725
    const-class v0, Ljava/net/MulticastSocket;

    monitor-enter v0

    .line 726
    :try_start_3
    sget-boolean v1, Ljava/net/MulticastSocket;->optionsSet:Z

    if-eqz v1, :cond_d

    .line 727
    sget-object v1, Ljava/net/MulticastSocket;->options:Ljava/util/Set;

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_b

    return-object v1

    .line 737
    :catchall_b
    move-exception v1

    goto :goto_2b

    .line 730
    :cond_d
    :try_start_d
    invoke-virtual {p0}, Ljava/net/DatagramSocket;->getImpl()Ljava/net/DatagramSocketImpl;

    move-result-object v1

    .line 731
    .local v1, "impl":Ljava/net/DatagramSocketImpl;
    invoke-virtual {v1}, Ljava/net/DatagramSocketImpl;->supportedOptions()Ljava/util/Set;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    sput-object v2, Ljava/net/MulticastSocket;->options:Ljava/util/Set;
    :try_end_1b
    .catch Ljava/net/SocketException; {:try_start_d .. :try_end_1b} :catch_1c
    .catchall {:try_start_d .. :try_end_1b} :catchall_b

    .line 734
    .end local v1    # "impl":Ljava/net/DatagramSocketImpl;
    goto :goto_24

    .line 732
    :catch_1c
    move-exception v1

    nop

    .line 733
    .local v1, "ex":Ljava/net/SocketException;
    :try_start_1e
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    sput-object v2, Ljava/net/MulticastSocket;->options:Ljava/util/Set;

    .line 735
    .end local v1    # "ex":Ljava/net/SocketException;
    :goto_24
    const/4 v1, 0x1

    sput-boolean v1, Ljava/net/MulticastSocket;->optionsSet:Z

    .line 736
    sget-object v1, Ljava/net/MulticastSocket;->options:Ljava/util/Set;

    monitor-exit v0

    return-object v1

    .line 737
    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_1e .. :try_end_2c} :catchall_b

    throw v1
.end method
