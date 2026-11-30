.class public final Landroid/bluetooth/BluetoothServerSocket;
.super Ljava/lang/Object;
.source "BluetoothServerSocket.java"

# interfaces
.implements Ljava/io/Closeable;


# static fields
.field private static final greylist-max-o DBG:Z

.field private static final greylist-max-o TAG:Ljava/lang/String; = "BluetoothServerSocket"


# instance fields
.field private greylist-max-o mChannel:I

.field private greylist-max-o mHandler:Landroid/os/Handler;

.field private greylist-max-o mMessage:I

.field final greylist mSocket:Landroid/bluetooth/BluetoothSocket;

.field private blacklist mSocketCreationLatencyMillis:J

.field private blacklist mSocketCreationTimeMillis:J

.field private blacklist mType:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 78
    const-string v0, "BluetoothServerSocket"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/bluetooth/BluetoothServerSocket;->DBG:Z

    return-void
.end method

.method constructor greylist-max-o <init>(IZZI)V
    .registers 14
    .param p1, "type"    # I
    .param p2, "auth"    # Z
    .param p3, "encrypt"    # Z
    .param p4, "port"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    .line 88
    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    .line 105
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    .line 106
    iput p1, p0, Landroid/bluetooth/BluetoothServerSocket;->mType:I

    .line 107
    iput p4, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    .line 108
    new-instance v0, Landroid/bluetooth/BluetoothSocket;

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v2, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move v7, p4

    invoke-direct/range {v2 .. v8}, Landroid/bluetooth/BluetoothSocket;-><init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    .line 109
    const/4 v0, -0x2

    if-ne p4, v0, :cond_2a

    .line 110
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/bluetooth/BluetoothSocket;->setExcludeSdp(Z)V

    .line 112
    :cond_2a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    .line 113
    return-void
.end method

.method constructor greylist-max-o <init>(IZZIZZ)V
    .registers 20
    .param p1, "type"    # I
    .param p2, "auth"    # Z
    .param p3, "encrypt"    # Z
    .param p4, "port"    # I
    .param p5, "mitm"    # Z
    .param p6, "min16DigitPin"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    move-object v0, p0

    move/from16 v10, p4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    .line 88
    iput-wide v1, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    .line 129
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    .line 130
    move v11, p1

    iput v11, v0, Landroid/bluetooth/BluetoothServerSocket;->mType:I

    .line 131
    iput v10, v0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    .line 132
    new-instance v12, Landroid/bluetooth/BluetoothSocket;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v1, v12

    move v2, p1

    move v3, p2

    move/from16 v4, p3

    move/from16 v6, p4

    move/from16 v8, p5

    move/from16 v9, p6

    invoke-direct/range {v1 .. v9}, Landroid/bluetooth/BluetoothSocket;-><init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;ZZ)V

    iput-object v12, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    .line 133
    const/4 v1, -0x2

    if-ne v10, v1, :cond_34

    .line 134
    iget-object v1, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/bluetooth/BluetoothSocket;->setExcludeSdp(Z)V

    .line 136
    :cond_34
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    sub-long/2addr v1, v3

    iput-wide v1, v0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    .line 137
    return-void
.end method

.method constructor greylist-max-o <init>(IZZLandroid/os/ParcelUuid;)V
    .registers 14
    .param p1, "type"    # I
    .param p2, "auth"    # Z
    .param p3, "encrypt"    # Z
    .param p4, "uuid"    # Landroid/os/ParcelUuid;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    .line 88
    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    .line 151
    iput p1, p0, Landroid/bluetooth/BluetoothServerSocket;->mType:I

    .line 152
    new-instance v0, Landroid/bluetooth/BluetoothSocket;

    const/4 v6, 0x0

    const/4 v7, -0x1

    move-object v2, v0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v8, p4

    invoke-direct/range {v2 .. v8}, Landroid/bluetooth/BluetoothSocket;-><init>(IZZLandroid/bluetooth/BluetoothDevice;ILandroid/os/ParcelUuid;)V

    iput-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    .line 154
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getPort()I

    move-result v0

    iput v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    .line 155
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    sub-long/2addr v0, v2

    iput-wide v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    .line 156
    return-void
.end method


# virtual methods
.method public whitelist accept()Landroid/bluetooth/BluetoothSocket;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 171
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/bluetooth/BluetoothServerSocket;->accept(I)Landroid/bluetooth/BluetoothSocket;

    move-result-object v0

    return-object v0
.end method

