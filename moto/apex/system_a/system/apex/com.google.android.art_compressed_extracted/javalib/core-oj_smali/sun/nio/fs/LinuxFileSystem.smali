.class Lsun/nio/fs/LinuxFileSystem;
.super Lsun/nio/fs/UnixFileSystem;
.source "LinuxFileSystem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/fs/LinuxFileSystem$SupportedFileFileAttributeViewsHolder;
    }
.end annotation


# direct methods
.method constructor blacklist <init>(Lsun/nio/fs/UnixFileSystemProvider;Ljava/lang/String;)V
    .registers 3
    .param p1, "provider"    # Lsun/nio/fs/UnixFileSystemProvider;
    .param p2, "dir"    # Ljava/lang/String;

    .line 39
    invoke-direct {p0, p1, p2}, Lsun/nio/fs/UnixFileSystem;-><init>(Lsun/nio/fs/UnixFileSystemProvider;Ljava/lang/String;)V

    .line 40
    return-void
.end method


# virtual methods
.method blacklist copyNonPosixAttributes(II)V
    .registers 3
    .param p1, "ofd"    # I
    .param p2, "nfd"    # I

    .line 72
    invoke-static {p1, p2}, Lsun/nio/fs/LinuxUserDefinedFileAttributeView;->copyExtendedAttributes(II)V

    .line 73
    return-void
.end method

.method blacklist getFileStore(Lsun/nio/fs/UnixMountEntry;)Ljava/nio/file/FileStore;
    .registers 3
    .param p1, "entry"    # Lsun/nio/fs/UnixMountEntry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 131
    new-instance v0, Lsun/nio/fs/LinuxFileStore;

    invoke-direct {v0, p0, p1}, Lsun/nio/fs/LinuxFileStore;-><init>(Lsun/nio/fs/UnixFileSystem;Lsun/nio/fs/UnixMountEntry;)V

    return-object v0
.end method

