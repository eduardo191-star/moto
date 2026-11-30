.class Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
.super Lsun/nio/fs/AbstractUserDefinedFileAttributeView;
.source "LinuxUserDefinedFileAttributeView.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist USER_NAMESPACE:Ljava/lang/String; = "user."

.field private static final blacklist XATTR_NAME_MAX:I = 0xff

.field private static final blacklist unsafe:Ljdk/internal/misc/Unsafe;


# instance fields
.field private final blacklist file:Lsun/nio/fs/UnixPath;

.field private final blacklist followLinks:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 41
    nop

    .line 44
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixPath;Z)V
    .registers 3
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .param p2, "followLinks"    # Z

    .line 90
    invoke-direct {p0}, Lsun/nio/fs/AbstractUserDefinedFileAttributeView;-><init>()V

    .line 91
    iput-object p1, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    .line 92
    iput-boolean p2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->followLinks:Z

    .line 93
    return-void
.end method

.method private blacklist asList(JI)Ljava/util/List;
    .registers 18
    .param p1, "address"    # J
    .param p3, "size"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 67
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 68
    .local v1, "start":I
    const/4 v2, 0x0

    .line 69
    .local v2, "pos":I
    :goto_7
    move/from16 v3, p3

    if-ge v2, v3, :cond_42

    .line 70
    sget-object v4, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    int-to-long v5, v2

    add-long/2addr v5, p1

    invoke-virtual {v4, v5, v6}, Ljdk/internal/misc/Unsafe;->getByte(J)B

    move-result v4

    if-nez v4, :cond_3f

    .line 71
    sub-int v4, v2, v1

    .line 72
    .local v4, "len":I
    new-array v9, v4, [B

    .line 73
    .local v9, "value":[B
    sget-object v5, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    int-to-long v6, v1

    add-long v7, p1, v6

    sget v6, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v10, v6

    int-to-long v12, v4

    const/4 v6, 0x0

    invoke-virtual/range {v5 .. v13}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 75
    invoke-static {v9}, Lsun/nio/fs/Util;->toString([B)Ljava/lang/String;

    move-result-object v5

    .line 76
    .local v5, "s":Ljava/lang/String;
    const-string v6, "user."

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3d

    .line 77
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 78
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    :cond_3d
    add-int/lit8 v1, v2, 0x1

    .line 82
    .end local v4    # "len":I
    .end local v5    # "s":Ljava/lang/String;
    .end local v9    # "value":[B
    :cond_3f
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 84
    :cond_42
    return-object v0
.end method

.method private static blacklist copyExtendedAttribute(I[BI)V
    .registers 8
    .param p0, "ofd"    # I
    .param p1, "name"    # [B
    .param p2, "nfd"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 365
    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v0, v1, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr(I[BJI)I

    move-result v0

    .line 366
    .local v0, "size":I
    invoke-static {v0}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 368
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_b
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2

    .line 369
    .local v2, "address":J
    invoke-static {p0, p1, v2, v3, v0}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr(I[BJI)I

    move-result v4

    move v0, v4

    .line 370
    invoke-static {p2, p1, v2, v3, v0}, Lsun/nio/fs/LinuxNativeDispatcher;->fsetxattr(I[BJI)V
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_1c

    .line 372
    .end local v2    # "address":J
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 373
    nop

    .line 374
    return-void

    .line 372
    :catchall_1c
    move-exception v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 373
    throw v2
.end method

.method static blacklist copyExtendedAttributes(II)V
    .registers 22
    .param p0, "ofd"    # I
    .param p1, "nfd"    # I

    .line 308
    move/from16 v1, p0

    const/4 v2, 0x0

    .line 312
    .local v2, "buffer":Lsun/nio/fs/NativeBuffer;
    const/16 v0, 0x400

    .line 313
    .local v0, "size":I
    :try_start_5
    invoke-static {v0}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v3
    :try_end_9
    .catchall {:try_start_5 .. :try_end_9} :catchall_9c

    move v2, v0

    .line 316
    .end local v0    # "size":I
    .local v2, "size":I
    .local v3, "buffer":Lsun/nio/fs/NativeBuffer;
    :goto_a
    :try_start_a
    invoke-virtual {v3}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {v1, v4, v5, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->flistxattr(IJI)I

    move-result v0
    :try_end_12
    .catch Lsun/nio/fs/UnixException; {:try_start_a .. :try_end_12} :catch_73
    .catchall {:try_start_a .. :try_end_12} :catchall_53

    move v2, v0

    .line 317
    nop

    .line 334
    :try_start_14
    invoke-virtual {v3}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    .line 335
    .local v4, "address":J
    const/4 v0, 0x0

    .line 336
    .local v0, "start":I
    const/4 v6, 0x0

    move v7, v6

    move v6, v0

    .line 337
    .end local v0    # "start":I
    .local v6, "start":I
    .local v7, "pos":I
    :goto_1c
    if-ge v7, v2, :cond_68

    .line 338
    sget-object v0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    int-to-long v8, v7

    add-long/2addr v8, v4

    invoke-virtual {v0, v8, v9}, Ljdk/internal/misc/Unsafe;->getByte(J)B

    move-result v0

    if-nez v0, :cond_5b

    .line 342
    sub-int v8, v7, v6

    .line 343
    .local v8, "len":I
    new-array v0, v8, [B

    move-object v13, v0

    .line 344
    .local v13, "name":[B
    sget-object v9, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    int-to-long v10, v6

    add-long v11, v4, v10

    sget v0, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I
    :try_end_34
    .catchall {:try_start_14 .. :try_end_34} :catchall_53

    int-to-long v14, v0

    move/from16 v19, v2

    move-object/from16 v18, v3

    .end local v2    # "size":I
    .end local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    .local v18, "buffer":Lsun/nio/fs/NativeBuffer;
    .local v19, "size":I
    int-to-long v2, v8

    const/4 v10, 0x0

    move-wide/from16 v16, v2

    :try_start_3d
    invoke-virtual/range {v9 .. v17}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_4f

    .line 347
    move/from16 v3, p1

    :try_start_42
    invoke-static {v1, v13, v3}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->copyExtendedAttribute(I[BI)V
    :try_end_45
    .catch Lsun/nio/fs/UnixException; {:try_start_42 .. :try_end_45} :catch_4a
    .catchall {:try_start_42 .. :try_end_45} :catchall_46

    .line 350
    goto :goto_4b

    .line 357
    .end local v4    # "address":J
    .end local v6    # "start":I
    .end local v7    # "pos":I
    .end local v8    # "len":I
    .end local v13    # "name":[B
    .end local v19    # "size":I
    :catchall_46
    move-exception v0

    :goto_47
    move-object/from16 v2, v18

    goto :goto_9f

    .line 348
    .restart local v4    # "address":J
    .restart local v6    # "start":I
    .restart local v7    # "pos":I
    .restart local v8    # "len":I
    .restart local v13    # "name":[B
    .restart local v19    # "size":I
    :catch_4a
    move-exception v0

    .line 351
    :goto_4b
    add-int/lit8 v0, v7, 0x1

    move v6, v0

    .end local v6    # "start":I
    .restart local v0    # "start":I
    goto :goto_61

    .line 357
    .end local v0    # "start":I
    .end local v4    # "address":J
    .end local v7    # "pos":I
    .end local v8    # "len":I
    .end local v13    # "name":[B
    .end local v19    # "size":I
    :catchall_4f
    move-exception v0

    move/from16 v3, p1

    goto :goto_47

    .end local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    :catchall_53
    move-exception v0

    move-object/from16 v18, v3

    move/from16 v3, p1

    move-object/from16 v2, v18

    .end local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    goto :goto_9f

    .line 338
    .end local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v2    # "size":I
    .restart local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v4    # "address":J
    .restart local v6    # "start":I
    .restart local v7    # "pos":I
    :cond_5b
    move/from16 v19, v2

    move-object/from16 v18, v3

    move/from16 v3, p1

    .line 353
    .end local v2    # "size":I
    .end local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v19    # "size":I
    :goto_61
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v3, v18

    move/from16 v2, v19

    goto :goto_1c

    .line 337
    .end local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .end local v19    # "size":I
    .restart local v2    # "size":I
    .restart local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    :cond_68
    move/from16 v19, v2

    move-object/from16 v18, v3

    move/from16 v3, p1

    .line 357
    .end local v2    # "size":I
    .end local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    .end local v4    # "address":J
    .end local v6    # "start":I
    .end local v7    # "pos":I
    .restart local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    nop

    .line 358
    invoke-virtual/range {v18 .. v18}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 360
    return-void

    .line 318
    .end local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v2    # "size":I
    .restart local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    :catch_73
    move-exception v0

    move-object/from16 v18, v3

    move/from16 v3, p1

    .end local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    nop

    .line 320
    .local v0, "x":Lsun/nio/fs/UnixException;
    :try_start_79
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v4

    sget v5, Lsun/nio/fs/UnixConstants;->ERANGE:I

    if-ne v4, v5, :cond_96

    const v4, 0x8000

    if-ge v2, v4, :cond_96

    .line 321
    invoke-virtual/range {v18 .. v18}, Lsun/nio/fs/NativeBuffer;->release()V
    :try_end_89
    .catchall {:try_start_79 .. :try_end_89} :catchall_46

    .line 322
    mul-int/lit8 v2, v2, 0x2

    .line 323
    const/4 v4, 0x0

    .line 324
    .end local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .local v4, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8c
    invoke-static {v2}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v5
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_93

    .line 325
    .end local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    .local v5, "buffer":Lsun/nio/fs/NativeBuffer;
    move-object v3, v5

    goto/16 :goto_a

    .line 357
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local v2    # "size":I
    .end local v5    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    :catchall_93
    move-exception v0

    move-object v2, v4

    goto :goto_9f

    .end local v4    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    .restart local v2    # "size":I
    .restart local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    :cond_96
    if-eqz v18, :cond_9b

    .line 358
    invoke-virtual/range {v18 .. v18}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 329
    :cond_9b
    return-void

    .line 357
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local v18    # "buffer":Lsun/nio/fs/NativeBuffer;
    .local v2, "buffer":Lsun/nio/fs/NativeBuffer;
    :catchall_9c
    move-exception v0

    move/from16 v3, p1

    :goto_9f
    if-eqz v2, :cond_a4

    .line 358
    invoke-virtual {v2}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 359
    :cond_a4
    throw v0
.end method

.method private blacklist nameAsBytes(Lsun/nio/fs/UnixPath;Ljava/lang/String;)[B
    .registers 8
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .param p2, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    if-eqz p2, :cond_3e

    .line 55
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "user."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 56
    invoke-static {p2}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 57
    .local v0, "bytes":[B
    array-length v1, v0

    const/16 v2, 0xff

    if-gt v1, v2, :cond_1d

    .line 61
    return-object v0

    .line 58
    :cond_1d
    new-instance v1, Ljava/nio/file/FileSystemException;

    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\' is too big"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v1

    .line 54
    .end local v0    # "bytes":[B
    :cond_3e
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "\'name\' is null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist test-api delete(Ljava/lang/String;)V
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 281
    iget-object v0, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getPathForPermissionCheck()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Lsun/nio/fs/AbstractUserDefinedFileAttributeView;->checkAccess(Ljava/lang/String;ZZ)V

    .line 283
    :cond_11
    const/4 v0, -0x1

    .line 285
    .local v0, "fd":I
    :try_start_12
    iget-object v1, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->followLinks:Z

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v1
    :try_end_1a
    .catch Lsun/nio/fs/UnixException; {:try_start_12 .. :try_end_1a} :catch_1c

    move v0, v1

    .line 288
    goto :goto_22

    .line 286
    :catch_1c
    move-exception v1

    .line 287
    .local v1, "x":Lsun/nio/fs/UnixException;
    iget-object v2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 290
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_22
    :try_start_22
    iget-object v1, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-direct {p0, v1, p1}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->nameAsBytes(Lsun/nio/fs/UnixPath;Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v0, v1}, Lsun/nio/fs/LinuxNativeDispatcher;->fremovexattr(I[B)V
    :try_end_2b
    .catch Lsun/nio/fs/UnixException; {:try_start_22 .. :try_end_2b} :catch_32
    .catchall {:try_start_22 .. :try_end_2b} :catchall_30

    .line 295
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 296
    nop

    .line 297
    return-void

    .line 295
    :catchall_30
    move-exception v1

    goto :goto_5e

    .line 291
    :catch_32
    move-exception v1

    nop

    .line 292
    .restart local v1    # "x":Lsun/nio/fs/UnixException;
    :try_start_34
    new-instance v2, Ljava/nio/file/FileSystemException;

    iget-object v3, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v3}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to delete extended attribute \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\': "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 293
    invoke-virtual {v1}, Lsun/nio/fs/UnixException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v4}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "fd":I
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    throw v2
    :try_end_5e
    .catchall {:try_start_34 .. :try_end_5e} :catchall_30

    .line 295
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    .restart local v0    # "fd":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    :goto_5e
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 296
    throw v1
.end method

.method public whitelist test-api list()Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 98
    iget-object v0, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getPathForPermissionCheck()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lsun/nio/fs/AbstractUserDefinedFileAttributeView;->checkAccess(Ljava/lang/String;ZZ)V

    .line 100
    :cond_11
    const/4 v0, -0x1

    .line 102
    .local v0, "fd":I
    :try_start_12
    iget-object v1, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->followLinks:Z

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v1
    :try_end_1a
    .catch Lsun/nio/fs/UnixException; {:try_start_12 .. :try_end_1a} :catch_1c

    move v0, v1

    .line 105
    goto :goto_22

    .line 103
    :catch_1c
    move-exception v1

    .line 104
    .local v1, "x":Lsun/nio/fs/UnixException;
    iget-object v2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 106
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_22
    const/4 v1, 0x0

    .line 108
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    const/16 v2, 0x400

    .line 109
    .local v2, "size":I
    :try_start_25
    invoke-static {v2}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v3
    :try_end_29
    .catchall {:try_start_25 .. :try_end_29} :catchall_46

    move-object v1, v3

    .line 112
    :goto_2a
    :try_start_2a
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v3

    invoke-static {v0, v3, v4, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->flistxattr(IJI)I

    move-result v3

    .line 113
    .local v3, "n":I
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-direct {p0, v4, v5, v3}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->asList(JI)Ljava/util/List;

    move-result-object v4

    .line 114
    .local v4, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v5
    :try_end_3e
    .catch Lsun/nio/fs/UnixException; {:try_start_2a .. :try_end_3e} :catch_48
    .catchall {:try_start_2a .. :try_end_3e} :catchall_46

    .line 130
    nop

    .line 131
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 132
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 114
    return-object v5

    .line 130
    .end local v2    # "size":I
    .end local v3    # "n":I
    .end local v4    # "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    :catchall_46
    move-exception v2

    goto :goto_85

    .line 115
    .restart local v2    # "size":I
    :catch_48
    move-exception v3

    nop

    .line 117
    .local v3, "x":Lsun/nio/fs/UnixException;
    :try_start_4a
    invoke-virtual {v3}, Lsun/nio/fs/UnixException;->errno()I

    move-result v4

    sget v5, Lsun/nio/fs/UnixConstants;->ERANGE:I

    if-ne v4, v5, :cond_63

    const v4, 0x8000

    if-ge v2, v4, :cond_63

    .line 118
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 119
    mul-int/lit8 v2, v2, 0x2

    .line 120
    const/4 v1, 0x0

    .line 121
    invoke-static {v2}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v4

    move-object v1, v4

    .line 122
    goto :goto_2a

    .line 124
    :cond_63
    new-instance v4, Ljava/nio/file/FileSystemException;

    iget-object v5, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v5}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Unable to get list of extended attributes: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    invoke-virtual {v3}, Lsun/nio/fs/UnixException;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-direct {v4, v5, v7, v6}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "fd":I
    .end local v1    # "buffer":Lsun/nio/fs/NativeBuffer;
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    throw v4
    :try_end_85
    .catchall {:try_start_4a .. :try_end_85} :catchall_46

    .line 130
    .end local v2    # "size":I
    .end local v3    # "x":Lsun/nio/fs/UnixException;
    .restart local v0    # "fd":I
    .restart local v1    # "buffer":Lsun/nio/fs/NativeBuffer;
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    :goto_85
    if-eqz v1, :cond_8a

    .line 131
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 132
    :cond_8a
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 133
    throw v2
.end method

.method public whitelist test-api read(Ljava/lang/String;Ljava/nio/ByteBuffer;)I
    .registers 25
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "dst"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 161
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_17

    .line 162
    iget-object v0, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getPathForPermissionCheck()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x1

    invoke-virtual {v1, v0, v5, v4}, Lsun/nio/fs/AbstractUserDefinedFileAttributeView;->checkAccess(Ljava/lang/String;ZZ)V

    .line 164
    :cond_17
    invoke-virtual {v3}, Ljava/nio/Buffer;->isReadOnly()Z

    move-result v0

    if-nez v0, :cond_11d

    .line 166
    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v5

    .line 167
    .local v5, "pos":I
    invoke-virtual {v3}, Ljava/nio/Buffer;->limit()I

    move-result v6

    .line 168
    .local v6, "lim":I
    nop

    .line 169
    if-gt v5, v6, :cond_2b

    sub-int v0, v6, v5

    goto :goto_2c

    :cond_2b
    move v0, v4

    :goto_2c
    move v7, v0

    .line 173
    .local v7, "rem":I
    instance-of v0, v3, Lsun/nio/ch/DirectBuffer;

    if-eqz v0, :cond_3e

    .line 174
    const/4 v0, 0x0

    .line 175
    .local v0, "nb":Lsun/nio/fs/NativeBuffer;
    move-object v8, v3

    check-cast v8, Lsun/nio/ch/DirectBuffer;

    invoke-interface {v8}, Lsun/nio/ch/DirectBuffer;->address()J

    move-result-wide v8

    int-to-long v10, v5

    add-long/2addr v8, v10

    move-wide v11, v8

    move-object v8, v0

    .local v8, "address":J
    goto :goto_48

    .line 178
    .end local v0    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v8    # "address":J
    :cond_3e
    invoke-static {v7}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 179
    .restart local v0    # "nb":Lsun/nio/fs/NativeBuffer;
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v8

    move-wide v11, v8

    move-object v8, v0

    .line 182
    .end local v0    # "nb":Lsun/nio/fs/NativeBuffer;
    .local v8, "nb":Lsun/nio/fs/NativeBuffer;
    .local v11, "address":J
    :goto_48
    const/4 v9, -0x1

    .line 184
    .local v9, "fd":I
    :try_start_49
    iget-object v0, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v10, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->followLinks:Z

    invoke-virtual {v0, v10}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v0
    :try_end_51
    .catch Lsun/nio/fs/UnixException; {:try_start_49 .. :try_end_51} :catch_53

    move v9, v0

    .line 187
    goto :goto_59

    .line 185
    :catch_53
    move-exception v0

    .line 186
    .local v0, "x":Lsun/nio/fs/UnixException;
    iget-object v10, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v10}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 190
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_59
    :try_start_59
    iget-object v0, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-direct {v1, v0, v2}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->nameAsBytes(Lsun/nio/fs/UnixPath;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v9, v0, v11, v12, v7}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr(I[BJI)I

    move-result v0
    :try_end_63
    .catch Lsun/nio/fs/UnixException; {:try_start_59 .. :try_end_63} :catch_c2
    .catchall {:try_start_59 .. :try_end_63} :catchall_bd

    .line 193
    .local v0, "n":I
    if-nez v7, :cond_8a

    .line 194
    if-gtz v0, :cond_77

    .line 196
    nop

    .line 212
    :try_start_68
    invoke-static {v9}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_71

    .line 215
    if-eqz v8, :cond_70

    .line 216
    invoke-virtual {v8}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 196
    :cond_70
    return v4

    .line 215
    .end local v0    # "n":I
    :catchall_71
    move-exception v0

    move/from16 v18, v5

    move v4, v9

    goto/16 :goto_117

    .line 195
    .restart local v0    # "n":I
    :cond_77
    :try_start_77
    new-instance v4, Lsun/nio/fs/UnixException;

    sget v10, Lsun/nio/fs/UnixConstants;->ERANGE:I

    invoke-direct {v4, v10}, Lsun/nio/fs/UnixException;-><init>(I)V

    .end local v5    # "pos":I
    .end local v6    # "lim":I
    .end local v7    # "rem":I
    .end local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v9    # "fd":I
    .end local v11    # "address":J
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "dst":Ljava/nio/ByteBuffer;
    throw v4
    :try_end_7f
    .catch Lsun/nio/fs/UnixException; {:try_start_77 .. :try_end_7f} :catch_85
    .catchall {:try_start_77 .. :try_end_7f} :catchall_7f

    .line 212
    .end local v0    # "n":I
    .restart local v5    # "pos":I
    .restart local v6    # "lim":I
    .restart local v7    # "rem":I
    .restart local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .restart local v9    # "fd":I
    .restart local v11    # "address":J
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "dst":Ljava/nio/ByteBuffer;
    :catchall_7f
    move-exception v0

    move/from16 v18, v5

    move v4, v9

    goto/16 :goto_112

    .line 206
    :catch_85
    move-exception v0

    move/from16 v18, v5

    move v4, v9

    goto :goto_db

    .line 200
    .restart local v0    # "n":I
    :cond_8a
    if-eqz v8, :cond_c7

    .line 201
    :try_start_8c
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v4

    add-int/2addr v4, v5

    sget v10, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I
    :try_end_93
    .catch Lsun/nio/fs/UnixException; {:try_start_8c .. :try_end_93} :catch_c2
    .catchall {:try_start_8c .. :try_end_93} :catchall_bd

    add-int/2addr v4, v10

    .line 202
    .local v4, "off":I
    move v10, v9

    .end local v9    # "fd":I
    .local v10, "fd":I
    :try_start_95
    sget-object v9, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v13
    :try_end_9b
    .catch Lsun/nio/fs/UnixException; {:try_start_95 .. :try_end_9b} :catch_b8
    .catchall {:try_start_95 .. :try_end_9b} :catchall_b3

    int-to-long v14, v4

    move/from16 v19, v4

    move/from16 v18, v5

    .end local v4    # "off":I
    .end local v5    # "pos":I
    .local v18, "pos":I
    .local v19, "off":I
    int-to-long v4, v0

    move/from16 v16, v10

    .end local v10    # "fd":I
    .local v16, "fd":I
    const/4 v10, 0x0

    move-wide/from16 v20, v4

    move/from16 v4, v16

    move-wide/from16 v16, v20

    .end local v16    # "fd":I
    .local v4, "fd":I
    :try_start_aa
    invoke-virtual/range {v9 .. v17}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    goto :goto_ca

    .line 212
    .end local v0    # "n":I
    .end local v19    # "off":I
    :catchall_ae
    move-exception v0

    goto/16 :goto_112

    .line 206
    :catch_b1
    move-exception v0

    goto :goto_db

    .line 212
    .end local v4    # "fd":I
    .end local v18    # "pos":I
    .restart local v5    # "pos":I
    .restart local v10    # "fd":I
    :catchall_b3
    move-exception v0

    move/from16 v18, v5

    move v4, v10

    .end local v5    # "pos":I
    .end local v10    # "fd":I
    .restart local v4    # "fd":I
    .restart local v18    # "pos":I
    goto :goto_112

    .line 206
    .end local v4    # "fd":I
    .end local v18    # "pos":I
    .restart local v5    # "pos":I
    .restart local v10    # "fd":I
    :catch_b8
    move-exception v0

    move/from16 v18, v5

    move v4, v10

    .end local v5    # "pos":I
    .end local v10    # "fd":I
    .restart local v4    # "fd":I
    .restart local v18    # "pos":I
    goto :goto_db

    .line 212
    .end local v4    # "fd":I
    .end local v18    # "pos":I
    .restart local v5    # "pos":I
    .restart local v9    # "fd":I
    :catchall_bd
    move-exception v0

    move/from16 v18, v5

    move v4, v9

    .end local v5    # "pos":I
    .end local v9    # "fd":I
    .restart local v4    # "fd":I
    .restart local v18    # "pos":I
    goto :goto_112

    .line 206
    .end local v4    # "fd":I
    .end local v18    # "pos":I
    .restart local v5    # "pos":I
    .restart local v9    # "fd":I
    :catch_c2
    move-exception v0

    move/from16 v18, v5

    move v4, v9

    .end local v5    # "pos":I
    .end local v9    # "fd":I
    .restart local v4    # "fd":I
    .restart local v18    # "pos":I
    goto :goto_db

    .line 200
    .end local v4    # "fd":I
    .end local v18    # "pos":I
    .restart local v0    # "n":I
    .restart local v5    # "pos":I
    .restart local v9    # "fd":I
    :cond_c7
    move/from16 v18, v5

    move v4, v9

    .line 204
    .end local v5    # "pos":I
    .end local v9    # "fd":I
    .restart local v4    # "fd":I
    .restart local v18    # "pos":I
    :goto_ca
    add-int v5, v18, v0

    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_cf
    .catch Lsun/nio/fs/UnixException; {:try_start_aa .. :try_end_cf} :catch_b1
    .catchall {:try_start_aa .. :try_end_cf} :catchall_ae

    .line 205
    nop

    .line 212
    :try_start_d0
    invoke-static {v4}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V
    :try_end_d3
    .catchall {:try_start_d0 .. :try_end_d3} :catchall_d9

    .line 215
    if-eqz v8, :cond_d8

    .line 216
    invoke-virtual {v8}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 205
    :cond_d8
    return v0

    .line 215
    .end local v0    # "n":I
    :catchall_d9
    move-exception v0

    goto :goto_117

    .line 206
    :goto_db
    nop

    .line 207
    .local v0, "x":Lsun/nio/fs/UnixException;
    :try_start_dc
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v5

    sget v9, Lsun/nio/fs/UnixConstants;->ERANGE:I

    if-ne v5, v9, :cond_e7

    .line 208
    const-string v5, "Insufficient space in buffer"

    goto :goto_eb

    :cond_e7
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->getMessage()Ljava/lang/String;

    move-result-object v5

    :goto_eb
    nop

    .line 209
    .local v5, "msg":Ljava/lang/String;
    new-instance v9, Ljava/nio/file/FileSystemException;

    iget-object v10, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v10}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v10

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Error reading extended attribute \'"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "\': "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x0

    invoke-direct {v9, v10, v14, v13}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .end local v4    # "fd":I
    .end local v6    # "lim":I
    .end local v7    # "rem":I
    .end local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v11    # "address":J
    .end local v18    # "pos":I
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "dst":Ljava/nio/ByteBuffer;
    throw v9
    :try_end_112
    .catchall {:try_start_dc .. :try_end_112} :catchall_ae

    .line 212
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local v5    # "msg":Ljava/lang/String;
    .restart local v4    # "fd":I
    .restart local v6    # "lim":I
    .restart local v7    # "rem":I
    .restart local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .restart local v11    # "address":J
    .restart local v18    # "pos":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "dst":Ljava/nio/ByteBuffer;
    :goto_112
    :try_start_112
    invoke-static {v4}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 213
    nop

    .end local v4    # "fd":I
    .end local v6    # "lim":I
    .end local v7    # "rem":I
    .end local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v11    # "address":J
    .end local v18    # "pos":I
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "dst":Ljava/nio/ByteBuffer;
    throw v0
    :try_end_117
    .catchall {:try_start_112 .. :try_end_117} :catchall_d9

    .line 215
    .restart local v4    # "fd":I
    .restart local v6    # "lim":I
    .restart local v7    # "rem":I
    .restart local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .restart local v11    # "address":J
    .restart local v18    # "pos":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "dst":Ljava/nio/ByteBuffer;
    :goto_117
    if-eqz v8, :cond_11c

    .line 216
    invoke-virtual {v8}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 217
    :cond_11c
    throw v0

    .line 165
    .end local v4    # "fd":I
    .end local v6    # "lim":I
    .end local v7    # "rem":I
    .end local v8    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v11    # "address":J
    .end local v18    # "pos":I
    :cond_11d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "Read-only buffer"

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api size(Ljava/lang/String;)I
    .registers 8
    .param p1, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 138
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 139
    iget-object v0, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getPathForPermissionCheck()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v2, v1}, Lsun/nio/fs/AbstractUserDefinedFileAttributeView;->checkAccess(Ljava/lang/String;ZZ)V

    .line 141
    :cond_11
    const/4 v0, -0x1

    .line 143
    .local v0, "fd":I
    :try_start_12
    iget-object v2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v3, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->followLinks:Z

    invoke-virtual {v2, v3}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v2
    :try_end_1a
    .catch Lsun/nio/fs/UnixException; {:try_start_12 .. :try_end_1a} :catch_1c

    move v0, v2

    .line 146
    goto :goto_22

    .line 144
    :catch_1c
    move-exception v2

    .line 145
    .local v2, "x":Lsun/nio/fs/UnixException;
    iget-object v3, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v2, v3}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 149
    .end local v2    # "x":Lsun/nio/fs/UnixException;
    :goto_22
    :try_start_22
    iget-object v2, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-direct {p0, v2, p1}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->nameAsBytes(Lsun/nio/fs/UnixPath;Ljava/lang/String;)[B

    move-result-object v2

    const-wide/16 v3, 0x0

    invoke-static {v0, v2, v3, v4, v1}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr(I[BJI)I

    move-result v1
    :try_end_2e
    .catch Lsun/nio/fs/UnixException; {:try_start_22 .. :try_end_2e} :catch_34
    .catchall {:try_start_22 .. :try_end_2e} :catchall_32

    .line 155
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 149
    return v1

    .line 155
    :catchall_32
    move-exception v1

    goto :goto_60

    .line 150
    :catch_34
    move-exception v1

    nop

    .line 151
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_36
    new-instance v2, Ljava/nio/file/FileSystemException;

    iget-object v3, p0, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v3}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to get size of extended attribute \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\': "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 153
    invoke-virtual {v1}, Lsun/nio/fs/UnixException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v4}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .end local v0    # "fd":I
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    throw v2
    :try_end_60
    .catchall {:try_start_36 .. :try_end_60} :catchall_32

    .line 155
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    .restart local v0    # "fd":I
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    :goto_60
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 156
    throw v1
.end method

.method public whitelist test-api write(Ljava/lang/String;Ljava/nio/ByteBuffer;)I
    .registers 20
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "src"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    const/4 v4, 0x0

    if-eqz v0, :cond_17

    .line 223
    iget-object v0, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getPathForPermissionCheck()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x1

    invoke-virtual {v1, v0, v4, v5}, Lsun/nio/fs/AbstractUserDefinedFileAttributeView;->checkAccess(Ljava/lang/String;ZZ)V

    .line 225
    :cond_17
    invoke-virtual {v3}, Ljava/nio/Buffer;->position()I

    move-result v5

    .line 226
    .local v5, "pos":I
    invoke-virtual {v3}, Ljava/nio/Buffer;->limit()I

    move-result v6

    .line 227
    .local v6, "lim":I
    nop

    .line 228
    if-gt v5, v6, :cond_24

    sub-int v4, v6, v5

    .line 232
    .local v4, "rem":I
    :cond_24
    instance-of v0, v3, Lsun/nio/ch/DirectBuffer;

    if-eqz v0, :cond_35

    .line 233
    const/4 v0, 0x0

    .line 234
    .local v0, "nb":Lsun/nio/fs/NativeBuffer;
    move-object v7, v3

    check-cast v7, Lsun/nio/ch/DirectBuffer;

    invoke-interface {v7}, Lsun/nio/ch/DirectBuffer;->address()J

    move-result-wide v7

    int-to-long v9, v5

    add-long/2addr v7, v9

    move-wide v12, v7

    move-object v7, v0

    .local v7, "address":J
    goto :goto_71

    .line 237
    .end local v0    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v7    # "address":J
    :cond_35
    invoke-static {v4}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 238
    .restart local v0    # "nb":Lsun/nio/fs/NativeBuffer;
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v12

    .line 240
    .local v12, "address":J
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->hasArray()Z

    move-result v7

    if-eqz v7, :cond_5e

    .line 242
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->arrayOffset()I

    move-result v7

    add-int/2addr v7, v5

    sget v8, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    add-int/2addr v7, v8

    .line 243
    .local v7, "off":I
    sget-object v8, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    move-object v9, v8

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v8

    move-object v11, v9

    int-to-long v9, v7

    move v14, v7

    move-object v7, v11

    .end local v7    # "off":I
    .local v14, "off":I
    const/4 v11, 0x0

    move/from16 v16, v14

    .end local v14    # "off":I
    .local v16, "off":I
    int-to-long v14, v4

    invoke-virtual/range {v7 .. v15}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 244
    .end local v16    # "off":I
    goto :goto_70

    .line 246
    :cond_5e
    new-array v8, v4, [B

    .line 247
    .local v8, "tmp":[B
    invoke-virtual {v3, v8}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 248
    invoke-virtual {v3, v5}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 249
    sget-object v7, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->unsafe:Ljdk/internal/misc/Unsafe;

    sget v9, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v9, v9

    const/4 v11, 0x0

    int-to-long v14, v4

    invoke-virtual/range {v7 .. v15}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 254
    .end local v8    # "tmp":[B
    :goto_70
    move-object v7, v0

    .end local v0    # "nb":Lsun/nio/fs/NativeBuffer;
    .local v7, "nb":Lsun/nio/fs/NativeBuffer;
    :goto_71
    const/4 v8, -0x1

    .line 256
    .local v8, "fd":I
    :try_start_72
    iget-object v0, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v9, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->followLinks:Z

    invoke-virtual {v0, v9}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v0
    :try_end_7a
    .catch Lsun/nio/fs/UnixException; {:try_start_72 .. :try_end_7a} :catch_7c

    move v8, v0

    .line 259
    goto :goto_82

    .line 257
    :catch_7c
    move-exception v0

    .line 258
    .local v0, "x":Lsun/nio/fs/UnixException;
    iget-object v9, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v9}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 262
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_82
    :try_start_82
    iget-object v0, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-direct {v1, v0, v2}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->nameAsBytes(Lsun/nio/fs/UnixPath;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v8, v0, v12, v13, v4}, Lsun/nio/fs/LinuxNativeDispatcher;->fsetxattr(I[BJI)V

    .line 263
    add-int v0, v5, v4

    invoke-virtual {v3, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    :try_end_90
    .catch Lsun/nio/fs/UnixException; {:try_start_82 .. :try_end_90} :catch_9e
    .catchall {:try_start_82 .. :try_end_90} :catchall_9c

    .line 264
    nop

    .line 270
    :try_start_91
    invoke-static {v8}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_9a

    .line 273
    if-eqz v7, :cond_99

    .line 274
    invoke-virtual {v7}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 264
    :cond_99
    return v4

    .line 273
    :catchall_9a
    move-exception v0

    goto :goto_cf

    .line 270
    :catchall_9c
    move-exception v0

    goto :goto_ca

    .line 265
    :catch_9e
    move-exception v0

    nop

    .line 266
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    :try_start_a0
    new-instance v9, Ljava/nio/file/FileSystemException;

    iget-object v10, v1, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v10}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Error writing extended attribute \'"

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "\': "

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->getMessage()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const/4 v14, 0x0

    invoke-direct {v9, v10, v14, v11}, Ljava/nio/file/FileSystemException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .end local v4    # "rem":I
    .end local v5    # "pos":I
    .end local v6    # "lim":I
    .end local v7    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v8    # "fd":I
    .end local v12    # "address":J
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "src":Ljava/nio/ByteBuffer;
    throw v9
    :try_end_ca
    .catchall {:try_start_a0 .. :try_end_ca} :catchall_9c

    .line 270
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .restart local v4    # "rem":I
    .restart local v5    # "pos":I
    .restart local v6    # "lim":I
    .restart local v7    # "nb":Lsun/nio/fs/NativeBuffer;
    .restart local v8    # "fd":I
    .restart local v12    # "address":J
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "src":Ljava/nio/ByteBuffer;
    :goto_ca
    :try_start_ca
    invoke-static {v8}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 271
    nop

    .end local v4    # "rem":I
    .end local v5    # "pos":I
    .end local v6    # "lim":I
    .end local v7    # "nb":Lsun/nio/fs/NativeBuffer;
    .end local v8    # "fd":I
    .end local v12    # "address":J
    .end local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "src":Ljava/nio/ByteBuffer;
    throw v0
    :try_end_cf
    .catchall {:try_start_ca .. :try_end_cf} :catchall_9a

    .line 273
    .restart local v4    # "rem":I
    .restart local v5    # "pos":I
    .restart local v6    # "lim":I
    .restart local v7    # "nb":Lsun/nio/fs/NativeBuffer;
    .restart local v8    # "fd":I
    .restart local v12    # "address":J
    .restart local p0    # "this":Lsun/nio/fs/LinuxUserDefinedFileAttributeView;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "src":Ljava/nio/ByteBuffer;
    :goto_cf
    if-eqz v7, :cond_d4

    .line 274
    invoke-virtual {v7}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 275
    :cond_d4
    throw v0
.end method
