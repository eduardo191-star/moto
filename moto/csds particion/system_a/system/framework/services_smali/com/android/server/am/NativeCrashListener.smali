.class final Lcom/android/server/am/NativeCrashListener;
.super Ljava/lang/Thread;
.source "NativeCrashListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/NativeCrashListener$NativeCrashReporter;
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field static final DEBUGGERD_SOCKET_PATH:Ljava/lang/String; = "/data/system/ndebugsocket"

.field static final MORE_DEBUG:Z = false

.field static final SOCKET_TIMEOUT_MILLIS:J = 0x2710L

.field static final TAG:Ljava/lang/String; = "NativeCrashListener"


# instance fields
.field final mAm:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/am/ActivityManagerService;)V
    .registers 2
    .param p1, "am"    # Lcom/android/server/am/ActivityManagerService;

    .line 105
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 106
    iput-object p1, p0, Lcom/android/server/am/NativeCrashListener;->mAm:Lcom/android/server/am/ActivityManagerService;

    .line 107
    return-void
.end method

.method static readExactly(Ljava/io/FileDescriptor;[BII)I
    .registers 7
    .param p0, "fd"    # Ljava/io/FileDescriptor;
    .param p1, "buffer"    # [B
    .param p2, "offset"    # I
    .param p3, "numBytes"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/system/ErrnoException;,
            Ljava/io/InterruptedIOException;
        }
    .end annotation

    .line 185
    const/4 v0, 0x0

    .line 186
    .local v0, "totalRead":I
    :goto_1
    if-lez p3, :cond_10

    .line 187
    add-int v1, p2, v0

    invoke-static {p0, p1, v1, p3}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;[BII)I

    move-result v1

    .line 188
    .local v1, "n":I
    if-gtz v1, :cond_d

    .line 192
    const/4 v2, -0x1

    return v2

    .line 194
    :cond_d
    sub-int/2addr p3, v1

    .line 195
    add-int/2addr v0, v1

    .line 196
    .end local v1    # "n":I
    goto :goto_1

    .line 197
    :cond_10
    return v0
.end method

