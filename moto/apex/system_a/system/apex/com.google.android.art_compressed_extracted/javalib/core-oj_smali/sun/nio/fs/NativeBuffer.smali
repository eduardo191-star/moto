.class Lsun/nio/fs/NativeBuffer;
.super Ljava/lang/Object;
.source "NativeBuffer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lsun/nio/fs/NativeBuffer$Deallocator;
    }
.end annotation


# static fields
.field private static final blacklist unsafe:Ljdk/internal/misc/Unsafe;


# instance fields
.field private final blacklist address:J

.field private final blacklist cleanable:Ljava/lang/ref/Cleaner$Cleanable;

.field private blacklist owner:Ljava/lang/Object;

.field private final blacklist size:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetunsafe()Ljdk/internal/misc/Unsafe;
    .registers 1

    .line 0
    sget-object v0, Lsun/nio/fs/NativeBuffer;->unsafe:Ljdk/internal/misc/Unsafe;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 37
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Lsun/nio/fs/NativeBuffer;->unsafe:Ljdk/internal/misc/Unsafe;

    return-void
.end method

.method constructor blacklist <init>(I)V
    .registers 6
    .param p1, "size"    # I

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    sget-object v0, Lsun/nio/fs/NativeBuffer;->unsafe:Ljdk/internal/misc/Unsafe;

    int-to-long v1, p1

    invoke-virtual {v0, v1, v2}, Ljdk/internal/misc/Unsafe;->allocateMemory(J)J

    move-result-wide v0

    iput-wide v0, p0, Lsun/nio/fs/NativeBuffer;->address:J

    .line 59
    iput p1, p0, Lsun/nio/fs/NativeBuffer;->size:I

    .line 60
    invoke-static {}, Ljdk/internal/ref/CleanerFactory;->cleaner()Ljava/lang/ref/Cleaner;

    move-result-object v0

    new-instance v1, Lsun/nio/fs/NativeBuffer$Deallocator;

    iget-wide v2, p0, Lsun/nio/fs/NativeBuffer;->address:J

    invoke-direct {v1, v2, v3}, Lsun/nio/fs/NativeBuffer$Deallocator;-><init>(J)V

    .line 61
    invoke-virtual {v0, p0, v1}, Ljava/lang/ref/Cleaner;->register(Ljava/lang/Object;Ljava/lang/Runnable;)Ljava/lang/ref/Cleaner$Cleanable;

    move-result-object v0

    iput-object v0, p0, Lsun/nio/fs/NativeBuffer;->cleanable:Ljava/lang/ref/Cleaner$Cleanable;

    .line 62
    return-void
.end method


# virtual methods
.method blacklist address()J
    .registers 3

    .line 75
    iget-wide v0, p0, Lsun/nio/fs/NativeBuffer;->address:J

    return-wide v0
.end method

.method blacklist free()V
    .registers 2

    .line 83
    iget-object v0, p0, Lsun/nio/fs/NativeBuffer;->cleanable:Ljava/lang/ref/Cleaner$Cleanable;

    invoke-interface {v0}, Ljava/lang/ref/Cleaner$Cleanable;->clean()V

    .line 84
    return-void
.end method

.method blacklist owner()Ljava/lang/Object;
    .registers 2

    .line 93
    iget-object v0, p0, Lsun/nio/fs/NativeBuffer;->owner:Ljava/lang/Object;

    return-object v0
.end method

.method blacklist release()V
    .registers 1

    .line 66
    invoke-static {p0}, Lsun/nio/fs/NativeBuffers;->releaseNativeBuffer(Lsun/nio/fs/NativeBuffer;)V

    .line 67
    return-void
.end method

.method blacklist setOwner(Ljava/lang/Object;)V
    .registers 2
    .param p1, "owner"    # Ljava/lang/Object;

    .line 88
    iput-object p1, p0, Lsun/nio/fs/NativeBuffer;->owner:Ljava/lang/Object;

    .line 89
    return-void
.end method

.method blacklist size()I
    .registers 2

    .line 79
    iget v0, p0, Lsun/nio/fs/NativeBuffer;->size:I

    return v0
.end method
