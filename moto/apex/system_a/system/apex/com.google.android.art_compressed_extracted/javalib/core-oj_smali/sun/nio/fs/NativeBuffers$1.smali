.class Lsun/nio/fs/NativeBuffers$1;
.super Ljdk/internal/misc/TerminatingThreadLocal;
.source "NativeBuffers.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lsun/nio/fs/NativeBuffers;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljdk/internal/misc/TerminatingThreadLocal<",
        "[",
        "Lsun/nio/fs/NativeBuffer;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 41
    invoke-direct {p0}, Ljdk/internal/misc/TerminatingThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic blacklist threadTerminated(Ljava/lang/Object;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 41
    check-cast p1, [Lsun/nio/fs/NativeBuffer;

    invoke-virtual {p0, p1}, Lsun/nio/fs/NativeBuffers$1;->threadTerminated([Lsun/nio/fs/NativeBuffer;)V

    return-void
.end method

.method protected blacklist threadTerminated([Lsun/nio/fs/NativeBuffer;)V
    .registers 5
    .param p1, "buffers"    # [Lsun/nio/fs/NativeBuffer;

    .line 45
    if-eqz p1, :cond_13

    .line 46
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_3
    const/4 v1, 0x3

    if-ge v0, v1, :cond_13

    .line 47
    aget-object v1, p1, v0

    .line 48
    .local v1, "buffer":Lsun/nio/fs/NativeBuffer;
    if-eqz v1, :cond_10

    .line 49
    invoke-virtual {v1}, Lsun/nio/fs/NativeBuffer;->free()V

    .line 50
    const/4 v2, 0x0

    aput-object v2, p1, v0

    .line 46
    .end local v1    # "buffer":Lsun/nio/fs/NativeBuffer;
    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 54
    .end local v0    # "i":I
    :cond_13
    return-void
.end method
