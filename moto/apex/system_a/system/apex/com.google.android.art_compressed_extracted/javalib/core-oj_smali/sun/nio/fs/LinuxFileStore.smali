.class Lsun/nio/fs/LinuxFileStore;
.super Lsun/nio/fs/UnixFileStore;
.source "LinuxFileStore.java"


# instance fields
.field private volatile blacklist xattrChecked:Z

.field private volatile blacklist xattrEnabled:Z


# direct methods
.method constructor blacklist <init>(Lsun/nio/fs/UnixFileSystem;Lsun/nio/fs/UnixMountEntry;)V
    .registers 3
    .param p1, "fs"    # Lsun/nio/fs/UnixFileSystem;
    .param p2, "entry"    # Lsun/nio/fs/UnixMountEntry;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-direct {p0, p1, p2}, Lsun/nio/fs/UnixFileStore;-><init>(Lsun/nio/fs/UnixFileSystem;Lsun/nio/fs/UnixMountEntry;)V

    .line 54
    return-void
.end method

.method constructor blacklist <init>(Lsun/nio/fs/UnixPath;)V
    .registers 2
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    invoke-direct {p0, p1}, Lsun/nio/fs/UnixFileStore;-><init>(Lsun/nio/fs/UnixPath;)V

    .line 50
    return-void
.end method

