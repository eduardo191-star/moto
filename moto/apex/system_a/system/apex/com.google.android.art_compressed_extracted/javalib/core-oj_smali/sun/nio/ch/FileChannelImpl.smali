.class public Lsun/nio/ch/FileChannelImpl;
.super Ljava/nio/channels/FileChannel;
.source "FileChannelImpl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/ch/FileChannelImpl$Unmapper;,
        Lsun/nio/ch/FileChannelImpl$SimpleFileLockTable;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist MAPPED_TRANSFER_SIZE:J = 0x800000L

.field private static final blacklist MAP_PV:I = 0x2

.field private static final blacklist MAP_RO:I = 0x0

.field private static final blacklist MAP_RW:I = 0x1

.field private static final blacklist TRANSFER_SIZE:I = 0x2000

.field private static final blacklist allocationGranularity:J

.field private static final blacklist fdAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

.field private static volatile blacklist fileSupported:Z

.field private static blacklist isSharedFileLockTable:Z

.field private static volatile blacklist pipeSupported:Z

.field private static volatile blacklist propertyChecked:Z

.field private static volatile blacklist transferSupported:Z


# instance fields
.field public final blacklist fd:Ljava/io/FileDescriptor;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private volatile blacklist fileLockTable:Lsun/nio/ch/FileLockTable;

.field private final blacklist guard:Ldalvik/system/CloseGuard;
    .annotation runtime Ldalvik/annotation/optimization/ReachabilitySensitive;
    .end annotation
.end field

.field private final blacklist nd:Lsun/nio/ch/FileDispatcher;

.field private final blacklist parent:Ljava/lang/Object;

.field private final blacklist path:Ljava/lang/String;

.field private final blacklist positionLock:Ljava/lang/Object;

.field private final blacklist readable:Z

.field private final blacklist threads:Lsun/nio/ch/NativeThreadSet;

.field private volatile blacklist uninterruptible:Z

.field private final blacklist writable:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$smunmap0(JJ)I
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lsun/nio/ch/FileChannelImpl;->unmap0(JJ)I

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 61
    nop

    .line 66
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaIOFileDescriptorAccess()Ljdk/internal/access/JavaIOFileDescriptorAccess;

    move-result-object v0

    sput-object v0, Lsun/nio/ch/FileChannelImpl;->fdAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

    .line 455
    const/4 v0, 0x1

    sput-boolean v0, Lsun/nio/ch/FileChannelImpl;->transferSupported:Z

    .line 460
    sput-boolean v0, Lsun/nio/ch/FileChannelImpl;->pipeSupported:Z

    .line 465
    sput-boolean v0, Lsun/nio/ch/FileChannelImpl;->fileSupported:Z

    .line 1307
    invoke-static {}, Lsun/nio/ch/FileChannelImpl;->initIDs()J

    move-result-wide v0

    sput-wide v0, Lsun/nio/ch/FileChannelImpl;->allocationGranularity:J

    .line 1308
    return-void
.end method

.method private constructor blacklist <init>(Ljava/io/FileDescriptor;Ljava/lang/String;ZZLjava/lang/Object;)V
    .registers 8
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "path"    # Ljava/lang/String;
    .param p3, "readable"    # Z
    .param p4, "writable"    # Z
    .param p5, "parent"    # Ljava/lang/Object;

    .line 111
    invoke-direct {p0}, Ljava/nio/channels/FileChannel;-><init>()V

    .line 95
    new-instance v0, Lsun/nio/ch/NativeThreadSet;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lsun/nio/ch/NativeThreadSet;-><init>(I)V

    iput-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    .line 98
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    .line 101
    nop

    .line 102
    invoke-static {}, Ldalvik/system/CloseGuard;->get()Ldalvik/system/CloseGuard;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/ch/FileChannelImpl;->guard:Ldalvik/system/CloseGuard;

    .line 112
    iput-object p1, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    .line 113
    iput-boolean p3, p0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    .line 114
    iput-boolean p4, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    .line 115
    iput-object p5, p0, Lsun/nio/ch/FileChannelImpl;->parent:Ljava/lang/Object;

    .line 116
    iput-object p2, p0, Lsun/nio/ch/FileChannelImpl;->path:Ljava/lang/String;

    .line 117
    new-instance v0, Lsun/nio/ch/FileDispatcherImpl;

    invoke-direct {v0}, Lsun/nio/ch/FileDispatcherImpl;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    .line 119
    if-eqz p1, :cond_39

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->valid()Z

    move-result v0

    if-eqz v0, :cond_39

    .line 120
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->guard:Ldalvik/system/CloseGuard;

    const-string v1, "close"

    invoke-virtual {v0, v1}, Ldalvik/system/CloseGuard;->open(Ljava/lang/String;)V

    .line 123
    :cond_39
    return-void
.end method

.method private blacklist ensureOpen()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 134
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 136
    return-void

    .line 135
    :cond_7
    new-instance v0, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v0}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    throw v0
.end method

.method private blacklist fileLockTable()Lsun/nio/ch/FileLockTable;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1114
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    if-nez v0, :cond_3c

    .line 1115
    monitor-enter p0

    .line 1116
    :try_start_5
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    if-nez v0, :cond_38

    .line 1117
    invoke-static {}, Lsun/nio/ch/FileChannelImpl;->isSharedFileLockTable()Z

    move-result v0

    if-eqz v0, :cond_31

    .line 1118
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0
    :try_end_15
    .catchall {:try_start_5 .. :try_end_15} :catchall_27

    .line 1120
    .local v0, "ti":I
    :try_start_15
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 1121
    iget-object v1, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {p0, v1}, Lsun/nio/ch/FileLockTable;->newSharedFileLockTable(Ljava/nio/channels/Channel;Ljava/io/FileDescriptor;)Lsun/nio/ch/FileLockTable;

    move-result-object v1

    iput-object v1, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;
    :try_end_20
    .catchall {:try_start_15 .. :try_end_20} :catchall_29

    .line 1123
    :try_start_20
    iget-object v1, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v1, v0}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1124
    nop

    .line 1125
    .end local v0    # "ti":I
    goto :goto_38

    .line 1129
    :catchall_27
    move-exception v0

    goto :goto_3a

    .line 1123
    .restart local v0    # "ti":I
    :catchall_29
    move-exception v1

    iget-object v2, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2, v0}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1124
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    throw v1

    .line 1126
    .end local v0    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    :cond_31
    new-instance v0, Lsun/nio/ch/FileChannelImpl$SimpleFileLockTable;

    invoke-direct {v0}, Lsun/nio/ch/FileChannelImpl$SimpleFileLockTable;-><init>()V

    iput-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    .line 1129
    :cond_38
    :goto_38
    monitor-exit p0

    goto :goto_3c

    :goto_3a
    monitor-exit p0
    :try_end_3b
    .catchall {:try_start_20 .. :try_end_3b} :catchall_27

    throw v0

    .line 1131
    :cond_3c
    :goto_3c
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    return-object v0
.end method

.method private static native blacklist initIDs()J
.end method

.method private static blacklist isSharedFileLockTable()Z
    .registers 4

    .line 1099
    sget-boolean v0, Lsun/nio/ch/FileChannelImpl;->propertyChecked:Z

    if-nez v0, :cond_31

    .line 1100
    const-class v0, Lsun/nio/ch/FileChannelImpl;

    monitor-enter v0

    .line 1101
    :try_start_7
    sget-boolean v1, Lsun/nio/ch/FileChannelImpl;->propertyChecked:Z

    if-nez v1, :cond_2d

    .line 1102
    new-instance v1, Lsun/security/action/GetPropertyAction;

    const-string v2, "sun.nio.ch.disableSystemWideOverlappingFileLockCheck"

    invoke-direct {v1, v2}, Lsun/security/action/GetPropertyAction;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 1105
    .local v1, "value":Ljava/lang/String;
    const/4 v2, 0x1

    if-eqz v1, :cond_23

    const-string v3, "false"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_24

    :cond_23
    goto :goto_28

    :cond_24
    const/4 v3, 0x0

    goto :goto_29

    .line 1108
    .end local v1    # "value":Ljava/lang/String;
    :catchall_26
    move-exception v1

    goto :goto_2f

    .line 1105
    .restart local v1    # "value":Ljava/lang/String;
    :goto_28
    move v3, v2

    :goto_29
    sput-boolean v3, Lsun/nio/ch/FileChannelImpl;->isSharedFileLockTable:Z

    .line 1106
    sput-boolean v2, Lsun/nio/ch/FileChannelImpl;->propertyChecked:Z

    .line 1108
    .end local v1    # "value":Ljava/lang/String;
    :cond_2d
    monitor-exit v0

    goto :goto_31

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_7 .. :try_end_30} :catchall_26

    throw v1

    .line 1110
    :cond_31
    :goto_31
    sget-boolean v0, Lsun/nio/ch/FileChannelImpl;->isSharedFileLockTable:Z

    return v0
.end method

.method private native blacklist map0(IJJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public static blacklist open(Ljava/io/FileDescriptor;Ljava/lang/String;ZZLjava/lang/Object;)Ljava/nio/channels/FileChannel;
    .registers 11
    .param p0, "fd"    # Ljava/io/FileDescriptor;
    .param p1, "path"    # Ljava/lang/String;
    .param p2, "readable"    # Z
    .param p3, "writable"    # Z
    .param p4, "parent"    # Ljava/lang/Object;

    .line 130
    new-instance v0, Lsun/nio/ch/FileChannelImpl;

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    .end local p0    # "fd":Ljava/io/FileDescriptor;
    .end local p1    # "path":Ljava/lang/String;
    .end local p2    # "readable":Z
    .end local p3    # "writable":Z
    .end local p4    # "parent":Ljava/lang/Object;
    .local v1, "fd":Ljava/io/FileDescriptor;
    .local v2, "path":Ljava/lang/String;
    .local v3, "readable":Z
    .local v4, "writable":Z
    .local v5, "parent":Ljava/lang/Object;
    invoke-direct/range {v0 .. v5}, Lsun/nio/ch/FileChannelImpl;-><init>(Ljava/io/FileDescriptor;Ljava/lang/String;ZZLjava/lang/Object;)V

    return-object v0
.end method

.method private native blacklist position0(Ljava/io/FileDescriptor;J)J
.end method

.method private blacklist readInternal(Ljava/nio/ByteBuffer;J)I
    .registers 10
    .param p1, "dst"    # Ljava/nio/ByteBuffer;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 789
    nop

    .line 790
    const/4 v0, 0x0

    .line 791
    .local v0, "n":I
    const/4 v1, -0x1

    .line 793
    .local v1, "ti":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_5
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 794
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v4

    move v1, v4

    .line 795
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v4
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_37

    if-nez v4, :cond_24

    .line 796
    nop

    .line 802
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 803
    if-lez v0, :cond_1e

    move v2, v3

    :cond_1e
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 804
    nop

    .line 796
    const/4 v2, -0x1

    return v2

    .line 798
    :cond_24
    :try_start_24
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-static {v4, p1, p2, p3, v5}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v4

    move v0, v4

    .line 799
    const/4 v4, -0x3

    if-ne v0, v4, :cond_36

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v4

    if-nez v4, :cond_24

    :cond_36
    goto :goto_39

    .line 802
    :catchall_37
    move-exception v4

    goto :goto_4a

    .line 800
    :goto_39
    invoke-static {v0}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v4
    :try_end_3d
    .catchall {:try_start_24 .. :try_end_3d} :catchall_37

    .line 802
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 803
    if-lez v0, :cond_45

    move v2, v3

    :cond_45
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 804
    nop

    .line 800
    return v4

    .line 802
    :goto_4a
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 803
    if-lez v0, :cond_52

    move v2, v3

    :cond_52
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 804
    nop

    .line 805
    throw v4
.end method

.method private blacklist transferFromArbitraryChannel(Ljava/nio/channels/ReadableByteChannel;JJ)J
    .registers 22
    .param p1, "src"    # Ljava/nio/channels/ReadableByteChannel;
    .param p2, "position"    # J
    .param p4, "count"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 720
    move-wide/from16 v1, p4

    const-wide/16 v3, 0x2000

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v5, v5

    .line 721
    .local v5, "c":I
    invoke-static {v5}, Lsun/nio/ch/Util;->getTemporaryDirectBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    .line 722
    .local v6, "bb":Ljava/nio/ByteBuffer;
    const-wide/16 v7, 0x0

    .line 723
    .local v7, "tw":J
    move-wide/from16 v9, p2

    .line 725
    .local v9, "pos":J
    :try_start_11
    invoke-static {v6}, Lsun/nio/ch/Util;->erase(Ljava/nio/ByteBuffer;)V

    .line 726
    :goto_14
    cmp-long v0, v7, v1

    if-gez v0, :cond_5a

    .line 727
    sub-long v11, v1, v7

    invoke-static {v11, v12, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    long-to-int v0, v11

    invoke-virtual {v6, v0}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    :try_end_22
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_22} :catch_54
    .catchall {:try_start_11 .. :try_end_22} :catchall_4e

    .line 730
    move-object/from16 v11, p1

    :try_start_24
    invoke-interface {v11, v6}, Ljava/nio/channels/ReadableByteChannel;->read(Ljava/nio/ByteBuffer;)I

    move-result v0

    .line 731
    .local v0, "nr":I
    if-gtz v0, :cond_2d

    .line 732
    move-object/from16 v12, p0

    goto :goto_5e

    .line 733
    :cond_2d
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_30} :catch_4a
    .catchall {:try_start_24 .. :try_end_30} :catchall_46

    .line 734
    move-object/from16 v12, p0

    :try_start_32
    invoke-virtual {v12, v6, v9, v10}, Lsun/nio/ch/FileChannelImpl;->write(Ljava/nio/ByteBuffer;J)I

    move-result v13

    .line 735
    .local v13, "nw":I
    int-to-long v14, v13

    add-long/2addr v7, v14

    .line 736
    if-eq v13, v0, :cond_3b

    .line 737
    goto :goto_5e

    .line 738
    :cond_3b
    int-to-long v14, v13

    add-long/2addr v9, v14

    .line 739
    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_40} :catch_44
    .catchall {:try_start_32 .. :try_end_40} :catchall_42

    .line 740
    nop

    .end local v0    # "nr":I
    .end local v13    # "nw":I
    goto :goto_14

    .line 747
    :catchall_42
    move-exception v0

    goto :goto_71

    .line 742
    :catch_44
    move-exception v0

    goto :goto_63

    .line 747
    :catchall_46
    move-exception v0

    move-object/from16 v12, p0

    goto :goto_71

    .line 742
    :catch_4a
    move-exception v0

    move-object/from16 v12, p0

    goto :goto_63

    .line 747
    :catchall_4e
    move-exception v0

    move-object/from16 v12, p0

    move-object/from16 v11, p1

    goto :goto_71

    .line 742
    :catch_54
    move-exception v0

    move-object/from16 v12, p0

    move-object/from16 v11, p1

    goto :goto_63

    .line 726
    :cond_5a
    move-object/from16 v12, p0

    move-object/from16 v11, p1

    .line 741
    :goto_5e
    nop

    .line 747
    invoke-static {v6}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 741
    return-wide v7

    .line 742
    :goto_63
    nop

    .line 743
    .local v0, "x":Ljava/io/IOException;
    const-wide/16 v3, 0x0

    cmp-long v3, v7, v3

    if-lez v3, :cond_6f

    .line 744
    nop

    .line 747
    invoke-static {v6}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 744
    return-wide v7

    .line 745
    :cond_6f
    nop

    .end local v5    # "c":I
    .end local v6    # "bb":Ljava/nio/ByteBuffer;
    .end local v7    # "tw":J
    .end local v9    # "pos":J
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .end local p2    # "position":J
    .end local p4    # "count":J
    :try_start_70
    throw v0
    :try_end_71
    .catchall {:try_start_70 .. :try_end_71} :catchall_42

    .line 747
    .end local v0    # "x":Ljava/io/IOException;
    .restart local v5    # "c":I
    .restart local v6    # "bb":Ljava/nio/ByteBuffer;
    .restart local v7    # "tw":J
    .restart local v9    # "pos":J
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local p2    # "position":J
    .restart local p4    # "count":J
    :goto_71
    invoke-static {v6}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 748
    throw v0
