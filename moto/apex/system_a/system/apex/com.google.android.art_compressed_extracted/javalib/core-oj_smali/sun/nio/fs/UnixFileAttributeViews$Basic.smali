.class Lsun/nio/fs/UnixFileAttributeViews$Basic;
.super Lsun/nio/fs/AbstractBasicFileAttributeView;
.source "UnixFileAttributeViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/UnixFileAttributeViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Basic"
.end annotation


# instance fields
.field protected final blacklist file:Lsun/nio/fs/UnixPath;

.field protected final blacklist followLinks:Z


# direct methods
.method constructor blacklist <init>(Lsun/nio/fs/UnixPath;Z)V
    .registers 3
    .param p1, "file"    # Lsun/nio/fs/UnixPath;
    .param p2, "followLinks"    # Z

    .line 42
    invoke-direct {p0}, Lsun/nio/fs/AbstractBasicFileAttributeView;-><init>()V

    .line 43
    iput-object p1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    .line 44
    iput-boolean p2, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    .line 45
    return-void
.end method


# virtual methods
.method public whitelist test-api readAttributes()Ljava/nio/file/attribute/BasicFileAttributes;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->checkRead()V

    .line 51
    :try_start_5
    iget-object v0, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    .line 52
    invoke-static {v0, v1}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0

    .line 53
    .local v0, "attrs":Lsun/nio/fs/UnixFileAttributes;
    invoke-virtual {v0}, Lsun/nio/fs/UnixFileAttributes;->asBasicFileAttributes()Ljava/nio/file/attribute/BasicFileAttributes;

    move-result-object v1
    :try_end_11
    .catch Lsun/nio/fs/UnixException; {:try_start_5 .. :try_end_11} :catch_12

    return-object v1

    .line 54
    .end local v0    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    :catch_12
    move-exception v0

    .line 55
    .local v0, "x":Lsun/nio/fs/UnixException;
    iget-object v1, p0, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v1}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 56
    const/4 v1, 0x0

    return-object v1
.end method

