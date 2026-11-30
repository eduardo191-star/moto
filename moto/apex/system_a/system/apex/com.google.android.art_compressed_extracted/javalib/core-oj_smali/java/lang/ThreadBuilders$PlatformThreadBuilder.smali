.class final Ljava/lang/ThreadBuilders$PlatformThreadBuilder;
.super Ljava/lang/ThreadBuilders$BaseThreadBuilder;
.source "ThreadBuilders.java"

# interfaces
.implements Ljava/lang/Thread$Builder$OfPlatform;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/ThreadBuilders;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PlatformThreadBuilder"
.end annotation


# instance fields
.field private blacklist daemon:Z

.field private blacklist daemonChanged:Z

.field private blacklist group:Ljava/lang/ThreadGroup;

.field private blacklist priority:I

.field private blacklist stackSize:J


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 115
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;-><init>(Ljava/lang/ThreadBuilders-IA;)V

    .line 116
    return-void
.end method


# virtual methods
.method public blacklist daemon(Z)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 3
    .param p1, "on"    # Z

    .line 156
    iput-boolean p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->daemon:Z

    .line 157
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->daemonChanged:Z

    .line 158
    return-object p0
.end method

.method public blacklist factory()Ljava/util/concurrent/ThreadFactory;
    .registers 13

    .line 201
    new-instance v0, Ljava/lang/ThreadBuilders$PlatformThreadFactory;

    iget-object v1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->name()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->counter()J

    move-result-wide v3

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics()I

    move-result v5

    iget-boolean v6, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->daemonChanged:Z

    iget-boolean v7, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->daemon:Z

    iget v8, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->priority:I

    iget-wide v9, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->stackSize:J

    .line 202
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v11

    invoke-direct/range {v0 .. v11}, Ljava/lang/ThreadBuilders$PlatformThreadFactory;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;JIZZIJLjava/lang/Thread$UncaughtExceptionHandler;)V

    .line 201
    return-object v0
.end method

.method public blacklist group(Ljava/lang/ThreadGroup;)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 3
    .param p1, "group"    # Ljava/lang/ThreadGroup;

    .line 150
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, p1

    check-cast v0, Ljava/lang/ThreadGroup;

    iput-object p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->group:Ljava/lang/ThreadGroup;

    .line 151
    return-object p0
.end method

.method public blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 2
    .param p1, "inherit"    # Z

    .line 138
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setInheritInheritableThreadLocals(Z)V

    .line 139
    return-object p0
.end method

.method public bridge synthetic blacklist inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->inheritInheritableThreadLocals(Z)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method public blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 2
    .param p1, "name"    # Ljava/lang/String;

    .line 126
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setName(Ljava/lang/String;)V

    .line 127
    return-object p0
.end method

.method public blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 4
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "start"    # J

    .line 132
    invoke-virtual {p0, p1, p2, p3}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setName(Ljava/lang/String;J)V

    .line 133
    return-object p0
.end method

.method public bridge synthetic blacklist name(Ljava/lang/String;)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->name(Ljava/lang/String;)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method public bridge synthetic blacklist name(Ljava/lang/String;J)Ljava/lang/Thread$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 107
    invoke-virtual {p0, p1, p2, p3}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->name(Ljava/lang/String;J)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method blacklist nextThreadName()Ljava/lang/String;
    .registers 3

    .line 120
    invoke-super {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->nextThreadName()Ljava/lang/String;

    move-result-object v0

    .line 121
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

.method public blacklist priority(I)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 3
    .param p1, "priority"    # I

    .line 163
    const/4 v0, 0x1

    if-lt p1, v0, :cond_a

    const/16 v0, 0xa

    if-gt p1, v0, :cond_a

    .line 165
    iput p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->priority:I

    .line 166
    return-object p0

    .line 164
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public blacklist stackSize(J)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 5
    .param p1, "stackSize"    # J

    .line 171
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_9

    .line 173
    iput-wide p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->stackSize:J

    .line 174
    return-object p0

    .line 172
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

.method public blacklist start(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 194
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->unstarted(Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    .line 195
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 196
    return-object v0
.end method

.method public blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfPlatform;
    .registers 2
    .param p1, "ueh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 144
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 145
    return-object p0
.end method

.method public bridge synthetic blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 107
    invoke-virtual {p0, p1}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)Ljava/lang/Thread$Builder$OfPlatform;

    move-result-object p1

    return-object p1
.end method

.method public blacklist unstarted(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 10
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 179
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 180
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->nextThreadName()Ljava/lang/String;

    move-result-object v2

    .line 181
    .local v2, "name":Ljava/lang/String;
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->characteristics()I

    move-result v3

    iget-wide v5, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->stackSize:J

    const/4 v7, 0x0

    move-object v4, p1

    .end local p1    # "task":Ljava/lang/Runnable;
    .local v4, "task":Ljava/lang/Runnable;
    invoke-direct/range {v0 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;ILjava/lang/Runnable;JLjava/security/AccessControlContext;)V

    .line 182
    .local v0, "thread":Ljava/lang/Thread;
    iget-boolean p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->daemonChanged:Z

    if-eqz p1, :cond_1f

    .line 183
    iget-boolean p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->daemon:Z

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->daemon(Z)V

    .line 184
    :cond_1f
    iget p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->priority:I

    if-eqz p1, :cond_28

    .line 185
    iget p1, p0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;->priority:I

    invoke-virtual {v0, p1}, Ljava/lang/Thread;->priority(I)V

    .line 186
    :cond_28
    invoke-virtual {p0}, Ljava/lang/ThreadBuilders$BaseThreadBuilder;->uncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p1

    .line 187
    .local p1, "uhe":Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz p1, :cond_31

    .line 188
    invoke-virtual {v0, p1}, Ljava/lang/Thread;->uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    .line 189
    :cond_31
    return-object v0
.end method