.end method

.method private blacklist transferFromFileChannel(Lsun/nio/ch/FileChannelImpl;JJ)J
    .registers 26
    .param p1, "src"    # Lsun/nio/ch/FileChannelImpl;
    .param p2, "position"    # J
    .param p4, "count"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    move-object/from16 v1, p1

    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_86

    .line 682
    iget-object v7, v1, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v7

    .line 683
    :try_start_9
    invoke-virtual {v1}, Lsun/nio/ch/FileChannelImpl;->position()J

    move-result-wide v2

    move-wide v8, v2

    .line 684
    .local v8, "pos":J
    invoke-virtual {v1}, Lsun/nio/ch/FileChannelImpl;->size()J

    move-result-wide v2
    :try_end_12
    .catchall {:try_start_9 .. :try_end_12} :catchall_80

    sub-long/2addr v2, v8

    move-wide/from16 v10, p4

    :try_start_15
    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_7c

    move-wide v12, v2

    .line 686
    .local v12, "max":J
    nop

    .line 687
    .local v2, "remaining":J
    move-wide v4, v8

    move-wide/from16 v14, p2

    .line 688
    .end local p2    # "position":J
    .local v4, "p":J
    .local v14, "position":J
    :goto_1e
    const-wide/16 v16, 0x0

    cmp-long v0, v2, v16

    if-lez v0, :cond_6f

    .line 689
    const-wide/32 v0, 0x800000

    :try_start_27
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    move-wide/from16 v16, v0

    .line 691
    .local v16, "size":J
    move-wide/from16 v18, v2

    .end local v2    # "remaining":J
    .local v18, "remaining":J
    sget-object v2, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;
    :try_end_31
    .catchall {:try_start_27 .. :try_end_31} :catchall_6b

    move-object/from16 v1, p1

    move-wide v3, v4

    move-wide/from16 v5, v16

    .end local v4    # "p":J
    .end local v16    # "size":J
    .local v3, "p":J
    .local v5, "size":J
    :try_start_36
    invoke-virtual/range {v1 .. v6}, Lsun/nio/ch/FileChannelImpl;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object v0
    :try_end_3a
    .catchall {:try_start_36 .. :try_end_3a} :catchall_54

    move-object v2, v0

    .line 693
    .local v2, "bb":Ljava/nio/MappedByteBuffer;
    move-wide/from16 p2, v3

    move-object/from16 v3, p0

    .end local v3    # "p":J
    .local p2, "p":J
    :try_start_3f
    invoke-virtual {v3, v2, v14, v15}, Lsun/nio/ch/FileChannelImpl;->write(Ljava/nio/ByteBuffer;J)I

    move-result v0
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_3f .. :try_end_43} :catch_59
    .catchall {:try_start_3f .. :try_end_43} :catchall_56

    move-object v4, v2

    .end local v2    # "bb":Ljava/nio/MappedByteBuffer;
    .local v4, "bb":Ljava/nio/MappedByteBuffer;
    int-to-long v2, v0

    .line 694
    .local v2, "n":J
    nop

    .line 695
    add-long v16, p2, v2

    .line 696
    .end local p2    # "p":J
    .local v16, "p":J
    add-long/2addr v14, v2

    .line 697
    sub-long v18, v18, v2

    .line 704
    .end local v2    # "n":J
    :try_start_4b
    invoke-static {v4}, Lsun/nio/ch/FileChannelImpl;->unmap(Ljava/nio/MappedByteBuffer;)V

    .line 705
    nop

    .line 706
    .end local v4    # "bb":Ljava/nio/MappedByteBuffer;
    .end local v5    # "size":J
    move-wide/from16 v4, v16

    move-wide/from16 v2, v18

    goto :goto_1e

    .line 710
    .end local v8    # "pos":J
    .end local v12    # "max":J
    .end local v16    # "p":J
    .end local v18    # "remaining":J
    :catchall_54
    move-exception v0

    goto :goto_84

    .line 704
    .local v2, "bb":Ljava/nio/MappedByteBuffer;
    .restart local v5    # "size":J
    .restart local v8    # "pos":J
    .restart local v12    # "max":J
    .restart local v18    # "remaining":J
    .restart local p2    # "p":J
    :catchall_56
    move-exception v0

    move-object v4, v2

    .end local v2    # "bb":Ljava/nio/MappedByteBuffer;
    .restart local v4    # "bb":Ljava/nio/MappedByteBuffer;
    goto :goto_66

    .line 698
    .end local v4    # "bb":Ljava/nio/MappedByteBuffer;
    .restart local v2    # "bb":Ljava/nio/MappedByteBuffer;
    :catch_59
    move-exception v0

    move-object v4, v2

    .line 700
    .end local v2    # "bb":Ljava/nio/MappedByteBuffer;
    .local v0, "ioe":Ljava/io/IOException;
    .restart local v4    # "bb":Ljava/nio/MappedByteBuffer;
    cmp-long v2, v18, v12

    if-eqz v2, :cond_63

    .line 704
    invoke-static {v4}, Lsun/nio/ch/FileChannelImpl;->unmap(Ljava/nio/MappedByteBuffer;)V
    :try_end_62
    .catchall {:try_start_4b .. :try_end_62} :catchall_54

    .line 702
    goto :goto_73

    .line 701
    :cond_63
    nop

    .end local v4    # "bb":Ljava/nio/MappedByteBuffer;
    .end local v5    # "size":J
    .end local v8    # "pos":J
    .end local v12    # "max":J
    .end local v14    # "position":J
    .end local v18    # "remaining":J
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "src":Lsun/nio/ch/FileChannelImpl;
    .end local p2    # "p":J
    .end local p4    # "count":J
    :try_start_64
    throw v0
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_65

    .line 704
    .end local v0    # "ioe":Ljava/io/IOException;
    .restart local v4    # "bb":Ljava/nio/MappedByteBuffer;
    .restart local v5    # "size":J
    .restart local v8    # "pos":J
    .restart local v12    # "max":J
    .restart local v14    # "position":J
    .restart local v18    # "remaining":J
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "src":Lsun/nio/ch/FileChannelImpl;
    .restart local p2    # "p":J
    .restart local p4    # "count":J
    :catchall_65
    move-exception v0

    :goto_66
    :try_start_66
    invoke-static {v4}, Lsun/nio/ch/FileChannelImpl;->unmap(Ljava/nio/MappedByteBuffer;)V

    .line 705
    nop

    .end local v14    # "position":J
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "src":Lsun/nio/ch/FileChannelImpl;
    .end local p4    # "count":J
    throw v0

    .line 710
    .end local v4    # "bb":Ljava/nio/MappedByteBuffer;
    .end local v5    # "size":J
    .end local v8    # "pos":J
    .end local v12    # "max":J
    .end local v18    # "remaining":J
    .end local p2    # "p":J
    .restart local v14    # "position":J
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "src":Lsun/nio/ch/FileChannelImpl;
    .restart local p4    # "count":J
    :catchall_6b
    move-exception v0

    move-object/from16 v1, p1

    goto :goto_84

    .line 688
    .local v2, "remaining":J
    .local v4, "p":J
    .restart local v8    # "pos":J
    .restart local v12    # "max":J
    :cond_6f
    move-wide/from16 v18, v2

    move-wide/from16 p2, v4

    .line 707
    .end local v2    # "remaining":J
    .end local v4    # "p":J
    .restart local v18    # "remaining":J
    .restart local p2    # "p":J
    :goto_73
    sub-long v2, v12, v18

    .line 708
    .local v2, "nwritten":J
    add-long v4, v8, v2

    invoke-virtual {v1, v4, v5}, Lsun/nio/ch/FileChannelImpl;->position(J)Ljava/nio/channels/FileChannel;

    .line 709
    monitor-exit v7

    return-wide v2

    .line 710
    .end local v2    # "nwritten":J
    .end local v8    # "pos":J
    .end local v12    # "max":J
    .end local v14    # "position":J
    .end local v18    # "remaining":J
    .local p2, "position":J
    :catchall_7c
    move-exception v0

    :goto_7d
    move-wide/from16 v14, p2

    goto :goto_84

    :catchall_80
    move-exception v0

    move-wide/from16 v10, p4

    goto :goto_7d

    .end local p2    # "position":J
    .restart local v14    # "position":J
    :goto_84
    monitor-exit v7
    :try_end_85
    .catchall {:try_start_66 .. :try_end_85} :catchall_54

    throw v0

    .line 681
    .end local v14    # "position":J
    .restart local p2    # "position":J
    :cond_86
    move-wide/from16 v10, p4

    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0
.end method

.method private native blacklist transferTo0(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;)J
.end method

.method private blacklist transferToArbitraryChannel(JILjava/nio/channels/WritableByteChannel;)J
    .registers 16
    .param p1, "position"    # J
    .param p3, "icount"    # I
    .param p4, "target"    # Ljava/nio/channels/WritableByteChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 610
    const/16 v0, 0x2000

    invoke-static {p3, v0}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 611
    .local v1, "c":I
    invoke-static {v1}, Lsun/nio/ch/Util;->getTemporaryDirectBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    .line 612
    .local v2, "bb":Ljava/nio/ByteBuffer;
    const-wide/16 v3, 0x0

    .line 613
    .local v3, "tw":J
    move-wide v5, p1

    .line 615
    .local v5, "pos":J
    :try_start_d
    invoke-static {v2}, Lsun/nio/ch/Util;->erase(Ljava/nio/ByteBuffer;)V

    .line 616
    :goto_10
    int-to-long v7, p3

    cmp-long v7, v3, v7

    if-gez v7, :cond_3d

    .line 617
    int-to-long v7, p3

    sub-long/2addr v7, v3

    long-to-int v7, v7

    invoke-static {v7, v0}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-virtual {v2, v7}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 618
    invoke-virtual {p0, v2, v5, v6}, Lsun/nio/ch/FileChannelImpl;->read(Ljava/nio/ByteBuffer;J)I

    move-result v7

    .line 619
    .local v7, "nr":I
    if-gtz v7, :cond_26

    .line 620
    goto :goto_3d

    .line 621
    :cond_26
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 624
    invoke-interface {p4, v2}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result v8

    .line 625
    .local v8, "nw":I
    int-to-long v9, v8

    add-long/2addr v3, v9

    .line 626
    if-eq v8, v7, :cond_32

    .line 627
    goto :goto_3d

    .line 628
    :cond_32
    int-to-long v9, v8

    add-long/2addr v5, v9

    .line 629
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_37} :catch_3b
    .catchall {:try_start_d .. :try_end_37} :catchall_39

    .line 630
    nop

    .end local v7    # "nr":I
    .end local v8    # "nw":I
    goto :goto_10

    .line 637
    :catchall_39
    move-exception v0

    goto :goto_50

    .line 632
    :catch_3b
    move-exception v0

    goto :goto_42

    .line 631
    :cond_3d
    :goto_3d
    nop

    .line 637
    invoke-static {v2}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 631
    return-wide v3

    .line 632
    :goto_42
    nop

    .line 633
    .local v0, "x":Ljava/io/IOException;
    const-wide/16 v7, 0x0

    cmp-long v7, v3, v7

    if-lez v7, :cond_4e

    .line 634
    nop

    .line 637
    invoke-static {v2}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 634
    return-wide v3

    .line 635
    :cond_4e
    nop

    .end local v1    # "c":I
    .end local v2    # "bb":Ljava/nio/ByteBuffer;
    .end local v3    # "tw":J
    .end local v5    # "pos":J
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "position":J
    .end local p3    # "icount":I
    .end local p4    # "target":Ljava/nio/channels/WritableByteChannel;
    :try_start_4f
    throw v0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_39

    .line 637
    .end local v0    # "x":Ljava/io/IOException;
    .restart local v1    # "c":I
    .restart local v2    # "bb":Ljava/nio/ByteBuffer;
    .restart local v3    # "tw":J
    .restart local v5    # "pos":J
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "position":J
    .restart local p3    # "icount":I
    .restart local p4    # "target":Ljava/nio/channels/WritableByteChannel;
    :goto_50
    invoke-static {v2}, Lsun/nio/ch/Util;->releaseTemporaryDirectBuffer(Ljava/nio/ByteBuffer;)V

    .line 638
    throw v0
.end method