.method private static blacklist getKernelVersion()[I
    .registers 6

    .line 131
    const-string v0, "\\D+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 132
    .local v0, "pattern":Ljava/util/regex/Pattern;
    const-string v1, "os.version"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v1

    .line 133
    .local v1, "matches":[Ljava/lang/String;
    const/4 v2, 0x3

    new-array v2, v2, [I

    .line 134
    .local v2, "majorMinorMicro":[I
    array-length v3, v1

    array-length v4, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 135
    .local v3, "length":I
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_1a
    if-ge v4, v3, :cond_2b

    .line 136
    aget-object v5, v1, v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aput v5, v2, v4

    .line 135
    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_2b
    nop

    .line 138
    .end local v4    # "i":I
    return-object v2
.end method

.method private blacklist isExtendedAttributesEnabled(Lsun/nio/fs/UnixPath;)Z
    .registers 8
    .param p1, "path"    # Lsun/nio/fs/UnixPath;

    .line 111
    const/4 v0, -0x1

    .line 113
    .local v0, "fd":I
    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_3
    invoke-virtual {p1, v2}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v3

    move v0, v3

    .line 116
    const-string v3, "user.java"

    invoke-static {v3}, Lsun/nio/fs/Util;->toBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 117
    .local v3, "name":[B
    const-wide/16 v4, 0x0

    invoke-static {v0, v3, v4, v5, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr(I[BJI)I
    :try_end_13
    .catch Lsun/nio/fs/UnixException; {:try_start_3 .. :try_end_13} :catch_1a
    .catchall {:try_start_3 .. :try_end_13} :catchall_18

    .line 118
    nop

    .line 124
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 118
    return v1

    .line 124
    .end local v3    # "name":[B
    :catchall_18
    move-exception v1

    goto :goto_2f

    .line 119
    :catch_1a
    move-exception v3

    nop

    .line 121
    .local v3, "e":Lsun/nio/fs/UnixException;
    :try_start_1c
    invoke-virtual {v3}, Lsun/nio/fs/UnixException;->errno()I

    move-result v4

    sget v5, Lsun/nio/fs/UnixConstants;->ENODATA:I
    :try_end_22
    .catchall {:try_start_1c .. :try_end_22} :catchall_18

    if-ne v4, v5, :cond_29

    .line 122
    nop

    .line 124
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 122
    return v1

    .line 121
    :cond_29
    nop

    .line 124
    .end local v3    # "e":Lsun/nio/fs/UnixException;
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 125
    nop

    .line 126
    return v2

    .line 124
    :goto_2f
    invoke-static {v0}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 125
    throw v1
.end method


# virtual methods
.method blacklist findMountEntry()Lsun/nio/fs/UnixMountEntry;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->file()Lsun/nio/fs/UnixPath;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->getFileSystem()Lsun/nio/fs/UnixFileSystem;

    move-result-object v0

    check-cast v0, Lsun/nio/fs/LinuxFileSystem;

    .line 65
    .local v0, "fs":Lsun/nio/fs/LinuxFileSystem;
    const/4 v1, 0x0

    .line 67
    .local v1, "path":Lsun/nio/fs/UnixPath;
    :try_start_b
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->file()Lsun/nio/fs/UnixPath;

    move-result-object v2

    invoke-static {v2}, Lsun/nio/fs/UnixNativeDispatcher;->realpath(Lsun/nio/fs/UnixPath;)[B

    move-result-object v2

    .line 68
    .local v2, "rp":[B
    new-instance v3, Lsun/nio/fs/UnixPath;

    invoke-direct {v3, v0, v2}, Lsun/nio/fs/UnixPath;-><init>(Lsun/nio/fs/UnixFileSystem;[B)V
    :try_end_18
    .catch Lsun/nio/fs/UnixException; {:try_start_b .. :try_end_18} :catch_1a

    move-object v1, v3

    .line 71
    .end local v2    # "rp":[B
    goto :goto_22

    .line 69
    :catch_1a
    move-exception v2

    .line 70
    .local v2, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->file()Lsun/nio/fs/UnixPath;

    move-result-object v3

    invoke-virtual {v2, v3}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 74
    .end local v2    # "x":Lsun/nio/fs/UnixException;
    :goto_22
    nop

    .line 75
    const-string v2, "/proc/mounts"

    invoke-virtual {v0, v2}, Lsun/nio/fs/LinuxFileSystem;->getMountEntries(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 76
    .local v2, "procMountsEntries":Ljava/util/List;, "Ljava/util/List<Lsun/nio/fs/UnixMountEntry;>;"
    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->getParent()Lsun/nio/fs/UnixPath;

    move-result-object v3

    .line 77
    .local v3, "parent":Lsun/nio/fs/UnixPath;
    :goto_2d
    if-eqz v3, :cond_6f

    .line 78
    const/4 v4, 0x0

    .line 80
    .local v4, "attrs":Lsun/nio/fs/UnixFileAttributes;
    const/4 v5, 0x1

    :try_start_31
    invoke-static {v3, v5}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v5
    :try_end_35
    .catch Lsun/nio/fs/UnixException; {:try_start_31 .. :try_end_35} :catch_37

    move-object v4, v5

    .line 83
    goto :goto_3b

    .line 81
    :catch_37
    move-exception v5

    .line 82
    .local v5, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v5, v3}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 84
    .end local v5    # "x":Lsun/nio/fs/UnixException;
    :goto_3b
    invoke-virtual {v4}, Lsun/nio/fs/UnixFileAttributes;->dev()J

    move-result-wide v5

    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->dev()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-eqz v5, :cond_69

    .line 87
    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->asByteArray()[B

    move-result-object v5

    .line 88
    .local v5, "dir":[B
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4f
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    nop

    if-eqz v7, :cond_69

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lsun/nio/fs/UnixMountEntry;

    .line 89
    .local v7, "entry":Lsun/nio/fs/UnixMountEntry;
    invoke-virtual {v7}, Lsun/nio/fs/UnixMountEntry;->dir()[B

    move-result-object v8

    invoke-static {v5, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v8

    if-eqz v8, :cond_67

    .line 90
    return-object v7

    .line 89
    :cond_67
    nop

    .line 91
    .end local v7    # "entry":Lsun/nio/fs/UnixMountEntry;
    goto :goto_4f

    .line 93
    .end local v5    # "dir":[B
    :cond_69
    move-object v1, v3

    .line 94
    invoke-virtual {v3}, Lsun/nio/fs/UnixPath;->getParent()Lsun/nio/fs/UnixPath;

    move-result-object v3

    .line 95
    .end local v4    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    goto :goto_2d

    .line 99
    :cond_6f
    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->asByteArray()[B

    move-result-object v4

    .line 100
    .local v4, "dir":[B
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_77
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_90

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lsun/nio/fs/UnixMountEntry;

    .line 101
    .local v6, "entry":Lsun/nio/fs/UnixMountEntry;
    invoke-virtual {v6}, Lsun/nio/fs/UnixMountEntry;->dir()[B

    move-result-object v7

    invoke-static {v4, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-eqz v7, :cond_8e

    .line 102
    return-object v6

    .line 101
    :cond_8e
    nop

    .line 103
    .end local v6    # "entry":Lsun/nio/fs/UnixMountEntry;
    goto :goto_77

    .line 105
    :cond_90
    new-instance v5, Ljava/io/IOException;

    const-string v6, "Mount point not found"

    invoke-direct {v5, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v5
.end method

.method public whitelist test-api supportsFileAttributeView(Ljava/lang/Class;)Z
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "+",
            "Ljava/nio/file/attribute/FileAttributeView;",
            ">;)Z"
        }
    .end annotation

    .line 145
    .local p1, "type":Ljava/lang/Class;, "Ljava/lang/Class<+Ljava/nio/file/attribute/FileAttributeView;>;"
    const-class v0, Ljava/nio/file/attribute/DosFileAttributeView;

    const/4 v1, 0x0

    if-eq p1, v0, :cond_9

    const-class v0, Ljava/nio/file/attribute/UserDefinedFileAttributeView;

    if-ne p1, v0, :cond_a

    :cond_9
    goto :goto_24

    .line 190
    :cond_a
    const-class v0, Ljava/nio/file/attribute/PosixFileAttributeView;

    if-ne p1, v0, :cond_1f

    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->entry()Lsun/nio/fs/UnixMountEntry;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixMountEntry;->fstype()Ljava/lang/String;

    move-result-object v0

    const-string v2, "vfat"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 191
    return v1

    .line 192
    :cond_1f
    invoke-super {p0, p1}, Lsun/nio/fs/UnixFileStore;->supportsFileAttributeView(Ljava/lang/Class;)Z

    move-result v0

    return v0

    .line 149
    :goto_24
    const-string v0, "user_xattr"

    invoke-virtual {p0, v0}, Lsun/nio/fs/UnixFileStore;->checkIfFeaturePresent(Ljava/lang/String;)Lsun/nio/fs/UnixFileStore$FeatureStatus;

    move-result-object v2

    .line 150
    .local v2, "status":Lsun/nio/fs/UnixFileStore$FeatureStatus;
    sget-object v3, Lsun/nio/fs/UnixFileStore$FeatureStatus;->PRESENT:Lsun/nio/fs/UnixFileStore$FeatureStatus;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_30

    .line 151
    return v4

    .line 152
    :cond_30
    sget-object v3, Lsun/nio/fs/UnixFileStore$FeatureStatus;->NOT_PRESENT:Lsun/nio/fs/UnixFileStore$FeatureStatus;

    if-ne v2, v3, :cond_35

    .line 153
    return v1

    .line 157
    :cond_35
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->entry()Lsun/nio/fs/UnixMountEntry;

    move-result-object v3

    invoke-virtual {v3, v0}, Lsun/nio/fs/UnixMountEntry;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_40

    .line 158
    return v4

    .line 161
    :cond_40
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->entry()Lsun/nio/fs/UnixMountEntry;

    move-result-object v0

    const-string v3, "nouser_xattr"

    invoke-virtual {v0, v3}, Lsun/nio/fs/UnixMountEntry;->hasOption(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 162
    return v1

    .line 168
    :cond_4d
    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->entry()Lsun/nio/fs/UnixMountEntry;

    move-result-object v0

    invoke-virtual {v0}, Lsun/nio/fs/UnixMountEntry;->fstype()Ljava/lang/String;

    move-result-object v0

    const-string v3, "ext4"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    .line 169
    iget-boolean v0, p0, Lsun/nio/fs/LinuxFileStore;->xattrChecked:Z

    if-nez v0, :cond_86

    .line 171
    invoke-static {}, Lsun/nio/fs/LinuxFileStore;->getKernelVersion()[I

    move-result-object v0

    .line 172
    .local v0, "kernelVersion":[I
    aget v3, v0, v1

    const/4 v5, 0x2

    if-gt v3, v5, :cond_81

    aget v3, v0, v1

    const/4 v6, 0x6

    if-ne v3, v5, :cond_73

    aget v3, v0, v4

    if-gt v3, v6, :cond_81

    :cond_73
    aget v3, v0, v1

    if-ne v3, v5, :cond_82

    aget v3, v0, v4

    if-ne v3, v6, :cond_82

    aget v3, v0, v5

    const/16 v5, 0x27

    if-lt v3, v5, :cond_82

    :cond_81
    move v1, v4

    :cond_82
    iput-boolean v1, p0, Lsun/nio/fs/LinuxFileStore;->xattrEnabled:Z

    .line 176
    iput-boolean v4, p0, Lsun/nio/fs/LinuxFileStore;->xattrChecked:Z

    .line 178
    .end local v0    # "kernelVersion":[I
    :cond_86
    iget-boolean v0, p0, Lsun/nio/fs/LinuxFileStore;->xattrEnabled:Z

    return v0

    .line 182
    :cond_89
    iget-boolean v0, p0, Lsun/nio/fs/LinuxFileStore;->xattrChecked:Z

    if-nez v0, :cond_aa

    .line 183
    new-instance v0, Lsun/nio/fs/UnixPath;

    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->file()Lsun/nio/fs/UnixPath;

    move-result-object v1

    invoke-virtual {v1}, Lsun/nio/fs/UnixPath;->getFileSystem()Lsun/nio/fs/UnixFileSystem;

    move-result-object v1

    invoke-virtual {p0}, Lsun/nio/fs/UnixFileStore;->entry()Lsun/nio/fs/UnixMountEntry;

    move-result-object v3

    invoke-virtual {v3}, Lsun/nio/fs/UnixMountEntry;->dir()[B

    move-result-object v3

    invoke-direct {v0, v1, v3}, Lsun/nio/fs/UnixPath;-><init>(Lsun/nio/fs/UnixFileSystem;[B)V

    .line 184
    .local v0, "dir":Lsun/nio/fs/UnixPath;
    invoke-direct {p0, v0}, Lsun/nio/fs/LinuxFileStore;->isExtendedAttributesEnabled(Lsun/nio/fs/UnixPath;)Z

    move-result v1

    iput-boolean v1, p0, Lsun/nio/fs/LinuxFileStore;->xattrEnabled:Z

    .line 185
    iput-boolean v4, p0, Lsun/nio/fs/LinuxFileStore;->xattrChecked:Z

    .line 187
    .end local v0    # "dir":Lsun/nio/fs/UnixPath;
    :cond_aa
    iget-boolean v0, p0, Lsun/nio/fs/LinuxFileStore;->xattrEnabled:Z

    return v0
.end method

.method public whitelist test-api supportsFileAttributeView(Ljava/lang/String;)Z
    .registers 3
    .param p1, "name"    # Ljava/lang/String;

    .line 197
    const-string v0, "dos"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 198
    const-class v0, Ljava/nio/file/attribute/DosFileAttributeView;

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxFileStore;->supportsFileAttributeView(Ljava/lang/Class;)Z

    move-result v0

    return v0

    .line 199
    :cond_f
    const-string v0, "user"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 200
    const-class v0, Ljava/nio/file/attribute/UserDefinedFileAttributeView;

    invoke-virtual {p0, v0}, Lsun/nio/fs/LinuxFileStore;->supportsFileAttributeView(Ljava/lang/Class;)Z

    move-result v0

    return v0

    .line 201
    :cond_1e
    invoke-super {p0, p1}, Lsun/nio/fs/UnixFileStore;->supportsFileAttributeView(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
