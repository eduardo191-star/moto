.class Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;
.super Ljava/lang/Object;
.source "ArtShellCommand.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BufferedOutputFileDescriptor"
.end annotation


# instance fields
.field private final BUFFER_SIZE:I

.field private final SYNC_INTERVAL_MILLIS:I

.field private final mActualBufferSize:I

.field private final mOriginalFd:Ljava/io/FileDescriptor;

.field private final mPipe:[Landroid/os/ParcelFileDescriptor;

.field private final mSyncThread:Ljava/lang/Thread;


# direct methods
.method public static synthetic $r8$lambda$VXiySRviDgHJb6155p2l_e7WAk8(Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->sync()V

    return-void
.end method

.method private constructor <init>(Ljava/io/FileDescriptor;)V
    .registers 4

    .line 1402
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0xc800000

    .line 1380
    iput v0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->BUFFER_SIZE:I

    const/16 v1, 0xa

    .line 1381
    iput v1, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->SYNC_INTERVAL_MILLIS:I

    .line 1403
    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mOriginalFd:Ljava/io/FileDescriptor;

    .line 1404
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mPipe:[Landroid/os/ParcelFileDescriptor;

    const/4 v1, 0x0

    .line 1405
    aget-object p1, p1, v1

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/android/server/art/ArtJni;->setPipeSize(Ljava/io/FileDescriptor;I)I

    move-result p1

    iput p1, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mActualBufferSize:I

    .line 1406
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mSyncThread:Ljava/lang/Thread;

    .line 1407
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private sync()V
    .registers 7

    .line 1411
    iget v0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mActualBufferSize:I

    new-array v0, v0, [B

    .line 1414
    :try_start_4
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mPipe:[Landroid/os/ParcelFileDescriptor;

    const/4 v3, 0x0

    aget-object v2, v2, v3

    invoke-virtual {v2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_12} :catch_49

    .line 1415
    :try_start_12
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mOriginalFd:Ljava/io/FileDescriptor;

    invoke-direct {v2, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_19
    .catchall {:try_start_12 .. :try_end_19} :catchall_35

    .line 1416
    :catch_19
    :goto_19
    :try_start_19
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I

    move-result p0

    const/4 v4, -0x1

    if-eq p0, v4, :cond_2b

    .line 1417
    invoke-virtual {v2, v0, v3, p0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_23
    .catchall {:try_start_19 .. :try_end_23} :catchall_29

    const-wide/16 v4, 0xa

    .line 1419
    :try_start_25
    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V
    :try_end_28
    .catch Ljava/lang/InterruptedException; {:try_start_25 .. :try_end_28} :catch_19
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    goto :goto_19

    :catchall_29
    move-exception p0

    goto :goto_37

    .line 1424
    :cond_2b
    :try_start_2b
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_29

    .line 1425
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_35

    :try_start_31
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_34
    .catch Ljava/io/IOException; {:try_start_31 .. :try_end_34} :catch_49

    goto :goto_4f

    :catchall_35
    move-exception p0

    goto :goto_40

    .line 1414
    :goto_37
    :try_start_37
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3b

    goto :goto_3f

    :catchall_3b
    move-exception v0

    :try_start_3c
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3f
    throw p0
    :try_end_40
    .catchall {:try_start_3c .. :try_end_40} :catchall_35

    :goto_40
    :try_start_40
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception v0

    :try_start_45
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_48
    throw p0
    :try_end_49
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_49} :catch_49

    :catch_49
    move-exception p0

    .line 1426
    const-string v0, "Failed to sync"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_4f
    return-void
.end method

.method public static wrap(Ljava/io/FileDescriptor;)Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;
    .registers 4

    .line 1390
    :try_start_0
    new-instance v0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;

    invoke-direct {v0, p0}, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;-><init>(Ljava/io/FileDescriptor;)V
    :try_end_5
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_5} :catch_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_5} :catch_6

    return-object v0

    :catch_6
    move-exception v0

    .line 1392
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to wrap FD "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->getInt$()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/android/server/art/AsLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 1433
    :try_start_0
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mPipe:[Landroid/os/ParcelFileDescriptor;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V

    .line 1434
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mSyncThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 1435
    iget-object v0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mSyncThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    .line 1436
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mPipe:[Landroid/os/ParcelFileDescriptor;

    const/4 v0, 0x0

    aget-object p0, p0, v0

    invoke-virtual {p0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1a} :catch_1b
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    move-exception p0

    .line 1438
    const-string v0, "Failed to close"

    invoke-static {v0, p0}, Lcom/android/server/art/AsLog;->w(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public getFd()Landroid/os/ParcelFileDescriptor;
    .registers 2

    .line 1398
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$BufferedOutputFileDescriptor;->mPipe:[Landroid/os/ParcelFileDescriptor;

    const/4 v0, 0x1

    aget-object p0, p0, v0

    return-object p0
.end method