.method private blacklist transferToDirectly(JILjava/nio/channels/WritableByteChannel;)J
    .registers 19
    .param p1, "position"    # J
    .param p3, "icount"    # I
    .param p4, "target"    # Ljava/nio/channels/WritableByteChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 510
    move-object/from16 v5, p4

    sget-boolean v0, Lsun/nio/ch/FileChannelImpl;->transferSupported:Z

    const-wide/16 v1, -0x4

    if-nez v0, :cond_9

    .line 511
    return-wide v1

    .line 513
    :cond_9
    const/4 v0, 0x0

    .line 514
    .local v0, "targetFD":Ljava/io/FileDescriptor;
    instance-of v3, v5, Lsun/nio/ch/FileChannelImpl;

    const-wide/16 v6, -0x6

    if-eqz v3, :cond_1c

    .line 515
    sget-boolean v3, Lsun/nio/ch/FileChannelImpl;->fileSupported:Z

    if-nez v3, :cond_15

    .line 516
    return-wide v6

    .line 517
    :cond_15
    move-object v3, v5

    check-cast v3, Lsun/nio/ch/FileChannelImpl;

    iget-object v0, v3, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    move-object v6, v0

    goto :goto_3f

    .line 518
    :cond_1c
    instance-of v3, v5, Lsun/nio/ch/SelChImpl;

    if-eqz v3, :cond_3e

    .line 520
    instance-of v3, v5, Lsun/nio/ch/SinkChannelImpl;

    if-eqz v3, :cond_29

    sget-boolean v3, Lsun/nio/ch/FileChannelImpl;->pipeSupported:Z

    if-nez v3, :cond_29

    .line 521
    return-wide v6

    .line 525
    :cond_29
    move-object v3, v5

    check-cast v3, Ljava/nio/channels/SelectableChannel;

    .line 526
    .local v3, "sc":Ljava/nio/channels/SelectableChannel;
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-virtual {v4, v3}, Lsun/nio/ch/FileDispatcher;->canTransferToDirectly(Ljava/nio/channels/SelectableChannel;)Z

    move-result v4

    if-nez v4, :cond_35

    .line 527
    return-wide v6

    .line 529
    :cond_35
    move-object v4, v5

    check-cast v4, Lsun/nio/ch/SelChImpl;

    invoke-interface {v4}, Lsun/nio/ch/SelChImpl;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    move-object v6, v0

    goto :goto_3f

    .line 518
    .end local v3    # "sc":Ljava/nio/channels/SelectableChannel;
    :cond_3e
    move-object v6, v0

    .line 532
    .end local v0    # "targetFD":Ljava/io/FileDescriptor;
    .local v6, "targetFD":Ljava/io/FileDescriptor;
    :goto_3f
    if-nez v6, :cond_42

    .line 533
    return-wide v1

    .line 534
    :cond_42
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-static {v0}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v7

    .line 535
    .local v7, "thisFDVal":I
    invoke-static {v6}, Lsun/nio/ch/IOUtil;->fdVal(Ljava/io/FileDescriptor;)I

    move-result v8

    .line 536
    .local v8, "targetFDVal":I
    if-ne v7, v8, :cond_4f

    .line 537
    return-wide v1

    .line 539
    :cond_4f
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-virtual {v0}, Lsun/nio/ch/FileDispatcher;->transferToDirectlyNeedsPositionLock()Z

    move-result v0

    if-eqz v0, :cond_76

    .line 540
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v9

    .line 541
    :try_start_5a
    invoke-virtual {p0}, Lsun/nio/ch/FileChannelImpl;->position()J

    move-result-wide v0
    :try_end_5e
    .catchall {:try_start_5a .. :try_end_5e} :catchall_6c

    move-wide v10, v0

    .line 543
    .local v10, "pos":J
    move-object v1, p0

    move-wide v2, p1

    move/from16 v4, p3

    :try_start_63
    invoke-direct/range {v1 .. v6}, Lsun/nio/ch/FileChannelImpl;->transferToDirectlyInternal(JILjava/nio/channels/WritableByteChannel;Ljava/io/FileDescriptor;)J

    move-result-wide v12
    :try_end_67
    .catchall {:try_start_63 .. :try_end_67} :catchall_6e

    .line 546
    :try_start_67
    invoke-virtual {p0, v10, v11}, Lsun/nio/ch/FileChannelImpl;->position(J)Ljava/nio/channels/FileChannel;

    monitor-exit v9

    .line 543
    return-wide v12

    .line 548
    .end local v10    # "pos":J
    :catchall_6c
    move-exception v0

    goto :goto_74

    .line 546
    .restart local v10    # "pos":J
    :catchall_6e
    move-exception v0

    invoke-virtual {p0, v10, v11}, Lsun/nio/ch/FileChannelImpl;->position(J)Ljava/nio/channels/FileChannel;

    .line 547
    nop

    .end local v6    # "targetFD":Ljava/io/FileDescriptor;
    .end local v7    # "thisFDVal":I
    .end local v8    # "targetFDVal":I
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "position":J
    .end local p3    # "icount":I
    .end local p4    # "target":Ljava/nio/channels/WritableByteChannel;
    throw v0

    .line 548
    .end local v10    # "pos":J
    .restart local v6    # "targetFD":Ljava/io/FileDescriptor;
    .restart local v7    # "thisFDVal":I
    .restart local v8    # "targetFDVal":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "position":J
    .restart local p3    # "icount":I
    .restart local p4    # "target":Ljava/nio/channels/WritableByteChannel;
    :goto_74
    monitor-exit v9
    :try_end_75
    .catchall {:try_start_67 .. :try_end_75} :catchall_6c

    throw v0

    .line 550
    :cond_76
    move-object v1, p0

    move-wide v2, p1

    move/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v1 .. v6}, Lsun/nio/ch/FileChannelImpl;->transferToDirectlyInternal(JILjava/nio/channels/WritableByteChannel;Ljava/io/FileDescriptor;)J

    move-result-wide v9

    return-wide v9
.end method

.method private blacklist transferToDirectlyInternal(JILjava/nio/channels/WritableByteChannel;Ljava/io/FileDescriptor;)J
    .registers 22
    .param p1, "position"    # J
    .param p3, "icount"    # I
    .param p4, "target"    # Ljava/nio/channels/WritableByteChannel;
    .param p5, "targetFD"    # Ljava/io/FileDescriptor;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    move-object/from16 v1, p0

    move-object/from16 v8, p4

    .line 475
    const-wide/16 v2, -0x1

    .line 476
    .local v2, "n":J
    const/4 v4, -0x1

    .line 478
    .local v4, "ti":I
    const/4 v9, 0x1

    const-wide/16 v10, -0x1

    const/4 v12, 0x0

    :try_start_b
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 479
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0
    :try_end_14
    .catchall {:try_start_b .. :try_end_14} :catchall_a2

    move v13, v0

    .line 480
    .end local v4    # "ti":I
    .local v13, "ti":I
    :try_start_15
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_9f

    if-nez v0, :cond_2b

    .line 481
    nop

    .line 501
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v13}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 502
    cmp-long v0, v2, v10

    if-lez v0, :cond_26

    goto :goto_27

    :cond_26
    move v9, v12

    :goto_27
    invoke-virtual {v1, v9}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 481
    return-wide v10

    .line 483
    :cond_2b
    :try_start_2b
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v0

    invoke-interface {v0}, Ldalvik/system/BlockGuard$Policy;->onWriteToDisk()V
    :try_end_32
    .catchall {:try_start_2b .. :try_end_32} :catchall_9f

    move-wide v14, v2

    .line 485
    .end local v2    # "n":J
    .local v14, "n":J
    :cond_33
    :try_start_33
    iget-object v2, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    move/from16 v3, p3

    int-to-long v5, v3

    move-wide/from16 v3, p1

    move-object/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lsun/nio/ch/FileChannelImpl;->transferTo0(Ljava/io/FileDescriptor;JJLjava/io/FileDescriptor;)J

    move-result-wide v5

    move-wide v14, v5

    .line 486
    const-wide/16 v2, -0x3

    cmp-long v0, v14, v2

    if-nez v0, :cond_4d

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-nez v0, :cond_33

    :cond_4d
    goto :goto_52

    .line 501
    :catchall_4e
    move-exception v0

    move v4, v13

    move-wide v2, v14

    goto :goto_a3

    .line 487
    :goto_52
    const-wide/16 v2, -0x6

    cmp-long v0, v14, v2

    if-nez v0, :cond_74

    .line 488
    instance-of v0, v8, Lsun/nio/ch/SinkChannelImpl;

    if-eqz v0, :cond_5e

    .line 489
    sput-boolean v12, Lsun/nio/ch/FileChannelImpl;->pipeSupported:Z

    .line 490
    :cond_5e
    instance-of v0, v8, Lsun/nio/ch/FileChannelImpl;

    if-eqz v0, :cond_64

    .line 491
    sput-boolean v12, Lsun/nio/ch/FileChannelImpl;->fileSupported:Z
    :try_end_64
    .catchall {:try_start_33 .. :try_end_64} :catchall_4e

    .line 492
    :cond_64
    nop

    .line 501
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v13}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 502
    cmp-long v0, v14, v10

    if-lez v0, :cond_6f

    goto :goto_70

    :cond_6f
    move v9, v12

    :goto_70
    invoke-virtual {v1, v9}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 492
    return-wide v2

    .line 494
    :cond_74
    const-wide/16 v2, -0x4

    cmp-long v0, v14, v2

    if-nez v0, :cond_8c

    .line 496
    :try_start_7a
    sput-boolean v12, Lsun/nio/ch/FileChannelImpl;->transferSupported:Z
    :try_end_7c
    .catchall {:try_start_7a .. :try_end_7c} :catchall_4e

    .line 497
    nop

    .line 501
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v13}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 502
    cmp-long v0, v14, v10

    if-lez v0, :cond_87

    goto :goto_88

    :cond_87
    move v9, v12

    :goto_88
    invoke-virtual {v1, v9}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 497
    return-wide v2

    .line 499
    :cond_8c
    :try_start_8c
    invoke-static {v14, v15}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v2
    :try_end_90
    .catchall {:try_start_8c .. :try_end_90} :catchall_4e

    .line 501
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v13}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 502
    cmp-long v0, v14, v10

    if-lez v0, :cond_9a

    goto :goto_9b

    :cond_9a
    move v9, v12

    :goto_9b
    invoke-virtual {v1, v9}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 499
    return-wide v2

    .line 501
    .end local v14    # "n":J
    .restart local v2    # "n":J
    :catchall_9f
    move-exception v0

    move v4, v13

    goto :goto_a3

    .end local v13    # "ti":I
    .restart local v4    # "ti":I
    :catchall_a2
    move-exception v0

    :goto_a3
    iget-object v5, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v4}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 502
    cmp-long v5, v2, v10

    if-lez v5, :cond_ad

    goto :goto_ae

    :cond_ad
    move v9, v12

    :goto_ae
    invoke-virtual {v1, v9}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 503
    throw v0
.end method

.method private blacklist transferToTrustedChannel(JJLjava/nio/channels/WritableByteChannel;)J
    .registers 16
    .param p1, "position"    # J
    .param p3, "count"    # J
    .param p5, "target"    # Ljava/nio/channels/WritableByteChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 561
    instance-of v1, p5, Lsun/nio/ch/SelChImpl;

    .line 562
    .local v1, "isSelChImpl":Z
    instance-of v0, p5, Lsun/nio/ch/FileChannelImpl;

    if-nez v0, :cond_b

    if-nez v1, :cond_b

    .line 563
    const-wide/16 v2, -0x4

    return-wide v2

    .line 566
    :cond_b
    move-wide v2, p3

    move-wide v6, p1

    .line 567
    .end local p1    # "position":J
    .local v2, "remaining":J
    .local v6, "position":J
    :goto_d
    const-wide/16 p1, 0x0

    cmp-long p1, v2, p1

    if-lez p1, :cond_57

    .line 568
    const-wide/32 p1, 0x800000

    invoke-static {v2, v3, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    .line 570
    .local v8, "size":J
    :try_start_1a
    sget-object v5, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Lsun/nio/ch/FileChannelImpl;->map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;

    move-result-object p1
    :try_end_21
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_1a .. :try_end_21} :catch_31
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_21} :catch_2e

    .line 573
    .local p1, "dbb":Ljava/nio/MappedByteBuffer;
    :try_start_21
    invoke-interface {p5, p1}, Ljava/nio/channels/WritableByteChannel;->write(Ljava/nio/ByteBuffer;)I

    move-result p2
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_3d

    .line 574
    .local p2, "n":I
    nop

    .line 575
    int-to-long v4, p2

    sub-long/2addr v2, v4

    .line 576
    if-eqz v1, :cond_34

    .line 583
    :try_start_2a
    invoke-static {p1}, Lsun/nio/ch/FileChannelImpl;->unmap(Ljava/nio/MappedByteBuffer;)V

    .line 578
    goto :goto_57

    .line 595
    .end local p1    # "dbb":Ljava/nio/MappedByteBuffer;
    .end local p2    # "n":I
    :catch_2e
    move-exception v0

    move-object p1, v0

    goto :goto_44

    .line 585
    :catch_31
    move-exception v0

    move-object p1, v0

    goto :goto_4b

    .line 580
    .restart local p1    # "dbb":Ljava/nio/MappedByteBuffer;
    .restart local p2    # "n":I
    :cond_34
    nop

    .line 581
    int-to-long v4, p2

    add-long/2addr v6, v4

    .line 583
    .end local p2    # "n":I
    invoke-static {p1}, Lsun/nio/ch/FileChannelImpl;->unmap(Ljava/nio/MappedByteBuffer;)V

    .line 584
    nop

    .line 600
    .end local p1    # "dbb":Ljava/nio/MappedByteBuffer;
    nop

    .line 601
    .end local v8    # "size":J
    goto :goto_d

    .line 583
    .restart local v8    # "size":J
    .restart local p1    # "dbb":Ljava/nio/MappedByteBuffer;
    :catchall_3d
    move-exception v0

    move-object p2, v0

    invoke-static {p1}, Lsun/nio/ch/FileChannelImpl;->unmap(Ljava/nio/MappedByteBuffer;)V

    .line 584
    nop

    .end local v1    # "isSelChImpl":Z
    .end local v2    # "remaining":J
    .end local v6    # "position":J
    .end local v8    # "size":J
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p3    # "count":J
    .end local p5    # "target":Ljava/nio/channels/WritableByteChannel;
    throw p2
    :try_end_44
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_2a .. :try_end_44} :catch_31
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_44} :catch_2e

    .line 595
    .end local p1    # "dbb":Ljava/nio/MappedByteBuffer;
    .restart local v1    # "isSelChImpl":Z
    .restart local v2    # "remaining":J
    .restart local v6    # "position":J
    .restart local v8    # "size":J
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p3    # "count":J
    .restart local p5    # "target":Ljava/nio/channels/WritableByteChannel;
    :goto_44
    nop

    .line 597
    .local p1, "ioe":Ljava/io/IOException;
    cmp-long p2, v2, p3

    if-eqz p2, :cond_4a

    .line 599
    goto :goto_57

    .line 598
    :cond_4a
    throw p1

    .line 585
    .end local p1    # "ioe":Ljava/io/IOException;
    :goto_4b
    nop

    .line 588
    .local p1, "e":Ljava/nio/channels/ClosedByInterruptException;
    nop

    .line 590
    :try_start_4d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_50
    .catchall {:try_start_4d .. :try_end_50} :catchall_51

    .line 593
    goto :goto_56

    .line 591
    :catchall_51
    move-exception v0

    move-object p2, v0

    .line 592
    .local p2, "suppressed":Ljava/lang/Throwable;
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 594
    .end local p2    # "suppressed":Ljava/lang/Throwable;
    :goto_56
    throw p1

    .line 602
    .end local v8    # "size":J
    .end local p1    # "e":Ljava/nio/channels/ClosedByInterruptException;
    :cond_57
    :goto_57
    sub-long p1, p3, v2

    return-wide p1
.end method

.method private static blacklist unmap(Ljava/nio/MappedByteBuffer;)V
    .registers 2
    .param p0, "bb"    # Ljava/nio/MappedByteBuffer;

    .line 904
    move-object v0, p0

    check-cast v0, Lsun/nio/ch/DirectBuffer;

    invoke-interface {v0}, Lsun/nio/ch/DirectBuffer;->cleaner()Lsun/misc/Cleaner;

    move-result-object v0

    .line 905
    .local v0, "cl":Lsun/misc/Cleaner;
    if-eqz v0, :cond_c

    .line 906
    invoke-virtual {v0}, Lsun/misc/Cleaner;->clean()V

    .line 907
    :cond_c
    return-void
.end method

.method private static native greylist unmap0(JJ)I
.end method