.method public whitelist test-api setTimes(Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;Ljava/nio/file/attribute/FileTime;)V
    .registers 20
    .param p1, "lastModifiedTime"    # Ljava/nio/file/attribute/FileTime;
    .param p2, "lastAccessTime"    # Ljava/nio/file/attribute/FileTime;
    .param p3, "createTime"    # Ljava/nio/file/attribute/FileTime;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    move-object/from16 v1, p0

    if-nez p1, :cond_7

    if-nez p2, :cond_7

    .line 68
    return-void

    .line 72
    :cond_7
    iget-object v0, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0}, Lsun/nio/fs/UnixPath;->checkWrite()V

    .line 74
    const/4 v2, 0x0

    .line 75
    .local v2, "haveFd":Z
    const/4 v3, 0x0

    .line 76
    .local v3, "useFutimes":Z
    const/4 v4, -0x1

    .line 78
    .local v4, "fd":I
    :try_start_f
    iget-object v0, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v5, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    invoke-virtual {v0, v5}, Lsun/nio/fs/UnixPath;->openForAttributeAccess(Z)I

    move-result v0

    move v4, v0

    .line 79
    const/4 v0, -0x1

    if-eq v4, v0, :cond_24

    .line 80
    const/4 v2, 0x1

    .line 81
    invoke-static {}, Lsun/nio/fs/UnixNativeDispatcher;->futimesSupported()Z

    move-result v0
    :try_end_20
    .catch Lsun/nio/fs/UnixException; {:try_start_f .. :try_end_20} :catch_22

    move v3, v0

    goto :goto_24

    .line 83
    :catch_22
    move-exception v0

    goto :goto_25

    .line 87
    :cond_24
    :goto_24
    goto :goto_33

    .line 83
    :goto_25
    nop

    .line 84
    .local v0, "x":Lsun/nio/fs/UnixException;
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v5

    sget v6, Lsun/nio/fs/UnixConstants;->ENXIO:I

    if-eq v5, v6, :cond_33

    .line 85
    iget-object v5, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v5}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V

    .line 93
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :cond_33
    :goto_33
    if-eqz p1, :cond_37

    if-nez p2, :cond_38

    :cond_37
    goto :goto_3d

    :cond_38
    move-object/from16 v5, p1

    move-object/from16 v6, p2

    goto :goto_7a

    .line 95
    :goto_3d
    if-eqz v2, :cond_4f

    .line 96
    :try_start_3f
    invoke-static {v4}, Lsun/nio/fs/UnixFileAttributes;->get(I)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0

    goto :goto_57

    .line 142
    :catchall_44
    move-exception v0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    goto/16 :goto_d8

    .line 102
    :catch_4b
    move-exception v0

    move-object/from16 v5, p1

    goto :goto_72

    .line 97
    :cond_4f
    iget-object v0, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    iget-boolean v5, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->followLinks:Z

    invoke-static {v0, v5}, Lsun/nio/fs/UnixFileAttributes;->get(Lsun/nio/fs/UnixPath;Z)Lsun/nio/fs/UnixFileAttributes;

    move-result-object v0

    :goto_57
    nop

    .line 98
    .local v0, "attrs":Lsun/nio/fs/UnixFileAttributes;
    if-nez p1, :cond_5f

    .line 99
    invoke-virtual {v0}, Lsun/nio/fs/UnixFileAttributes;->lastModifiedTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v5
    :try_end_5e
    .catch Lsun/nio/fs/UnixException; {:try_start_3f .. :try_end_5e} :catch_4b
    .catchall {:try_start_3f .. :try_end_5e} :catchall_44

    .end local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .local v5, "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    goto :goto_61

    .line 98
    .end local v5    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .restart local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    :cond_5f
    move-object/from16 v5, p1

    .line 100
    .end local p1    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    .restart local v5    # "lastModifiedTime":Ljava/nio/file/attribute/FileTime;
    :goto_61
    if-nez p2, :cond_6f

    .line 101
    :try_start_63
    invoke-virtual {v0}, Lsun/nio/fs/UnixFileAttributes;->lastAccessTime()Ljava/nio/file/attribute/FileTime;

    move-result-object v6
    :try_end_67
    .catch Lsun/nio/fs/UnixException; {:try_start_63 .. :try_end_67} :catch_6d
    .catchall {:try_start_63 .. :try_end_67} :catchall_68

    .end local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .local v6, "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    goto :goto_71

    .line 142
    .end local v0    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .end local v6    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .restart local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    :catchall_68
    move-exception v0

    move-object/from16 v6, p2

    goto/16 :goto_d8

    .line 102
    :catch_6d
    move-exception v0

    goto :goto_72

    .line 100
    .restart local v0    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    :cond_6f
    move-object/from16 v6, p2

    .line 104
    .end local v0    # "attrs":Lsun/nio/fs/UnixFileAttributes;
    .end local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .restart local v6    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    :goto_71
    goto :goto_7a

    .line 102
    .end local v6    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .restart local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    :goto_72
    nop

    .line 103
    .local v0, "x":Lsun/nio/fs/UnixException;
    :try_start_73
    iget-object v6, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v6}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_78
    .catchall {:try_start_73 .. :try_end_78} :catchall_68

    move-object/from16 v6, p2

    .line 108
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local p2    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    .restart local v6    # "lastAccessTime":Ljava/nio/file/attribute/FileTime;
    :goto_7a
    :try_start_7a
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v0}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v7

    .line 109
    .local v7, "modValue":J
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MICROSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v6, v0}, Ljava/nio/file/attribute/FileTime;->to(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v9
    :try_end_86
    .catchall {:try_start_7a .. :try_end_86} :catchall_8f

    .line 111
    .local v9, "accessValue":J
    const/4 v11, 0x0

    .line 113
    .local v11, "retry":Z
    const-wide/16 v12, 0x0

    if-eqz v3, :cond_93

    .line 114
    :try_start_8b
    invoke-static {v4, v9, v10, v7, v8}, Lsun/nio/fs/UnixNativeDispatcher;->futimes(IJJ)V

    goto :goto_98

    .line 142
    .end local v7    # "modValue":J
    .end local v9    # "accessValue":J
    .end local v11    # "retry":Z
    :catchall_8f
    move-exception v0

    goto :goto_d8

    .line 118
    .restart local v7    # "modValue":J
    .restart local v9    # "accessValue":J
    .restart local v11    # "retry":Z
    :catch_91
    move-exception v0

    goto :goto_99

    .line 116
    :cond_93
    iget-object v0, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-static {v0, v9, v10, v7, v8}, Lsun/nio/fs/UnixNativeDispatcher;->utimes(Lsun/nio/fs/UnixPath;JJ)V
    :try_end_98
    .catch Lsun/nio/fs/UnixException; {:try_start_8b .. :try_end_98} :catch_91
    .catchall {:try_start_8b .. :try_end_98} :catchall_8f

    .line 127
    :goto_98
    goto :goto_b1

    .line 118
    :goto_99
    nop

    .line 121
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    :try_start_9a
    invoke-virtual {v0}, Lsun/nio/fs/UnixException;->errno()I

    move-result v14

    sget v15, Lsun/nio/fs/UnixConstants;->EINVAL:I

    if-ne v14, v15, :cond_ac

    cmp-long v14, v7, v12

    if-ltz v14, :cond_aa

    cmp-long v14, v9, v12

    if-gez v14, :cond_ac

    .line 123
    :cond_aa
    const/4 v11, 0x1

    goto :goto_b1

    .line 125
    :cond_ac
    iget-object v14, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v14}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_b1
    .catchall {:try_start_9a .. :try_end_b1} :catchall_8f

    .line 128
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    :goto_b1
    if-eqz v11, :cond_d3

    .line 129
    cmp-long v0, v7, v12

    if-gez v0, :cond_b9

    const-wide/16 v7, 0x0

    .line 130
    :cond_b9
    cmp-long v0, v9, v12

    if-gez v0, :cond_bf

    const-wide/16 v9, 0x0

    .line 132
    :cond_bf
    if-eqz v3, :cond_c7

    .line 133
    :try_start_c1
    invoke-static {v4, v9, v10, v7, v8}, Lsun/nio/fs/UnixNativeDispatcher;->futimes(IJJ)V

    goto :goto_cc

    .line 137
    :catch_c5
    move-exception v0

    goto :goto_cd

    .line 135
    :cond_c7
    iget-object v0, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-static {v0, v9, v10, v7, v8}, Lsun/nio/fs/UnixNativeDispatcher;->utimes(Lsun/nio/fs/UnixPath;JJ)V
    :try_end_cc
    .catch Lsun/nio/fs/UnixException; {:try_start_c1 .. :try_end_cc} :catch_c5
    .catchall {:try_start_c1 .. :try_end_cc} :catchall_8f

    .line 139
    :goto_cc
    goto :goto_d3

    .line 137
    :goto_cd
    nop

    .line 138
    .restart local v0    # "x":Lsun/nio/fs/UnixException;
    :try_start_ce
    iget-object v12, v1, Lsun/nio/fs/UnixFileAttributeViews$Basic;->file:Lsun/nio/fs/UnixPath;

    invoke-virtual {v0, v12}, Lsun/nio/fs/UnixException;->rethrowAsIOException(Lsun/nio/fs/UnixPath;)V
    :try_end_d3
    .catchall {:try_start_ce .. :try_end_d3} :catchall_8f

    .line 142
    .end local v0    # "x":Lsun/nio/fs/UnixException;
    .end local v7    # "modValue":J
    .end local v9    # "accessValue":J
    .end local v11    # "retry":Z
    :cond_d3
    :goto_d3
    invoke-static {v4}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 143
    nop

    .line 144
    return-void

    .line 142
    :goto_d8
    invoke-static {v4}, Lsun/nio/fs/UnixNativeDispatcher;->close(I)V

    .line 143
    throw v0
.end method
