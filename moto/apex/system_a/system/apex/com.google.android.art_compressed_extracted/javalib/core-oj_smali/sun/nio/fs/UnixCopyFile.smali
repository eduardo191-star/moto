.class Lsun/nio/fs/UnixCopyFile;
.super Ljava/lang/Object;
.source "UnixCopyFile.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/fs/UnixCopyFile$Flags;
    }
.end annotation


# direct methods
.method static bridge synthetic blacklist -$$Nest$smcopyFile(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;J)V
    .registers 6

    .line 0
    invoke-static/range {p0 .. p5}, Lsun/nio/fs/UnixCopyFile;->copyFile(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;J)V

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static varargs blacklist copy(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;[Ljava/nio/file/CopyOption;)V
    .registers 13
    .param p0, "source"    # Lsun/nio/fs/UnixPath;
    .param p1, "target"    # Lsun/nio/fs/UnixPath;
    .param p2, "options"    # [Ljava/nio/file/CopyOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 532
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v1

    .line 533
    .local v1, "sm":Ljava/lang/SecurityManager;
    if-eqz v1, :cond_c

    .line 534
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->checkRead()V

    .line 535
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 539
    :cond_c
    invoke-static {p2}, Lsun/nio/fs/UnixCopyFile$Flags;->fromCopyOptions([Ljava/nio/file/CopyOption;)Lsun/nio/fs/UnixCopyFile$Flags;

    move-result-object v5

    .line 541
    .local v5, "flags":Lsun/nio/fs/UnixCopyFile$Flags;
    const/4 v2, 0x0

    .line 542
    .local v2, "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    const/4 v3, 0x0

    .line 546
    .local v3, "targetAttrs":Lsun/nio/fs/UnixFileAttributes;
    :try_start_12
    iget-boolean v0, v5, Lsun/nio/fs/UnixCopyFile$Flags;->followLinks:Z

    invoke-static {p0, v0}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0
    :try_end_18
    .catch Lsun/nio/fs/UnixException; {:try_start_12 .. :try_end_18} :catch_1a

    move-object v2, v0

    .line 549
    goto :goto_1e

    .line 547
    :catch_1a
    move-exception v0

    .line 548
    .local v0, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0, p0}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 552
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_1e
    if-eqz v1, :cond_30

    invoke-virtual {v2}, Lsun/nio/fs/UnixFileAttributes;->isSymbolicLink()Z

    move-result v0

    if-eqz v0, :cond_30

    .line 553
    new-instance v0, Ljava/nio/file/LinkPermission;

    const-string v4, "symbolic"

    invoke-direct {v0, v4}, Ljava/nio/file/LinkPermission;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    .line 558
    :cond_30
    const/4 v4, 0x0

    :try_start_31
    invoke-static {p1, v4}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0
    :try_end_35
    .catch Lsun/nio/fs/UnixException; {:try_start_31 .. :try_end_35} :catch_38

    move-object v3, v0

    .line 561
    move-object v8, v3

    goto :goto_3a

    .line 559
    :catch_38
    move-exception v0

    move-object v8, v3

    .line 562
    .end local v3    # "targetAttrs":Lsun/nio/fs/UnixFileAttributes;
    .local v8, "targetAttrs":Lsun/nio/fs/UnixFileAttributes;
    :goto_3a
    if-eqz v8, :cond_3d

    const/4 v4, 0x1

    :cond_3d
    move v9, v4

    .line 568
    .local v9, "targetExists":Z
    if-eqz v9, :cond_8b

    .line 569
    invoke-virtual {v2, v8}, Lsun/nio/fs/UnixFileAttributes;->isSameFile(Lsun/nio/fs/UnixFileAttributes;)Z

    move-result v0

    if-eqz v0, :cond_47

    .line 570
    return-void

    .line 571
    :cond_47
    iget-boolean v0, v5, Lsun/nio/fs/UnixCopyFile$Flags;->replaceExisting:Z

    if-eqz v0, :cond_81

    .line 575
    :try_start_4b
    invoke-virtual {v8}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 576
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V

    goto :goto_5a

    .line 580
    :catch_55
    move-exception v0

    goto :goto_5b

    .line 578
    :cond_57
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_5a
    .catch Lsun/nio/fs/UnixException; {:try_start_4b .. :try_end_5a} :catch_55

    .line 589
    :goto_5a
    goto :goto_8b

    .line 580
    :goto_5b
    nop

    .line 582
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v8}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_7d

    .line 583
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->EEXIST:I

    if-eq v3, v4, :cond_73

    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->ENOTEMPTY:I

    if-eq v3, v4, :cond_73

    goto :goto_7d

    .line 585
    :cond_73
    new-instance v3, Ljava/nio/file/DirectoryNotEmptyException;

    .line 586
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/nio/file/DirectoryNotEmptyException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 588
    :cond_7d
    :goto_7d
    invoke-virtual {v0, p1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    goto :goto_8b

    .line 572
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :cond_81
    new-instance v0, Ljava/nio/file/FileAlreadyExistsException;

    .line 573
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/nio/file/FileAlreadyExistsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 593
    :cond_8b
    :goto_8b
    invoke-virtual {v2}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 594
    invoke-static {p0, v2, p1, v5}, Lsun/nio/fs/UnixCopyFile;->copyDirectory(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V

    .line 595
    return-void

    .line 597
    :cond_95
    invoke-virtual {v2}, Lsun/nio/fs/UnixFileAttributes;->isSymbolicLink()Z

    move-result v0

    if-eqz v0, :cond_9f

    .line 598
    invoke-static {p0, v2, p1, v5}, Lsun/nio/fs/UnixCopyFile;->copyLink(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V

    .line 599
    return-void

    .line 601
    :cond_9f
    iget-boolean v0, v5, Lsun/nio/fs/UnixCopyFile$Flags;->interruptible:Z

    if-nez v0, :cond_ac

    .line 603
    const-wide/16 v6, 0x0

    move-object v4, p1

    move-object v3, v2

    move-object v2, p0

    .end local p0    # "source":Lsun/nio/fs/UnixPath;
    .end local p1    # "target":Lsun/nio/fs/UnixPath;
    .local v2, "source":Lsun/nio/fs/UnixPath;
    .local v3, "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    .local v4, "target":Lsun/nio/fs/UnixPath;
    invoke-static/range {v2 .. v7}, Lsun/nio/fs/UnixCopyFile;->copyFile(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;J)V

    .line 604
    return-void

    .line 608
    .end local v3    # "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    .end local v4    # "target":Lsun/nio/fs/UnixPath;
    .local v2, "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    .restart local p0    # "source":Lsun/nio/fs/UnixPath;
    .restart local p1    # "target":Lsun/nio/fs/UnixPath;
    :cond_ac
    move-object v4, p1

    move-object v3, v2

    move-object v2, p0

    .end local p0    # "source":Lsun/nio/fs/UnixPath;
    .end local p1    # "target":Lsun/nio/fs/UnixPath;
    .local v2, "source":Lsun/nio/fs/UnixPath;
    .restart local v3    # "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    .restart local v4    # "target":Lsun/nio/fs/UnixPath;
    move-object p0, v3

    .line 609
    .local p0, "attrsToCopy":Lsun/nio/fs/UnixFileAttributes;
    new-instance p1, Lsun/nio/fs/UnixCopyFile$1;

    invoke-direct {p1, v2, p0, v4, v5}, Lsun/nio/fs/UnixCopyFile$1;-><init>(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V

    .line 616
    .local p1, "copyTask":Lsun/nio/fs/Cancellable;
    :try_start_b5
    invoke-static {p1}, Lsun/nio/fs/Cancellable;->runInterruptibly(Lsun/nio/fs/Cancellable;)V
    :try_end_b8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_b5 .. :try_end_b8} :catch_ba

    .line 622
    nop

    .line 623
    return-void

    .line 617
    :catch_ba
    move-exception v0

    .line 618
    .local v0, "e":Ljava/util/concurrent/ExecutionException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v6

    .line 619
    .local v6, "t":Ljava/lang/Throwable;
    instance-of v7, v6, Ljava/io/IOException;

    if-eqz v7, :cond_c7

    .line 620
    move-object v7, v6

    check-cast v7, Ljava/io/IOException;

    throw v7

    .line 621
    :cond_c7
    new-instance v7, Ljava/io/IOException;

    invoke-direct {v7, v6}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    throw v7
.end method

.method private static blacklist copyDirectory(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V
    .registers 11
    .param p0, "source"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .param p2, "target"    # Lsun/nio/fs/UnixPath;
    .param p3, "flags"    # Lsun/nio/fs/UnixCopyFile$Flags;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    :try_start_0
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v0

    invoke-static {p2, v0}, Lsun/nio/fs/UnixNativeDispatcher;->mkdir(Lsun/nio/fs/UnixPath;I)V
    :try_end_7
    .catch Lsun/nio/fs/UnixException; {:try_start_0 .. :try_end_7} :catch_8

    .line 142
    goto :goto_c

    .line 140
    :catch_8
    move-exception v0

    .line 141
    .local v0, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 145
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_c
    iget-boolean v0, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyBasicAttributes:Z

    if-nez v0, :cond_19

    iget-boolean v0, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z

    if-nez v0, :cond_19

    iget-boolean v0, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyNonPosixAttributes:Z

    if-nez v0, :cond_19

    .line 147
    return-void

    .line 151
    :cond_19
    const/4 v0, -0x1

    .line 153
    .local v0, "dfd":I
    const/4 v1, 0x0

    :try_start_1b
    sget v2, Lsun/nio/fs/UnixConstants;->O_RDONLY:I

    invoke-static {p2, v2, v1}, Lsun/nio/fs/UnixNativeDispatcher;->open(Lsun/nio/fs/UnixPath;II)I

    move-result v2
    :try_end_21
    .catch Lsun/nio/fs/UnixException; {:try_start_1b .. :try_end_21} :catch_23

    move v0, v2

    .line 160
    goto :goto_34

    .line 154
    :catch_23
    move-exception v2

    .line 156
    .local v2, "x":Lsun/nio/fs/UnixException;
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyNonPosixAttributes:Z

    if-eqz v3, :cond_34

    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyNonPosix:Z

    if-eqz v3, :cond_34

    .line 157
    :try_start_2c
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V
    :try_end_2f
    .catch Lsun/nio/fs/UnixException; {:try_start_2c .. :try_end_2f} :catch_30

    goto :goto_31

    :catch_30
    move-exception v3

    .line 158
    :goto_31
    invoke-virtual {v2, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 162
    .end local v2    # "x":Lsun/nio/fs/UnixException;
    :cond_34
    :goto_34
    const/4 v2, 0x0

    .line 165
    .local v2, "done":Z
    :try_start_35
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z
    :try_end_37
    .catchall {:try_start_35 .. :try_end_37} :catchall_4e

    if-eqz v3, :cond_6e

    .line 167
    if-ltz v0, :cond_53

    .line 168
    :try_start_3b
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->uid()I

    move-result v3

    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->gid()I

    move-result v4

    invoke-static {v0, v3, v4}, Lsun/nio/fs/UnixNativeDispatcher;->fchown(III)V

    .line 169
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v3

    invoke-static {v0, v3}, Lsun/nio/fs/UnixNativeDispatcher;->fchmod(II)V

    goto :goto_65

    .line 214
    :catchall_4e
    move-exception v1

    goto/16 :goto_e8

    .line 174
    :catch_51
    move-exception v3

    goto :goto_66

    .line 171
    :cond_53
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->uid()I

    move-result v3

    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->gid()I

    move-result v4

    invoke-static {p2, v3, v4}, Lsun/nio/fs/UnixNativeDispatcher;->chown(Lsun/nio/fs/UnixPath;II)V

    .line 172
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v3

    invoke-static {p2, v3}, Lsun/nio/fs/UnixNativeDispatcher;->chmod(Lsun/nio/fs/UnixPath;I)V
    :try_end_65
    .catch Lsun/nio/fs/UnixException; {:try_start_3b .. :try_end_65} :catch_51
    .catchall {:try_start_3b .. :try_end_65} :catchall_4e

    .line 178
    :goto_65
    goto :goto_6e

    .line 174
    :goto_66
    nop

    .line 176
    .local v3, "x":Lsun/nio/fs/UnixException;
    :try_start_67
    iget-boolean v4, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyPosix:Z

    if-eqz v4, :cond_6e

    .line 177
    invoke-virtual {v3, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 181
    .end local v3    # "x":Lsun/nio/fs/UnixException;
    :cond_6e
    :goto_6e
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyNonPosixAttributes:Z
    :try_end_70
    .catchall {:try_start_67 .. :try_end_70} :catchall_4e

    if-eqz v3, :cond_92

    if-ltz v0, :cond_92

    .line 182
    const/4 v3, -0x1

    .line 184
    .local v3, "sfd":I
    :try_start_75
    sget v4, Lsun/nio/fs/UnixConstants;->O_RDONLY:I

    invoke-static {p0, v4, v1}, Lsun/nio/fs/UnixNativeDispatcher;->open(Lsun/nio/fs/UnixPath;II)I

    move-result v1
    :try_end_7b
    .catch Lsun/nio/fs/UnixException; {:try_start_75 .. :try_end_7b} :catch_7d
    .catchall {:try_start_75 .. :try_end_7b} :catchall_4e

    move v3, v1

    .line 188
    goto :goto_86

    .line 185
    :catch_7d
    move-exception v1

    nop

    .line 186
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_7f
    iget-boolean v4, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyNonPosix:Z

    if-eqz v4, :cond_86

    .line 187
    invoke-virtual {v1, p0}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 189
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :cond_86
    :goto_86
    if-ltz v3, :cond_92

    .line 190
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->getFileSystem()Lsun/nio/fs/UnixFileSystem;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Lsun/nio/fs/UnixFileSystem;->copyNonPosixAttributes(II)V

    .line 191
    invoke-static {v3}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 195
    .end local v3    # "sfd":I
    :cond_92
    iget-boolean v1, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyBasicAttributes:Z
    :try_end_94
    .catchall {:try_start_7f .. :try_end_94} :catchall_4e

    if-eqz v1, :cond_da

    .line 197
    if-ltz v0, :cond_b9

    :try_start_98
    invoke-static {}, Lsun/nio/fs/UnixNativeDispatcher;->futimesSupported()Z

    move-result v1

    if-eqz v1, :cond_b9

    .line 198
    nop

    .line 199
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v3}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 200
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v5}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v5

    .line 198
    invoke-static {v0, v3, v4, v5, v6}, Lsun/nio/fs/UnixNativeDispatcher;->futimes(IJJ)V

    goto :goto_d1

    .line 206
    :catch_b7
    move-exception v1

    goto :goto_d2

    .line 202
    :cond_b9
    nop

    .line 203
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v3}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 204
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v5}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v5

    .line 202
    invoke-static {p2, v3, v4, v5, v6}, Lsun/nio/fs/UnixNativeDispatcher;->utimes(Lsun/nio/fs/UnixPath;JJ)V
    :try_end_d1
    .catch Lsun/nio/fs/UnixException; {:try_start_98 .. :try_end_d1} :catch_b7
    .catchall {:try_start_98 .. :try_end_d1} :catchall_4e

    .line 210
    :goto_d1
    goto :goto_da

    .line 206
    :goto_d2
    nop

    .line 208
    .restart local v1    # "x":Lsun/nio/fs/UnixException;
    :try_start_d3
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyBasic:Z

    if-eqz v3, :cond_da

    .line 209
    invoke-virtual {v1, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_da
    .catchall {:try_start_d3 .. :try_end_da} :catchall_4e

    .line 212
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :cond_da
    :goto_da
    const/4 v1, 0x1

    .line 214
    .end local v2    # "done":Z
    .local v1, "done":Z
    if-ltz v0, :cond_e0

    .line 215
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 216
    :cond_e0
    if-nez v1, :cond_e7

    .line 218
    :try_start_e2
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V
    :try_end_e5
    .catch Lsun/nio/fs/UnixException; {:try_start_e2 .. :try_end_e5} :catch_e6

    goto :goto_e7

    :catch_e6
    move-exception v2

    .line 221
    :cond_e7
    :goto_e7
    return-void

    .line 214
    .end local v1    # "done":Z
    .restart local v2    # "done":Z
    :goto_e8
    if-ltz v0, :cond_ed

    .line 215
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 216
    :cond_ed
    if-nez v2, :cond_f4

    .line 218
    :try_start_ef
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V
    :try_end_f2
    .catch Lsun/nio/fs/UnixException; {:try_start_ef .. :try_end_f2} :catch_f3

    goto :goto_f4

    :catch_f3
    move-exception v3

    .line 220
    :cond_f4
    :goto_f4
    throw v1
.end method

.method private static blacklist copyFile(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;J)V
    .registers 13
    .param p0, "source"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .param p2, "target"    # Lsun/nio/fs/UnixPath;
    .param p3, "flags"    # Lsun/nio/fs/UnixCopyFile$Flags;
    .param p4, "addressToPollForCancel"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    const/4 v0, -0x1

    .line 233
    .local v0, "fi":I
    :try_start_1
    sget v1, Lsun/nio/fs/UnixConstants;->O_RDONLY:I

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->open(Lsun/nio/fs/UnixPath;II)I

    move-result v1
    :try_end_8
    .catch Lsun/nio/fs/UnixException; {:try_start_1 .. :try_end_8} :catch_a

    move v0, v1

    .line 236
    goto :goto_e

    .line 234
    :catch_a
    move-exception v1

    .line 235
    .local v1, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v1, p0}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 240
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_e
    const/4 v1, -0x1

    .line 242
    .local v1, "fo":I
    :try_start_f
    sget v2, Lsun/nio/fs/UnixConstants;->O_WRONLY:I

    sget v3, Lsun/nio/fs/UnixConstants;->O_CREAT:I

    or-int/2addr v2, v3

    sget v3, Lsun/nio/fs/UnixConstants;->O_EXCL:I

    or-int/2addr v2, v3

    .line 246
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v3

    .line 242
    invoke-static {p2, v2, v3}, Lsun/nio/fs/UnixNativeDispatcher;->open(Lsun/nio/fs/UnixPath;II)I

    move-result v2
    :try_end_1f
    .catch Lsun/nio/fs/UnixException; {:try_start_f .. :try_end_1f} :catch_24
    .catchall {:try_start_f .. :try_end_1f} :catchall_21

    move v1, v2

    .line 249
    goto :goto_29

    .line 303
    .end local v1    # "fo":I
    :catchall_21
    move-exception v1

    goto/16 :goto_c4

    .line 247
    .restart local v1    # "fo":I
    :catch_24
    move-exception v2

    nop

    .line 248
    .local v2, "x":Lsun/nio/fs/UnixException;
    :try_start_26
    invoke-virtual {v2, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_29
    .catchall {:try_start_26 .. :try_end_29} :catchall_21

    .line 252
    .end local v2    # "x":Lsun/nio/fs/UnixException;
    :goto_29
    const/4 v2, 0x0

    .line 256
    .local v2, "complete":Z
    :try_start_2a
    invoke-static {v1, v0, p4, p5}, Lsun/nio/fs/UnixCopyFile;->transfer(IIJ)V
    :try_end_2d
    .catch Lsun/nio/fs/UnixException; {:try_start_2a .. :try_end_2d} :catch_31
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    .line 259
    goto :goto_35

    .line 293
    :catchall_2e
    move-exception v3

    goto/16 :goto_b7

    .line 257
    :catch_31
    move-exception v3

    .line 258
    .local v3, "x":Lsun/nio/fs/UnixException;
    :try_start_32
    invoke-virtual {v3, p0, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V

    .line 261
    .end local v3    # "x":Lsun/nio/fs/UnixException;
    :goto_35
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z
    :try_end_37
    .catchall {:try_start_32 .. :try_end_37} :catchall_2e

    if-eqz v3, :cond_55

    .line 263
    :try_start_39
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->uid()I

    move-result v3

    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->gid()I

    move-result v4

    invoke-static {v1, v3, v4}, Lsun/nio/fs/UnixNativeDispatcher;->fchown(III)V

    .line 264
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v3

    invoke-static {v1, v3}, Lsun/nio/fs/UnixNativeDispatcher;->fchmod(II)V
    :try_end_4b
    .catch Lsun/nio/fs/UnixException; {:try_start_39 .. :try_end_4b} :catch_4c
    .catchall {:try_start_39 .. :try_end_4b} :catchall_2e

    .line 268
    goto :goto_55

    .line 265
    :catch_4c
    move-exception v3

    nop

    .line 266
    .restart local v3    # "x":Lsun/nio/fs/UnixException;
    :try_start_4e
    iget-boolean v4, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyPosix:Z

    if-eqz v4, :cond_55

    .line 267
    invoke-virtual {v3, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 271
    .end local v3    # "x":Lsun/nio/fs/UnixException;
    :cond_55
    :goto_55
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyNonPosixAttributes:Z

    if-eqz v3, :cond_60

    .line 272
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->getFileSystem()Lsun/nio/fs/UnixFileSystem;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Lsun/nio/fs/UnixFileSystem;->copyNonPosixAttributes(II)V

    .line 275
    :cond_60
    iget-boolean v3, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyBasicAttributes:Z
    :try_end_62
    .catchall {:try_start_4e .. :try_end_62} :catchall_2e

    if-eqz v3, :cond_a6

    .line 277
    :try_start_64
    invoke-static {}, Lsun/nio/fs/UnixNativeDispatcher;->futimesSupported()Z

    move-result v3

    if-eqz v3, :cond_85

    .line 278
    nop

    .line 279
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v3

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v4}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 280
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v5

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v6}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v5

    .line 278
    invoke-static {v1, v3, v4, v5, v6}, Lsun/nio/fs/UnixNativeDispatcher;->futimes(IJJ)V

    goto :goto_9d

    .line 286
    :catch_83
    move-exception v3

    goto :goto_9e

    .line 282
    :cond_85
    nop

    .line 283
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v3

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v4}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 284
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v5

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v6}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v5

    .line 282
    invoke-static {p2, v3, v4, v5, v6}, Lsun/nio/fs/UnixNativeDispatcher;->utimes(Lsun/nio/fs/UnixPath;JJ)V
    :try_end_9d
    .catch Lsun/nio/fs/UnixException; {:try_start_64 .. :try_end_9d} :catch_83
    .catchall {:try_start_64 .. :try_end_9d} :catchall_2e

    .line 289
    :goto_9d
    goto :goto_a6

    .line 286
    :goto_9e
    nop

    .line 287
    .restart local v3    # "x":Lsun/nio/fs/UnixException;
    :try_start_9f
    iget-boolean v4, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyBasic:Z

    if-eqz v4, :cond_a6

    .line 288
    invoke-virtual {v3, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_a6
    .catchall {:try_start_9f .. :try_end_a6} :catchall_2e

    .line 291
    .end local v3    # "x":Lsun/nio/fs/UnixException;
    :cond_a6
    :goto_a6
    const/4 v2, 0x1

    .line 293
    :try_start_a7
    invoke-static {v1}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V
    :try_end_aa
    .catchall {:try_start_a7 .. :try_end_aa} :catchall_21

    .line 296
    if-nez v2, :cond_b2

    .line 298
    :try_start_ac
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_af
    .catch Lsun/nio/fs/UnixException; {:try_start_ac .. :try_end_af} :catch_b0
    .catchall {:try_start_ac .. :try_end_af} :catchall_21

    .line 299
    :goto_af
    goto :goto_b2

    :catch_b0
    move-exception v3

    goto :goto_af

    .line 303
    .end local v1    # "fo":I
    .end local v2    # "complete":Z
    :cond_b2
    :goto_b2
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 304
    nop

    .line 305
    return-void

    .line 293
    .restart local v1    # "fo":I
    .restart local v2    # "complete":Z
    :goto_b7
    :try_start_b7
    invoke-static {v1}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V
    :try_end_ba
    .catchall {:try_start_b7 .. :try_end_ba} :catchall_21

    .line 296
    if-nez v2, :cond_c2

    .line 298
    :try_start_bc
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_bf
    .catch Lsun/nio/fs/UnixException; {:try_start_bc .. :try_end_bf} :catch_c0
    .catchall {:try_start_bc .. :try_end_bf} :catchall_21

    .line 299
    :goto_bf
    goto :goto_c2

    :catch_c0
    move-exception v4

    goto :goto_bf

    .line 301
    :cond_c2
    :goto_c2
    nop

    .end local v0    # "fi":I
    .end local p0    # "source":Lsun/nio/fs/UnixPath;
    .end local p1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .end local p2    # "target":Lsun/nio/fs/UnixPath;
    .end local p3    # "flags":Lsun/nio/fs/UnixCopyFile$Flags;
    .end local p4    # "addressToPollForCancel":J
    :try_start_c3
    throw v3
    :try_end_c4
    .catchall {:try_start_c3 .. :try_end_c4} :catchall_21

    .line 303
    .end local v1    # "fo":I
    .end local v2    # "complete":Z
    .restart local v0    # "fi":I
    .restart local p0    # "source":Lsun/nio/fs/UnixPath;
    .restart local p1    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .restart local p2    # "target":Lsun/nio/fs/UnixPath;
    .restart local p3    # "flags":Lsun/nio/fs/UnixCopyFile$Flags;
    .restart local p4    # "addressToPollForCancel":J
    :goto_c4
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 304
    throw v1
.end method

.method private static blacklist copyLink(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V
    .registers 7
    .param p0, "source"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .param p2, "target"    # Lsun/nio/fs/UnixPath;
    .param p3, "flags"    # Lsun/nio/fs/UnixCopyFile$Flags;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    const/4 v0, 0x0

    .line 316
    .local v0, "linktarget":[B
    :try_start_1
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->readlink(Lsun/nio/fs/UnixPath;)[B

    move-result-object v1
    :try_end_5
    .catch Lsun/nio/fs/UnixException; {:try_start_1 .. :try_end_5} :catch_7

    move-object v0, v1

    .line 319
    goto :goto_b

    .line 317
    :catch_7
    move-exception v1

    .line 318
    .local v1, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v1, p0}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 321
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_b
    :try_start_b
    invoke-static {v0, p2}, Lsun/nio/fs/UnixNativeDispatcher;->symlink([BLsun/nio/fs/UnixPath;)V

    .line 323
    iget-boolean v1, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z
    :try_end_10
    .catch Lsun/nio/fs/UnixException; {:try_start_b .. :try_end_10} :catch_20

    if-eqz v1, :cond_1f

    .line 325
    :try_start_12
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->uid()I

    move-result v1

    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->gid()I

    move-result v2

    invoke-static {p2, v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->lchown(Lsun/nio/fs/UnixPath;II)V
    :try_end_1d
    .catch Lsun/nio/fs/UnixException; {:try_start_12 .. :try_end_1d} :catch_1e

    .line 328
    goto :goto_1f

    .line 326
    :catch_1e
    move-exception v1

    .line 332
    :cond_1f
    :goto_1f
    goto :goto_24

    .line 330
    :catch_20
    move-exception v1

    .line 331
    .restart local v1    # "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v1, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 333
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :goto_24
    return-void
.end method

.method private static blacklist copySpecial(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V
    .registers 9
    .param p0, "source"    # Lsun/nio/fs/UnixPath;
    .param p1, "attrs"    # Lsun/nio/fs/UnixFileAttributes;
    .param p2, "target"    # Lsun/nio/fs/UnixPath;
    .param p3, "flags"    # Lsun/nio/fs/UnixCopyFile$Flags;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 343
    :try_start_0
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v0

    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->rdev()J

    move-result-wide v1

    invoke-static {p2, v0, v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->mknod(Lsun/nio/fs/UnixPath;IJ)V
    :try_end_b
    .catch Lsun/nio/fs/UnixException; {:try_start_0 .. :try_end_b} :catch_c

    .line 346
    goto :goto_10

    .line 344
    :catch_c
    move-exception v0

    .line 345
    .local v0, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 347
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_10
    const/4 v0, 0x0

    .line 349
    .local v0, "done":Z
    :try_start_11
    iget-boolean v1, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyPosixAttributes:Z
    :try_end_13
    .catchall {:try_start_11 .. :try_end_13} :catchall_28

    if-eqz v1, :cond_33

    .line 351
    :try_start_15
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->uid()I

    move-result v1

    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->gid()I

    move-result v2

    invoke-static {p2, v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->chown(Lsun/nio/fs/UnixPath;II)V

    .line 352
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->mode()I

    move-result v1

    invoke-static {p2, v1}, Lsun/nio/fs/UnixNativeDispatcher;->chmod(Lsun/nio/fs/UnixPath;I)V
    :try_end_27
    .catch Lsun/nio/fs/UnixException; {:try_start_15 .. :try_end_27} :catch_2a
    .catchall {:try_start_15 .. :try_end_27} :catchall_28

    .line 356
    goto :goto_33

    .line 370
    :catchall_28
    move-exception v1

    goto :goto_62

    .line 353
    :catch_2a
    move-exception v1

    nop

    .line 354
    .local v1, "x":Lsun/nio/fs/UnixException;
    :try_start_2c
    iget-boolean v2, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyPosix:Z

    if-eqz v2, :cond_33

    .line 355
    invoke-virtual {v1, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 358
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :cond_33
    :goto_33
    iget-boolean v1, p3, Lsun/nio/fs/UnixCopyFile$Flags;->copyBasicAttributes:Z
    :try_end_35
    .catchall {:try_start_2c .. :try_end_35} :catchall_28

    if-eqz v1, :cond_59

    .line 360
    nop

    .line 361
    :try_start_38
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v1

    sget-object v2, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    .line 362
    invoke-virtual {p1}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v3

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v4}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 360
    invoke-static {p2, v1, v2, v3, v4}, Lsun/nio/fs/UnixNativeDispatcher;->utimes(Lsun/nio/fs/UnixPath;JJ)V
    :try_end_4f
    .catch Lsun/nio/fs/UnixException; {:try_start_38 .. :try_end_4f} :catch_50
    .catchall {:try_start_38 .. :try_end_4f} :catchall_28

    .line 366
    goto :goto_59

    .line 363
    :catch_50
    move-exception v1

    nop

    .line 364
    .restart local v1    # "x":Lsun/nio/fs/UnixException;
    :try_start_52
    iget-boolean v2, p3, Lsun/nio/fs/UnixCopyFile$Flags;->failIfUnableToCopyBasic:Z

    if-eqz v2, :cond_59

    .line 365
    invoke-virtual {v1, p2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_59
    .catchall {:try_start_52 .. :try_end_59} :catchall_28

    .line 368
    .end local v1    # "x":Lsun/nio/fs/UnixException;
    :cond_59
    :goto_59
    const/4 v0, 0x1

    .line 370
    if-nez v0, :cond_61

    .line 371
    :try_start_5c
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_5f
    .catch Lsun/nio/fs/UnixException; {:try_start_5c .. :try_end_5f} :catch_60

    goto :goto_61

    :catch_60
    move-exception v1

    .line 374
    :cond_61
    :goto_61
    return-void

    .line 370
    :goto_62
    if-nez v0, :cond_69

    .line 371
    :try_start_64
    invoke-static {p2}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_67
    .catch Lsun/nio/fs/UnixException; {:try_start_64 .. :try_end_67} :catch_68

    goto :goto_69

    :catch_68
    move-exception v2

    .line 373
    :cond_69
    :goto_69
    throw v1
.end method

.method static blacklist ensureEmptyDir(Lsun/nio/fs/UnixPath;)V
    .registers 6
    .param p0, "dir"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 379
    :try_start_0
    invoke-static {p0}, Lsun/nio/fs/UnixNativeDispatcher;->opendir(Lsun/nio/fs/UnixPath;)J

    move-result-wide v0

    .line 380
    .local v0, "ptr":J
    new-instance v2, Lsun/nio/fs/UnixDirectoryStream;

    new-instance v3, Lsun/nio/fs/UnixCopyFile$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lsun/nio/fs/UnixCopyFile$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v2, p0, v0, v1, v3}, Lsun/nio/fs/UnixDirectoryStream;-><init>(Lsun/nio/fs/UnixPath;JLjava/nio/file/DirectoryStream$Filter;)V
    :try_end_e
    .catch Lsun/nio/fs/UnixException; {:try_start_0 .. :try_end_e} :catch_1c

    .line 382
    .local v2, "stream":Lsun/nio/fs/UnixDirectoryStream;
    :try_start_e
    invoke-virtual {v2}, Lsun/nio/fs/UnixDirectoryStream;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_28

    if-nez v3, :cond_1e

    .line 386
    :try_start_18
    invoke-virtual {v2}, Lsun/nio/fs/UnixDirectoryStream;->close()V
    :try_end_1b
    .catch Lsun/nio/fs/UnixException; {:try_start_18 .. :try_end_1b} :catch_1c

    .line 389
    .end local v0    # "ptr":J
    .end local v2    # "stream":Lsun/nio/fs/UnixDirectoryStream;
    goto :goto_36

    .line 387
    :catch_1c
    move-exception v0

    goto :goto_32

    .line 383
    .restart local v0    # "ptr":J
    .restart local v2    # "stream":Lsun/nio/fs/UnixDirectoryStream;
    :cond_1e
    :try_start_1e
    new-instance v3, Ljava/nio/file/DirectoryNotEmptyException;

    .line 384
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/nio/file/DirectoryNotEmptyException;-><init>(Ljava/lang/String;)V

    .end local v0    # "ptr":J
    .end local v2    # "stream":Lsun/nio/fs/UnixDirectoryStream;
    .end local p0    # "dir":Lsun/nio/fs/UnixPath;
    throw v3
    :try_end_28
    .catchall {:try_start_1e .. :try_end_28} :catchall_28

    .line 380
    .restart local v0    # "ptr":J
    .restart local v2    # "stream":Lsun/nio/fs/UnixDirectoryStream;
    .restart local p0    # "dir":Lsun/nio/fs/UnixPath;
    :catchall_28
    move-exception v3

    :try_start_29
    invoke-virtual {v2}, Lsun/nio/fs/UnixDirectoryStream;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v4

    :try_start_2e
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "dir":Lsun/nio/fs/UnixPath;
    :goto_31
    throw v3
    :try_end_32
    .catch Lsun/nio/fs/UnixException; {:try_start_2e .. :try_end_32} :catch_1c

    .line 387
    .end local v0    # "ptr":J
    .end local v2    # "stream":Lsun/nio/fs/UnixDirectoryStream;
    .restart local p0    # "dir":Lsun/nio/fs/UnixPath;
    :goto_32
    nop

    .line 388
    .local v0, "e":Lsun/nio/fs/UnixException;
    invoke-virtual {v0, p0}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 390
    .end local v0    # "e":Lsun/nio/fs/UnixException;
    :goto_36
    return-void
.end method

.method static synthetic blacklist lambda$ensureEmptyDir$0(Ljava/nio/file/Path;)Z
    .registers 2
    .param p0, "e"    # Ljava/nio/file/Path;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 381
    const/4 v0, 0x1

    return v0
.end method

.method static varargs blacklist move(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;[Ljava/nio/file/CopyOption;)V
    .registers 13
    .param p0, "source"    # Lsun/nio/fs/UnixPath;
    .param p1, "target"    # Lsun/nio/fs/UnixPath;
    .param p2, "options"    # [Ljava/nio/file/CopyOption;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 397
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v1

    .line 398
    .local v1, "sm":Ljava/lang/SecurityManager;
    if-eqz v1, :cond_c

    .line 399
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 400
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 404
    :cond_c
    invoke-static {p2}, Lsun/nio/fs/UnixCopyFile$Flags;->fromMoveOptions([Ljava/nio/file/CopyOption;)Lsun/nio/fs/UnixCopyFile$Flags;

    move-result-object v5

    .line 407
    .local v5, "flags":Lsun/nio/fs/UnixCopyFile$Flags;
    iget-boolean v0, v5, Lsun/nio/fs/UnixCopyFile$Flags;->atomicMove:Z

    if-eqz v0, :cond_37

    .line 409
    :try_start_14
    invoke-static {p0, p1}, Lsun/nio/fs/UnixNativeDispatcher;->rename(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V
    :try_end_17
    .catch Lsun/nio/fs/UnixException; {:try_start_14 .. :try_end_17} :catch_18

    .line 418
    goto :goto_24

    .line 410
    :catch_18
    move-exception v0

    .line 411
    .local v0, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v2

    sget v3, Lsun/nio/fs/UnixConstants;->EXDEV:I

    if-eq v2, v3, :cond_25

    .line 417
    invoke-virtual {v0, p0, p1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V

    .line 419
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_24
    return-void

    .line 412
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    :cond_25
    new-instance v2, Ljava/nio/file/AtomicMoveNotSupportedException;

    .line 413
    invoke-virtual {p0}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v3

    .line 414
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v4

    .line 415
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errorString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v4, v6}, Ljava/nio/file/AtomicMoveNotSupportedException;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    throw v2

    .line 423
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :cond_37
    const/4 v2, 0x0

    .line 424
    .local v2, "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    const/4 v3, 0x0

    .line 428
    .local v3, "targetAttrs":Lsun/nio/fs/UnixFileAttributes;
    const/4 v4, 0x0

    :try_start_3a
    invoke-static {p0, v4}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0
    :try_end_3e
    .catch Lsun/nio/fs/UnixException; {:try_start_3a .. :try_end_3e} :catch_40

    move-object v2, v0

    .line 431
    goto :goto_44

    .line 429
    :catch_40
    move-exception v0

    .line 430
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0, p0}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 435
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_44
    :try_start_44
    invoke-static {p1, v4}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0
    :try_end_48
    .catch Lsun/nio/fs/UnixException; {:try_start_44 .. :try_end_48} :catch_4b

    move-object v3, v0

    .line 438
    move-object v8, v3

    goto :goto_4d

    .line 436
    :catch_4b
    move-exception v0

    move-object v8, v3

    .line 439
    .end local v3    # "targetAttrs":Lsun/nio/fs/UnixFileAttributes;
    .local v8, "targetAttrs":Lsun/nio/fs/UnixFileAttributes;
    :goto_4d
    if-eqz v8, :cond_50

    const/4 v4, 0x1

    :cond_50
    move v9, v4

    .line 445
    .local v9, "targetExists":Z
    if-eqz v9, :cond_9e

    .line 446
    invoke-virtual {v2, v8}, Lsun/nio/fs/UnixFileAttributes;->isSameFile(Lsun/nio/fs/UnixFileAttributes;)Z

    move-result v0

    if-eqz v0, :cond_5a

    .line 447
    return-void

    .line 448
    :cond_5a
    iget-boolean v0, v5, Lsun/nio/fs/UnixCopyFile$Flags;->replaceExisting:Z

    if-eqz v0, :cond_94

    .line 455
    :try_start_5e
    invoke-virtual {v8}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_6a

    .line 456
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V

    goto :goto_6d

    .line 460
    :catch_68
    move-exception v0

    goto :goto_6e

    .line 458
    :cond_6a
    invoke-static {p1}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_6d
    .catch Lsun/nio/fs/UnixException; {:try_start_5e .. :try_end_6d} :catch_68

    .line 469
    :goto_6d
    goto :goto_9e

    .line 460
    :goto_6e
    nop

    .line 462
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v8}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_90

    .line 463
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->EEXIST:I

    if-eq v3, v4, :cond_86

    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->ENOTEMPTY:I

    if-eq v3, v4, :cond_86

    goto :goto_90

    .line 465
    :cond_86
    new-instance v3, Ljava/nio/file/DirectoryNotEmptyException;

    .line 466
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/nio/file/DirectoryNotEmptyException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 468
    :cond_90
    :goto_90
    invoke-virtual {v0, p1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    goto :goto_9e

    .line 449
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :cond_94
    new-instance v0, Ljava/nio/file/FileAlreadyExistsException;

    .line 450
    invoke-virtual {p1}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/nio/file/FileAlreadyExistsException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 474
    :cond_9e
    :goto_9e
    :try_start_9e
    invoke-static {p0, p1}, Lsun/nio/fs/UnixNativeDispatcher;->rename(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V
    :try_end_a1
    .catch Lsun/nio/fs/UnixException; {:try_start_9e .. :try_end_a1} :catch_a2

    .line 475
    return-void

    .line 476
    :catch_a2
    move-exception v0

    .line 477
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->EXDEV:I

    if-eq v3, v4, :cond_b6

    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v3

    sget v4, Lsun/nio/fs/UnixConstants;->EISDIR:I

    if-eq v3, v4, :cond_b6

    .line 478
    invoke-virtual {v0, p0, p1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixPath;)V

    .line 483
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :cond_b6
    invoke-virtual {v2}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_c6

    .line 484
    invoke-static {p0}, Lsun/nio/fs/UnixCopyFile;->ensureEmptyDir(Lsun/nio/fs/UnixPath;)V

    .line 485
    invoke-static {p0, v2, p1, v5}, Lsun/nio/fs/UnixCopyFile;->copyDirectory(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V

    move-object v4, p1

    move-object v3, v2

    move-object v2, p0

    goto :goto_e8

    .line 487
    :cond_c6
    invoke-virtual {v2}, Lsun/nio/fs/UnixFileAttributes;->isSymbolicLink()Z

    move-result v0

    if-eqz v0, :cond_d3

    .line 488
    invoke-static {p0, v2, p1, v5}, Lsun/nio/fs/UnixCopyFile;->copyLink(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V

    move-object v4, p1

    move-object v3, v2

    move-object v2, p0

    goto :goto_e8

    .line 490
    :cond_d3
    invoke-virtual {v2}, Lsun/nio/fs/UnixFileAttributes;->isDevice()Z

    move-result v0

    if-eqz v0, :cond_e0

    .line 491
    invoke-static {p0, v2, p1, v5}, Lsun/nio/fs/UnixCopyFile;->copySpecial(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;)V

    move-object v4, p1

    move-object v3, v2

    move-object v2, p0

    goto :goto_e8

    .line 493
    :cond_e0
    const-wide/16 v6, 0x0

    move-object v4, p1

    move-object v3, v2

    move-object v2, p0

    .end local p0    # "source":Lsun/nio/fs/UnixPath;
    .end local p1    # "target":Lsun/nio/fs/UnixPath;
    .local v2, "source":Lsun/nio/fs/UnixPath;
    .local v3, "sourceAttrs":Lsun/nio/fs/UnixFileAttributes;
    .local v4, "target":Lsun/nio/fs/UnixPath;
    invoke-static/range {v2 .. v7}, Lsun/nio/fs/UnixCopyFile;->copyFile(Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixFileAttributes;Lsun/nio/fs/UnixPath;Lsun/nio/fs/UnixCopyFile$Flags;J)V

    .line 500
    :goto_e8
    :try_start_e8
    invoke-virtual {v3}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_f5

    .line 501
    invoke-static {v2}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V

    goto :goto_f8

    .line 505
    :catch_f2
    move-exception v0

    move-object p0, v0

    goto :goto_f9

    .line 503
    :cond_f5
    invoke-static {v2}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_f8
    .catch Lsun/nio/fs/UnixException; {:try_start_e8 .. :try_end_f8} :catch_f2

    .line 523
    :goto_f8
    goto :goto_12e

    .line 505
    :goto_f9
    nop

    .line 509
    .local p0, "x":Lsun/nio/fs/UnixException;
    :try_start_fa
    invoke-virtual {v3}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_106

    .line 510
    invoke-static {v4}, Lsun/nio/fs/UnixNativeDispatcher;->rmdir(Lsun/nio/fs/UnixPath;)V

    goto :goto_109

    .line 514
    :catch_104
    move-exception v0

    goto :goto_109

    .line 512
    :cond_106
    invoke-static {v4}, Lsun/nio/fs/UnixNativeDispatcher;->unlink(Lsun/nio/fs/UnixPath;)V
    :try_end_109
    .catch Lsun/nio/fs/UnixException; {:try_start_fa .. :try_end_109} :catch_104

    .line 514
    :goto_109
    nop

    .line 516
    invoke-virtual {v3}, Lsun/nio/fs/UnixFileAttributes;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_12b

    .line 517
    invoke-virtual {p0}, Lsun/nio/fs/UnixException;->errno()I

    move-result p1

    sget v0, Lsun/nio/fs/UnixConstants;->EEXIST:I

    if-eq p1, v0, :cond_121

    invoke-virtual {p0}, Lsun/nio/fs/UnixException;->errno()I

    move-result p1

    sget v0, Lsun/nio/fs/UnixConstants;->ENOTEMPTY:I

    if-eq p1, v0, :cond_121

    goto :goto_12b

    .line 519
    :cond_121
    new-instance p1, Ljava/nio/file/DirectoryNotEmptyException;

    .line 520
    invoke-virtual {v2}, Lsun/nio/fs/UnixPath;->getPathForExceptionMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/nio/file/DirectoryNotEmptyException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 522
    :cond_12b
    :goto_12b
    invoke-virtual {p0, v2}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 524
    .end local p0    # "x":Lsun/nio/fs/UnixException;
    :goto_12e
    return-void
.end method

.method static native blacklist transfer(IIJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method