.method public whitelist accept(I)Landroid/bluetooth/BluetoothSocket;
    .registers 19
    .param p1, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    move-object/from16 v1, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 188
    .local v14, "socketConnectionTime":J
    const/4 v2, 0x0

    .line 190
    .local v2, "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    :try_start_7
    iget-object v0, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    move/from16 v12, p1

    invoke-virtual {v0, v12}, Landroid/bluetooth/BluetoothSocket;->accept(I)Landroid/bluetooth/BluetoothSocket;

    move-result-object v0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_f} :catch_27

    move-object/from16 v16, v0

    .line 191
    .end local v2    # "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    .local v16, "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    :try_start_11
    iget-object v3, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    iget v4, v1, Landroid/bluetooth/BluetoothServerSocket;->mType:I

    iget v5, v1, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    iget-wide v8, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    iget-wide v10, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    const/4 v7, 0x1

    move-object/from16 v2, v16

    move/from16 v6, p1

    move-wide v12, v14

    invoke-static/range {v2 .. v13}, Landroid/bluetooth/SocketMetrics;->logSocketAccept(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothSocket;IIIIJJJ)V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_24} :catch_25

    .line 201
    return-object v16

    .line 202
    :catch_25
    move-exception v0

    goto :goto_2a

    .end local v16    # "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    .restart local v2    # "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    :catch_27
    move-exception v0

    move-object/from16 v16, v2

    .line 203
    .end local v2    # "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    .local v0, "e":Ljava/io/IOException;
    .restart local v16    # "acceptedSocket":Landroid/bluetooth/BluetoothSocket;
    :goto_2a
    iget-object v3, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    iget v4, v1, Landroid/bluetooth/BluetoothServerSocket;->mType:I

    iget v5, v1, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    iget-wide v8, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationTimeMillis:J

    iget-wide v10, v1, Landroid/bluetooth/BluetoothServerSocket;->mSocketCreationLatencyMillis:J

    const/16 v7, 0x7d0

    move-object/from16 v2, v16

    move/from16 v6, p1

    move-wide v12, v14

    invoke-static/range {v2 .. v13}, Landroid/bluetooth/SocketMetrics;->logSocketAccept(Landroid/bluetooth/BluetoothSocket;Landroid/bluetooth/BluetoothSocket;IIIIJJJ)V

    .line 213
    throw v0
.end method

.method public whitelist test-api close()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 226
    sget-boolean v0, Landroid/bluetooth/BluetoothServerSocket;->DBG:Z

    if-eqz v0, :cond_1e

    const-string v0, "BluetoothServerSocket"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BluetoothServerSocket:close() called. mChannel="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 227
    :cond_1e
    monitor-enter p0

    .line 228
    :try_start_1f
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mHandler:Landroid/os/Handler;

    if-eqz v0, :cond_2e

    .line 229
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mHandler:Landroid/os/Handler;

    iget v1, p0, Landroid/bluetooth/BluetoothServerSocket;->mMessage:I

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 231
    :cond_2e
    monitor-exit p0
    :try_end_2f
    .catchall {:try_start_1f .. :try_end_2f} :catchall_35

    .line 232
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->close()V

    .line 233
    return-void

    .line 231
    :catchall_35
    move-exception v0

    :try_start_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_36 .. :try_end_37} :catchall_35

    throw v0
.end method

.method public greylist-max-o getChannel()I
    .registers 2

    .line 251
    iget v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    return v0
.end method

.method public whitelist getPsm()I
    .registers 2

    .line 264
    iget v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    return v0
.end method

.method greylist-max-o setChannel(I)V
    .registers 4
    .param p1, "newChannel"    # I

    .line 276
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    if-eqz v0, :cond_34

    .line 277
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothSocket;->getPort()I

    move-result v0

    if-eq v0, p1, :cond_34

    .line 278
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The port set is different that the underlying port. mSocket.getPort(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    .line 281
    invoke-virtual {v1}, Landroid/bluetooth/BluetoothSocket;->getPort()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " requested newChannel: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 278
    const-string v1, "BluetoothServerSocket"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    :cond_34
    iput p1, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    .line 287
    return-void
.end method

.method declared-synchronized greylist-max-o setCloseHandler(Landroid/os/Handler;I)V
    .registers 3
    .param p1, "handler"    # Landroid/os/Handler;
    .param p2, "message"    # I

    monitor-enter p0

    .line 237
    :try_start_1
    iput-object p1, p0, Landroid/bluetooth/BluetoothServerSocket;->mHandler:Landroid/os/Handler;

    .line 238
    iput p2, p0, Landroid/bluetooth/BluetoothServerSocket;->mMessage:I
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    .line 239
    monitor-exit p0

    return-void

    .line 236
    .end local p0    # "this":Landroid/bluetooth/BluetoothServerSocket;
    .end local p1    # "handler":Landroid/os/Handler;
    .end local p2    # "message":I
    :catchall_7
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method greylist-max-o setServiceName(Ljava/lang/String;)V
    .registers 3
    .param p1, "serviceName"    # Ljava/lang/String;

    .line 242
    iget-object v0, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v0, p1}, Landroid/bluetooth/BluetoothSocket;->setServiceName(Ljava/lang/String;)V

    .line 243
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 292
    .local v0, "sb":Ljava/lang/StringBuilder;
    const-string v1, "ServerSocket: Type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    iget-object v1, p0, Landroid/bluetooth/BluetoothServerSocket;->mSocket:Landroid/bluetooth/BluetoothSocket;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothSocket;->getConnectionType()I

    move-result v1

    packed-switch v1, :pswitch_data_3c

    goto :goto_2c

    .line 306
    :pswitch_14
    const-string v1, "TYPE_L2CAP_LE"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 307
    goto :goto_2c

    .line 301
    :pswitch_1a
    const-string v1, "TYPE_L2CAP"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 302
    goto :goto_2c

    .line 311
    :pswitch_20
    const-string v1, "TYPE_SCO"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2c

    .line 296
    :pswitch_26
    const-string v1, "TYPE_RFCOMM"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 297
    nop

    .line 315
    :goto_2c
    const-string v1, " Channel: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Landroid/bluetooth/BluetoothServerSocket;->mChannel:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 316
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_26
        :pswitch_20
        :pswitch_1a
        :pswitch_14
    .end packed-switch
.end method