.method private blacklist writeInternal(Ljava/nio/ByteBuffer;J)I
    .registers 10
    .param p1, "src"    # Ljava/nio/ByteBuffer;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 826
    nop

    .line 827
    const/4 v0, 0x0

    .line 828
    .local v0, "n":I
    const/4 v1, -0x1

    .line 830
    .local v1, "ti":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_5
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 831
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v4

    move v1, v4

    .line 832
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v4
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_37

    if-nez v4, :cond_24

    .line 833
    nop

    .line 839
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 840
    if-lez v0, :cond_1e

    move v2, v3

    :cond_1e
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 841
    nop

    .line 833
    const/4 v2, -0x1

    return v2

    .line 835
    :cond_24
    :try_start_24
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-static {v4, p1, p2, p3, v5}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v4

    move v0, v4

    .line 836
    const/4 v4, -0x3

    if-ne v0, v4, :cond_36

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v4

    if-nez v4, :cond_24

    :cond_36
    goto :goto_39

    .line 839
    :catchall_37
    move-exception v4

    goto :goto_4a

    .line 837
    :goto_39
    invoke-static {v0}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v4
    :try_end_3d
    .catchall {:try_start_24 .. :try_end_3d} :catchall_37

    .line 839
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 840
    if-lez v0, :cond_45

    move v2, v3

    :cond_45
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 841
    nop

    .line 837
    return v4

    .line 839
    :goto_4a
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 840
    if-lez v0, :cond_52

    move v2, v3

    :cond_52
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 841
    nop

    .line 842
    throw v4
.end method


# virtual methods
.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 179
    :try_start_0
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->guard:Ldalvik/system/CloseGuard;

    if-eqz v0, :cond_c

    .line 180
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->warnIfOpen()V

    goto :goto_c

    .line 184
    :catchall_a
    move-exception v0

    goto :goto_14

    .line 182
    :cond_c
    :goto_c
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V
    :try_end_f
    .catchall {:try_start_0 .. :try_end_f} :catchall_a

    .line 184
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 185
    nop

    .line 186
    return-void

    .line 184
    :goto_14
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 185
    throw v0
.end method

.method public whitelist test-api force(Z)V
    .registers 9
    .param p1, "metaData"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 434
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 435
    const/4 v0, -0x1

    .line 436
    .local v0, "rv":I
    const/4 v1, -0x1

    .line 438
    .local v1, "ti":I
    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, -0x1

    :try_start_8
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 439
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v5

    move v1, v5

    .line 440
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5
    :try_end_16
    .catchall {:try_start_8 .. :try_end_16} :catchall_38

    if-nez v5, :cond_25

    .line 446
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 447
    if-le v0, v4, :cond_20

    move v2, v3

    :cond_20
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 448
    nop

    .line 441
    return-void

    .line 443
    :cond_25
    :try_start_25
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v5, v6, p1}, Lsun/nio/ch/FileDispatcher;->force(Ljava/io/FileDescriptor;Z)I

    move-result v5

    move v0, v5

    .line 444
    const/4 v5, -0x3

    if-ne v0, v5, :cond_37

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5
    :try_end_35
    .catchall {:try_start_25 .. :try_end_35} :catchall_38

    if-nez v5, :cond_25

    :cond_37
    goto :goto_3a

    .line 446
    :catchall_38
    move-exception v5

    goto :goto_47

    :goto_3a
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 447
    if-le v0, v4, :cond_42

    move v2, v3

    :cond_42
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 448
    nop

    .line 450
    return-void

    .line 446
    :goto_47
    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v6, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 447
    if-le v0, v4, :cond_4f

    move v2, v3

    :cond_4f
    invoke-virtual {p0, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 448
    nop

    .line 449
    throw v5
.end method

.method protected whitelist test-api implCloseChannel()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->guard:Ldalvik/system/CloseGuard;

    invoke-virtual {v0}, Ldalvik/system/CloseGuard;->close()V

    .line 148
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    if-eqz v0, :cond_43

    .line 149
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    invoke-virtual {v0}, Lsun/nio/ch/FileLockTable;->removeAll()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    nop

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/channels/FileLock;

    .line 150
    .local v1, "fl":Ljava/nio/channels/FileLock;
    monitor-enter v1

    .line 151
    :try_start_21
    invoke-virtual {v1}, Ljava/nio/channels/FileLock;->isValid()Z

    move-result v2

    if-eqz v2, :cond_3f

    .line 152
    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v1}, Ljava/nio/channels/FileLock;->position()J

    move-result-wide v5

    invoke-virtual {v1}, Ljava/nio/channels/FileLock;->size()J

    move-result-wide v7

    invoke-virtual/range {v3 .. v8}, Lsun/nio/ch/FileDispatcher;->release(Ljava/io/FileDescriptor;JJ)V

    .line 153
    move-object v2, v1

    check-cast v2, Lsun/nio/ch/FileLockImpl;

    invoke-virtual {v2}, Lsun/nio/ch/FileLockImpl;->invalidate()V

    goto :goto_3f

    .line 155
    :catchall_3d
    move-exception v0

    goto :goto_41

    :cond_3f
    :goto_3f
    monitor-exit v1

    .line 156
    .end local v1    # "fl":Ljava/nio/channels/FileLock;
    goto :goto_13

    .line 155
    .restart local v1    # "fl":Ljava/nio/channels/FileLock;
    :goto_41
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_21 .. :try_end_42} :catchall_3d

    throw v0

    .line 160
    .end local v1    # "fl":Ljava/nio/channels/FileLock;
    :cond_43
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->signalAndWait()V

    .line 162
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->parent:Ljava/lang/Object;

    if-eqz v0, :cond_54

    .line 169
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->parent:Ljava/lang/Object;

    check-cast v0, Ljava/io/Closeable;

    invoke-interface {v0}, Ljava/io/Closeable;->close()V

    goto :goto_5b

    .line 171
    :cond_54
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v1, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v1}, Lsun/nio/ch/NativeDispatcher;->close(Ljava/io/FileDescriptor;)V

    .line 174
    :goto_5b
    return-void
.end method

.method public whitelist test-api lock(JJZ)Ljava/nio/channels/FileLock;
    .registers 20
    .param p1, "position"    # J
    .param p3, "size"    # J
    .param p5, "shared"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1137
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 1138
    if-eqz p5, :cond_9

    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_a

    :cond_9
    goto :goto_10

    .line 1139
    :cond_a
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 1140
    :goto_10
    if-nez p5, :cond_16

    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_17

    :cond_16
    goto :goto_1d

    .line 1141
    :cond_17
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 1142
    :goto_1d
    new-instance v1, Lsun/nio/ch/FileLockImpl;

    move-object v2, p0

    move-wide v3, p1

    move-wide/from16 v5, p3

    move/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lsun/nio/ch/FileLockImpl;-><init>(Ljava/nio/channels/FileChannel;JJZ)V

    .line 1143
    .local v1, "fli":Lsun/nio/ch/FileLockImpl;
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->fileLockTable()Lsun/nio/ch/FileLockTable;

    move-result-object v11

    .line 1144
    .local v11, "flt":Lsun/nio/ch/FileLockTable;
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->add(Ljava/nio/channels/FileLock;)V

    .line 1145
    const/4 v12, 0x0

    .line 1146
    .local v12, "completed":Z
    const/4 v3, -0x1

    .line 1148
    .local v3, "ti":I
    :try_start_31
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 1149
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0
    :try_end_3a
    .catchall {:try_start_31 .. :try_end_3a} :catchall_a4

    move v13, v0

    .line 1150
    .end local v3    # "ti":I
    .local v13, "ti":I
    :try_start_3b
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_3f
    .catchall {:try_start_3b .. :try_end_3f} :catchall_71

    if-nez v0, :cond_59

    .line 1151
    nop

    .line 1167
    if-nez v12, :cond_47

    .line 1168
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->remove(Ljava/nio/channels/FileLock;)V

    .line 1169
    :cond_47
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v13}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1171
    :try_start_4c
    invoke-virtual {p0, v12}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_4f
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_4c .. :try_end_4f} :catch_52

    .line 1174
    nop

    .line 1151
    const/4 v0, 0x0

    return-object v0

    .line 1172
    :catch_52
    move-exception v0

    .line 1173
    .local v0, "e":Ljava/nio/channels/ClosedByInterruptException;
    new-instance v3, Ljava/nio/channels/FileLockInterruptionException;

    invoke-direct {v3}, Ljava/nio/channels/FileLockInterruptionException;-><init>()V

    throw v3

    .line 1154
    .end local v0    # "e":Ljava/nio/channels/ClosedByInterruptException;
    :cond_59
    :try_start_59
    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    const/4 v5, 0x1

    move-wide v6, p1

    move-wide/from16 v8, p3

    move/from16 v10, p5

    invoke-virtual/range {v3 .. v10}, Lsun/nio/ch/FileDispatcher;->lock(Ljava/io/FileDescriptor;ZJJZ)I

    move-result v0

    .line 1155
    .local v0, "n":I
    const/4 v3, 0x2

    if-ne v0, v3, :cond_70

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v3

    if-nez v3, :cond_59

    :cond_70
    goto :goto_74

    .line 1167
    .end local v0    # "n":I
    :catchall_71
    move-exception v0

    move v3, v13

    goto :goto_a5

    .line 1156
    .restart local v0    # "n":I
    :goto_74
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_8e

    .line 1157
    const/4 v3, 0x1

    if-ne v0, v3, :cond_8d

    .line 1158
    nop

    .line 1159
    new-instance v2, Lsun/nio/ch/FileLockImpl;

    const/4 v8, 0x0

    move-object v3, p0

    move-wide v4, p1

    move-wide/from16 v6, p3

    invoke-direct/range {v2 .. v8}, Lsun/nio/ch/FileLockImpl;-><init>(Ljava/nio/channels/FileChannel;JJZ)V

    move-object v3, v2

    .line 1161
    .local v3, "fli2":Lsun/nio/ch/FileLockImpl;
    invoke-virtual {v11, v1, v3}, Lsun/nio/ch/FileLockTable;->replace(Ljava/nio/channels/FileLock;Ljava/nio/channels/FileLock;)V
    :try_end_8c
    .catchall {:try_start_59 .. :try_end_8c} :catchall_71

    .line 1162
    move-object v1, v3

    .line 1164
    .end local v3    # "fli2":Lsun/nio/ch/FileLockImpl;
    :cond_8d
    const/4 v12, 0x1

    .line 1167
    .end local v0    # "n":I
    :cond_8e
    if-nez v12, :cond_93

    .line 1168
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->remove(Ljava/nio/channels/FileLock;)V

    .line 1169
    :cond_93
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v13}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1171
    :try_start_98
    invoke-virtual {p0, v12}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_9b
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_98 .. :try_end_9b} :catch_9d

    .line 1174
    nop

    .line 1176
    return-object v1

    .line 1172
    :catch_9d
    move-exception v0

    .line 1173
    .local v0, "e":Ljava/nio/channels/ClosedByInterruptException;
    new-instance v3, Ljava/nio/channels/FileLockInterruptionException;

    invoke-direct {v3}, Ljava/nio/channels/FileLockInterruptionException;-><init>()V

    throw v3

    .line 1167
    .end local v0    # "e":Ljava/nio/channels/ClosedByInterruptException;
    .end local v13    # "ti":I
    .local v3, "ti":I
    :catchall_a4
    move-exception v0

    :goto_a5
    if-nez v12, :cond_aa

    .line 1168
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->remove(Ljava/nio/channels/FileLock;)V

    .line 1169
    :cond_aa
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1171
    :try_start_af
    invoke-virtual {p0, v12}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V
    :try_end_b2
    .catch Ljava/nio/channels/ClosedByInterruptException; {:try_start_af .. :try_end_b2} :catch_b4

    .line 1174
    nop

    .line 1175
    throw v0

    .line 1172
    :catch_b4
    move-exception v0

    .line 1173
    .restart local v0    # "e":Ljava/nio/channels/ClosedByInterruptException;
    new-instance v4, Ljava/nio/channels/FileLockInterruptionException;

    invoke-direct {v4}, Ljava/nio/channels/FileLockInterruptionException;-><init>()V

    throw v4
.end method

