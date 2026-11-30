.class Lsun/nio/fs/NativeBuffers;
.super Ljava/lang/Object;
.source "NativeBuffers.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist TEMP_BUF_POOL_SIZE:I = 0x3

.field private static blacklist threadLocal:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "[",
            "Lsun/nio/fs/NativeBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist unsafe:Ljdk/internal/misc/Unsafe;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 35
    nop

    .line 38
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/NativeBuffers;->unsafe:Ljdk/internal/misc/Unsafe;

    .line 41
    new-instance v0, Lsun/nio/fs/NativeBuffers$1;

    invoke-direct {v0}, Lsun/nio/fs/NativeBuffers$1;-><init>()V

    sput-object v0, Lsun/nio/fs/NativeBuffers;->threadLocal:Ljava/lang/ThreadLocal;

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static blacklist allocNativeBuffer(I)Lsun/nio/fs/NativeBuffer;
    .registers 2
    .param p0, "size"    # I

    .line 62
    const/16 v0, 0x800

    if-ge p0, v0, :cond_6

    const/16 p0, 0x800

    .line 63
    :cond_6
    new-instance v0, Lsun/nio/fs/NativeBuffer;

    invoke-direct {v0, p0}, Lsun/nio/fs/NativeBuffer;-><init>(I)V

    return-object v0
.end method

.method static blacklist asNativeBuffer([B)Lsun/nio/fs/NativeBuffer;
    .registers 2
    .param p0, "cstr"    # [B

    .line 150
    array-length v0, p0

    add-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Lsun/nio/fs/NativeBuffers;->getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 151
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    invoke-static {p0, v0}, Lsun/nio/fs/NativeBuffers;->copyCStringToNativeBuffer([BLsun/nio/fs/NativeBuffer;)V

    .line 152
    return-object v0
.end method

.method static blacklist copyCStringToNativeBuffer([BLsun/nio/fs/NativeBuffer;)V
    .registers 12
    .param p0, "cstr"    # [B
    .param p1, "buffer"    # Lsun/nio/fs/NativeBuffer;

    .line 138
    sget v0, Ljdk/internal/misc/Unsafe;->ARRAY_BYTE_BASE_OFFSET:I

    int-to-long v3, v0

    .line 139
    .local v3, "offset":J
    array-length v0, p0

    int-to-long v8, v0

    .line 140
    .local v8, "len":J
    nop

    .line 141
    sget-object v1, Lsun/nio/fs/NativeBuffers;->unsafe:Ljdk/internal/misc/Unsafe;

    const/4 v5, 0x0

    invoke-virtual {p1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v6

    move-object v2, p0

    .end local p0    # "cstr":[B
    .local v2, "cstr":[B
    invoke-virtual/range {v1 .. v9}, Ljdk/internal/misc/Unsafe;->copyMemory(Ljava/lang/Object;JLjava/lang/Object;JJ)V

    .line 142
    sget-object p0, Lsun/nio/fs/NativeBuffers;->unsafe:Ljdk/internal/misc/Unsafe;

    invoke-virtual {p1}, Lsun/nio/fs/NativeBuffer;->address()J

    move-result-wide v0

    add-long/2addr v0, v8

    const/4 v5, 0x0

    invoke-virtual {p0, v0, v1, v5}, Ljdk/internal/misc/Unsafe;->putByte(JB)V

    .line 143
    return-void
.end method

.method static blacklist getNativeBuffer(I)Lsun/nio/fs/NativeBuffer;
    .registers 3
    .param p0, "size"    # I

    .line 91
    invoke-static {p0}, Lsun/nio/fs/NativeBuffers;->getNativeBufferFromCache(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v0

    .line 92
    .local v0, "buffer":Lsun/nio/fs/NativeBuffer;
    if-eqz v0, :cond_b

    .line 93
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lsun/nio/fs/NativeBuffer;->setOwner(Ljava/lang/Object;)V

    .line 94
    return-object v0

    .line 96
    :cond_b
    invoke-static {p0}, Lsun/nio/fs/NativeBuffers;->allocNativeBuffer(I)Lsun/nio/fs/NativeBuffer;

    move-result-object v1

    return-object v1
.end method

.method static blacklist getNativeBufferFromCache(I)Lsun/nio/fs/NativeBuffer;
    .registers 6
    .param p0, "size"    # I

    .line 72
    sget-object v0, Lsun/nio/fs/NativeBuffers;->threadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lsun/nio/fs/NativeBuffer;

    .line 73
    .local v0, "buffers":[Lsun/nio/fs/NativeBuffer;
    const/4 v1, 0x0

    if-eqz v0, :cond_1f

    .line 74
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_c
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1f

    .line 75
    aget-object v3, v0, v2

    .line 76
    .local v3, "buffer":Lsun/nio/fs/NativeBuffer;
    if-eqz v3, :cond_1c

    invoke-virtual {v3}, Lsun/nio/fs/NativeBuffer;->size()I

    move-result v4

    if-lt v4, p0, :cond_1c

    .line 77
    aput-object v1, v0, v2

    .line 78
    return-object v3

    .line 74
    .end local v3    # "buffer":Lsun/nio/fs/NativeBuffer;
    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 82
    .end local v2    # "i":I
    :cond_1f
    return-object v1
.end method

.method static blacklist releaseNativeBuffer(Lsun/nio/fs/NativeBuffer;)V
    .registers 7
    .param p0, "buffer"    # Lsun/nio/fs/NativeBuffer;

    .line 106
    sget-object v0, Lsun/nio/fs/NativeBuffers;->threadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lsun/nio/fs/NativeBuffer;

    .line 107
    .local v0, "buffers":[Lsun/nio/fs/NativeBuffer;
    const/4 v1, 0x3

    if-nez v0, :cond_16

    .line 108
    new-array v0, v1, [Lsun/nio/fs/NativeBuffer;

    .line 109
    const/4 v1, 0x0

    aput-object p0, v0, v1

    .line 110
    sget-object v1, Lsun/nio/fs/NativeBuffers;->threadLocal:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 111
    return-void

    .line 114
    :cond_16
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_17
    if-ge v2, v1, :cond_23

    .line 115
    aget-object v3, v0, v2

    if-nez v3, :cond_20

    .line 116
    aput-object p0, v0, v2

    .line 117
    return-void

    .line 114
    :cond_20
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_23
    nop

    .line 121
    .end local v2    # "i":I
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_25
    if-ge v2, v1, :cond_3d

    .line 122
    aget-object v3, v0, v2

    .line 123
    .local v3, "existing":Lsun/nio/fs/NativeBuffer;
    invoke-virtual {v3}, Lsun/nio/fs/NativeBuffer;->size()I

    move-result v4

    invoke-virtual {p0}, Lsun/nio/fs/NativeBuffer;->size()I

    move-result v5

    if-ge v4, v5, :cond_39

    .line 124
    invoke-virtual {v3}, Lsun/nio/fs/NativeBuffer;->free()V

    .line 125
    aput-object p0, v0, v2

    .line 126
    return-void

    .line 123
    :cond_39
    nop

    .line 121
    .end local v3    # "existing":Lsun/nio/fs/NativeBuffer;
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    :cond_3d
    nop

    .line 131
    .end local v2    # "i":I
    invoke-virtual {p0}, Lsun/nio/fs/NativeBuffer;->free()V

    .line 132
    return-void
.end method
