.class Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
.super Ljava/lang/Object;
.source "UnixSecureDirectoryStream.java"

# interfaces
.implements Ljava/nio/file/attribute/BasicFileAttributeView;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/UnixSecureDirectoryStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "BasicFileAttributeViewImpl"
.end annotation


# instance fields
.field final blacklist file:Lsun/nio/fs/UnixPath;

.field final blacklist followLinks:Z

.field final synthetic blacklist this$0:Lsun/nio/fs/UnixSecureDirectoryStream;


# direct methods
.method static bridge synthetic blacklist -$$Nest$mcheckWriteAccess(Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->checkWriteAccess()V

    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixSecureDirectoryStream;Lsun/nio/fs/UnixPath;Z)V
    .registers 4
    .param p2, "file"    # Lsun/nio/fs/UnixPath;
    .param p3, "followLinks"    # Z
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    iput-object p2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    .line 337
    iput-boolean p3, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->followLinks:Z

    .line 338
    return-void
.end method

.method private blacklist checkWriteAccess()V
    .registers 4

    .line 353
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 354
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_2b

    .line 355
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    if-nez v1, :cond_18

    .line 356
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->directory()Lsun/nio/fs/UnixPath;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->checkWrite()V

    goto :goto_2b

    .line 358
    :cond_18
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->directory()Lsun/nio/fs/UnixPath;

    move-result-object v1

    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixPath;->resolve(Ljava/nio/file/Path;)Lsun/nio/fs/UnixPath;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 361
    :cond_2b
    :goto_2b
    return-void
.end method


# virtual methods
.method public whitelist test-api name()Ljava/lang/String;
    .registers 2

    .line 365
    const-string v0, "basic"

    return-object v0
.end method

.method blacklist open()I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 341
    sget v0, Lsun/nio/fs/UnixConstants;->O_RDONLY:I

    .line 342
    .local v0, "oflags":I
    iget-boolean v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->followLinks:Z

    if-nez v1, :cond_9

    .line 343
    sget v1, Lsun/nio/fs/UnixConstants;->O_NOFOLLOW:I

    or-int/2addr v0, v1

    .line 345
    :cond_9
    :try_start_9
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetdfd(Lsun/nio/fs/UnixSecureDirectoryStream;)I

    move-result v1

    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v2}, Lsun/nio/fs/UnixPath;->asByteArray()[B

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Lsun/nio/fs/UnixNativeDispatcher;->openat(I[BII)I

    move-result v1
    :try_end_1a
    .catch Lsun/nio/fs/UnixException; {:try_start_9 .. :try_end_1a} :catch_1b

    return v1

    .line 346
    :catch_1b
    move-exception v1

    .line 347
    .local v1, "x":Lsun/nio/fs/UnixException;
    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 348
    const/4 v2, -0x1

    return v2
.end method

.method public whitelist test-api readAttributes()Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 370
    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v0}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 372
    :try_start_d
    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v0}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixDirectoryStream;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_8e

    .line 375
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 376
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_46

    .line 377
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    if-nez v1, :cond_33

    .line 378
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->directory()Lsun/nio/fs/UnixPath;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->checkRead()V

    goto :goto_46

    .line 395
    .end local v0    # "sm":Ljava/lang/SecurityManager;
    :catchall_31
    move-exception v0

    goto :goto_94

    .line 380
    .restart local v0    # "sm":Ljava/lang/SecurityManager;
    :cond_33
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->directory()Lsun/nio/fs/UnixPath;

    move-result-object v1

    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixPath;->resolve(Ljava/nio/file/Path;)Lsun/nio/fs/UnixPath;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->checkRead()V
    :try_end_46
    .catchall {:try_start_d .. :try_end_46} :catchall_31

    .line 384
    :cond_46
    :goto_46
    :try_start_46
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    if-nez v1, :cond_57

    .line 385
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetdfd(Lsun/nio/fs/UnixSecureDirectoryStream;)I

    move-result v1

    invoke-static {v1}, Lsun/nio/fs/UnixFileAttributes;->get(I)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v1

    goto :goto_65

    .line 390
    :catch_55
    move-exception v1

    goto :goto_78

    .line 386
    :cond_57
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetdfd(Lsun/nio/fs/UnixSecureDirectoryStream;)I

    move-result v1

    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v3, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->followLinks:Z

    invoke-static {v1, v2, v3}, Lsun/nio/fs/UnixFileAttributes;->get(ILsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v1

    :goto_65
    nop

    .line 389
    .local v1, "attrs":Lsun/nio/fs/UnixFileAttributes;
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->asBasicFileAttributes()Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v2
    :try_end_6a
    .catch Lsun/nio/fs/UnixException; {:try_start_46 .. :try_end_6a} :catch_55
    .catchall {:try_start_46 .. :try_end_6a} :catchall_31

    .line 395
    iget-object v3, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v3}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v3

    invoke-virtual {v3}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 389
    return-object v2

    .line 390
    .end local v1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    :goto_78
    nop

    .line 391
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_79
    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_7e
    .catchall {:try_start_79 .. :try_end_7e} :catchall_31

    .line 392
    nop

    .line 395
    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v2}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v2

    invoke-virtual {v2}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 392
    const/4 v2, 0x0

    return-object v2

    .line 373
    .end local v0    # "sm":Ljava/lang/SecurityManager;
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :cond_8e
    :try_start_8e
    new-instance v0, Ljava/nio/file/ClosedDirectoryStreamException;

    invoke-direct {v0}, Ljava/nio/file/ClosedDirectoryStreamException;-><init>()V

    .end local p0    # "this":Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
    throw v0
    :try_end_94
    .catchall {:try_start_8e .. :try_end_94} :catchall_31

    .line 395
    .restart local p0    # "this":Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
    :goto_94
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 396
    throw v0