.method public whitelist test-api map(Ljava/nio/channels/FileChannel$MapMode;JJ)Ljava/nio/MappedByteBuffer;
    .registers 38
    .param p1, "mode"    # Ljava/nio/channels/FileChannel$MapMode;
    .param p2, "position"    # J
    .param p4, "size"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 916
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    move-wide/from16 v8, p4

    invoke-direct {v1}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 917
    if-eqz v7, :cond_234

    .line 919
    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-ltz v0, :cond_22c

    .line 921
    cmp-long v0, v8, v2

    if-ltz v0, :cond_224

    .line 923
    add-long v4, p2, v8

    cmp-long v0, v4, v2

    if-ltz v0, :cond_21c

    .line 925
    const-wide/32 v4, 0x7fffffff

    cmp-long v0, v8, v4

    if-gtz v0, :cond_214

    .line 928
    const/4 v0, -0x1

    .line 929
    .local v0, "imode":I
    sget-object v4, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    if-ne v7, v4, :cond_2a

    .line 930
    const/4 v0, 0x0

    move v4, v0

    goto :goto_39

    .line 931
    :cond_2a
    sget-object v4, Ljava/nio/channels/FileChannel$MapMode;->READ_WRITE:Ljava/nio/channels/FileChannel$MapMode;

    if-ne v7, v4, :cond_31

    .line 932
    const/4 v0, 0x1

    move v4, v0

    goto :goto_39

    .line 933
    :cond_31
    sget-object v4, Ljava/nio/channels/FileChannel$MapMode;->PRIVATE:Ljava/nio/channels/FileChannel$MapMode;

    if-ne v7, v4, :cond_38

    .line 934
    const/4 v0, 0x2

    move v4, v0

    goto :goto_39

    .line 933
    :cond_38
    move v4, v0

    .line 935
    .end local v0    # "imode":I
    .local v4, "imode":I
    :goto_39
    nop

    .line 936
    sget-object v0, Ljava/nio/channels/FileChannel$MapMode;->READ_ONLY:Ljava/nio/channels/FileChannel$MapMode;

    if-eq v7, v0, :cond_42

    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_43

    :cond_42
    goto :goto_49

    .line 937
    :cond_43
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 938
    :goto_49
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_20e

    .line 941
    const-wide/16 v10, -0x1

    .line 942
    .local v10, "addr":J
    const/4 v5, -0x1

    .line 946
    .local v5, "ti":I
    :try_start_50
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z
    :try_end_52
    .catchall {:try_start_50 .. :try_end_52} :catchall_1fa

    if-nez v0, :cond_5d

    .line 947
    :try_start_54
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_58

    goto :goto_5d

    .line 1043
    :catchall_58
    move-exception v0

    move/from16 v18, v4

    goto/16 :goto_1fd

    .line 949
    :cond_5d
    :goto_5d
    :try_start_5d
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0
    :try_end_63
    .catchall {:try_start_5d .. :try_end_63} :catchall_1fa

    move v12, v0

    .line 950
    .end local v5    # "ti":I
    .local v12, "ti":I
    :try_start_64
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_68
    .catchall {:try_start_64 .. :try_end_68} :catchall_1f5

    const/4 v5, 0x0

    if-nez v0, :cond_7d

    .line 951
    nop

    .line 1043
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1046
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    if-nez v0, :cond_7c

    .line 1047
    invoke-static {v10, v11}, Lsun/nio/ch/IOStatus;->checkAll(J)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 951
    :cond_7c
    return-object v5

    .line 955
    :cond_7d
    :try_start_7d
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v6, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v6}, Lsun/nio/ch/FileDispatcher;->size(Ljava/io/FileDescriptor;)J

    move-result-wide v13
    :try_end_85
    .catchall {:try_start_7d .. :try_end_85} :catchall_1f5

    .line 956
    .local v13, "filesize":J
    const-wide/16 v15, -0x3

    cmp-long v0, v13, v15

    if-nez v0, :cond_91

    :try_start_8b
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_8f
    .catchall {:try_start_8b .. :try_end_8f} :catchall_92

    if-nez v0, :cond_7d

    :cond_91
    goto :goto_98

    .line 1043
    .end local v13    # "filesize":J
    :catchall_92
    move-exception v0

    move/from16 v18, v4

    move v5, v12

    goto/16 :goto_1fd

    .line 957
    .restart local v13    # "filesize":J
    :goto_98
    :try_start_98
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_9c
    .catchall {:try_start_98 .. :try_end_9c} :catchall_1f5

    if-nez v0, :cond_b0

    .line 958
    nop

    .line 1043
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1046
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    if-nez v0, :cond_af

    .line 1047
    invoke-static {v10, v11}, Lsun/nio/ch/IOStatus;->checkAll(J)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 958
    :cond_af
    return-object v5

    .line 960
    :cond_b0
    add-long v15, p2, v8

    cmp-long v0, v13, v15

    if-gez v0, :cond_f1

    .line 961
    :try_start_b6
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_e9

    .line 967
    :goto_ba
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v6, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    move-wide v15, v2

    add-long v2, p2, v8

    invoke-virtual {v0, v6, v2, v3}, Lsun/nio/ch/FileDispatcher;->truncate(Ljava/io/FileDescriptor;J)I

    move-result v0

    .line 968
    .local v0, "rv":I
    const/4 v2, -0x3

    if-ne v0, v2, :cond_ce

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v2

    if-nez v2, :cond_cf

    :cond_ce
    goto :goto_d1

    :cond_cf
    move-wide v2, v15

    goto :goto_ba

    .line 969
    :goto_d1
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v2
    :try_end_d5
    .catchall {:try_start_b6 .. :try_end_d5} :catchall_92

    if-nez v2, :cond_f2

    .line 970
    nop

    .line 1043
    iget-object v2, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1046
    iget-boolean v2, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    if-nez v2, :cond_e8

    .line 1047
    invoke-static {v10, v11}, Lsun/nio/ch/IOStatus;->checkAll(J)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 970
    :cond_e8
    return-object v5

    .line 962
    .end local v0    # "rv":I
    :cond_e9
    :try_start_e9
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Channel not open for writing - cannot extend file to required size"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .end local v4    # "imode":I
    .end local v10    # "addr":J
    .end local v12    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "mode":Ljava/nio/channels/FileChannel$MapMode;
    .end local p2    # "position":J
    .end local p4    # "size":J
    throw v0

    .line 960
    .restart local v4    # "imode":I
    .restart local v10    # "addr":J
    .restart local v12    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "mode":Ljava/nio/channels/FileChannel$MapMode;
    .restart local p2    # "position":J
    .restart local p4    # "size":J
    :cond_f1
    move-wide v15, v2

    .line 972
    :cond_f2
    cmp-long v0, v8, v15

    const/16 v16, 0x0

    if-nez v0, :cond_129

    .line 973
    const-wide/16 v10, 0x0

    .line 975
    new-instance v0, Ljava/io/FileDescriptor;

    invoke-direct {v0}, Ljava/io/FileDescriptor;-><init>()V

    move-object/from16 v21, v0

    .line 983
    .local v21, "dummy":Ljava/io/FileDescriptor;
    new-instance v17, Ljava/nio/DirectByteBuffer;

    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_109

    if-nez v4, :cond_10a

    :cond_109
    goto :goto_10d

    :cond_10a
    move/from16 v23, v16

    goto :goto_10f

    :goto_10d
    const/16 v23, 0x1

    :goto_10f
    const/16 v18, 0x0

    const-wide/16 v19, 0x0

    const/16 v22, 0x0

    invoke-direct/range {v17 .. v23}, Ljava/nio/DirectByteBuffer;-><init>(IJLjava/io/FileDescriptor;Ljava/lang/Runnable;Z)V
    :try_end_118
    .catchall {:try_start_e9 .. :try_end_118} :catchall_92

    .line 1043
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1046
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    if-nez v0, :cond_128

    .line 1047
    invoke-static {v10, v11}, Lsun/nio/ch/IOStatus;->checkAll(J)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 983
    :cond_128
    return-object v17

    .line 987
    .end local v21    # "dummy":Ljava/io/FileDescriptor;
    :cond_129
    :try_start_129
    sget-wide v2, Lsun/nio/ch/FileChannelImpl;->allocationGranularity:J

    rem-long v2, p2, v2
    :try_end_12d
    .catchall {:try_start_129 .. :try_end_12d} :catchall_1f5

    long-to-int v2, v2

    .line 988
    .local v2, "pagePosition":I
    int-to-long v5, v2

    sub-long v5, p2, v5

    .line 989
    .local v5, "mapPosition":J
    int-to-long v0, v2

    add-long v20, v8, v0

    .line 992
    .local v20, "mapSize":J
    :try_start_134
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v0

    invoke-interface {v0}, Ldalvik/system/BlockGuard$Policy;->onReadFromDisk()V
    :try_end_13b
    .catch Ljava/lang/OutOfMemoryError; {:try_start_134 .. :try_end_13b} :catch_15e
    .catchall {:try_start_134 .. :try_end_13b} :catchall_155

    .line 994
    move-object/from16 v1, p0

    move v15, v2

    move v2, v4

    move-wide v3, v5

    move-wide/from16 v5, v20

    .end local v4    # "imode":I
    .end local v20    # "mapSize":J
    .local v2, "imode":I
    .local v3, "mapPosition":J
    .local v5, "mapSize":J
    .local v15, "pagePosition":I
    :try_start_142
    invoke-direct/range {v1 .. v6}, Lsun/nio/ch/FileChannelImpl;->map0(IJJ)J

    move-result-wide v17
    :try_end_146
    .catch Ljava/lang/OutOfMemoryError; {:try_start_142 .. :try_end_146} :catch_153
    .catchall {:try_start_142 .. :try_end_146} :catchall_14b

    .line 1010
    .end local v10    # "addr":J
    .local v17, "addr":J
    move-object/from16 v1, p0

    move-wide/from16 v18, v17

    goto :goto_17e

    .line 1043
    .end local v3    # "mapPosition":J
    .end local v5    # "mapSize":J
    .end local v13    # "filesize":J
    .end local v15    # "pagePosition":I
    .end local v17    # "addr":J
    .restart local v10    # "addr":J
    :catchall_14b
    move-exception v0

    move-object/from16 v1, p0

    move/from16 v18, v2

    move v5, v12

    goto/16 :goto_1fd

    .line 995
    .restart local v3    # "mapPosition":J
    .restart local v5    # "mapSize":J
    .restart local v13    # "filesize":J
    .restart local v15    # "pagePosition":I
    :catch_153
    move-exception v0

    goto :goto_164

    .line 1043
    .end local v2    # "imode":I
    .end local v3    # "mapPosition":J
    .end local v5    # "mapSize":J
    .end local v13    # "filesize":J
    .end local v15    # "pagePosition":I
    .restart local v4    # "imode":I
    :catchall_155
    move-exception v0

    move v2, v4

    move-object/from16 v1, p0

    move/from16 v18, v2

    move v5, v12

    .end local v4    # "imode":I
    .restart local v2    # "imode":I
    goto/16 :goto_1fd

    .line 995
    .local v2, "pagePosition":I
    .restart local v4    # "imode":I
    .local v5, "mapPosition":J
    .restart local v13    # "filesize":J
    .restart local v20    # "mapSize":J
    :catch_15e
    move-exception v0

    move v15, v2

    move v2, v4

    move-wide v3, v5

    move-wide/from16 v5, v20

    .end local v4    # "imode":I
    .end local v20    # "mapSize":J
    .local v2, "imode":I
    .restart local v3    # "mapPosition":J
    .local v5, "mapSize":J
    .restart local v15    # "pagePosition":I
    :goto_164
    move-object/from16 v17, v0

    .line 998
    .local v17, "x":Ljava/lang/OutOfMemoryError;
    :try_start_166
    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_169
    .catchall {:try_start_166 .. :try_end_169} :catchall_1f1

    .line 1000
    const-wide/16 v0, 0x64

    :try_start_16b
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_16e
    .catch Ljava/lang/InterruptedException; {:try_start_16b .. :try_end_16e} :catch_16f
    .catchall {:try_start_16b .. :try_end_16e} :catchall_14b

    .line 1003
    goto :goto_177

    .line 1001
    :catch_16f
    move-exception v0

    .line 1002
    .local v0, "y":Ljava/lang/InterruptedException;
    :try_start_170
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V
    :try_end_177
    .catchall {:try_start_170 .. :try_end_177} :catchall_1f1

    .line 1005
    .end local v0    # "y":Ljava/lang/InterruptedException;
    :goto_177
    move-object/from16 v1, p0

    :try_start_179
    invoke-direct/range {v1 .. v6}, Lsun/nio/ch/FileChannelImpl;->map0(IJJ)J

    move-result-wide v18
    :try_end_17d
    .catch Ljava/lang/OutOfMemoryError; {:try_start_179 .. :try_end_17d} :catch_1e4
    .catchall {:try_start_179 .. :try_end_17d} :catchall_1cb

    .line 1009
    .end local v10    # "addr":J
    .local v18, "addr":J
    nop

    .line 1016
    .end local v17    # "x":Ljava/lang/OutOfMemoryError;
    :goto_17e
    :try_start_17e
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v10, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v10}, Lsun/nio/ch/FileDispatcher;->duplicateForMapping(Ljava/io/FileDescriptor;)Ljava/io/FileDescriptor;

    move-result-object v23
    :try_end_186
    .catch Ljava/io/IOException; {:try_start_17e .. :try_end_186} :catch_1d7
    .catchall {:try_start_17e .. :try_end_186} :catchall_1d0

    move-object/from16 v29, v23

    .line 1020
    .local v29, "mfd":Ljava/io/FileDescriptor;
    nop

    .line 1022
    nop

    .line 1023
    nop

    .line 1024
    long-to-int v0, v8

    .line 1025
    .local v0, "isize":I
    :try_start_18c
    new-instance v30, Lsun/nio/ch/FileChannelImpl$Unmapper;

    const/16 v24, 0x0

    move/from16 v22, v0

    move-wide/from16 v20, v5

    move-object/from16 v23, v29

    move-object/from16 v17, v30

    .end local v0    # "isize":I
    .end local v5    # "mapSize":J
    .end local v29    # "mfd":Ljava/io/FileDescriptor;
    .restart local v20    # "mapSize":J
    .local v22, "isize":I
    .local v23, "mfd":Ljava/io/FileDescriptor;
    invoke-direct/range {v17 .. v24}, Lsun/nio/ch/FileChannelImpl$Unmapper;-><init>(JJILjava/io/FileDescriptor;Lsun/nio/ch/FileChannelImpl-IA;)V
    :try_end_19b
    .catchall {:try_start_18c .. :try_end_19b} :catchall_1d0

    move-wide/from16 v10, v18

    move/from16 v26, v22

    .line 1040
    .end local v18    # "addr":J
    .end local v20    # "mapSize":J
    .end local v22    # "isize":I
    .end local v23    # "mfd":Ljava/io/FileDescriptor;
    .restart local v5    # "mapSize":J
    .restart local v10    # "addr":J
    .local v26, "isize":I
    .restart local v29    # "mfd":Ljava/io/FileDescriptor;
    .local v30, "um":Lsun/nio/ch/FileChannelImpl$Unmapper;
    :try_start_19f
    new-instance v25, Ljava/nio/DirectByteBuffer;
    :try_end_1a1
    .catchall {:try_start_19f .. :try_end_1a1} :catchall_1cb

    move/from16 v18, v2

    move-wide/from16 v19, v3

    .end local v2    # "imode":I
    .end local v3    # "mapPosition":J
    .local v18, "imode":I
    .local v19, "mapPosition":J
    int-to-long v2, v15

    add-long v27, v10, v2

    :try_start_1a8
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_1ae

    if-nez v18, :cond_1af

    :cond_1ae
    goto :goto_1b2

    :cond_1af
    move/from16 v31, v16

    goto :goto_1b4

    :goto_1b2
    const/16 v31, 0x1

    :goto_1b4
    invoke-direct/range {v25 .. v31}, Ljava/nio/DirectByteBuffer;-><init>(IJLjava/io/FileDescriptor;Ljava/lang/Runnable;Z)V
    :try_end_1b7
    .catchall {:try_start_1a8 .. :try_end_1b7} :catchall_1c8

    .line 1043
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1046
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    if-nez v0, :cond_1c7

    .line 1047
    invoke-static {v10, v11}, Lsun/nio/ch/IOStatus;->checkAll(J)Z

    move-result v0

    invoke-virtual {v1, v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 1040
    :cond_1c7
    return-object v25

    .line 1043
    .end local v5    # "mapSize":J
    .end local v13    # "filesize":J
    .end local v15    # "pagePosition":I
    .end local v19    # "mapPosition":J
    .end local v26    # "isize":I
    .end local v29    # "mfd":Ljava/io/FileDescriptor;
    .end local v30    # "um":Lsun/nio/ch/FileChannelImpl$Unmapper;
    :catchall_1c8
    move-exception v0

    move v5, v12

    goto :goto_1fd

    .end local v18    # "imode":I
    .restart local v2    # "imode":I
    :catchall_1cb
    move-exception v0

    :goto_1cc
    move/from16 v18, v2

    move v5, v12

    .end local v2    # "imode":I
    .restart local v18    # "imode":I
    goto :goto_1fd

    .end local v10    # "addr":J
    .restart local v2    # "imode":I
    .local v18, "addr":J
    :catchall_1d0
    move-exception v0

    move-wide/from16 v10, v18

    move/from16 v18, v2

    move v5, v12

    .end local v2    # "imode":I
    .restart local v10    # "addr":J
    .local v18, "imode":I
    goto :goto_1fd

    .line 1017
    .end local v10    # "addr":J
    .restart local v2    # "imode":I
    .restart local v3    # "mapPosition":J
    .restart local v5    # "mapSize":J
    .restart local v13    # "filesize":J
    .restart local v15    # "pagePosition":I
    .local v18, "addr":J
    :catch_1d7
    move-exception v0

    move-wide/from16 v10, v18

    move/from16 v18, v2

    move-wide/from16 v19, v3

    .end local v2    # "imode":I
    .end local v3    # "mapPosition":J
    .restart local v10    # "addr":J
    .local v18, "imode":I
    .restart local v19    # "mapPosition":J
    nop

    .line 1018
    .local v0, "ioe":Ljava/io/IOException;
    :try_start_1df
    invoke-static {v10, v11, v5, v6}, Lsun/nio/ch/FileChannelImpl;->unmap0(JJ)I

    .line 1019
    nop

    .end local v10    # "addr":J
    .end local v12    # "ti":I
    .end local v18    # "imode":I
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "mode":Ljava/nio/channels/FileChannel$MapMode;
    .end local p2    # "position":J
    .end local p4    # "size":J
    throw v0

    .line 1006
    .end local v0    # "ioe":Ljava/io/IOException;
    .end local v19    # "mapPosition":J
    .restart local v2    # "imode":I
    .restart local v3    # "mapPosition":J
    .restart local v10    # "addr":J
    .restart local v12    # "ti":I
    .restart local v17    # "x":Ljava/lang/OutOfMemoryError;
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "mode":Ljava/nio/channels/FileChannel$MapMode;
    .restart local p2    # "position":J
    .restart local p4    # "size":J
    :catch_1e4
    move-exception v0

    move/from16 v18, v2

    move-wide/from16 v19, v3

    .line 1008
    .end local v2    # "imode":I
    .end local v3    # "mapPosition":J
    .local v0, "y":Ljava/lang/OutOfMemoryError;
    .restart local v18    # "imode":I
    .restart local v19    # "mapPosition":J
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Map failed"

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v10    # "addr":J
    .end local v12    # "ti":I
    .end local v18    # "imode":I
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "mode":Ljava/nio/channels/FileChannel$MapMode;
    .end local p2    # "position":J
    .end local p4    # "size":J
    throw v2
    :try_end_1f1
    .catchall {:try_start_1df .. :try_end_1f1} :catchall_1c8

    .line 1043
    .end local v0    # "y":Ljava/lang/OutOfMemoryError;
    .end local v5    # "mapSize":J
    .end local v13    # "filesize":J
    .end local v15    # "pagePosition":I
    .end local v17    # "x":Ljava/lang/OutOfMemoryError;
    .end local v19    # "mapPosition":J
    .restart local v2    # "imode":I
    .restart local v10    # "addr":J
    .restart local v12    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "mode":Ljava/nio/channels/FileChannel$MapMode;
    .restart local p2    # "position":J
    .restart local p4    # "size":J
    :catchall_1f1
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_1cc

    .end local v2    # "imode":I
    .restart local v4    # "imode":I
    :catchall_1f5
    move-exception v0

    move/from16 v18, v4

    move v5, v12

    .end local v4    # "imode":I
    .restart local v18    # "imode":I
    goto :goto_1fd

    .end local v12    # "ti":I
    .end local v18    # "imode":I
    .restart local v4    # "imode":I
    .local v5, "ti":I
    :catchall_1fa
    move-exception v0

    move/from16 v18, v4

    .end local v4    # "imode":I
    .restart local v18    # "imode":I
    :goto_1fd
    iget-object v2, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2, v5}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1046
    iget-boolean v2, v1, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    if-nez v2, :cond_20d

    .line 1047
    invoke-static {v10, v11}, Lsun/nio/ch/IOStatus;->checkAll(J)Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 1050
    :cond_20d
    throw v0

    .line 939
    .end local v5    # "ti":I
    .end local v10    # "addr":J
    .end local v18    # "imode":I
    .restart local v4    # "imode":I
    :cond_20e
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 926
    .end local v4    # "imode":I
    :cond_214
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Size exceeds Integer.MAX_VALUE"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 924
    :cond_21c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Position + size overflow"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 922
    :cond_224
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Negative size"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 920
    :cond_22c
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Negative position"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 918
    :cond_234
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "Mode is null"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api position()J
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 296
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 297
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 298
    const-wide/16 v1, -0x1

    .line 299
    .local v1, "p":J
    const/4 v3, -0x1

    .line 301
    .local v3, "ti":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, -0x1

    :try_start_d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 302
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v8

    move v3, v8

    .line 303
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_43

    if-nez v8, :cond_31

    .line 304
    nop

    .line 319
    :try_start_1e
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 320
    cmp-long v6, v1, v6

    if-lez v6, :cond_28

    move v4, v5

    :cond_28
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 321
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_1e .. :try_end_2c} :catchall_2f

    .line 304
    const-wide/16 v4, 0x0

    return-wide v4

    .line 323
    .end local v1    # "p":J
    .end local v3    # "ti":I
    :catchall_2f
    move-exception v1

    goto :goto_88

    .line 305
    .restart local v1    # "p":J
    .restart local v3    # "ti":I
    :cond_31
    :try_start_31
    sget-object v8, Lsun/nio/ch/FileChannelImpl;->fdAccess:Ljdk/internal/access/JavaIOFileDescriptorAccess;

    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-interface {v8, v9}, Ljdk/internal/access/JavaIOFileDescriptorAccess;->getAppend(Ljava/io/FileDescriptor;)Z

    move-result v8

    .line 309
    .local v8, "append":Z
    if-eqz v8, :cond_45

    .line 310
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v9

    invoke-interface {v9}, Ldalvik/system/BlockGuard$Policy;->onWriteToDisk()V

    goto :goto_45

    .line 319
    .end local v8    # "append":Z
    :catchall_43
    move-exception v8

    goto :goto_78

    .line 315
    .restart local v8    # "append":Z
    :cond_45
    :goto_45
    nop

    nop

    if-eqz v8, :cond_52

    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v10, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v9, v10}, Lsun/nio/ch/FileDispatcher;->size(Ljava/io/FileDescriptor;)J

    move-result-wide v9

    goto :goto_58

    :cond_52
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v9, v6, v7}, Lsun/nio/ch/FileChannelImpl;->position0(Ljava/io/FileDescriptor;J)J

    move-result-wide v9

    :goto_58
    move-wide v1, v9

    .line 316
    const-wide/16 v9, -0x3

    cmp-long v9, v1, v9

    if-nez v9, :cond_65

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v9

    if-nez v9, :cond_45

    .line 317
    :cond_65
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v9
    :try_end_69
    .catchall {:try_start_31 .. :try_end_69} :catchall_43

    .line 319
    :try_start_69
    iget-object v11, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v11, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 320
    cmp-long v6, v1, v6

    if-lez v6, :cond_73

    move v4, v5

    :cond_73
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 321
    monitor-exit v0

    .line 317
    return-wide v9

    .line 319
    .end local v8    # "append":Z
    :goto_78
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v9, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 320
    cmp-long v6, v1, v6

    if-lez v6, :cond_82

    move v4, v5

    :cond_82
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 321
    nop

    .line 322
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    throw v8

    .line 323
    .end local v1    # "p":J
    .end local v3    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    :goto_88
    monitor-exit v0
    :try_end_89
    .catchall {:try_start_69 .. :try_end_89} :catchall_2f

    throw v1
