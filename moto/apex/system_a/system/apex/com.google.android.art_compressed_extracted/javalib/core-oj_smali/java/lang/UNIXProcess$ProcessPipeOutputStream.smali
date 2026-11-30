.class Ljava/lang/UNIXProcess$ProcessPipeOutputStream;
.super Ljava/io/BufferedOutputStream;
.source "UNIXProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/UNIXProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "ProcessPipeOutputStream"
.end annotation


# direct methods
.method constructor blacklist <init>(I)V
    .registers 5
    .param p1, "fd"    # I

    .line 314
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-static {p1}, Ljava/lang/UNIXProcess;->newFileDescriptor(I)Ljava/io/FileDescriptor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;Z)V

    invoke-direct {p0, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 315
    return-void
.end method


# virtual methods
.method declared-synchronized blacklist processExited()V
    .registers 3

    monitor-enter p0

    .line 319
    :try_start_1
    iget-object v0, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_9

    .line 320
    .local v0, "out":Ljava/io/OutputStream;
    if-eqz v0, :cond_10

    .line 322
    :try_start_5
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_8} :catch_b
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 326
    goto :goto_c

    .line 318
    .end local v0    # "out":Ljava/io/OutputStream;
    .end local p0    # "this":Ljava/lang/UNIXProcess$ProcessPipeOutputStream;
    :catchall_9
    move-exception v0

    goto :goto_12

    .line 323
    .restart local v0    # "out":Ljava/io/OutputStream;
    :catch_b
    move-exception v1

    .line 327
    :goto_c
    :try_start_c
    sget-object v1, Ljava/lang/ProcessBuilder$NullOutputStream;->INSTANCE:Ljava/lang/ProcessBuilder$NullOutputStream;

    iput-object v1, p0, Ljava/io/FilterOutputStream;->out:Ljava/io/OutputStream;
    :try_end_10
    .catchall {:try_start_c .. :try_end_10} :catchall_9

    .line 329
    :cond_10
    monitor-exit p0

    return-void

    .line 318
    .end local v0    # "out":Ljava/io/OutputStream;
    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_9

    throw v0
.end method
