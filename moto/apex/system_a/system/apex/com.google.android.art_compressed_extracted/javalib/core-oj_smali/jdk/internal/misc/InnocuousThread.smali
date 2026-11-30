.class public final Ljdk/internal/misc/InnocuousThread;
.super Ljava/lang/Thread;
.source "InnocuousThread.java"


# static fields
.field private static final blacklist ACC:Ljava/security/AccessControlContext;

.field private static final blacklist CONTEXTCLASSLOADER:J

.field private static final blacklist INHERITABLE_THREAD_LOCALS:J

.field private static final blacklist INHERITEDACCESSCONTROLCONTEXT:J

.field private static final blacklist INNOCUOUSTHREADGROUP:Ljava/lang/ThreadGroup;

.field private static final blacklist THREAD_LOCALS:J

.field private static final blacklist UNSAFE:Ljdk/internal/misc/Unsafe;

.field private static final blacklist threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private volatile blacklist hasRun:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$smcreateThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;
    .registers 6

    .line 0
    invoke-static/range {p0 .. p5}, Ljdk/internal/misc/InnocuousThread;->createThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 8

    .line 48
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Ljdk/internal/misc/InnocuousThread;->threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 193
    :try_start_8
    new-instance v0, Ljava/security/AccessControlContext;

    new-instance v1, Ljava/security/ProtectionDomain;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Ljava/security/ProtectionDomain;-><init>(Ljava/security/CodeSource;Ljava/security/PermissionCollection;)V

    filled-new-array {v1}, [Ljava/security/ProtectionDomain;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/AccessControlContext;-><init>([Ljava/security/ProtectionDomain;)V

    sput-object v0, Ljdk/internal/misc/InnocuousThread;->ACC:Ljava/security/AccessControlContext;

    .line 198
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    .line 199
    const-class v0, Ljava/lang/Thread;

    .line 200
    .local v0, "tk":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v1, Ljava/lang/ThreadGroup;

    .line 202
    .local v1, "gk":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    sget-object v2, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-string v3, "threadLocals"

    invoke-virtual {v2, v0, v3}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v2

    sput-wide v2, Ljdk/internal/misc/InnocuousThread;->THREAD_LOCALS:J

    .line 203
    sget-object v2, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-string v3, "inheritableThreadLocals"

    .line 204
    invoke-virtual {v2, v0, v3}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v2

    sput-wide v2, Ljdk/internal/misc/InnocuousThread;->INHERITABLE_THREAD_LOCALS:J

    .line 205
    sget-object v2, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-string v3, "inheritedAccessControlContext"

    .line 206
    invoke-virtual {v2, v0, v3}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v2

    sput-wide v2, Ljdk/internal/misc/InnocuousThread;->INHERITEDACCESSCONTROLCONTEXT:J

    .line 207
    sget-object v2, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-string v3, "contextClassLoader"

    .line 208
    invoke-virtual {v2, v0, v3}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v2

    sput-wide v2, Ljdk/internal/misc/InnocuousThread;->CONTEXTCLASSLOADER:J

    .line 210
    sget-object v2, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    const-string v3, "parent"

    invoke-virtual {v2, v1, v3}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v2

    .line 211
    .local v2, "gp":J
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v4

    .line 213
    .local v4, "group":Ljava/lang/ThreadGroup;
    :goto_5b
    if-eqz v4, :cond_6a

    .line 214
    sget-object v5, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    invoke-virtual {v5, v4, v2, v3}, Ljdk/internal/misc/Unsafe;->getReference(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/ThreadGroup;

    .line 215
    .local v5, "parent":Ljava/lang/ThreadGroup;
    if-nez v5, :cond_68

    .line 216
    goto :goto_6a

    .line 217
    :cond_68
    move-object v4, v5

    .line 218
    .end local v5    # "parent":Ljava/lang/ThreadGroup;
    goto :goto_5b

    .line 219
    :cond_6a
    :goto_6a
    move-object v5, v4

    .line 220
    .local v5, "root":Ljava/lang/ThreadGroup;
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v6

    if-nez v6, :cond_7b

    .line 221
    new-instance v6, Ljava/lang/ThreadGroup;

    const-string v7, "InnocuousThreadGroup"

    invoke-direct {v6, v5, v7}, Ljava/lang/ThreadGroup;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V

    sput-object v6, Ljdk/internal/misc/InnocuousThread;->INNOCUOUSTHREADGROUP:Ljava/lang/ThreadGroup;

    goto :goto_88

    .line 223
    :cond_7b
    new-instance v6, Ljdk/internal/misc/InnocuousThread$4;

    invoke-direct {v6, v5}, Ljdk/internal/misc/InnocuousThread$4;-><init>(Ljava/lang/ThreadGroup;)V

    invoke-static {v6}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/ThreadGroup;

    sput-object v6, Ljdk/internal/misc/InnocuousThread;->INNOCUOUSTHREADGROUP:Ljava/lang/ThreadGroup;
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_88} :catch_8a

    .line 233
    .end local v0    # "tk":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v1    # "gk":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "gp":J
    .end local v4    # "group":Ljava/lang/ThreadGroup;
    .end local v5    # "root":Ljava/lang/ThreadGroup;
    :goto_88
    nop

    .line 234
    return-void

    .line 231
    :catch_8a
    move-exception v0

    .line 232
    .local v0, "e":Ljava/lang/Exception;
    new-instance v1, Ljava/lang/Error;

    invoke-direct {v1, v0}, Ljava/lang/Error;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method private constructor blacklist <init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/lang/ClassLoader;)V
    .registers 14
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "target"    # Ljava/lang/Runnable;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "stackSize"    # J
    .param p6, "tccl"    # Ljava/lang/ClassLoader;

    .line 152
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    .end local p1    # "group":Ljava/lang/ThreadGroup;
    .end local p2    # "target":Ljava/lang/Runnable;
    .end local p3    # "name":Ljava/lang/String;
    .end local p4    # "stackSize":J
    .local v1, "group":Ljava/lang/ThreadGroup;
    .local v2, "target":Ljava/lang/Runnable;
    .local v3, "name":Ljava/lang/String;
    .local v4, "stackSize":J
    invoke-direct/range {v0 .. v6}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JZ)V

    .line 153
    sget-object p1, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    sget-wide p2, Ljdk/internal/misc/InnocuousThread;->INHERITEDACCESSCONTROLCONTEXT:J

    sget-object p4, Ljdk/internal/misc/InnocuousThread;->ACC:Ljava/security/AccessControlContext;

    invoke-virtual {p1, p0, p2, p3, p4}, Ljdk/internal/misc/Unsafe;->putReferenceRelease(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 154
    sget-object p1, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    sget-wide p2, Ljdk/internal/misc/InnocuousThread;->CONTEXTCLASSLOADER:J

    invoke-virtual {p1, p0, p2, p3, p6}, Ljdk/internal/misc/Unsafe;->putReferenceRelease(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 155
    return-void
.end method

.method private static blacklist createThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;
    .registers 13
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "stackSize"    # J
    .param p4, "loader"    # Ljava/lang/ClassLoader;
    .param p5, "priority"    # I

    .line 142
    new-instance v0, Ljdk/internal/misc/InnocuousThread;

    sget-object v1, Ljdk/internal/misc/InnocuousThread;->INNOCUOUSTHREADGROUP:Ljava/lang/ThreadGroup;

    move-object v3, p0

    move-object v2, p1

    move-wide v4, p2

    move-object v6, p4

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "stackSize":J
    .end local p4    # "loader":Ljava/lang/ClassLoader;
    .local v2, "target":Ljava/lang/Runnable;
    .local v3, "name":Ljava/lang/String;
    .local v4, "stackSize":J
    .local v6, "loader":Ljava/lang/ClassLoader;
    invoke-direct/range {v0 .. v6}, Ljdk/internal/misc/InnocuousThread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/lang/ClassLoader;)V

    .line 144
    .local v0, "t":Ljava/lang/Thread;
    if-ltz p5, :cond_10

    .line 145
    invoke-virtual {v0, p5}, Ljava/lang/Thread;->setPriority(I)V

    .line 147
    :cond_10
    return-object v0
.end method

.method private static blacklist newName()Ljava/lang/String;
    .registers 2

    .line 50
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InnocuousThread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljdk/internal/misc/InnocuousThread;->threadNumber:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newSystemThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2
    .param p0, "target"    # Ljava/lang/Runnable;

    .line 93
    invoke-static {}, Ljdk/internal/misc/InnocuousThread;->newName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Ljdk/internal/misc/InnocuousThread;->newSystemThread(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newSystemThread(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/Runnable;

    .line 100
    const/4 v0, -0x1

    invoke-static {p0, p1, v0}, Ljdk/internal/misc/InnocuousThread;->newSystemThread(Ljava/lang/String;Ljava/lang/Runnable;I)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newSystemThread(Ljava/lang/String;Ljava/lang/Runnable;I)Ljava/lang/Thread;
    .registers 10
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "priority"    # I

    .line 108
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    if-nez v0, :cond_11

    .line 109
    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move v6, p2

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "priority":I
    .local v1, "name":Ljava/lang/String;
    .local v2, "target":Ljava/lang/Runnable;
    .local v6, "priority":I
    invoke-static/range {v1 .. v6}, Ljdk/internal/misc/InnocuousThread;->createThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;

    move-result-object p0

    return-object p0

    .line 111
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "target":Ljava/lang/Runnable;
    .end local v6    # "priority":I
    .restart local p0    # "name":Ljava/lang/String;
    .restart local p1    # "target":Ljava/lang/Runnable;
    .restart local p2    # "priority":I
    :cond_11
    move-object v1, p0

    move-object v2, p1

    move v6, p2

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "priority":I
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "target":Ljava/lang/Runnable;
    .restart local v6    # "priority":I
    new-instance p0, Ljdk/internal/misc/InnocuousThread$2;

    invoke-direct {p0, v1, v2, v6}, Ljdk/internal/misc/InnocuousThread$2;-><init>(Ljava/lang/String;Ljava/lang/Runnable;I)V

    invoke-static {p0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Thread;

    return-object p0
.end method

.method public static blacklist newSystemThread(Ljava/lang/String;Ljava/lang/Runnable;JI)Ljava/lang/Thread;
    .registers 12
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "stackSize"    # J
    .param p4, "priority"    # I

    .line 127
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    if-nez v0, :cond_10

    .line 128
    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p2

    move v6, p4

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "stackSize":J
    .end local p4    # "priority":I
    .local v1, "name":Ljava/lang/String;
    .local v2, "target":Ljava/lang/Runnable;
    .local v3, "stackSize":J
    .local v6, "priority":I
    invoke-static/range {v1 .. v6}, Ljdk/internal/misc/InnocuousThread;->createThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;

    move-result-object p0

    return-object p0

    .line 130
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "target":Ljava/lang/Runnable;
    .end local v3    # "stackSize":J
    .end local v6    # "priority":I
    .restart local p0    # "name":Ljava/lang/String;
    .restart local p1    # "target":Ljava/lang/Runnable;
    .restart local p2    # "stackSize":J
    .restart local p4    # "priority":I
    :cond_10
    move-object v1, p0

    move-object v2, p1

    move v6, p4

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p4    # "priority":I
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "target":Ljava/lang/Runnable;
    .restart local v6    # "priority":I
    new-instance p0, Ljdk/internal/misc/InnocuousThread$3;

    invoke-direct {p0, v1, v2, v6}, Ljdk/internal/misc/InnocuousThread$3;-><init>(Ljava/lang/String;Ljava/lang/Runnable;I)V

    invoke-static {p0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Thread;

    return-object p0
.end method

.method public static blacklist newThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 2
    .param p0, "target"    # Ljava/lang/Runnable;

    .line 58
    invoke-static {}, Ljdk/internal/misc/InnocuousThread;->newName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Ljdk/internal/misc/InnocuousThread;->newThread(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newThread(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/Runnable;

    .line 66
    const/4 v0, -0x1

    invoke-static {p0, p1, v0}, Ljdk/internal/misc/InnocuousThread;->newThread(Ljava/lang/String;Ljava/lang/Runnable;I)Ljava/lang/Thread;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist newThread(Ljava/lang/String;Ljava/lang/Runnable;I)Ljava/lang/Thread;
    .registers 10
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "priority"    # I

    .line 74
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    if-nez v0, :cond_15

    .line 75
    nop

    .line 76
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    .line 75
    const-wide/16 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    move v6, p2

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "priority":I
    .local v1, "name":Ljava/lang/String;
    .local v2, "target":Ljava/lang/Runnable;
    .local v6, "priority":I
    invoke-static/range {v1 .. v6}, Ljdk/internal/misc/InnocuousThread;->createThread(Ljava/lang/String;Ljava/lang/Runnable;JLjava/lang/ClassLoader;I)Ljava/lang/Thread;

    move-result-object p0

    return-object p0

    .line 78
    .end local v1    # "name":Ljava/lang/String;
    .end local v2    # "target":Ljava/lang/Runnable;
    .end local v6    # "priority":I
    .restart local p0    # "name":Ljava/lang/String;
    .restart local p1    # "target":Ljava/lang/Runnable;
    .restart local p2    # "priority":I
    :cond_15
    move-object v1, p0

    move-object v2, p1

    move v6, p2

    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "priority":I
    .restart local v1    # "name":Ljava/lang/String;
    .restart local v2    # "target":Ljava/lang/Runnable;
    .restart local v6    # "priority":I
    new-instance p0, Ljdk/internal/misc/InnocuousThread$1;

    invoke-direct {p0, v1, v2, v6}, Ljdk/internal/misc/InnocuousThread$1;-><init>(Ljava/lang/String;Ljava/lang/Runnable;I)V

    invoke-static {p0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Thread;

    return-object p0
.end method


# virtual methods
.method public final blacklist eraseThreadLocals()V
    .registers 5

    .line 175
    sget-object v0, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljdk/internal/misc/InnocuousThread;->THREAD_LOCALS:J

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->putReference(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 176
    sget-object v0, Ljdk/internal/misc/InnocuousThread;->UNSAFE:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljdk/internal/misc/InnocuousThread;->INHERITABLE_THREAD_LOCALS:J

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->putReference(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 177
    return-void
.end method

.method public whitelist test-api run()V
    .registers 2

    .line 184
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne v0, p0, :cond_10

    iget-boolean v0, p0, Ljdk/internal/misc/InnocuousThread;->hasRun:Z

    if-nez v0, :cond_10

    .line 185
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljdk/internal/misc/InnocuousThread;->hasRun:Z

    .line 186
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    .line 188
    :cond_10
    return-void
.end method

.method public whitelist test-api setContextClassLoader(Ljava/lang/ClassLoader;)V
    .registers 4
    .param p1, "cl"    # Ljava/lang/ClassLoader;

    .line 165
    if-nez p1, :cond_7

    .line 166
    const/4 v0, 0x0

    invoke-super {p0, v0}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    .line 169
    return-void

    .line 168
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "setContextClassLoader"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 2
    .param p1, "x"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 160
    return-void
.end method
