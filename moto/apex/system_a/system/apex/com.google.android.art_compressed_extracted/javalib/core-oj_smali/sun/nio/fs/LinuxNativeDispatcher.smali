.class Lsun/nio/fs/LinuxNativeDispatcher;
.super Lsun/nio/fs/UnixNativeDispatcher;
.source "LinuxNativeDispatcher.java"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 142
    invoke-static {}, Lsun/nio/fs/LinuxNativeDispatcher;->init()V

    .line 143
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Lsun/nio/fs/UnixNativeDispatcher;-><init>()V

    return-void
.end method

.method static native blacklist endmntent(J)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist fgetxattr(I[BJI)I
    .registers 13
    .param p0, "filedes"    # I
    .param p1, "name"    # [B
    .param p2, "valueAddress"    # J
    .param p4, "valueLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 81
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 83
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v3
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_16

    move v2, p0

    move-wide v5, p2

    move v7, p4

    .end local p0    # "filedes":I
    .end local p2    # "valueAddress":J
    .end local p4    # "valueLen":I
    .local v2, "filedes":I
    .local v5, "valueAddress":J
    .local v7, "valueLen":I
    :try_start_b
    invoke-static/range {v2 .. v7}, Lsun/nio/fs/LinuxNativeDispatcher;->fgetxattr0(IJJI)I

    move-result p0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 85
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 83
    return p0

    .line 85
    :catchall_13
    move-exception v0

    move-object p0, v0

    goto :goto_1b

    .end local v2    # "filedes":I
    .end local v5    # "valueAddress":J
    .end local v7    # "valueLen":I
    .restart local p0    # "filedes":I
    .restart local p2    # "valueAddress":J
    .restart local p4    # "valueLen":I
    :catchall_16
    move-exception v0

    move v2, p0

    move-wide v5, p2

    move v7, p4

    move-object p0, v0

    .end local p0    # "filedes":I
    .end local p2    # "valueAddress":J
    .end local p4    # "valueLen":I
    .restart local v2    # "filedes":I
    .restart local v5    # "valueAddress":J
    .restart local v7    # "valueLen":I
    :goto_1b
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 86
    throw p0
.end method

.method private static native blacklist fgetxattr0(IJJI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static native blacklist flistxattr(IJI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist fremovexattr(I[B)V
    .registers 5
    .param p0, "filedes"    # I
    .param p1, "name"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 113
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 115
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v1

    invoke-static {p0, v1, v2}, Lsun/nio/fs/LinuxNativeDispatcher;->fremovexattr0(IJ)V
    :try_end_b
    .catchall {:try_start_4 .. :try_end_b} :catchall_10

    .line 117
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 118
    nop

    .line 119
    return-void

    .line 117
    :catchall_10
    move-exception v1

    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 118
    throw v1
.end method

.method private static native blacklist fremovexattr0(IJ)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist fsetxattr(I[BJI)V
    .registers 13
    .param p0, "filedes"    # I
    .param p1, "name"    # [B
    .param p2, "valueAddress"    # J
    .param p4, "valueLen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 98
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 100
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v3
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_16

    move v2, p0

    move-wide v5, p2

    move v7, p4

    .end local p0    # "filedes":I
    .end local p2    # "valueAddress":J
    .end local p4    # "valueLen":I
    .local v2, "filedes":I
    .local v5, "valueAddress":J
    .local v7, "valueLen":I
    :try_start_b
    invoke-static/range {v2 .. v7}, Lsun/nio/fs/LinuxNativeDispatcher;->fsetxattr0(IJJI)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_13

    .line 102
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 103
    nop

    .line 104
    return-void

    .line 102
    :catchall_13
    move-exception v0

    move-object p0, v0

    goto :goto_1b

    .end local v2    # "filedes":I
    .end local v5    # "valueAddress":J
    .end local v7    # "valueLen":I
    .restart local p0    # "filedes":I
    .restart local p2    # "valueAddress":J
    .restart local p4    # "valueLen":I
    :catchall_16
    move-exception v0

    move v2, p0

    move-wide v5, p2

    move v7, p4

    move-object p0, v0

    .end local p0    # "filedes":I
    .end local p2    # "valueAddress":J
    .end local p4    # "valueLen":I
    .restart local v2    # "filedes":I
    .restart local v5    # "valueAddress":J
    .restart local v7    # "valueLen":I
    :goto_1b
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 103
    throw p0
.end method

.method private static native blacklist fsetxattr0(IJJI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method static blacklist getmntent(JLsun/nio/fs/UnixMountEntry;I)I
    .registers 12
    .param p0, "fp"    # J
    .param p2, "entry"    # Lsun/nio/fs/UnixMountEntry;
    .param p3, "buflen"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 59
    invoke-static {p3}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 61
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    :try_start_4
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v5
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_16

    move-wide v2, p0

    move-object v4, p2

    move v7, p3

    .end local p0    # "fp":J
    .end local p2    # "entry":Lsun/nio/fs/UnixMountEntry;
    .end local p3    # "buflen":I
    .local v2, "fp":J
    .local v4, "entry":Lsun/nio/fs/UnixMountEntry;
    .local v7, "buflen":I
    :try_start_b
    invoke-static/range {v2 .. v7}, Lsun/nio/fs/LinuxNativeDispatcher;->getmntent0(JLsun/nio/fs/UnixMountEntry;JI)I

    move-result p0
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_13

    .line 63
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 61
    return p0

    .line 63
    :catchall_13
    move-exception v0

    move-object p0, v0

    goto :goto_1b

    .end local v2    # "fp":J
    .end local v4    # "entry":Lsun/nio/fs/UnixMountEntry;
    .end local v7    # "buflen":I
    .restart local p0    # "fp":J
    .restart local p2    # "entry":Lsun/nio/fs/UnixMountEntry;
    .restart local p3    # "buflen":I
    :catchall_16
    move-exception v0

    move-wide v2, p0

    move-object v4, p2

    move v7, p3

    move-object p0, v0

    .end local p0    # "fp":J
    .end local p2    # "entry":Lsun/nio/fs/UnixMountEntry;
    .end local p3    # "buflen":I
    .restart local v2    # "fp":J
    .restart local v4    # "entry":Lsun/nio/fs/UnixMountEntry;
    .restart local v7    # "buflen":I
    :goto_1b
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 64
    throw p0
.end method

.method static native blacklist getmntent0(JLsun/nio/fs/UnixMountEntry;JI)I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method

.method private static native blacklist init()V
.end method

.method static blacklist setmntent([B[B)J
    .registers 8
    .param p0, "filename"    # [B
    .param p1, "type"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation

    .line 42
    invoke-static {p0}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 43
    .local v0, "pathBuffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p1}, Lsun/nio/fs/NativeBuffers;->asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    .line 45
    .local v1, "typeBuffer":Lsun/nio/fs/NativeBuffer;
    :try_start_8
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lsun/nio/fs/LinuxNativeDispatcher;->setmntent0(JJ)J

    move-result-wide v2
    :try_end_14
    .catchall {:try_start_8 .. :try_end_14} :catchall_1b

    .line 47
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 48
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 45
    return-wide v2

    .line 47
    :catchall_1b
    move-exception v2

    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 48
    invoke-virtual {v0}, Lsun/nio/fs/NativeBuffer;->release()V

    .line 49
    throw v2
.end method

.method private static native blacklist setmntent0(JJ)J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lsun/nio/fs/UnixException;
        }
    .end annotation
.end method
