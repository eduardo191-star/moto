.class Lsun/nio/fs/PollingWatchService$1;
.super Ljava/lang/Object;
.source "PollingWatchService.java"

# interfaces
.implements Ljava/util/concurrent/ThreadFactory;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lsun/nio/fs/PollingWatchService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>(Lsun/nio/fs/PollingWatchService;)V
    .registers 2
    .param p1, "this$0"    # Lsun/nio/fs/PollingWatchService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 9
    .param p1, "r"    # Ljava/lang/Runnable;

    .line 76
    new-instance v0, Ljava/lang/Thread;

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const-string v3, "FileSystemWatcher"

    move-object v2, p1

    .end local p1    # "r":Ljava/lang/Runnable;
    .local v2, "r":Ljava/lang/Runnable;
    invoke-direct/range {v0 .. v6}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JZ)V

    .line 77
    .local v0, "t":Ljava/lang/Thread;
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 78
    return-object v0
.end method
