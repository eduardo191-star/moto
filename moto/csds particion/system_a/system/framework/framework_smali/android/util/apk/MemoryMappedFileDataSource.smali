.class Landroid/util/apk/MemoryMappedFileDataSource;
.super Ljava/lang/Object;
.source "MemoryMappedFileDataSource.java"

# interfaces
.implements Landroid/util/apk/DataSource;


# static fields
.field private static final blacklist MEMORY_PAGE_SIZE_BYTES:J


# instance fields
.field private final blacklist mFd:Ljava/io/FileDescriptor;

.field private final blacklist mFilePosition:J

.field private final blacklist mSize:J


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 34
    sget v0, Landroid/system/OsConstants;->_SC_PAGESIZE:I

    invoke-static {v0}, Landroid/system/Os;->sysconf(I)J

    move-result-wide v0

    sput-wide v0, Landroid/util/apk/MemoryMappedFileDataSource;->MEMORY_PAGE_SIZE_BYTES:J

    return-void
.end method

.method constructor blacklist <init>(Ljava/io/FileDescriptor;JJ)V
    .registers 6
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "position"    # J
    .param p4, "size"    # J

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput-object p1, p0, Landroid/util/apk/MemoryMappedFileDataSource;->mFd:Ljava/io/FileDescriptor;

    .line 49
    iput-wide p2, p0, Landroid/util/apk/MemoryMappedFileDataSource;->mFilePosition:J

    .line 50
    iput-wide p4, p0, Landroid/util/apk/MemoryMappedFileDataSource;->mSize:J

    .line 51
    return-void
.end method


