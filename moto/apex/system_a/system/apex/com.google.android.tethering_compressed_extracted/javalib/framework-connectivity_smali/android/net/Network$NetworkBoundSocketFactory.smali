.class Landroid/net/Network$NetworkBoundSocketFactory;
.super Ljavax/net/SocketFactory;
.source "Network.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/Network;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkBoundSocketFactory"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/net/Network;


# direct methods
.method private constructor blacklist <init>(Landroid/net/Network;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 208
    iput-object p1, p0, Landroid/net/Network$NetworkBoundSocketFactory;->this$0:Landroid/net/Network;

    invoke-direct {p0}, Ljavax/net/SocketFactory;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/Network;Landroid/net/Network-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/net/Network$NetworkBoundSocketFactory;-><init>(Landroid/net/Network;)V

    return-void
.end method

.method private greylist-max-o connectToHost(Ljava/lang/String;ILjava/net/SocketAddress;)Ljava/net/Socket;
    .registers 10
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "localAddress"    # Ljava/net/SocketAddress;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    iget-object v0, p0, Landroid/net/Network$NetworkBoundSocketFactory;->this$0:Landroid/net/Network;

    invoke-virtual {v0, p1}, Landroid/net/Network;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    .line 214
    .local v0, "hostAddresses":[Ljava/net/InetAddress;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    array-length v2, v0

    if-ge v1, v2, :cond_38

    .line 216
    :try_start_a
    invoke-virtual {p0}, Landroid/net/Network$NetworkBoundSocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v2
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_e} :catch_2e

    .line 217
    .local v2, "socket":Ljava/net/Socket;
    const/4 v3, 0x1

    .line 219
    .local v3, "failed":Z
    if-eqz p3, :cond_14

    :try_start_11
    invoke-virtual {v2, p3}, Ljava/net/Socket;->bind(Ljava/net/SocketAddress;)V

    .line 220
    :cond_14
    new-instance v4, Ljava/net/InetSocketAddress;

    aget-object v5, v0, v1

    invoke-direct {v4, v5, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v2, v4}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;)V
    :try_end_1e
    .catchall {:try_start_11 .. :try_end_1e} :catchall_26

    .line 221
    const/4 v3, 0x0

    .line 222
    nop

    .line 224
    if-eqz v3, :cond_25

    :try_start_22
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 222
    :cond_25
    return-object v2

    .line 224
    :catchall_26
    move-exception v4

    if-eqz v3, :cond_2c

    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 225
    :cond_2c
    nop

    .end local v0    # "hostAddresses":[Ljava/net/InetAddress;
    .end local v1    # "i":I
    .end local p0    # "this":Landroid/net/Network$NetworkBoundSocketFactory;
    .end local p1    # "host":Ljava/lang/String;
    .end local p2    # "port":I
    .end local p3    # "localAddress":Ljava/net/SocketAddress;
    throw v4
    :try_end_2e
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_2e} :catch_2e

    .line 226
    .end local v2    # "socket":Ljava/net/Socket;
    .end local v3    # "failed":Z
    .restart local v0    # "hostAddresses":[Ljava/net/InetAddress;
    .restart local v1    # "i":I
    .restart local p0    # "this":Landroid/net/Network$NetworkBoundSocketFactory;
    .restart local p1    # "host":Ljava/lang/String;
    .restart local p2    # "port":I
    .restart local p3    # "localAddress":Ljava/net/SocketAddress;
    :catch_2e
    move-exception v2

    .line 227
    .local v2, "e":Ljava/io/IOException;
    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    if-eq v1, v3, :cond_37

    .line 214
    .end local v2    # "e":Ljava/io/IOException;
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    .line 227
    .restart local v2    # "e":Ljava/io/IOException;
    :cond_37
    throw v2

    .line 230
    .end local v1    # "i":I
    .end local v2    # "e":Ljava/io/IOException;
    :cond_38
    new-instance v1, Ljava/net/UnknownHostException;

    invoke-direct {v1, p1}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public whitelist test-api createSocket()Ljava/net/Socket;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    new-instance v0, Ljava/net/Socket;

    invoke-direct {v0}, Ljava/net/Socket;-><init>()V

    .line 275
    .local v0, "socket":Ljava/net/Socket;
    const/4 v1, 0x1

    .line 277
    .local v1, "failed":Z
    :try_start_6
    iget-object v2, p0, Landroid/net/Network$NetworkBoundSocketFactory;->this$0:Landroid/net/Network;

    invoke-virtual {v2, v0}, Landroid/net/Network;->bindSocket(Ljava/net/Socket;)V
    :try_end_b
    .catchall {:try_start_6 .. :try_end_b} :catchall_12

    .line 278
    const/4 v1, 0x0

    .line 280
    if-eqz v1, :cond_11

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 282
    :cond_11
    return-object v0

    .line 280
    :catchall_12
    move-exception v2

    if-eqz v1, :cond_18

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 281
    :cond_18
    throw v2
