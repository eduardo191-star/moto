.class Ljava/io/ObjectStreamClass$EntryFuture;
.super Ljava/lang/Object;
.source "ObjectStreamClass.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/io/ObjectStreamClass;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EntryFuture"
.end annotation


# static fields
.field private static final greylist-max-o unset:Ljava/lang/Object;


# instance fields
.field private greylist-max-o entry:Ljava/lang/Object;

.field private final greylist-max-o owner:Ljava/lang/Thread;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 430
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljava/io/ObjectStreamClass$EntryFuture;->unset:Ljava/lang/Object;

    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 2

    .line 428
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 431
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Ljava/io/ObjectStreamClass$EntryFuture;->owner:Ljava/lang/Thread;

    .line 432
    sget-object v0, Ljava/io/ObjectStreamClass$EntryFuture;->unset:Ljava/lang/Object;

    iput-object v0, p0, Ljava/io/ObjectStreamClass$EntryFuture;->entry:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/io/ObjectStreamClass-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/io/ObjectStreamClass$EntryFuture;-><init>()V

    return-void
.end method


# virtual methods
.method declared-synchronized greylist-max-o get()Ljava/lang/Object;
    .registers 4

    monitor-enter p0

    .line 455
    const/4 v0, 0x0

    .line 456
    .local v0, "interrupted":Z
    :goto_2
    :try_start_2
    iget-object v1, p0, Ljava/io/ObjectStreamClass$EntryFuture;->entry:Ljava/lang/Object;

    sget-object v2, Ljava/io/ObjectStreamClass$EntryFuture;->unset:Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_c

    if-ne v1, v2, :cond_11

    .line 458
    :try_start_8
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_b
    .catch Ljava/lang/InterruptedException; {:try_start_8 .. :try_end_b} :catch_e
    .catchall {:try_start_8 .. :try_end_b} :catchall_c

    .line 461
    goto :goto_2

    .line 454
    .end local v0    # "interrupted":Z
    .end local p0    # "this":Ljava/io/ObjectStreamClass$EntryFuture;
    :catchall_c
    move-exception v0

    goto :goto_1f

    .line 459
    .restart local v0    # "interrupted":Z
    :catch_e
    move-exception v1

    .line 460
    .local v1, "ex":Ljava/lang/InterruptedException;
    const/4 v0, 0x1

    .line 461
    .end local v1    # "ex":Ljava/lang/InterruptedException;
    goto :goto_2

    .line 463
    :cond_11
    if-eqz v0, :cond_1b

    .line 464
    :try_start_13
    new-instance v1, Ljava/io/ObjectStreamClass$EntryFuture$1;

    invoke-direct {v1, p0}, Ljava/io/ObjectStreamClass$EntryFuture$1;-><init>(Ljava/io/ObjectStreamClass$EntryFuture;)V

    invoke-static {v1}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    .line 473
    :cond_1b
    iget-object v1, p0, Ljava/io/ObjectStreamClass$EntryFuture;->entry:Ljava/lang/Object;
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_c

    monitor-exit p0

    return-object v1

    .line 454
    .end local v0    # "interrupted":Z
    :goto_1f
    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_c

    throw v0
.end method

.method greylist-max-o getOwner()Ljava/lang/Thread;
    .registers 2

    .line 480
    iget-object v0, p0, Ljava/io/ObjectStreamClass$EntryFuture;->owner:Ljava/lang/Thread;

    return-object v0
.end method

.method declared-synchronized greylist-max-o set(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "entry"    # Ljava/lang/Object;

    monitor-enter p0

    .line 442
    :try_start_1
    iget-object v0, p0, Ljava/io/ObjectStreamClass$EntryFuture;->entry:Ljava/lang/Object;

    sget-object v1, Ljava/io/ObjectStreamClass$EntryFuture;->unset:Ljava/lang/Object;
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_12

    if-eq v0, v1, :cond_a

    .line 443
    monitor-exit p0

    const/4 v0, 0x0

    return v0

    .line 445
    :cond_a
    :try_start_a
    iput-object p1, p0, Ljava/io/ObjectStreamClass$EntryFuture;->entry:Ljava/lang/Object;

    .line 446
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_12

    .line 447
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 441
    .end local p0    # "this":Ljava/io/ObjectStreamClass$EntryFuture;
    .end local p1    # "entry":Ljava/lang/Object;
    :catchall_12
    move-exception p1

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw p1
.end method