.end method

.method public whitelist test-api position(J)Ljava/nio/channels/FileChannel;
    .registers 13
    .param p1, "newPosition"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 327
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 328
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_75

    .line 330
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 331
    const-wide/16 v1, -0x1

    .line 332
    .local v1, "p":J
    const/4 v3, -0x1

    .line 334
    .local v3, "ti":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, -0x1

    :try_start_13
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 335
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v8

    move v3, v8

    .line 336
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8
    :try_end_21
    .catchall {:try_start_13 .. :try_end_21} :catchall_51

    if-nez v8, :cond_36

    .line 337
    nop

    .line 347
    :try_start_24
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 348
    cmp-long v6, v1, v6

    if-lez v6, :cond_2e

    move v4, v5

    :cond_2e
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 349
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_24 .. :try_end_32} :catchall_34

    .line 337
    const/4 v0, 0x0

    return-object v0

    .line 351
    .end local v1    # "p":J
    .end local v3    # "ti":I
    :catchall_34
    move-exception v1

    goto :goto_73

    .line 341
    .restart local v1    # "p":J
    .restart local v3    # "ti":I
    :cond_36
    :try_start_36
    invoke-static {}, Ldalvik/system/BlockGuard;->getThreadPolicy()Ldalvik/system/BlockGuard$Policy;

    move-result-object v8

    invoke-interface {v8}, Ldalvik/system/BlockGuard$Policy;->onReadFromDisk()V

    .line 343
    :cond_3d
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {p0, v8, p1, p2}, Lsun/nio/ch/FileChannelImpl;->position0(Ljava/io/FileDescriptor;J)J

    move-result-wide v8

    move-wide v1, v8

    .line 344
    const-wide/16 v8, -0x3

    cmp-long v8, v1, v8

    if-nez v8, :cond_50

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8
    :try_end_4e
    .catchall {:try_start_36 .. :try_end_4e} :catchall_51

    if-nez v8, :cond_3d

    :cond_50
    goto :goto_53

    .line 347
    :catchall_51
    move-exception v8

    goto :goto_63

    .line 345
    :goto_53
    nop

    .line 347
    :try_start_54
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 348
    cmp-long v6, v1, v6

    if-lez v6, :cond_5e

    move v4, v5

    :cond_5e
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 349
    monitor-exit v0

    .line 345
    return-object p0

    .line 347
    :goto_63
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v9, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 348
    cmp-long v6, v1, v6

    if-lez v6, :cond_6d

    move v4, v5

    :cond_6d
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 349
    nop

    .line 350
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "newPosition":J
    throw v8

    .line 351
    .end local v1    # "p":J
    .end local v3    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "newPosition":J
    :goto_73
    monitor-exit v0
    :try_end_74
    .catchall {:try_start_54 .. :try_end_74} :catchall_34

    throw v1

    .line 329
    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public bridge synthetic whitelist test-api position(J)Ljava/nio/channels/SeekableByteChannel;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1, p2}, Lsun/nio/ch/FileChannelImpl;->position(J)Ljava/nio/channels/FileChannel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api read(Ljava/nio/ByteBuffer;)I
    .registers 11
    .param p1, "dst"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 190
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 191
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_69

    .line 193
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 194
    const/4 v1, 0x0

    .line 195
    .local v1, "n":I
    const/4 v2, -0x1

    .line 197
    .local v2, "ti":I
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_e
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 198
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v5

    move v2, v5

    .line 199
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_44

    if-nez v5, :cond_2f

    .line 200
    nop

    .line 206
    :try_start_1f
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 207
    if-lez v1, :cond_27

    goto :goto_28

    :cond_27
    move v3, v4

    :goto_28
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 208
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_1f .. :try_end_2c} :catchall_2d

    .line 200
    return v4

    .line 210
    .end local v1    # "n":I
    .end local v2    # "ti":I
    :catchall_2d
    move-exception v1

    goto :goto_67

    .line 202
    .restart local v1    # "n":I
    .restart local v2    # "ti":I
    :cond_2f
    :try_start_2f
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    const-wide/16 v7, -0x1

    invoke-static {v5, p1, v7, v8, v6}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v5

    move v1, v5

    .line 203
    const/4 v5, -0x3

    if-ne v1, v5, :cond_43

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5

    if-nez v5, :cond_2f

    :cond_43
    goto :goto_46

    .line 206
    :catchall_44
    move-exception v5

    goto :goto_58

    .line 204
    :goto_46
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v5
    :try_end_4a
    .catchall {:try_start_2f .. :try_end_4a} :catchall_44

    .line 206
    :try_start_4a
    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v6, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 207
    if-lez v1, :cond_52

    goto :goto_53

    :cond_52
    move v3, v4

    :goto_53
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 208
    monitor-exit v0

    .line 204
    return v5

    .line 206
    :goto_58
    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v6, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 207
    if-lez v1, :cond_60

    goto :goto_61

    :cond_60
    move v3, v4

    :goto_61
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 208
    nop

    .line 209
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "dst":Ljava/nio/ByteBuffer;
    throw v5

    .line 210
    .end local v1    # "n":I
    .end local v2    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "dst":Ljava/nio/ByteBuffer;
    :goto_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_4a .. :try_end_68} :catchall_2d

    throw v1

    .line 192
    :cond_69
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0
.end method

.method public whitelist test-api read(Ljava/nio/ByteBuffer;J)I
    .registers 6
    .param p1, "dst"    # Ljava/nio/ByteBuffer;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 772
    if-eqz p1, :cond_36

    .line 774
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_2e

    .line 776
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_28

    .line 778
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 779
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-virtual {v0}, Lsun/nio/ch/NativeDispatcher;->needsPositionLock()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 780
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 781
    :try_start_1a
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/FileChannelImpl;->readInternal(Ljava/nio/ByteBuffer;J)I

    move-result v1

    monitor-exit v0

    return v1

    .line 782
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_20

    throw v1

    .line 784
    :cond_23
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/FileChannelImpl;->readInternal(Ljava/nio/ByteBuffer;J)I

    move-result v0

    return v0

    .line 777
    :cond_28
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 775
    :cond_2e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Negative position"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 773
    :cond_36
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api read([Ljava/nio/ByteBuffer;II)J
    .registers 15
    .param p1, "dsts"    # [Ljava/nio/ByteBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 216
    if-ltz p2, :cond_7e

    if-ltz p3, :cond_7e

    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_7e

    .line 218
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 219
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_78

    .line 221
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 222
    const-wide/16 v1, 0x0

    .line 223
    .local v1, "n":J
    const/4 v3, -0x1

    .line 225
    .local v3, "ti":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    :try_start_19
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 226
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v8

    move v3, v8

    .line 227
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8
    :try_end_27
    .catchall {:try_start_19 .. :try_end_27} :catchall_51

    if-nez v8, :cond_3b

    .line 228
    nop

    .line 234
    :try_start_2a
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 235
    cmp-long v8, v1, v6

    if-lez v8, :cond_34

    move v4, v5

    :cond_34
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 236
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_39

    .line 228
    return-wide v6

    .line 238
    .end local v1    # "n":J
    .end local v3    # "ti":I
    :catchall_39
    move-exception v1

    goto :goto_76

    .line 230
    .restart local v1    # "n":J
    .restart local v3    # "ti":I
    :cond_3b
    :try_start_3b
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-static {v8, p1, p2, p3, v9}, Lsun/nio/ch/IOUtil;->read(Ljava/io/FileDescriptor;[Ljava/nio/ByteBuffer;IILsun/nio/ch/NativeDispatcher;)J

    move-result-wide v8

    move-wide v1, v8

    .line 231
    const-wide/16 v8, -0x3

    cmp-long v8, v1, v8

    if-nez v8, :cond_50

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8

    if-nez v8, :cond_3b

    :cond_50
    goto :goto_53

    .line 234
    :catchall_51
    move-exception v8

    goto :goto_66

    .line 232
    :goto_53
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v8
    :try_end_57
    .catchall {:try_start_3b .. :try_end_57} :catchall_51

    .line 234
    :try_start_57
    iget-object v10, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v10, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 235
    cmp-long v6, v1, v6

    if-lez v6, :cond_61

    move v4, v5

    :cond_61
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 236
    monitor-exit v0

    .line 232
    return-wide v8

    .line 234
    :goto_66
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v9, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 235
    cmp-long v6, v1, v6

    if-lez v6, :cond_70

    move v4, v5

    :cond_70
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 236
    nop

    .line 237
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v8

    .line 238
    .end local v1    # "n":J
    .end local v3    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "dsts":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_76
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_57 .. :try_end_77} :catchall_39

    throw v1

    .line 220
    :cond_78
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 217
    :cond_7e
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method

.method blacklist release(Lsun/nio/ch/FileLockImpl;)V
    .registers 10
    .param p1, "fli"    # Lsun/nio/ch/FileLockImpl;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1219
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v1

    .line 1221
    .local v1, "ti":I
    :try_start_6
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 1222
    iget-object v2, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {p1}, Ljava/nio/channels/FileLock;->position()J

    move-result-wide v4

    invoke-virtual {p1}, Ljava/nio/channels/FileLock;->size()J

    move-result-wide v6

    invoke-virtual/range {v2 .. v7}, Lsun/nio/ch/FileDispatcher;->release(Ljava/io/FileDescriptor;JJ)V
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_25

    .line 1224
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1225
    nop

    .line 1226
    nop

    .line 1227
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->fileLockTable:Lsun/nio/ch/FileLockTable;

    invoke-virtual {v0, p1}, Lsun/nio/ch/FileLockTable;->remove(Ljava/nio/channels/FileLock;)V

    .line 1228
    return-void

    .line 1224
    :catchall_25
    move-exception v0

    iget-object v2, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v2, v1}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1225
    throw v0
