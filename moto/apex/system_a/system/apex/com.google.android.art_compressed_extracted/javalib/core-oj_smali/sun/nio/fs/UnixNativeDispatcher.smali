.class Lsun/nio/fs/UnixNativeDispatcher;
.super Ljava/lang/Object;
.source "UnixNativeDispatcher.java"


# static fields
.field private static final blacklist SUPPORTS_BIRTHTIME:I = 0x10000

.field private static final blacklist SUPPORTS_FUTIMES:I = 0x4

.field private static final blacklist SUPPORTS_OPENAT:I = 0x2

.field private static final blacklist capabilities:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 627
    invoke-static {}, Lsun/nio/fs/UnixNativeDispatcher;->init()I

    move-result v0

    sput v0, Lsun/nio/fs/UnixNativeDispatcher;->capabilities:I

    .line 628
    return-void
.end method

.method protected constructor blacklist <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist access(Lsun/nio/fs/UnixPath;I)V
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "amode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 479
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 481
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->access0(JI)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 483
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 484
    nop

    .line 485
    return-void

    .line 483
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 484
    throw v1
.end method

.method private static native blacklist access0(JI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist birthtimeSupported()Z
    .registers 2

    .line 614
    sget v0, Lsun/nio/fs/UnixNativeDispatcher;->capabilities:I

    const/high16 v1, 0x10000

    and-int/2addr v0, v1

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method static blacklist chmod(Lsun/nio/fs/UnixPath;I)V
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 398
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 400
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->chmod0(JI)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 402
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 403
    nop

    .line 404
    return-void

    .line 402
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 403
    throw v1
.end method

.method private static native blacklist chmod0(JI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist chown(Lsun/nio/fs/UnixPath;II)V
    .registers 6
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "uid"    # I
    .param p2, "gid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 365
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 367
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1, p2}, Lsun/nio/fs/UnixNativeDispatcher;->chown0(JII)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 369
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 370
    nop

    .line 371
    return-void

    .line 369
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 370
    throw v1
.end method

.method private static native blacklist chown0(JII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist close(I)V
    .registers 2
    .param p0, "fd"    # I

    .line 97
    const/4 v0, -0x1

    if-eq p0, v0, :cond_6

    .line 98
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->close0(I)V

    .line 100
    :cond_6
    return-void
.end method

.method private static native blacklist close0(I)V
.end method

.method static native blacklist closedir(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method private static blacklist copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;

    .line 40
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->getByteArrayForSysCalls()[B

    move-result-object v0

    .line 41
    .local v0, "cstr":[B
    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    .line 42
    .local v1, "size":I
    invoke-static {v1}, Lsun/nio/fs/NativeBuffers;->getNativeBufferFromCache(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v2

    .line 43
    .local v2, "buffer":Lsun/nio/fs/NativeBuffer;
    if-nez v2, :cond_12

    .line 44
    invoke-static {v1}, Lsun/nio/fs/NativeBuffers;->allocNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v2

    goto :goto_19

    .line 47
    :cond_12
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->owner()Ljava/lang/Object;

    move-result-object v3

    if-ne v3, p0, :cond_19

    .line 48
    return-object v2

    .line 50
    :cond_19
    :goto_19
    invoke-static {v0, v2}, Lsun/nio/fs/NativeBuffers;->copyCStringToNativeBuffer([BLsun/nio/fs/NativeBuffer;)V

    .line 51
    invoke-virtual {v2, p0}, Lsun/nio/fs/NativeBuffer;->setOwner(Ljava/lang/Object;)V

    .line 52
    return-object v2
.end method

.method static native blacklist dup(I)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist exists(Lsun/nio/fs/UnixPath;)Z
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;

    .line 494
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 496
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->exists0(J)Z

    move-result v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 498
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 496
    return v1

    .line 498
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 499
    throw v1
.end method

.method private static native blacklist exists0(J)Z
.end method

.method static native blacklist fchmod(II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist fchown(III)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist fclose(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist fdopendir(I)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist fopen(Lsun/nio/fs/UnixPath;Ljava/lang/String;)J
    .registers 8
    .param p0, "filename"    # Lsun/nio/fs/UnixPath;
    .param p1, "mode"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 107
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 108
    .local v0, "pathBuffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p1}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 110
    .local v1, "modeBuffer":Lsun/nio/fs/NativeBuffer;
    :try_start_c
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lsun/nio/fs/UnixNativeDispatcher;->fopen0(JJ)J

    move-result-wide v2
    :try_end_18
    .catchall {:try_start_c .. :try_end_18} :catchall_1f

    .line 112
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 113
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 110
    return-wide v2

    .line 112
    :catchall_1f
    move-exception v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 113
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 114
    throw v2
.end method

.method private static native blacklist fopen0(JJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist fpathconf(II)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist fstat(ILsun/nio/fs/UnixFileAttributes;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist fstatat(I[BILsun/nio/fs/UnixFileAttributes;)V
    .registers 7
    .param p0, "dfd"    # I
    .param p1, "path"    # [B
    .param p2, "flag"    # I
    .param p3, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 351
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 353
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {p0, v1, v2, p2, p3}, Lsun/nio/fs/UnixNativeDispatcher;->fstatat0(IJILsun/nio/fs/UnixFileAttributes;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 355
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 356
    nop

    .line 357
    return-void

    .line 355
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 356
    throw v1
.end method

.method private static native blacklist fstatat0(IJILsun/nio/fs/UnixFileAttributes;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist futimes(IJJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist futimesSupported()Z
    .registers 1

    .line 607
    sget v0, Lsun/nio/fs/UnixNativeDispatcher;->capabilities:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static native blacklist getcwd()[B
.end method

.method static native blacklist getgrgid(I)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist getgrnam(Ljava/lang/String;)I
    .registers 4
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 539
    invoke-static {p0}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 541
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->getgrnam0(J)I

    move-result v1
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_14

    .line 543
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 541
    return v1

    .line 543
    :catchall_14
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 544
    throw v1
.end method

.method private static native blacklist getgrnam0(J)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist getlinelen(J)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist getpwnam(Ljava/lang/String;)I
    .registers 4
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 524
    invoke-static {p0}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 526
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->getpwnam0(J)I

    move-result v1
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_14

    .line 528
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 526
    return v1

    .line 528
    :catchall_14
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 529
    throw v1
.end method

.method private static native blacklist getpwnam0(J)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist getpwuid(I)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method private static native blacklist init()I
.end method

.method static blacklist lchown(Lsun/nio/fs/UnixPath;II)V
    .registers 6
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "uid"    # I
    .param p2, "gid"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 379
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 381
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1, p2}, Lsun/nio/fs/UnixNativeDispatcher;->lchown0(JII)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 383
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 384
    nop

    .line 385
    return-void

    .line 383
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 384
    throw v1
.end method

.method private static native blacklist lchown0(JII)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist link(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V
    .registers 8
    .param p0, "existing"    # Lsun/nio/fs/UnixPath;
    .param p1, "newfile"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 138
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 139
    .local v0, "existingBuffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 141
    .local v1, "newBuffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lsun/nio/fs/UnixNativeDispatcher;->link0(JJ)V
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_1b

    .line 143
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 144
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 145
    nop

    .line 146
    return-void

    .line 143
    :catchall_1b
    move-exception v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 144
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 145
    throw v2
.end method

.method private static native blacklist link0(JJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist lstat(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;)V
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 330
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 332
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->lstat0(JLsun/nio/fs/UnixFileAttributes;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 334
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 335
    nop

    .line 336
    return-void

    .line 334
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 335
    throw v1
.end method

.method private static native blacklist lstat0(JLsun/nio/fs/UnixFileAttributes;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist mkdir(Lsun/nio/fs/UnixPath;I)V
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 227
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 229
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->mkdir0(JI)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 231
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 232
    nop

    .line 233
    return-void

    .line 231
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 232
    throw v1
.end method

.method private static native blacklist mkdir0(JI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist mknod(Lsun/nio/fs/UnixPath;IJ)V
    .registers 7
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "mode"    # I
    .param p2, "dev"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 181
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 183
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1, p2, p3}, Lsun/nio/fs/UnixNativeDispatcher;->mknod0(JIJ)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 185
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 186
    nop

    .line 187
    return-void

    .line 185
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 186
    throw v1
.end method

.method private static native blacklist mknod0(JIJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist open(Lsun/nio/fs/UnixPath;II)I
    .registers 6
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "flags"    # I
    .param p2, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 69
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 71
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1, p2}, Lsun/nio/fs/UnixNativeDispatcher;->open0(JII)I

    move-result v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 73
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 71
    return v1

    .line 73
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 74
    throw v1
.end method

.method private static native blacklist open0(JII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist openat(I[BII)I
    .registers 7
    .param p0, "dfd"    # I
    .param p1, "path"    # [B
    .param p2, "flags"    # I
    .param p3, "mode"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 83
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 85
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {p0, v1, v2, p2, p3}, Lsun/nio/fs/UnixNativeDispatcher;->openat0(IJII)I

    move-result v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 87
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 85
    return v1

    .line 87
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 88
    throw v1
.end method

.method private static native blacklist openat0(IJII)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist openatSupported()Z
    .registers 1

    .line 600
    sget v0, Lsun/nio/fs/UnixNativeDispatcher;->capabilities:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static blacklist opendir(Lsun/nio/fs/UnixPath;)J
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 438
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 440
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->opendir0(J)J

    move-result-wide v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 442
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 440
    return-wide v1

    .line 442
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 443
    throw v1
.end method

.method private static native blacklist opendir0(J)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist pathconf(Lsun/nio/fs/UnixPath;I)J
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "name"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 568
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 570
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->pathconf0(JI)J

    move-result-wide v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 572
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 570
    return-wide v1

    .line 572
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 573
    throw v1
.end method

.method private static native blacklist pathconf0(JI)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist read(IJI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist readdir(J)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist readlink(Lsun/nio/fs/UnixPath;)[B
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 255
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 257
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->readlink0(J)[B

    move-result-object v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 259
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 257
    return-object v1

    .line 259
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 260
    throw v1
.end method

.method private static native blacklist readlink0(J)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist realpath(Lsun/nio/fs/UnixPath;)[B
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 270
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 272
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->realpath0(J)[B

    move-result-object v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 274
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 272
    return-object v1

    .line 274
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 275
    throw v1
.end method

.method private static native blacklist realpath0(J)[B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist rename(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V
    .registers 8
    .param p0, "from"    # Lsun/nio/fs/UnixPath;
    .param p1, "to"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 195
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 196
    .local v0, "fromBuffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 198
    .local v1, "toBuffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lsun/nio/fs/UnixNativeDispatcher;->rename0(JJ)V
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_1b

    .line 200
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 201
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 202
    nop

    .line 203
    return-void

    .line 200
    :catchall_1b
    move-exception v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 201
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 202
    throw v2
.end method

.method private static native blacklist rename0(JJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist renameat(I[BI[B)V
    .registers 13
    .param p0, "fromfd"    # I
    .param p1, "from"    # [B
    .param p2, "tofd"    # I
    .param p3, "to"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 211
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 212
    .local v1, "fromBuffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p3}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v2

    .line 214
    .local v2, "toBuffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v7
    :try_end_10
    .catchall {:try_start_8 .. :try_end_10} :catchall_20

    move v3, p0

    move v6, p2

    .end local p0    # "fromfd":I
    .end local p2    # "tofd":I
    .local v3, "fromfd":I
    .local v6, "tofd":I
    :try_start_12
    invoke-static/range {v3 .. v8}, Lsun/nio/fs/UnixNativeDispatcher;->renameat0(IJIJ)V
    :try_end_15
    .catchall {:try_start_12 .. :try_end_15} :catchall_1d

    .line 216
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 217
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 218
    nop

    .line 219
    return-void

    .line 216
    :catchall_1d
    move-exception v0

    move-object p0, v0

    goto :goto_24

    .end local v3    # "fromfd":I
    .end local v6    # "tofd":I
    .restart local p0    # "fromfd":I
    .restart local p2    # "tofd":I
    :catchall_20
    move-exception v0

    move v3, p0

    move v6, p2

    move-object p0, v0

    .end local p0    # "fromfd":I
    .end local p2    # "tofd":I
    .restart local v3    # "fromfd":I
    .restart local v6    # "tofd":I
    :goto_24
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 217
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 218
    throw p0
.end method

.method private static native blacklist renameat0(IJIJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist rewind(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist rmdir(Lsun/nio/fs/UnixPath;)V
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 240
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 242
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir0(J)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 244
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 245
    nop

    .line 246
    return-void

    .line 244
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 245
    throw v1
.end method

.method private static native blacklist rmdir0(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist stat(Lsun/nio/fs/UnixPath;)I
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;

    .line 316
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 318
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->stat1(J)I

    move-result v1
    :try_end_c
    .catchall {:try_start_4 .. :try_end_c} :catchall_10

    .line 320
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 318
    return v1

    .line 320
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 321
    throw v1
.end method

.method static blacklist stat(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;)V
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 299
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 301
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->stat0(JLsun/nio/fs/UnixFileAttributes;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 303
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 304
    nop

    .line 305
    return-void

    .line 303
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 304
    throw v1
.end method

.method private static native blacklist stat0(JLsun/nio/fs/UnixFileAttributes;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method private static native blacklist stat1(J)I
.end method

.method static blacklist statvfs(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileStoreAttributes;)V
    .registers 5
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileStoreAttributes;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 554
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 556
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2, p1}, Lsun/nio/fs/UnixNativeDispatcher;->statvfs0(JLsun/nio/fs/UnixFileStoreAttributes;)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 558
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 559
    nop

    .line 560
    return-void

    .line 558
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 559
    throw v1
.end method

.method private static native blacklist statvfs0(JLsun/nio/fs/UnixFileStoreAttributes;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist strerror(I)[B
.end method

.method static blacklist symlink([BLsun/nio/fs/UnixPath;)V
    .registers 8
    .param p0, "name1"    # [B
    .param p1, "name2"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 283
    invoke-static {p0}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 284
    .local v0, "targetBuffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 286
    .local v1, "linkBuffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lsun/nio/fs/UnixNativeDispatcher;->symlink0(JJ)V
    :try_end_13
    .catchall {:try_start_8 .. :try_end_13} :catchall_1b

    .line 288
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 289
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 290
    nop

    .line 291
    return-void

    .line 288
    :catchall_1b
    move-exception v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 289
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 290
    throw v2
.end method

.method private static native blacklist symlink0(JJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist unlink(Lsun/nio/fs/UnixPath;)V
    .registers 4
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 154
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 156
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->unlink0(J)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 158
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 159
    nop

    .line 160
    return-void

    .line 158
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 159
    throw v1
.end method

.method private static native blacklist unlink0(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist unlinkat(I[BI)V
    .registers 6
    .param p0, "dfd"    # I
    .param p1, "path"    # [B
    .param p2, "flag"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 167
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 169
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {p0, v1, v2, p2}, Lsun/nio/fs/UnixNativeDispatcher;->unlinkat0(IJI)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 171
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 172
    nop

    .line 173
    return-void

    .line 171
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 172
    throw v1
.end method

.method private static native blacklist unlinkat0(IJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist utimes(Lsun/nio/fs/UnixPath;JJ)V
    .registers 13
    .param p0, "path"    # Lsun/nio/fs/UnixPath;
    .param p1, "times0"    # J
    .param p3, "times1"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 419
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->copyToNativeBuffer(Lsun/nio/fs/UnixPath;)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 421
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_15

    move-wide v4, p1

    move-wide v6, p3

    .end local p1    # "times0":J
    .end local p3    # "times1":J
    .local v4, "times0":J
    .local v6, "times1":J
    :try_start_a
    invoke-static/range {v2 .. v7}, Lsun/nio/fs/UnixNativeDispatcher;->utimes0(JJJ)V
    :try_end_d
    .catchall {:try_start_a .. :try_end_d} :catchall_12

    .line 423
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 424
    nop

    .line 425
    return-void

    .line 423
    :catchall_12
    move-exception v0

    move-object p1, v0

    goto :goto_19

    .end local v4    # "times0":J
    .end local v6    # "times1":J
    .restart local p1    # "times0":J
    .restart local p3    # "times1":J
    :catchall_15
    move-exception v0

    move-wide v4, p1

    move-wide v6, p3

    move-object p1, v0

    .end local p1    # "times0":J
    .end local p3    # "times1":J
    .restart local v4    # "times0":J
    .restart local v6    # "times1":J
    :goto_19
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 424
    throw p1
.end method

.method private static native blacklist utimes0(JJJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist write(IJI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method
