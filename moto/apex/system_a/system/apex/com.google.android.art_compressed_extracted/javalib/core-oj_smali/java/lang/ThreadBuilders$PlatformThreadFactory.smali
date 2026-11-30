.class Ljava/lang/ThreadBuilders$PlatformThreadFactory;
.super Ljava/lang/ThreadBuilders$BaseThreadFactory;
.source "ThreadBuilders.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "PlatformThreadFactory"
.end annotation


# instance fields
.field private final blacklist daemon:Z

.field private final blacklist daemonChanged:Z

.field private final blacklist group:Ljava/lang/ThreadGroup;

.field private final blacklist priority:I

.field private final blacklist stackSize:J


# direct methods
.method constructor blacklist <init>(Ljava/lang/ThreadGroup;Ljava/lang/String;JIZZIJLjava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 18
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "start"    # J
    .param p5, "characteristics"    # I
    .param p6, "daemonChanged"    # Z
    .param p7, "daemon"    # Z
    .param p8, "priority"    # I
    .param p9, "stackSize"    # J
    .param p11, "uhe"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 343
    move-object v0, p0

    move-object v1, p2

    move-wide v2, p3

    move v4, p5

    move-object/from16 v5, p11

    invoke-direct/range {v0 .. v5}, Ljava/lang/ThreadBuilders$BaseThreadFactory;-><init>(Ljava/lang/String;JILjava/lang/Thread$UncaughtExceptionHandler;)V

    .line 344
    iput-object p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->group:Ljava/lang/ThreadGroup;

    .line 345
    iput-boolean p6, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->daemonChanged:Z

    .line 346
    iput-boolean p7, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->daemon:Z

    .line 347
    iput p8, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->priority:I

    .line 348
    move-wide v1, p9

    iput-wide v1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->stackSize:J

    .line 349
    return-void
.end method


# virtual methods
.method public whitelist test-api newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 10
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 359
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->nextThreadName()Ljava/lang/String;

    move-result-object v2

    .line 361
    .local v2, "name":Ljava/lang/String;
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadFactory;->characteristics()I

    move-result v3

    iget-wide v5, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->stackSize:J

    const/4 v7, 0x0

    move-object v4, p1

    .end local p1    # "task":Ljava/lang/Runnable;
    .local v4, "task":Ljava/lang/Runnable;
    invoke-direct/range {v0 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;ILjava/lang/Runnable;JLjava/security/AccessControlContext;)V

    .line 362
    .local v0, "thread":Ljava/lang/Thread;
    iget-boolean p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->daemonChanged:Z

    if-eqz p1, :cond_1f

    .line 363
    iget-boolean p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->daemon:Z

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->daemon(Z)V

    .line 364
    :cond_1f
    iget p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->priority:I

    if-eqz p1, :cond_28

    .line 365
    iget p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;->priority:I

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->priority(I)V

    .line 366
    :cond_28
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadFactory;->uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    .line 367
    .local p1, "uhe":Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz p1, :cond_31

    .line 368
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 369
    :cond_31
    return-object v0
.end method

.method blacklist nextThreadName()Ljava/lang/String;
    .registers 3

    .line 353
    invoke-super {p0}, Ljava/lang/ThreadBuilders$BaseThreadFactory;->nextThreadName()Ljava/lang/String;

    move-result-object v0

    .line 354
    .local v0, "name":Ljava/lang/String;
    if-eqz v0, :cond_8

    move-object v1, v0

    goto :goto_c

    :cond_8
    invoke-static {}, Ljava/lang/Thread;->genThreadName()Ljava/lang/String;

    move-result-object v1

    :goto_c
    return-object v1
.end method