.end method

.method public blacklist setUninterruptible()V
    .registers 2

    .line 139
    const/4 v0, 0x1

    iput-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->uninterruptible:Z

    .line 140
    return-void
.end method

.method public whitelist test-api size()J
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 355
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 356
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 357
    const-wide/16 v1, -0x1

    .line 358
    .local v1, "s":J
    const/4 v3, -0x1

    .line 360
    .local v3, "ti":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, -0x1

    :try_start_d
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 361
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v8

    move v3, v8

    .line 362
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_45

    if-nez v8, :cond_2f

    .line 363
    nop

    .line 369
    :try_start_1e
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 370
    cmp-long v8, v1, v6

    if-lez v8, :cond_28

    move v4, v5

    :cond_28
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 371
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_1e .. :try_end_2c} :catchall_2d

    .line 363
    return-wide v6

    .line 373
    .end local v1    # "s":J
    .end local v3    # "ti":I
    :catchall_2d
    move-exception v1

    goto :goto_6a

    .line 365
    .restart local v1    # "s":J
    .restart local v3    # "ti":I
    :cond_2f
    :try_start_2f
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v8, v9}, Lsun/nio/ch/FileDispatcher;->size(Ljava/io/FileDescriptor;)J

    move-result-wide v8

    move-wide v1, v8

    .line 366
    const-wide/16 v8, -0x3

    cmp-long v8, v1, v8

    if-nez v8, :cond_44

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8

    if-nez v8, :cond_2f

    :cond_44
    goto :goto_47

    .line 369
    :catchall_45
    move-exception v8

    goto :goto_5a

    .line 367
    :goto_47
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v8
    :try_end_4b
    .catchall {:try_start_2f .. :try_end_4b} :catchall_45

    .line 369
    :try_start_4b
    iget-object v10, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v10, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 370
    cmp-long v6, v1, v6

    if-lez v6, :cond_55

    move v4, v5

    :cond_55
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 371
    monitor-exit v0

    .line 367
    return-wide v8

    .line 369
    :goto_5a
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v9, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 370
    cmp-long v6, v1, v6

    if-lez v6, :cond_64

    move v4, v5

    :cond_64
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 371
    nop

    .line 372
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    throw v8

    .line 373
    .end local v1    # "s":J
    .end local v3    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    :goto_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_4b .. :try_end_6b} :catchall_2d

    throw v1
.end method

.method public whitelist test-api transferFrom(Ljava/nio/channels/ReadableByteChannel;JJ)J
    .registers 13
    .param p1, "src"    # Ljava/nio/channels/ReadableByteChannel;
    .param p2, "position"    # J
    .param p4, "count"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 755
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 756
    invoke-interface {p1}, Ljava/nio/channels/Channel;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_4a

    .line 758
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_43

    .line 760
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-ltz v2, :cond_3a

    cmp-long v2, p4, v0

    if-ltz v2, :cond_3a

    .line 762
    invoke-virtual {p0}, Lsun/nio/ch/FileChannelImpl;->size()J

    move-result-wide v2

    cmp-long v2, p2, v2

    if-lez v2, :cond_20

    .line 763
    return-wide v0

    .line 764
    :cond_20
    instance-of v0, p1, Lsun/nio/ch/FileChannelImpl;

    if-eqz v0, :cond_31

    .line 765
    move-object v2, p1

    check-cast v2, Lsun/nio/ch/FileChannelImpl;

    move-object v1, p0

    move-wide v3, p2

    move-wide v5, p4

    .end local p2    # "position":J
    .end local p4    # "count":J
    .local v3, "position":J
    .local v5, "count":J
    invoke-direct/range {v1 .. v6}, Lsun/nio/ch/FileChannelImpl;->transferFromFileChannel(Lsun/nio/ch/FileChannelImpl;JJ)J

    move-result-wide p2

    move-wide v2, v3

    move-wide v4, v5

    .end local v3    # "position":J
    .end local v5    # "count":J
    .local v2, "position":J
    .local v4, "count":J
    return-wide p2

    .line 768
    .end local v2    # "position":J
    .end local v4    # "count":J
    .restart local p2    # "position":J
    .restart local p4    # "count":J
    :cond_31
    move-wide v2, p2

    move-wide v4, p4

    .end local p2    # "position":J
    .end local p4    # "count":J
    .restart local v2    # "position":J
    .restart local v4    # "count":J
    move-object v0, p0

    move-object v1, p1

    .end local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .local v1, "src":Ljava/nio/channels/ReadableByteChannel;
    invoke-direct/range {v0 .. v5}, Lsun/nio/ch/FileChannelImpl;->transferFromArbitraryChannel(Ljava/nio/channels/ReadableByteChannel;JJ)J

    move-result-wide p1

    return-wide p1

    .line 760
    .end local v1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .end local v2    # "position":J
    .end local v4    # "count":J
    .restart local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local p2    # "position":J
    .restart local p4    # "count":J
    :cond_3a
    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    .line 761
    .end local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .end local p2    # "position":J
    .end local p4    # "count":J
    .restart local v1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local v2    # "position":J
    .restart local v4    # "count":J
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 759
    .end local v1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .end local v2    # "position":J
    .end local v4    # "count":J
    .restart local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local p2    # "position":J
    .restart local p4    # "count":J
    :cond_43
    move-object v1, p1

    .end local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local v1    # "src":Ljava/nio/channels/ReadableByteChannel;
    new-instance p1, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {p1}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw p1

    .line 757
    .end local v1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    :cond_4a
    move-object v1, p1

    .end local p1    # "src":Ljava/nio/channels/ReadableByteChannel;
    .restart local v1    # "src":Ljava/nio/channels/ReadableByteChannel;
    new-instance p1, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {p1}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    throw p1
.end method

.method public whitelist test-api transferTo(JJLjava/nio/channels/WritableByteChannel;)J
    .registers 22
    .param p1, "position"    # J
    .param p3, "count"    # J
    .param p5, "target"    # Ljava/nio/channels/WritableByteChannel;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 645
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v6, p3

    move-object/from16 v5, p5

    invoke-direct {v0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 646
    invoke-interface {v5}, Ljava/nio/channels/Channel;->isOpen()Z

    move-result v3

    if-eqz v3, :cond_75

    .line 648
    iget-boolean v3, v0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v3, :cond_6f

    .line 650
    instance-of v3, v5, Lsun/nio/ch/FileChannelImpl;

    if-eqz v3, :cond_20

    move-object v3, v5

    check-cast v3, Lsun/nio/ch/FileChannelImpl;

    iget-boolean v3, v3, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v3, :cond_21

    :cond_20
    goto :goto_27

    .line 652
    :cond_21
    new-instance v3, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v3}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v3

    .line 653
    :goto_27
    const-wide/16 v8, 0x0

    cmp-long v3, v1, v8

    if-ltz v3, :cond_69

    cmp-long v3, v6, v8

    if-ltz v3, :cond_69

    .line 655
    invoke-virtual {v0}, Lsun/nio/ch/FileChannelImpl;->size()J

    move-result-wide v10

    .line 656
    .local v10, "sz":J
    cmp-long v3, v1, v10

    if-lez v3, :cond_3a

    .line 657
    return-wide v8

    .line 658
    :cond_3a
    const-wide/32 v3, 0x7fffffff

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    .line 659
    .local v3, "icount":I
    sub-long v12, v10, v1

    int-to-long v14, v3

    cmp-long v4, v12, v14

    if-gez v4, :cond_4e

    .line 660
    sub-long v12, v10, v1

    long-to-int v3, v12

    move v12, v3

    goto :goto_4f

    .line 659
    :cond_4e
    move v12, v3

    .line 665
    .end local v3    # "icount":I
    .local v12, "icount":I
    :goto_4f
    invoke-direct {v0, v1, v2, v12, v5}, Lsun/nio/ch/FileChannelImpl;->transferToDirectly(JILjava/nio/channels/WritableByteChannel;)J

    move-result-wide v3

    move-wide v13, v3

    .local v13, "n":J
    cmp-long v3, v3, v8

    if-ltz v3, :cond_59

    .line 666
    return-wide v13

    .line 669
    :cond_59
    int-to-long v3, v12

    invoke-direct/range {v0 .. v5}, Lsun/nio/ch/FileChannelImpl;->transferToTrustedChannel(JJLjava/nio/channels/WritableByteChannel;)J

    move-result-wide v3

    move-wide v13, v3

    cmp-long v3, v3, v8

    if-ltz v3, :cond_64

    .line 670
    return-wide v13

    .line 673
    :cond_64
    invoke-direct {v0, v1, v2, v12, v5}, Lsun/nio/ch/FileChannelImpl;->transferToArbitraryChannel(JILjava/nio/channels/WritableByteChannel;)J

    move-result-wide v3

    return-wide v3

    .line 654
    .end local v10    # "sz":J
    .end local v12    # "icount":I
    .end local v13    # "n":J
    :cond_69
    new-instance v3, Ljava/lang/IllegalArgumentException;

    invoke-direct {v3}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v3

    .line 649
    :cond_6f
    new-instance v3, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v3}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v3

    .line 647
    :cond_75
    new-instance v3, Ljava/nio/channels/ClosedChannelException;

    invoke-direct {v3}, Ljava/nio/channels/ClosedChannelException;-><init>()V

    throw v3
.end method