.end method

.method public whitelist test-api setTimes(Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;)V
    .registers 9
    .param p1, "lastModifiedTime"    # Ljava/nio/file/attribute/FileTime;
    .param p2, "lastAccessTime"    # Ljava/nio/file/attribute/FileTime;
    .param p3, "createTime"    # Ljava/nio/file/attribute/FileTime;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 405
    invoke-direct {p0}, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->checkWriteAccess()V

    .line 407
    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v0}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 409
    :try_start_10
    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v0}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixDirectoryStream;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_87

    .line 412
    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    nop

    if-nez v0, :cond_2a

    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v0}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetdfd(Lsun/nio/fs/UnixSecureDirectoryStream;)I

    move-result v0

    goto :goto_2e

    .line 439
    :catchall_28
    move-exception v0

    goto :goto_8d

    .line 412
    :cond_2a
    invoke-virtual {p0}, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->open()I

    move-result v0
    :try_end_2e
    .catchall {:try_start_10 .. :try_end_2e} :catchall_28

    :goto_2e
    nop

    .line 415
    .local v0, "fd":I
    if-eqz p1, :cond_33

    if-nez p2, :cond_51

    .line 417
    :cond_33
    :try_start_33
    invoke-static {v0}, Lsun/nio/fs/UnixFileAttributes;->get(I)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v1

    .line 418
    .local v1, "attrs":Lsun/nio/fs/UnixFileAttributes;
    if-nez p1, :cond_43

    .line 419
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v2

    move-object p1, v2

    goto :goto_43

    .line 435
    .end local v1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    :catchall_3f
    move-exception v1

    goto :goto_7e

    .line 422
    :catch_41
    move-exception v1

    goto :goto_4b

    .line 420
    .restart local v1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    :cond_43
    :goto_43
    if-nez p2, :cond_4a

    .line 421
    invoke-virtual {v1}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v2
    :try_end_49
    .catch Lsun/nio/fs/UnixException; {:try_start_33 .. :try_end_49} :catch_41
    .catchall {:try_start_33 .. :try_end_49} :catchall_3f

    move-object p2, v2

    .line 424
    .end local v1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    :cond_4a
    goto :goto_51

    .line 422
    :goto_4b
    nop

    .line 423
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_4c
    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_51
    .catchall {:try_start_4c .. :try_end_51} :catchall_3f

    .line 428
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :cond_51
    :goto_51
    :try_start_51
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    .line 429
    invoke-virtual {p2, v1}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    .line 430
    invoke-virtual {p1, v3}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 428
    invoke-static {v0, v1, v2, v3, v4}, Lsun/nio/fs/UnixNativeDispatcher;->futimes(IJJ)V
    :try_end_60
    .catch Lsun/nio/fs/UnixException; {:try_start_51 .. :try_end_60} :catch_61
    .catchall {:try_start_51 .. :try_end_60} :catchall_3f

    .line 433
    goto :goto_68

    .line 431
    :catch_61
    move-exception v1

    nop

    .line 432
    .restart local v1    # "x":Lsun/nio/fs/UnixException;
    :try_start_63
    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v1, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_68
    .catchall {:try_start_63 .. :try_end_68} :catchall_3f

    .line 435
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_68
    :try_start_68
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    if-eqz v1, :cond_6f

    .line 436
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V
    :try_end_6f
    .catchall {:try_start_68 .. :try_end_6f} :catchall_28

    .line 439
    .end local v0    # "fd":I
    :cond_6f
    iget-object v0, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v0}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 440
    nop

    .line 441
    return-void

    .line 435
    .restart local v0    # "fd":I
    :goto_7e
    :try_start_7e
    iget-object v2, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->file:Lsun/nio/fs/UnixPath;

    if-eqz v2, :cond_85

    .line 436
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 437
    :cond_85
    nop

    .end local p0    # "this":Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
    .end local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .end local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .end local p3    # "createTime":Ljava/nio/file/attribute/FileTime;
    throw v1

    .line 410
    .end local v0    # "fd":I
    .restart local p0    # "this":Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
    .restart local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .restart local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .restart local p3    # "createTime":Ljava/nio/file/attribute/FileTime;
    :cond_87
    new-instance v0, Ljava/nio/file/ClosedDirectoryStreamException;

    invoke-direct {v0}, Ljava/nio/file/ClosedDirectoryStreamException;-><init>()V

    .end local p0    # "this":Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
    .end local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .end local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .end local p3    # "createTime":Ljava/nio/file/attribute/FileTime;
    throw v0
    :try_end_8d
    .catchall {:try_start_7e .. :try_end_8d} :catchall_28

    .line 439
    .restart local p0    # "this":Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;
    .restart local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .restart local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .restart local p3    # "createTime":Ljava/nio/file/attribute/FileTime;
    :goto_8d
    iget-object v1, p0, Lsun/nio/fs/UnixSecureDirectoryStream$BasicFileAttributeViewImpl;->this$0:Lsun/nio/fs/UnixSecureDirectoryStream;

    invoke-static {v1}, Lsun/nio/fs/UnixSecureDirectoryStream;->-$$Nest$fgetds(Lsun/nio/fs/UnixSecureDirectoryStream;)Lsun/nio/fs/UnixDirectoryStream;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixDirectoryStream;->readLock()Ljava/util/concurrent/locks/Lock;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 440
    throw v0
.end method