.method bridge synthetic blacklist getMountEntries()Ljava/lang/Iterable;
    .registers 2

    .line 37
    invoke-virtual {p0}, Lsun/nio/fs/LinuxFileSystem;->getMountEntries()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method blacklist getMountEntries()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lsun/nio/fs/UnixMountEntry;",
            ">;"
        }
    .end annotation

    .line 124
    const-string v0, "/proc/mounts"

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxFileSystem;->getMountEntries(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method blacklist getMountEntries(Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .param p1, "fstab"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lsun/nio/fs/UnixMountEntry;",
            ">;"
        }
    .end annotation

    .line 79
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 81
    .local v0, "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lsun/nio/fs/UnixMountEntry;>;"
    :try_start_5
    invoke-static {p1}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v1

    const-string v2, "r"

    invoke-static {v2}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {v1, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->setmntent([B[B)J

    move-result-wide v1
    :try_end_13
    .catch Lsun/nio/fs/UnixException; {:try_start_5 .. :try_end_13} :catch_21

    .line 82
    .local v1, "fp":J
    const/16 v3, 0x400

    .line 85
    .local v3, "maxLineSize":I
    :goto_15
    :try_start_15
    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->getlinelen(J)I

    move-result v4
    :try_end_19
    .catch Lsun/nio/fs/UnixException; {:try_start_15 .. :try_end_19} :catch_2d
    .catchall {:try_start_15 .. :try_end_19} :catchall_27

    .line 86
    .local v4, "lineSize":I
    const/4 v5, -0x1

    if-ne v4, v5, :cond_23

    .line 87
    nop

    .line 94
    .end local v4    # "lineSize":I
    :goto_1d
    :try_start_1d
    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->rewind(J)V

    .line 95
    goto :goto_2f

    .line 110
    .end local v1    # "fp":J
    .end local v3    # "maxLineSize":I
    :catch_21
    move-exception v1

    goto :goto_4d

    .line 88
    .restart local v1    # "fp":J
    .restart local v3    # "maxLineSize":I
    .restart local v4    # "lineSize":I
    :cond_23
    if-le v4, v3, :cond_26

    .line 89
    move v3, v4

    .line 90
    .end local v4    # "lineSize":I
    :cond_26
    goto :goto_15

    .line 94
    :catchall_27
    move-exception v4

    invoke-static {v1, v2}, Lsun/nio/fs/UnixNativeDispatcher;->rewind(J)V

    .line 95
    nop

    .end local v0    # "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lsun/nio/fs/UnixMountEntry;>;"
    .end local p0    # "this":Lsun/nio/fs/LinuxFileSystem;
    .end local p1    # "fstab":Ljava/lang/String;
    throw v4
    :try_end_2d
    .catch Lsun/nio/fs/UnixException; {:try_start_1d .. :try_end_2d} :catch_21

    .line 91
    .restart local v0    # "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lsun/nio/fs/UnixMountEntry;>;"
    .restart local p0    # "this":Lsun/nio/fs/LinuxFileSystem;
    .restart local p1    # "fstab":Ljava/lang/String;
    :catch_2d
    move-exception v4

    goto :goto_1d

    .line 99
    :goto_2f
    :try_start_2f
    new-instance v4, Lsun/nio/fs/UnixMountEntry;

    invoke-direct {v4}, Lsun/nio/fs/UnixMountEntry;-><init>()V

    .line 101
    .local v4, "entry":Lsun/nio/fs/UnixMountEntry;
    add-int/lit8 v5, v3, 0x1

    invoke-static {v1, v2, v4, v5}, Lsun/nio/fs/LinuxNativeDispatcher;->getmntent(JLsun/nio/fs/UnixMountEntry;I)I

    move-result v5
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_47

    .line 102
    .local v5, "res":I
    if-gez v5, :cond_42

    .line 103
    nop

    .line 107
    .end local v4    # "entry":Lsun/nio/fs/UnixMountEntry;
    .end local v5    # "res":I
    :try_start_3d
    invoke-static {v1, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->endmntent(J)V
    :try_end_40
    .catch Lsun/nio/fs/UnixException; {:try_start_3d .. :try_end_40} :catch_21

    .line 108
    nop

    .line 112
    .end local v1    # "fp":J
    .end local v3    # "maxLineSize":I
    goto :goto_4d

    .line 104
    .restart local v1    # "fp":J
    .restart local v3    # "maxLineSize":I
    .restart local v4    # "entry":Lsun/nio/fs/UnixMountEntry;
    .restart local v5    # "res":I
    :cond_42
    :try_start_42
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_45
    .catchall {:try_start_42 .. :try_end_45} :catchall_47

    .line 105
    nop

    .end local v4    # "entry":Lsun/nio/fs/UnixMountEntry;
    .end local v5    # "res":I
    goto :goto_2f

    .line 107
    :catchall_47
    move-exception v4

    :try_start_48
    invoke-static {v1, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->endmntent(J)V

    .line 108
    nop

    .end local v0    # "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lsun/nio/fs/UnixMountEntry;>;"
    .end local p0    # "this":Lsun/nio/fs/LinuxFileSystem;
    .end local p1    # "fstab":Ljava/lang/String;
    throw v4
    :try_end_4d
    .catch Lsun/nio/fs/UnixException; {:try_start_48 .. :try_end_4d} :catch_21

    .line 113
    .end local v1    # "fp":J
    .end local v3    # "maxLineSize":I
    .restart local v0    # "entries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lsun/nio/fs/UnixMountEntry;>;"
    .restart local p0    # "this":Lsun/nio/fs/LinuxFileSystem;
    .restart local p1    # "fstab":Ljava/lang/String;
    :goto_4d
    return-object v0
.end method

.method public whitelist test-api newWatchService()Ljava/nio/file/WatchService;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 47
    new-instance v0, Lsun/nio/fs/LinuxWatchService;

    invoke-direct {v0, p0}, Lsun/nio/fs/LinuxWatchService;-><init>(Lsun/nio/fs/UnixFileSystem;)V

    return-object v0
.end method

.method public whitelist test-api supportedFileAttributeViews()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 67
    sget-object v0, Lsun/nio/fs/LinuxFileSystem$SupportedFileFileAttributeViewsHolder;->supportedFileAttributeViews:Ljava/util/Set;

    return-object v0
.end method