.method public whitelist test-api truncate(J)Ljava/nio/channels/FileChannel;
    .registers 22
    .param p1, "newSize"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 377
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    invoke-direct {v1}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 378
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_103

    .line 380
    iget-boolean v0, v1, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_fd

    .line 382
    iget-object v4, v1, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v4

    .line 383
    const/4 v5, -0x1

    .line 384
    .local v5, "rv":I
    const-wide/16 v6, -0x1

    .line 385
    .local v6, "p":J
    const/4 v8, -0x1

    .line 386
    .local v8, "ti":I
    const-wide/16 v9, -0x1

    .line 388
    .local v9, "rp":J
    const/4 v13, -0x1

    :try_start_1b
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 389
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v0

    move v8, v0

    .line 390
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_54

    const/4 v14, 0x0

    if-nez v0, :cond_3f

    .line 391
    nop

    .line 426
    :try_start_2d
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v8}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 427
    if-le v5, v13, :cond_36

    const/4 v11, 0x1

    goto :goto_37

    :cond_36
    const/4 v11, 0x0

    :goto_37
    invoke-virtual {v1, v11}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 428
    monitor-exit v4
    :try_end_3b
    .catchall {:try_start_2d .. :try_end_3b} :catchall_3c

    .line 391
    return-object v14

    .line 430
    .end local v5    # "rv":I
    .end local v6    # "p":J
    .end local v8    # "ti":I
    .end local v9    # "rp":J
    :catchall_3c
    move-exception v0

    goto/16 :goto_fb

    .line 396
    .restart local v5    # "rv":I
    .restart local v6    # "p":J
    .restart local v8    # "ti":I
    .restart local v9    # "rp":J
    :cond_3f
    :try_start_3f
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v15, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v15}, Lsun/nio/ch/FileDispatcher;->size(Ljava/io/FileDescriptor;)J

    move-result-wide v15

    .line 397
    .local v15, "size":J
    const-wide/16 v17, -0x3

    cmp-long v0, v15, v17

    if-nez v0, :cond_53

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-nez v0, :cond_3f

    :cond_53
    goto :goto_57

    .line 426
    .end local v15    # "size":J
    :catchall_54
    move-exception v0

    goto/16 :goto_eb

    .line 398
    .restart local v15    # "size":J
    :goto_57
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_5b
    .catchall {:try_start_3f .. :try_end_5b} :catchall_54

    if-nez v0, :cond_6d

    .line 399
    nop

    .line 426
    :try_start_5e
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v8}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 427
    if-le v5, v13, :cond_67

    const/4 v11, 0x1

    goto :goto_68

    :cond_67
    const/4 v11, 0x0

    :goto_68
    invoke-virtual {v1, v11}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 428
    monitor-exit v4
    :try_end_6c
    .catchall {:try_start_5e .. :try_end_6c} :catchall_3c

    .line 399
    return-object v14

    .line 403
    :cond_6d
    :try_start_6d
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    const-wide/16 v11, -0x1

    invoke-direct {v1, v0, v11, v12}, Lsun/nio/ch/FileChannelImpl;->position0(Ljava/io/FileDescriptor;J)J

    move-result-wide v11

    move-wide v6, v11

    .line 404
    cmp-long v0, v6, v17

    if-nez v0, :cond_80

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-nez v0, :cond_6d

    .line 405
    :cond_80
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_84
    .catchall {:try_start_6d .. :try_end_84} :catchall_54

    if-nez v0, :cond_96

    .line 406
    nop

    .line 426
    :try_start_87
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v8}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 427
    if-le v5, v13, :cond_90

    const/4 v11, 0x1

    goto :goto_91

    :cond_90
    const/4 v11, 0x0

    :goto_91
    invoke-virtual {v1, v11}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 428
    monitor-exit v4
    :try_end_95
    .catchall {:try_start_87 .. :try_end_95} :catchall_3c

    .line 406
    return-object v14

    .line 407
    :cond_96
    nop

    .line 410
    cmp-long v0, v2, v15

    nop

    if-gez v0, :cond_c4

    .line 412
    :cond_9c
    :try_start_9c
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v11, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-virtual {v0, v11, v2, v3}, Lsun/nio/ch/FileDispatcher;->truncate(Ljava/io/FileDescriptor;J)I

    move-result v0

    move v5, v0

    .line 413
    const/4 v0, -0x3

    if-ne v5, v0, :cond_ae

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    if-nez v0, :cond_9c

    .line 414
    :cond_ae
    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_b2
    .catchall {:try_start_9c .. :try_end_b2} :catchall_54

    if-nez v0, :cond_c4

    .line 415
    nop

    .line 426
    :try_start_b5
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v8}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 427
    if-le v5, v13, :cond_be

    const/4 v11, 0x1

    goto :goto_bf

    :cond_be
    const/4 v11, 0x0

    :goto_bf
    invoke-virtual {v1, v11}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 428
    monitor-exit v4
    :try_end_c3
    .catchall {:try_start_b5 .. :try_end_c3} :catchall_3c

    .line 415
    return-object v14

    .line 419
    :cond_c4
    cmp-long v0, v6, v2

    if-lez v0, :cond_ca

    .line 420
    move-wide/from16 v6, p1

    .line 422
    :cond_ca
    :try_start_ca
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    invoke-direct {v1, v0, v6, v7}, Lsun/nio/ch/FileChannelImpl;->position0(Ljava/io/FileDescriptor;J)J

    move-result-wide v11

    move-wide v9, v11

    .line 423
    cmp-long v0, v9, v17

    if-nez v0, :cond_db

    invoke-virtual {v1}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0
    :try_end_d9
    .catchall {:try_start_ca .. :try_end_d9} :catchall_54

    if-nez v0, :cond_ca

    .line 424
    :cond_db
    nop

    .line 426
    :try_start_dc
    iget-object v0, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0, v8}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 427
    if-le v5, v13, :cond_e5

    const/4 v11, 0x1

    goto :goto_e6

    :cond_e5
    const/4 v11, 0x0

    :goto_e6
    invoke-virtual {v1, v11}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 428
    monitor-exit v4

    .line 424
    return-object v1

    .line 426
    .end local v15    # "size":J
    :goto_eb
    iget-object v11, v1, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v11, v8}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 427
    if-le v5, v13, :cond_f4

    const/4 v11, 0x1

    goto :goto_f5

    :cond_f4
    const/4 v11, 0x0

    :goto_f5
    invoke-virtual {v1, v11}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 428
    nop

    .line 429
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "newSize":J
    throw v0

    .line 430
    .end local v5    # "rv":I
    .end local v6    # "p":J
    .end local v8    # "ti":I
    .end local v9    # "rp":J
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "newSize":J
    :goto_fb
    monitor-exit v4
    :try_end_fc
    .catchall {:try_start_dc .. :try_end_fc} :catchall_3c

    throw v0

    .line 381
    :cond_fd
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 379
    :cond_103
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v4, "Negative size"

    invoke-direct {v0, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public bridge synthetic whitelist test-api truncate(J)Ljava/nio/channels/SeekableByteChannel;
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    invoke-virtual {p0, p1, p2}, Lsun/nio/ch/FileChannelImpl;->truncate(J)Ljava/nio/channels/FileChannel;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api tryLock(JJZ)Ljava/nio/channels/FileLock;
    .registers 19
    .param p1, "position"    # J
    .param p3, "size"    # J
    .param p5, "shared"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1182
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 1183
    if-eqz p5, :cond_9

    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->readable:Z

    if-eqz v0, :cond_a

    :cond_9
    goto :goto_10

    .line 1184
    :cond_a
    new-instance v0, Ljava/nio/channels/NonReadableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonReadableChannelException;-><init>()V

    throw v0

    .line 1185
    :goto_10
    if-nez p5, :cond_16

    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_17

    :cond_16
    goto :goto_1d

    .line 1186
    :cond_17
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 1187
    :goto_1d
    new-instance v1, Lsun/nio/ch/FileLockImpl;

    move-object v2, p0

    move-wide v3, p1

    move-wide/from16 v5, p3

    move/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lsun/nio/ch/FileLockImpl;-><init>(Ljava/nio/channels/FileChannel;JJZ)V

    .line 1188
    .local v1, "fli":Lsun/nio/ch/FileLockImpl;
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->fileLockTable()Lsun/nio/ch/FileLockTable;

    move-result-object v11

    .line 1189
    .local v11, "flt":Lsun/nio/ch/FileLockTable;
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->add(Ljava/nio/channels/FileLock;)V

    .line 1192
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v0}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v12

    .line 1195
    .local v12, "ti":I
    :try_start_35
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 1196
    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    const/4 v5, 0x0

    move-wide v6, p1

    move-wide/from16 v8, p3

    move/from16 v10, p5

    invoke-virtual/range {v3 .. v10}, Lsun/nio/ch/FileDispatcher;->lock(Ljava/io/FileDescriptor;ZJJZ)I

    move-result v0
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_35 .. :try_end_46} :catch_77
    .catchall {:try_start_35 .. :try_end_46} :catchall_55

    .line 1200
    .local v0, "result":I
    nop

    .line 1201
    const/4 v3, -0x1

    if-ne v0, v3, :cond_57

    .line 1202
    :try_start_4a
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->remove(Ljava/nio/channels/FileLock;)V
    :try_end_4d
    .catchall {:try_start_4a .. :try_end_4d} :catchall_55

    .line 1203
    nop

    .line 1214
    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v3, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1203
    const/4 v3, 0x0

    return-object v3

    .line 1214
    .end local v0    # "result":I
    :catchall_55
    move-exception v0

    goto :goto_7e

    .line 1205
    .restart local v0    # "result":I
    :cond_57
    const/4 v3, 0x1

    if-ne v0, v3, :cond_70

    .line 1206
    nop

    .line 1207
    :try_start_5b
    new-instance v2, Lsun/nio/ch/FileLockImpl;

    const/4 v8, 0x0

    move-object v3, p0

    move-wide v4, p1

    move-wide/from16 v6, p3

    invoke-direct/range {v2 .. v8}, Lsun/nio/ch/FileLockImpl;-><init>(Ljava/nio/channels/FileChannel;JJZ)V

    move-object v3, v2

    .line 1209
    .local v3, "fli2":Lsun/nio/ch/FileLockImpl;
    invoke-virtual {v11, v1, v3}, Lsun/nio/ch/FileLockTable;->replace(Ljava/nio/channels/FileLock;Ljava/nio/channels/FileLock;)V
    :try_end_69
    .catchall {:try_start_5b .. :try_end_69} :catchall_55

    .line 1210
    nop

    .line 1214
    iget-object v4, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v4, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1210
    return-object v3

    .line 1212
    .end local v3    # "fli2":Lsun/nio/ch/FileLockImpl;
    :cond_70
    nop

    .line 1214
    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v3, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1212
    return-object v1

    .line 1197
    .end local v0    # "result":I
    :catch_77
    move-exception v0

    nop

    .line 1198
    .local v0, "e":Ljava/io/IOException;
    :try_start_79
    invoke-virtual {v11, v1}, Lsun/nio/ch/FileLockTable;->remove(Ljava/nio/channels/FileLock;)V

    .line 1199
    nop

    .end local v1    # "fli":Lsun/nio/ch/FileLockImpl;
    .end local v11    # "flt":Lsun/nio/ch/FileLockTable;
    .end local v12    # "ti":I
    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "position":J
    .end local p3    # "size":J
    .end local p5    # "shared":Z
    throw v0
    :try_end_7e
    .catchall {:try_start_79 .. :try_end_7e} :catchall_55

    .line 1214
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v1    # "fli":Lsun/nio/ch/FileLockImpl;
    .restart local v11    # "flt":Lsun/nio/ch/FileLockTable;
    .restart local v12    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "position":J
    .restart local p3    # "size":J
    .restart local p5    # "shared":Z
    :goto_7e
    iget-object v3, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v3, v12}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 1215
    throw v0
.end method

.method public whitelist test-api write(Ljava/nio/ByteBuffer;)I
    .registers 11
    .param p1, "src"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 242
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 243
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_69

    .line 245
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 246
    const/4 v1, 0x0

    .line 247
    .local v1, "n":I
    const/4 v2, -0x1

    .line 249
    .local v2, "ti":I
    const/4 v3, 0x1

    const/4 v4, 0x0

    :try_start_e
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 250
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v5

    move v2, v5

    .line 251
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5
    :try_end_1c
    .catchall {:try_start_e .. :try_end_1c} :catchall_44

    if-nez v5, :cond_2f

    .line 252
    nop

    .line 258
    :try_start_1f
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v5, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 259
    if-lez v1, :cond_27

    goto :goto_28

    :cond_27
    move v3, v4

    :goto_28
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 260
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_1f .. :try_end_2c} :catchall_2d

    .line 252
    return v4

    .line 262
    .end local v1    # "n":I
    .end local v2    # "ti":I
    :catchall_2d
    move-exception v1

    goto :goto_67

    .line 254
    .restart local v1    # "n":I
    .restart local v2    # "ti":I
    :cond_2f
    :try_start_2f
    iget-object v5, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    const-wide/16 v7, -0x1

    invoke-static {v5, p1, v7, v8, v6}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;Ljava/nio/ByteBuffer;JLsun/nio/ch/NativeDispatcher;)I

    move-result v5

    move v1, v5

    .line 255
    const/4 v5, -0x3

    if-ne v1, v5, :cond_43

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v5

    if-nez v5, :cond_2f

    :cond_43
    goto :goto_46

    .line 258
    :catchall_44
    move-exception v5

    goto :goto_58

    .line 256
    :goto_46
    invoke-static {v1}, Lsun/nio/ch/IOStatus;->normalize(I)I

    move-result v5
    :try_end_4a
    .catchall {:try_start_2f .. :try_end_4a} :catchall_44

    .line 258
    :try_start_4a
    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v6, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 259
    if-lez v1, :cond_52

    goto :goto_53

    :cond_52
    move v3, v4

    :goto_53
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 260
    monitor-exit v0

    .line 256
    return v5

    .line 258
    :goto_58
    iget-object v6, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v6, v2}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 259
    if-lez v1, :cond_60

    goto :goto_61

    :cond_60
    move v3, v4

    :goto_61
    invoke-virtual {p0, v3}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 260
    nop

    .line 261
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "src":Ljava/nio/ByteBuffer;
    throw v5

    .line 262
    .end local v1    # "n":I
    .end local v2    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "src":Ljava/nio/ByteBuffer;
    :goto_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_4a .. :try_end_68} :catchall_2d

    throw v1

    .line 244
    :cond_69
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0
.end method

.method public whitelist test-api write(Ljava/nio/ByteBuffer;J)I
    .registers 6
    .param p1, "src"    # Ljava/nio/ByteBuffer;
    .param p2, "position"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 809
    if-eqz p1, :cond_36

    .line 811
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_2e

    .line 813
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_28

    .line 815
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 816
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-virtual {v0}, Lsun/nio/ch/NativeDispatcher;->needsPositionLock()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 817
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 818
    :try_start_1a
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/FileChannelImpl;->writeInternal(Ljava/nio/ByteBuffer;J)I

    move-result v1

    monitor-exit v0

    return v1

    .line 819
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_20

    throw v1

    .line 821
    :cond_23
    invoke-direct {p0, p1, p2, p3}, Lsun/nio/ch/FileChannelImpl;->writeInternal(Ljava/nio/ByteBuffer;J)I

    move-result v0

    return v0

    .line 814
    :cond_28
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 812
    :cond_2e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Negative position"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 810
    :cond_36
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public whitelist test-api write([Ljava/nio/ByteBuffer;II)J
    .registers 15
    .param p1, "srcs"    # [Ljava/nio/ByteBuffer;
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    if-ltz p2, :cond_7e

    if-ltz p3, :cond_7e

    array-length v0, p1

    sub-int/2addr v0, p3

    if-gt p2, v0, :cond_7e

    .line 270
    invoke-direct {p0}, Lsun/nio/ch/FileChannelImpl;->ensureOpen()V

    .line 271
    iget-boolean v0, p0, Lsun/nio/ch/FileChannelImpl;->writable:Z

    if-eqz v0, :cond_78

    .line 273
    iget-object v0, p0, Lsun/nio/ch/FileChannelImpl;->positionLock:Ljava/lang/Object;

    monitor-enter v0

    .line 274
    const-wide/16 v1, 0x0

    .line 275
    .local v1, "n":J
    const/4 v3, -0x1

    .line 277
    .local v3, "ti":I
    const/4 v4, 0x0

    const/4 v5, 0x1

    const-wide/16 v6, 0x0

    :try_start_19
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->begin()V

    .line 278
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8}, Lsun/nio/ch/NativeThreadSet;->add()I

    move-result v8

    move v3, v8

    .line 279
    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8
    :try_end_27
    .catchall {:try_start_19 .. :try_end_27} :catchall_51

    if-nez v8, :cond_3b

    .line 280
    nop

    .line 286
    :try_start_2a
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v8, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 287
    cmp-long v8, v1, v6

    if-lez v8, :cond_34

    move v4, v5

    :cond_34
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 288
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_2a .. :try_end_38} :catchall_39

    .line 280
    return-wide v6

    .line 290
    .end local v1    # "n":J
    .end local v3    # "ti":I
    :catchall_39
    move-exception v1

    goto :goto_76

    .line 282
    .restart local v1    # "n":J
    .restart local v3    # "ti":I
    :cond_3b
    :try_start_3b
    iget-object v8, p0, Lsun/nio/ch/FileChannelImpl;->fd:Ljava/io/FileDescriptor;

    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->nd:Lsun/nio/ch/FileDispatcher;

    invoke-static {v8, p1, p2, p3, v9}, Lsun/nio/ch/IOUtil;->write(Ljava/io/FileDescriptor;[Ljava/nio/ByteBuffer;IILsun/nio/ch/NativeDispatcher;)J

    move-result-wide v8

    move-wide v1, v8

    .line 283
    const-wide/16 v8, -0x3

    cmp-long v8, v1, v8

    if-nez v8, :cond_50

    invoke-virtual {p0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v8

    if-nez v8, :cond_3b

    :cond_50
    goto :goto_53

    .line 286
    :catchall_51
    move-exception v8

    goto :goto_66

    .line 284
    :goto_53
    invoke-static {v1, v2}, Lsun/nio/ch/IOStatus;->normalize(J)J

    move-result-wide v8
    :try_end_57
    .catchall {:try_start_3b .. :try_end_57} :catchall_51

    .line 286
    :try_start_57
    iget-object v10, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v10, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 287
    cmp-long v6, v1, v6

    if-lez v6, :cond_61

    move v4, v5

    :cond_61
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 288
    monitor-exit v0

    .line 284
    return-wide v8

    .line 286
    :goto_66
    iget-object v9, p0, Lsun/nio/ch/FileChannelImpl;->threads:Lsun/nio/ch/NativeThreadSet;

    invoke-virtual {v9, v3}, Lsun/nio/ch/NativeThreadSet;->remove(I)V

    .line 287
    cmp-long v6, v1, v6

    if-lez v6, :cond_70

    move v4, v5

    :cond_70
    invoke-virtual {p0, v4}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->end(Z)V

    .line 288
    nop

    .line 289
    nop

    .end local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .end local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .end local p2    # "offset":I
    .end local p3    # "length":I
    throw v8

    .line 290
    .end local v1    # "n":J
    .end local v3    # "ti":I
    .restart local p0    # "this":Lsun/nio/ch/FileChannelImpl;
    .restart local p1    # "srcs":[Ljava/nio/ByteBuffer;
    .restart local p2    # "offset":I
    .restart local p3    # "length":I
    :goto_76
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_57 .. :try_end_77} :catchall_39

    throw v1

    .line 272
    :cond_78
    new-instance v0, Ljava/nio/channels/NonWritableChannelException;

    invoke-direct {v0}, Ljava/nio/channels/NonWritableChannelException;-><init>()V

    throw v0

    .line 269
    :cond_7e
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v0
.end method