.end method

.method public whitelist test-api createSocket(Ljava/lang/String;I)Ljava/net/Socket;
    .registers 4
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 269
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/net/Network$NetworkBoundSocketFactory;->connectToHost(Ljava/lang/String;ILjava/net/SocketAddress;)Ljava/net/Socket;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api createSocket(Ljava/lang/String;ILjava/net/InetAddress;I)Ljava/net/Socket;
    .registers 6
    .param p1, "host"    # Ljava/lang/String;
    .param p2, "port"    # I
    .param p3, "localHost"    # Ljava/net/InetAddress;
    .param p4, "localPort"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    new-instance v0, Ljava/net/InetSocketAddress;

    invoke-direct {v0, p3, p4}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-direct {p0, p1, p2, v0}, Landroid/net/Network$NetworkBoundSocketFactory;->connectToHost(Ljava/lang/String;ILjava/net/SocketAddress;)Ljava/net/Socket;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api createSocket(Ljava/net/InetAddress;I)Ljava/net/Socket;
    .registers 6
    .param p1, "host"    # Ljava/net/InetAddress;
    .param p2, "port"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    invoke-virtual {p0}, Landroid/net/Network$NetworkBoundSocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    .line 257
    .local v0, "socket":Ljava/net/Socket;
    const/4 v1, 0x1

    .line 259
    .local v1, "failed":Z
    :try_start_5
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;)V
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_14

    .line 260
    const/4 v1, 0x0

    .line 262
    if-eqz v1, :cond_13

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 264
    :cond_13
    return-object v0

    .line 262
    :catchall_14
    move-exception v2

    if-eqz v1, :cond_1a

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 263
    :cond_1a
    throw v2
.end method

.method public whitelist test-api createSocket(Ljava/net/InetAddress;ILjava/net/InetAddress;I)Ljava/net/Socket;
    .registers 8
    .param p1, "address"    # Ljava/net/InetAddress;
    .param p2, "port"    # I
    .param p3, "localAddress"    # Ljava/net/InetAddress;
    .param p4, "localPort"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    invoke-virtual {p0}, Landroid/net/Network$NetworkBoundSocketFactory;->createSocket()Ljava/net/Socket;

    move-result-object v0

    .line 243
    .local v0, "socket":Ljava/net/Socket;
    const/4 v1, 0x1

    .line 245
    .local v1, "failed":Z
    :try_start_5
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p3, p4}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Ljava/net/Socket;->bind(Ljava/net/SocketAddress;)V

    .line 246
    new-instance v2, Ljava/net/InetSocketAddress;

    invoke-direct {v2, p1, p2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    invoke-virtual {v0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;)V
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_1c

    .line 247
    const/4 v1, 0x0

    .line 249
    if-eqz v1, :cond_1b

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 251
    :cond_1b
    return-object v0

    .line 249
    :catchall_1c
    move-exception v2

    if-eqz v1, :cond_22

    invoke-static {v0}, Llibcore/io/IoUtils;->closeQuietly(Ljava/net/Socket;)V

    .line 250
    :cond_22
    throw v2
.end method
