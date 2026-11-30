.class Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;
.super Ljava/lang/Object;
.source "ArtShellCommand.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/ArtShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "WithCancellationSignal"
.end annotation


# instance fields
.field private final mJobId:Ljava/lang/String;

.field private final mSignal:Landroid/os/CancellationSignal;


# direct methods
.method public constructor <init>(Ljava/io/PrintWriter;Z)V
    .registers 5

    .line 1348
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1345
    new-instance v0, Landroid/os/CancellationSignal;

    invoke-direct {v0}, Landroid/os/CancellationSignal;-><init>()V

    iput-object v0, p0, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->mSignal:Landroid/os/CancellationSignal;

    .line 1349
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->mJobId:Ljava/lang/String;

    if-eqz p2, :cond_22

    .line 1351
    const-string p0, "Job running. To cancel it, run \'pm art cancel %s\' in a separate shell.\n"

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Ljava/io/PrintWriter;->printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    .line 1354
    invoke-virtual {p1}, Ljava/io/PrintWriter;->flush()V

    .line 1357
    :cond_22
    invoke-static {}, Lcom/android/server/art/ArtShellCommand;->-$$Nest$sfgetsCancellationSignalMap()Ljava/util/Map;

    move-result-object p0

    monitor-enter p0

    .line 1358
    :try_start_27
    invoke-static {}, Lcom/android/server/art/ArtShellCommand;->-$$Nest$sfgetsCancellationSignalMap()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1359
    monitor-exit p0

    return-void

    :catchall_30
    move-exception p1

    monitor-exit p0
    :try_end_32
    .catchall {:try_start_27 .. :try_end_32} :catchall_30

    throw p1
.end method


# virtual methods
.method public close()V
    .registers 3

    .line 1369
    invoke-static {}, Lcom/android/server/art/ArtShellCommand;->-$$Nest$sfgetsCancellationSignalMap()Ljava/util/Map;

    move-result-object v0

    monitor-enter v0

    .line 1370
    :try_start_5
    invoke-static {}, Lcom/android/server/art/ArtShellCommand;->-$$Nest$sfgetsCancellationSignalMap()Ljava/util/Map;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->mJobId:Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1371
    monitor-exit v0

    return-void

    :catchall_10
    move-exception p0

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_5 .. :try_end_12} :catchall_10

    throw p0
.end method

.method public get()Landroid/os/CancellationSignal;
    .registers 1

    .line 1364
    iget-object p0, p0, Lcom/android/server/art/ArtShellCommand$WithCancellationSignal;->mSignal:Landroid/os/CancellationSignal;

    return-object p0
.end method