# virtual methods
.method public blacklist feedIntoDataDigester(Landroid/util/apk/DataDigester;JI)V
    .registers 28
    .param p1, "md"    # Landroid/util/apk/DataDigester;
    .param p2, "offset"    # J
    .param p4, "size"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/DigestException;
        }
    .end annotation

    .line 74
    move-object/from16 v1, p0

    iget-wide v2, v1, Landroid/util/apk/MemoryMappedFileDataSource;->mFilePosition:J

    add-long v2, v2, p2

    .line 75
    .local v2, "filePosition":J
    sget-wide v4, Landroid/util/apk/MemoryMappedFileDataSource;->MEMORY_PAGE_SIZE_BYTES:J

    div-long v4, v2, v4

    sget-wide v6, Landroid/util/apk/MemoryMappedFileDataSource;->MEMORY_PAGE_SIZE_BYTES:J

    mul-long/2addr v4, v6

    .line 77
    .local v4, "mmapFilePosition":J
    sub-long v6, v2, v4

    long-to-int v6, v6

    .line 78
    .local v6, "dataStartOffsetInMmapRegion":I
    add-int v0, p4, v6

    int-to-long v14, v0

    .line 79
    .local v14, "mmapRegionSize":J
    const-wide/16 v17, 0x0

    .line 81
    .local v17, "mmapPtr":J
    const-wide/16 v19, 0x0

    :try_start_17
    sget v12, Landroid/system/OsConstants;->PROT_READ:I

    sget v0, Landroid/system/OsConstants;->MAP_SHARED:I

    sget v7, Landroid/system/OsConstants;->MAP_POPULATE:I

    or-int v13, v0, v7

    iget-object v0, v1, Landroid/util/apk/MemoryMappedFileDataSource;->mFd:Ljava/io/FileDescriptor;
    :try_end_21
    .catch Landroid/system/ErrnoException; {:try_start_17 .. :try_end_21} :catch_81
    .catchall {:try_start_17 .. :try_end_21} :catchall_79

    const-wide/16 v8, 0x0

    move-wide v10, v14

    move-wide/from16 v21, v14

    .end local v14    # "mmapRegionSize":J
    .local v21, "mmapRegionSize":J
    move-object v14, v0

    move-wide v15, v4

    :try_start_28
    invoke-static/range {v8 .. v16}, Landroid/system/Os;->mmap(JJIILjava/io/FileDescriptor;J)J

    move-result-wide v7
    :try_end_2c
    .catch Landroid/system/ErrnoException; {:try_start_28 .. :try_end_2c} :catch_73
    .catchall {:try_start_28 .. :try_end_2c} :catchall_6a

    move-wide v14, v7

    .line 88
    .end local v17    # "mmapPtr":J
    .local v14, "mmapPtr":J
    :try_start_2d
    new-instance v0, Ljava/nio/DirectByteBuffer;

    int-to-long v7, v6

    add-long v9, v14, v7

    iget-object v11, v1, Landroid/util/apk/MemoryMappedFileDataSource;->mFd:Ljava/io/FileDescriptor;

    const/4 v12, 0x0

    const/4 v13, 0x1

    move-object v7, v0

    move/from16 v8, p4

    invoke-direct/range {v7 .. v13}, Ljava/nio/DirectByteBuffer;-><init>(IJLjava/io/FileDescriptor;Ljava/lang/Runnable;Z)V
    :try_end_3c
    .catch Landroid/system/ErrnoException; {:try_start_2d .. :try_end_3c} :catch_62
    .catchall {:try_start_2d .. :try_end_3c} :catchall_5b

    .line 95
    .local v0, "buf":Ljava/nio/ByteBuffer;
    move-object/from16 v7, p1

    :try_start_3e
    invoke-interface {v7, v0}, Landroid/util/apk/DataDigester;->consume(Ljava/nio/ByteBuffer;)V
    :try_end_41
    .catch Landroid/system/ErrnoException; {:try_start_3e .. :try_end_41} :catch_55
    .catchall {:try_start_3e .. :try_end_41} :catchall_50

    .line 99
    .end local v0    # "buf":Ljava/nio/ByteBuffer;
    cmp-long v0, v14, v19

    if-eqz v0, :cond_4d

    .line 101
    move-wide/from16 v8, v21

    .end local v21    # "mmapRegionSize":J
    .local v8, "mmapRegionSize":J
    :try_start_47
    invoke-static {v14, v15, v8, v9}, Landroid/system/Os;->munmap(JJ)V
    :try_end_4a
    .catch Landroid/system/ErrnoException; {:try_start_47 .. :try_end_4a} :catch_4b

    .line 102
    :goto_4a
    goto :goto_4f

    :catch_4b
    move-exception v0

    goto :goto_4a

    .line 99
    .end local v8    # "mmapRegionSize":J
    .restart local v21    # "mmapRegionSize":J
    :cond_4d
    move-wide/from16 v8, v21

    .line 105
    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    :goto_4f
    return-void

    .line 99
    .end local v8    # "mmapRegionSize":J
    .restart local v21    # "mmapRegionSize":J
    :catchall_50
    move-exception v0

    move-wide/from16 v8, v21

    move-object v10, v0

    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_a8

    .line 96
    .end local v8    # "mmapRegionSize":J
    .restart local v21    # "mmapRegionSize":J
    :catch_55
    move-exception v0

    move-wide/from16 v8, v21

    move-wide/from16 v17, v14

    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_85

    .line 99
    .end local v8    # "mmapRegionSize":J
    .restart local v21    # "mmapRegionSize":J
    :catchall_5b
    move-exception v0

    move-object/from16 v7, p1

    move-wide/from16 v8, v21

    move-object v10, v0

    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_a8

    .line 96
    .end local v8    # "mmapRegionSize":J
    .restart local v21    # "mmapRegionSize":J
    :catch_62
    move-exception v0

    move-object/from16 v7, p1

    move-wide/from16 v8, v21

    move-wide/from16 v17, v14

    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_85

    .line 99
    .end local v8    # "mmapRegionSize":J
    .end local v14    # "mmapPtr":J
    .restart local v17    # "mmapPtr":J
    .restart local v21    # "mmapRegionSize":J
    :catchall_6a
    move-exception v0

    move-object/from16 v7, p1

    move-wide/from16 v8, v21

    move-object v10, v0

    move-wide/from16 v14, v17

    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_a8

    .line 96
    .end local v8    # "mmapRegionSize":J
    .restart local v21    # "mmapRegionSize":J
    :catch_73
    move-exception v0

    move-object/from16 v7, p1

    move-wide/from16 v8, v21

    .end local v21    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_85

    .line 99
    .end local v8    # "mmapRegionSize":J
    .local v14, "mmapRegionSize":J
    :catchall_79
    move-exception v0

    move-object/from16 v7, p1

    move-wide v8, v14

    move-object v10, v0

    move-wide/from16 v14, v17

    .end local v14    # "mmapRegionSize":J
    .restart local v8    # "mmapRegionSize":J
    goto :goto_a8

    .line 96
    .end local v8    # "mmapRegionSize":J
    .restart local v14    # "mmapRegionSize":J
    :catch_81
    move-exception v0

    move-object/from16 v7, p1

    move-wide v8, v14

    .line 97
    .end local v14    # "mmapRegionSize":J
    .local v0, "e":Landroid/system/ErrnoException;
    .restart local v8    # "mmapRegionSize":J
    :goto_85
    :try_start_85
    new-instance v10, Ljava/io/IOException;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Failed to mmap "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " bytes"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v2    # "filePosition":J
    .end local v4    # "mmapFilePosition":J
    .end local v6    # "dataStartOffsetInMmapRegion":I
    .end local v8    # "mmapRegionSize":J
    .end local v17    # "mmapPtr":J
    .end local p0    # "this":Landroid/util/apk/MemoryMappedFileDataSource;
    .end local p1    # "md":Landroid/util/apk/DataDigester;
    .end local p2    # "offset":J
    .end local p4    # "size":I
    throw v10
    :try_end_a4
    .catchall {:try_start_85 .. :try_end_a4} :catchall_a4

    .line 99
    .end local v0    # "e":Landroid/system/ErrnoException;
    .restart local v2    # "filePosition":J
    .restart local v4    # "mmapFilePosition":J
    .restart local v6    # "dataStartOffsetInMmapRegion":I
    .restart local v8    # "mmapRegionSize":J
    .restart local v17    # "mmapPtr":J
    .restart local p0    # "this":Landroid/util/apk/MemoryMappedFileDataSource;
    .restart local p1    # "md":Landroid/util/apk/DataDigester;
    .restart local p2    # "offset":J
    .restart local p4    # "size":I
    :catchall_a4
    move-exception v0

    move-object v10, v0

    move-wide/from16 v14, v17

    .end local v17    # "mmapPtr":J
    .local v14, "mmapPtr":J
    :goto_a8
    cmp-long v0, v14, v19

    if-eqz v0, :cond_b2

    .line 101
    :try_start_ac
    invoke-static {v14, v15, v8, v9}, Landroid/system/Os;->munmap(JJ)V
    :try_end_af
    .catch Landroid/system/ErrnoException; {:try_start_ac .. :try_end_af} :catch_b0

    .line 102
    :goto_af
    goto :goto_b2

    :catch_b0
    move-exception v0

    goto :goto_af

    .line 104
    :cond_b2
    :goto_b2
    throw v10
.end method

.method public blacklist size()J
    .registers 3

    .line 55
    iget-wide v0, p0, Landroid/util/apk/MemoryMappedFileDataSource;->mSize:J

    return-wide v0
.end method