.method static unpackInt([BI)I
    .registers 8
    .param p0, "buf"    # [B
    .param p1, "offset"    # I

    .line 176
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    .line 177
    .local v0, "b0":I
    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    .line 178
    .local v1, "b1":I
    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    .line 179
    .local v2, "b2":I
    add-int/lit8 v3, p1, 0x3

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 180
    .local v3, "b3":I
    shl-int/lit8 v4, v0, 0x18

    shl-int/lit8 v5, v1, 0x10

    or-int/2addr v4, v5

    shl-int/lit8 v5, v2, 0x8

    or-int/2addr v4, v5

    or-int/2addr v4, v3

    return v4
.end method


# virtual methods
.method consumeNativeCrashData(Ljava/io/FileDescriptor;)V
    .registers 19
    .param p1, "fd"    # Ljava/io/FileDescriptor;

    .line 203
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    const/16 v0, 0x1000

    new-array v9, v0, [B

    .line 204
    .local v9, "buf":[B
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    move-object v10, v1

    .line 207
    .local v10, "os":Ljava/io/ByteArrayOutputStream;
    const-wide/16 v0, 0x2710

    :try_start_10
    invoke-static {v0, v1}, Landroid/system/StructTimeval;->fromMillis(J)Landroid/system/StructTimeval;

    move-result-object v0

    move-object v11, v0

    .line 208
    .local v11, "timeout":Landroid/system/StructTimeval;
    sget v0, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v1, Landroid/system/OsConstants;->SO_RCVTIMEO:I

    invoke-static {v8, v0, v1, v11}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 209
    sget v0, Landroid/system/OsConstants;->SOL_SOCKET:I

    sget v1, Landroid/system/OsConstants;->SO_SNDTIMEO:I

    invoke-static {v8, v0, v1, v11}, Landroid/system/Os;->setsockoptTimeval(Ljava/io/FileDescriptor;IILandroid/system/StructTimeval;)V

    .line 221
    const/16 v0, 0x9

    const/4 v1, 0x0

    invoke-static {v8, v9, v1, v0}, Lcom/android/server/am/NativeCrashListener;->readExactly(Ljava/io/FileDescriptor;[BII)I

    move-result v2

    move v12, v2

    .line 222
    .local v12, "headerBytes":I
    if-eq v12, v0, :cond_38

    .line 224
    const-string v0, "NativeCrashListener"

    const-string v1, "Unable to read from debuggerd"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 225
    return-void

    .line 300
    .end local v11    # "timeout":Landroid/system/StructTimeval;
    .end local v12    # "headerBytes":I
    :catch_35
    move-exception v0

    goto/16 :goto_f0

    .line 228
    .restart local v11    # "timeout":Landroid/system/StructTimeval;
    .restart local v12    # "headerBytes":I
    :cond_38
    invoke-static {v9, v1}, Lcom/android/server/am/NativeCrashListener;->unpackInt([BI)I

    move-result v0

    move v13, v0

    .line 229
    .local v13, "pid":I
    const/4 v0, 0x4

    invoke-static {v9, v0}, Lcom/android/server/am/NativeCrashListener;->unpackInt([BI)I

    move-result v4

    .line 230
    .local v4, "signal":I
    const/16 v0, 0x8

    aget-byte v0, v9, v0

    const/4 v2, 0x1

    if-eqz v0, :cond_4b

    move v0, v2

    goto :goto_4c

    :cond_4b
    move v0, v1

    :goto_4c
    move v14, v0

    .line 235
    .local v14, "gwpAsanRecoverableCrash":Z
    if-gez v13, :cond_57

    .line 236
    const-string v0, "NativeCrashListener"

    const-string v1, "Bogus pid!"

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    return-void

    .line 242
    :cond_57
    iget-object v0, v7, Lcom/android/server/am/NativeCrashListener;->mAm:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v0, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    monitor-enter v3
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_5c} :catch_35

    .line 243
    :try_start_5c
    iget-object v0, v7, Lcom/android/server/am/NativeCrashListener;->mAm:Lcom/android/server/am/ActivityManagerService;

    iget-object v0, v0, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    invoke-virtual {v0, v13}, Lcom/android/server/am/ActivityManagerService$PidMap;->get(I)Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    move-object v15, v0

    .line 244
    .local v15, "pr":Lcom/android/server/am/ProcessRecord;
    monitor-exit v3
    :try_end_66
    .catchall {:try_start_5c .. :try_end_66} :catchall_ed

    .line 245
    if-nez v15, :cond_7f

    .line 246
    :try_start_68
    const-string v0, "NativeCrashListener"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Couldn\'t find ProcessRecord for pid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    return-void

    .line 251
    :cond_7f
    invoke-virtual {v15}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v0

    if-eqz v0, :cond_86

    .line 255
    return-void

    .line 261
    :cond_86
    :goto_86
    array-length v0, v9

    invoke-static {v8, v9, v1, v0}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;[BII)I

    move-result v0

    move v5, v0

    .line 262
    .local v5, "bytes":I
    if-lez v5, :cond_9d

    .line 268
    add-int/lit8 v0, v5, -0x1

    aget-byte v0, v9, v0

    if-nez v0, :cond_9a

    .line 269
    add-int/lit8 v0, v5, -0x1

    invoke-virtual {v10, v9, v1, v0}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 270
    goto :goto_9f

    .line 273
    :cond_9a
    invoke-virtual {v10, v9, v1, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 275
    :cond_9d
    if-gtz v5, :cond_ea

    .line 286
    :goto_9f
    if-nez v14, :cond_cf

    .line 287
    iget-object v1, v7, Lcom/android/server/am/NativeCrashListener;->mAm:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_a7} :catch_35

    .line 288
    :try_start_a7
    iget-object v0, v7, Lcom/android/server/am/NativeCrashListener;->mAm:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v0, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v3
    :try_end_af
    .catchall {:try_start_a7 .. :try_end_af} :catchall_c2

    .line 289
    :try_start_af
    iget-object v0, v15, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    invoke-virtual {v0, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setCrashing(Z)V

    .line 290
    iget-object v0, v15, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    invoke-virtual {v0, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setForceCrashReport(Z)V

    .line 291
    monitor-exit v3
    :try_end_ba
    .catchall {:try_start_af .. :try_end_ba} :catchall_c4

    :try_start_ba
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 292
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_ba .. :try_end_be} :catchall_c2

    :try_start_be
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V
    :try_end_c1
    .catch Ljava/lang/Exception; {:try_start_be .. :try_end_c1} :catch_35

    goto :goto_cf

    :catchall_c2
    move-exception v0

    goto :goto_ca

    .line 291
    :catchall_c4
    move-exception v0

    :try_start_c5
    monitor-exit v3
    :try_end_c6
    .catchall {:try_start_c5 .. :try_end_c6} :catchall_c4

    :try_start_c6
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .end local v4    # "signal":I
    .end local v5    # "bytes":I
    .end local v9    # "buf":[B
    .end local v10    # "os":Ljava/io/ByteArrayOutputStream;
    .end local v11    # "timeout":Landroid/system/StructTimeval;
    .end local v12    # "headerBytes":I
    .end local v13    # "pid":I
    .end local v14    # "gwpAsanRecoverableCrash":Z
    .end local v15    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    throw v0

    .line 292
    .restart local v4    # "signal":I
    .restart local v5    # "bytes":I
    .restart local v9    # "buf":[B
    .restart local v10    # "os":Ljava/io/ByteArrayOutputStream;
    .restart local v11    # "timeout":Landroid/system/StructTimeval;
    .restart local v12    # "headerBytes":I
    .restart local v13    # "pid":I
    .restart local v14    # "gwpAsanRecoverableCrash":Z
    .restart local v15    # "pr":Lcom/android/server/am/ProcessRecord;
    .restart local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    :goto_ca
    monitor-exit v1
    :try_end_cb
    .catchall {:try_start_c6 .. :try_end_cb} :catchall_c2

    :try_start_cb
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .end local v9    # "buf":[B
    .end local v10    # "os":Ljava/io/ByteArrayOutputStream;
    .end local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    throw v0

    .line 298
    .restart local v9    # "buf":[B
    .restart local v10    # "os":Ljava/io/ByteArrayOutputStream;
    .restart local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    :cond_cf
    :goto_cf
    new-instance v6, Ljava/lang/String;

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-direct {v6, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 299
    .local v6, "reportString":Ljava/lang/String;
    new-instance v0, Lcom/android/server/am/NativeCrashListener$NativeCrashReporter;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object v3, v15

    move/from16 v16, v5

    .end local v5    # "bytes":I
    .local v16, "bytes":I
    move v5, v14

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/NativeCrashListener$NativeCrashReporter;-><init>(Lcom/android/server/am/NativeCrashListener;Lcom/android/server/am/ProcessRecord;IZLjava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_e9
    .catch Ljava/lang/Exception; {:try_start_cb .. :try_end_e9} :catch_35

    .line 303
    .end local v4    # "signal":I
    .end local v6    # "reportString":Ljava/lang/String;
    .end local v11    # "timeout":Landroid/system/StructTimeval;
    .end local v12    # "headerBytes":I
    .end local v13    # "pid":I
    .end local v14    # "gwpAsanRecoverableCrash":Z
    .end local v15    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v16    # "bytes":I
    goto :goto_f8

    .line 275
    .restart local v4    # "signal":I
    .restart local v5    # "bytes":I
    .restart local v11    # "timeout":Landroid/system/StructTimeval;
    .restart local v12    # "headerBytes":I
    .restart local v13    # "pid":I
    .restart local v14    # "gwpAsanRecoverableCrash":Z
    .restart local v15    # "pr":Lcom/android/server/am/ProcessRecord;
    :cond_ea
    move/from16 v16, v5

    .end local v5    # "bytes":I
    .restart local v16    # "bytes":I
    goto :goto_86

    .line 244
    .end local v15    # "pr":Lcom/android/server/am/ProcessRecord;
    .end local v16    # "bytes":I
    :catchall_ed
    move-exception v0

    :try_start_ee
    monitor-exit v3
    :try_end_ef
    .catchall {:try_start_ee .. :try_end_ef} :catchall_ed

    .end local v9    # "buf":[B
    .end local v10    # "os":Ljava/io/ByteArrayOutputStream;
    .end local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    .end local p1    # "fd":Ljava/io/FileDescriptor;
    :try_start_ef
    throw v0
    :try_end_f0
    .catch Ljava/lang/Exception; {:try_start_ef .. :try_end_f0} :catch_35

    .line 300
    .end local v4    # "signal":I
    .end local v11    # "timeout":Landroid/system/StructTimeval;
    .end local v12    # "headerBytes":I
    .end local v13    # "pid":I
    .end local v14    # "gwpAsanRecoverableCrash":Z
    .restart local v9    # "buf":[B
    .restart local v10    # "os":Ljava/io/ByteArrayOutputStream;
    .restart local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    .restart local p1    # "fd":Ljava/io/FileDescriptor;
    :goto_f0
    nop

    .line 301
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "NativeCrashListener"

    const-string v2, "Exception dealing with report"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 304
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_f8
    return-void
.end method

.method public run()V
    .registers 10

    .line 111
    const-string v0, "NativeCrashListener"

    const/4 v1, 0x1

    new-array v2, v1, [B

    .line 119
    .local v2, "ackSignal":[B
    new-instance v3, Ljava/io/File;

    const-string v4, "/data/system/ndebugsocket"

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 120
    .local v3, "socketFile":Ljava/io/File;
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_15

    .line 121
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 126
    .end local v3    # "socketFile":Ljava/io/File;
    :cond_15
    :try_start_15
    sget v3, Landroid/system/OsConstants;->AF_UNIX:I

    sget v5, Landroid/system/OsConstants;->SOCK_STREAM:I

    const/4 v6, 0x0

    invoke-static {v3, v5, v6}, Landroid/system/Os;->socket(III)Ljava/io/FileDescriptor;

    move-result-object v3

    .line 127
    .local v3, "serverFd":Ljava/io/FileDescriptor;
    invoke-static {v4}, Landroid/system/UnixSocketAddress;->createFileSystem(Ljava/lang/String;)Landroid/system/UnixSocketAddress;

    move-result-object v5

    .line 129
    .local v5, "sockAddr":Landroid/system/UnixSocketAddress;
    invoke-static {v3, v5}, Landroid/system/Os;->bind(Ljava/io/FileDescriptor;Ljava/net/SocketAddress;)V

    .line 130
    invoke-static {v3, v1}, Landroid/system/Os;->listen(Ljava/io/FileDescriptor;I)V

    .line 131
    const/16 v7, 0x1ff

    invoke-static {v4, v7}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_2d} :catch_49

    .line 134
    :goto_2d
    const/4 v4, 0x0

    .line 137
    .local v4, "peerFd":Ljava/io/FileDescriptor;
    const/4 v7, 0x0

    :try_start_2f
    invoke-static {v3, v7}, Landroid/system/Os;->accept(Ljava/io/FileDescriptor;Ljava/net/InetSocketAddress;)Ljava/io/FileDescriptor;

    move-result-object v7

    move-object v4, v7

    .line 139
    if-eqz v4, :cond_3e

    .line 142
    invoke-virtual {p0, v4}, Lcom/android/server/am/NativeCrashListener;->consumeNativeCrashData(Ljava/io/FileDescriptor;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_39} :catch_3c
    .catchall {:try_start_2f .. :try_end_39} :catchall_3a

    goto :goto_3e

    .line 149
    :catchall_3a
    move-exception v7

    goto :goto_60

    .line 144
    :catch_3c
    move-exception v7

    goto :goto_4d

    .line 149
    :cond_3e
    :goto_3e
    if-eqz v4, :cond_5f

    .line 151
    :try_start_40
    invoke-static {v4, v2, v6, v1}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_43} :catch_44

    .line 157
    goto :goto_45

    .line 152
    :catch_44
    move-exception v7

    .line 159
    :goto_45
    :try_start_45
    invoke-static {v4}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_48
    .catch Landroid/system/ErrnoException; {:try_start_45 .. :try_end_48} :catch_4b
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_48} :catch_49

    .line 164
    :goto_48
    goto :goto_5f

    .line 168
    .end local v3    # "serverFd":Ljava/io/FileDescriptor;
    .end local v4    # "peerFd":Ljava/io/FileDescriptor;
    .end local v5    # "sockAddr":Landroid/system/UnixSocketAddress;
    :catch_49
    move-exception v1

    goto :goto_6e

    .line 160
    .restart local v3    # "serverFd":Ljava/io/FileDescriptor;
    .restart local v4    # "peerFd":Ljava/io/FileDescriptor;
    .restart local v5    # "sockAddr":Landroid/system/UnixSocketAddress;
    :catch_4b
    move-exception v7

    goto :goto_48

    .line 144
    :goto_4d
    nop

    .line 145
    .local v7, "e":Ljava/lang/Exception;
    :try_start_4e
    const-string v8, "Error handling connection"

    invoke-static {v0, v8, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_53
    .catchall {:try_start_4e .. :try_end_53} :catchall_3a

    .line 149
    nop

    .end local v7    # "e":Ljava/lang/Exception;
    if-eqz v4, :cond_5f

    .line 151
    :try_start_56
    invoke-static {v4, v2, v6, v1}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_59} :catch_5a

    .line 157
    goto :goto_5b

    .line 152
    :catch_5a
    move-exception v7

    .line 159
    :goto_5b
    :try_start_5b
    invoke-static {v4}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_5e
    .catch Landroid/system/ErrnoException; {:try_start_5b .. :try_end_5e} :catch_4b
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_5e} :catch_49

    goto :goto_48

    .line 167
    .end local v4    # "peerFd":Ljava/io/FileDescriptor;
    :cond_5f
    :goto_5f
    goto :goto_2d

    .line 149
    .restart local v4    # "peerFd":Ljava/io/FileDescriptor;
    :goto_60
    if-eqz v4, :cond_6c

    .line 151
    :try_start_62
    invoke-static {v4, v2, v6, v1}, Landroid/system/Os;->write(Ljava/io/FileDescriptor;[BII)I
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_65} :catch_66

    .line 157
    goto :goto_67

    .line 152
    :catch_66
    move-exception v1

    .line 159
    :goto_67
    :try_start_67
    invoke-static {v4}, Landroid/system/Os;->close(Ljava/io/FileDescriptor;)V
    :try_end_6a
    .catch Landroid/system/ErrnoException; {:try_start_67 .. :try_end_6a} :catch_6b
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_6a} :catch_49

    .line 164
    goto :goto_6c

    .line 160
    :catch_6b
    move-exception v1

    .line 166
    :cond_6c
    :goto_6c
    nop

    .end local v2    # "ackSignal":[B
    .end local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    :try_start_6d
    throw v7
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_6e} :catch_49

    .line 168
    .end local v3    # "serverFd":Ljava/io/FileDescriptor;
    .end local v4    # "peerFd":Ljava/io/FileDescriptor;
    .end local v5    # "sockAddr":Landroid/system/UnixSocketAddress;
    .restart local v2    # "ackSignal":[B
    .restart local p0    # "this":Lcom/android/server/am/NativeCrashListener;
    :goto_6e
    nop

    .line 169
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "Unable to init native debug socket!"

    invoke-static {v0, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 171
    .end local v1    # "e":Ljava/lang/Exception;
    return-void
.end method
