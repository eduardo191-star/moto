.class public Ljava/lang/Thread;
.super Ljava/lang/Object;
.source "Thread.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/lang/Thread$UncaughtExceptionHandler;,
        Ljava/lang/Thread$State;,
        Ljava/lang/Thread$AllThreadsRecord;,
        Ljava/lang/Thread$Caches;,
        Ljava/lang/Thread$WeakClassKey;,
        Ljava/lang/Thread$Builder;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final greylist-max-o EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

.field public static final whitelist test-api MAX_PRIORITY:I = 0xa

.field public static final whitelist test-api MIN_PRIORITY:I = 0x1

.field private static final greylist-max-o NANOS_PER_MILLI:I = 0xf4240

.field public static final whitelist test-api NORM_PRIORITY:I = 0x5

.field static final blacklist NO_INHERIT_THREAD_LOCALS:I = 0x4

.field public static final blacklist OVERRIDDEN_THREAD_START_METHOD:J = 0x18f8482cL

.field static final blacklist PFN_INDEX_OFFSET:I = 0x14

.field private static final greylist-max-o SUBCLASS_IMPLEMENTATION_PERMISSION:Ljava/lang/RuntimePermission;

.field private static final blacklist cachedPriorityForNiceness:[B

.field private static volatile greylist-max-o defaultUncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private static greylist-max-o threadInitNumber:I

.field private static greylist threadSeqNumber:J

.field private static volatile greylist uncaughtExceptionPreHandler:Ljava/lang/Thread$UncaughtExceptionHandler;


# instance fields
.field volatile greylist-max-o blocker:Lsun/nio/ch/Interruptible;

.field private final greylist-max-o blockerLock:Ljava/lang/Object;

.field private blacklist cont:Ljdk/internal/vm/Continuation;

.field private blacklist container:Ljdk/internal/vm/ThreadContainer;
    .annotation runtime Ljdk/internal/vm/annotation/Stable;
    .end annotation
.end field

.field private greylist contextClassLoader:Ljava/lang/ClassLoader;

.field private greylist daemon:Z

.field private volatile greylist-max-o eetop:J

.field private greylist group:Ljava/lang/ThreadGroup;

.field private volatile blacklist headStackableScopes:Ljdk/internal/vm/StackableScope;

.field greylist inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

.field private greylist inheritedAccessControlContext:Ljava/security/AccessControlContext;

.field private final greylist lock:Ljava/lang/Object;

.field private volatile greylist name:Ljava/lang/String;

.field private volatile greylist nativePeer:J

.field private volatile blacklist niceness:I

.field volatile greylist parkBlocker:Ljava/lang/Object;

.field private greylist priority:I

.field private greylist-max-o single_step:Z

.field private final greylist-max-o stackSize:J

.field greylist-max-o started:Z

.field private greylist-max-o stillborn:Z

.field private blacklist systemDaemon:Z

.field private greylist target:Ljava/lang/Runnable;

.field greylist-max-o threadLocalRandomProbe:I

.field greylist-max-o threadLocalRandomSecondarySeed:I

.field greylist-max-o threadLocalRandomSeed:J

.field greylist threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

.field private final greylist-max-o tid:J

.field private volatile greylist-max-o uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

.field private blacklist unparkedBeforeStart:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 174
    nop

    .line 224
    const/16 v0, 0x28

    new-array v0, v0, [B

    sput-object v0, Ljava/lang/Thread;->cachedPriorityForNiceness:[B

    .line 2776
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/StackTraceElement;

    sput-object v0, Ljava/lang/Thread;->EMPTY_STACK_TRACE:[Ljava/lang/StackTraceElement;

    .line 2918
    new-instance v0, Ljava/lang/RuntimePermission;

    const-string v1, "enableContextClassLoaderOverride"

    invoke-direct {v0, v1}, Ljava/lang/RuntimePermission;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljava/lang/Thread;->SUBCLASS_IMPLEMENTATION_PERMISSION:Ljava/lang/RuntimePermission;

    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 9

    .line 1016
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->nextThreadNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1017
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/Runnable;)V
    .registers 10
    .param p1, "target"    # Ljava/lang/Runnable;

    .line 1032
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->nextThreadNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v6, 0x0

    const/4 v3, 0x0

    move-object v2, p0

    move-object v4, p1

    .end local p1    # "target":Ljava/lang/Runnable;
    .local v4, "target":Ljava/lang/Runnable;
    invoke-direct/range {v2 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1033
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 9
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "name"    # Ljava/lang/String;

    .line 1155
    const/4 v1, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "name":Ljava/lang/String;
    .local v2, "target":Ljava/lang/Runnable;
    .local v3, "name":Ljava/lang/String;
    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1156
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/Runnable;Ljava/security/AccessControlContext;)V
    .registers 13
    .param p1, "target"    # Ljava/lang/Runnable;
    .param p2, "acc"    # Ljava/security/AccessControlContext;

    .line 1041
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->nextThreadNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x0

    move-object v2, p0

    move-object v4, p1

    move-object v8, p2

    .end local p1    # "target":Ljava/lang/Runnable;
    .end local p2    # "acc":Ljava/security/AccessControlContext;
    .local v4, "target":Ljava/lang/Runnable;
    .local v8, "acc":Ljava/security/AccessControlContext;
    invoke-direct/range {v2 .. v9}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/security/AccessControlContext;Z)V

    .line 1042
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/String;)V
    .registers 8
    .param p1, "name"    # Ljava/lang/String;

    .line 1080
    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v1, 0x0

    move-object v0, p0

    move-object v3, p1

    .end local p1    # "name":Ljava/lang/String;
    .local v3, "name":Ljava/lang/String;
    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1081
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/String;IZ)V
    .registers 7
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "characteristics"    # I
    .param p3, "bound"    # Z

    .line 948
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/lang/Thread;->daemon:Z

    .line 238
    iput-boolean v0, p0, Ljava/lang/Thread;->stillborn:Z

    .line 269
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/lang/Thread;->threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 275
    iput-object v1, p0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 313
    iput-boolean v0, p0, Ljava/lang/Thread;->systemDaemon:Z

    .line 333
    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z

    .line 349
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/Thread;->blockerLock:Ljava/lang/Object;

    .line 951
    invoke-static {}, Ljava/lang/Thread;->nextThreadID()J

    move-result-wide v0

    iput-wide v0, p0, Ljava/lang/Thread;->tid:J

    .line 952
    if-eqz p1, :cond_29

    move-object v0, p1

    goto :goto_2b

    :cond_29
    const-string v0, ""

    :goto_2b
    iput-object v0, p0, Ljava/lang/Thread;->name:Ljava/lang/String;

    .line 955
    invoke-static {}, Ljava/security/AccessController;->getContext()Ljava/security/AccessControlContext;

    move-result-object v0

    iput-object v0, p0, Ljava/lang/Thread;->inheritedAccessControlContext:Ljava/security/AccessControlContext;

    .line 958
    and-int/lit8 v0, p2, 0x4

    if-nez v0, :cond_52

    .line 959
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 960
    .local v0, "parent":Ljava/lang/Thread;
    iget-object v1, v0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 961
    .local v1, "parentMap":Ljava/lang/ThreadLocal$ThreadLocalMap;
    if-eqz v1, :cond_4b

    invoke-virtual {v1}, Ljava/lang/ThreadLocal$ThreadLocalMap;->size()I

    move-result v2

    if-lez v2, :cond_4b

    .line 962
    invoke-static {v1}, Ljava/lang/ThreadLocal;->createInheritedMap(Ljava/lang/ThreadLocal$ThreadLocalMap;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v2

    iput-object v2, p0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 964
    :cond_4b
    invoke-static {v0}, Ljava/lang/Thread;->contextClassLoader(Ljava/lang/Thread;)Ljava/lang/ClassLoader;

    move-result-object v2

    iput-object v2, p0, Ljava/lang/Thread;->contextClassLoader:Ljava/lang/ClassLoader;

    .line 965
    .end local v0    # "parent":Ljava/lang/Thread;
    .end local v1    # "parentMap":Ljava/lang/ThreadLocal$ThreadLocalMap;
    goto :goto_58

    .line 967
    :cond_52
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iput-object v0, p0, Ljava/lang/Thread;->contextClassLoader:Ljava/lang/ClassLoader;

    .line 984
    :goto_58
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ljava/lang/Thread;->stackSize:J

    .line 985
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;)V
    .registers 11
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "target"    # Ljava/lang/Runnable;

    .line 1068
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->nextThreadNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-wide/16 v6, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    .end local p1    # "group":Ljava/lang/ThreadGroup;
    .end local p2    # "target":Ljava/lang/Runnable;
    .local v3, "group":Ljava/lang/ThreadGroup;
    .local v4, "target":Ljava/lang/Runnable;
    invoke-direct/range {v2 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1069
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 10
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "target"    # Ljava/lang/Runnable;
    .param p3, "name"    # Ljava/lang/String;

    .line 1203
    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    .end local p1    # "group":Ljava/lang/ThreadGroup;
    .end local p2    # "target":Ljava/lang/Runnable;
    .end local p3    # "name":Ljava/lang/String;
    .local v1, "group":Ljava/lang/ThreadGroup;
    .local v2, "target":Ljava/lang/Runnable;
    .local v3, "name":Ljava/lang/String;
    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1204
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V
    .registers 14
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "target"    # Ljava/lang/Runnable;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "stackSize"    # J

    .line 1282
    const/4 v6, 0x0

    const/4 v7, 0x1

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
    invoke-direct/range {v0 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/security/AccessControlContext;Z)V

    .line 1283
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/security/AccessControlContext;Z)V
    .registers 11
    .param p1, "g"    # Ljava/lang/ThreadGroup;
    .param p2, "target"    # Ljava/lang/Runnable;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "stackSize"    # J
    .param p6, "acc"    # Ljava/security/AccessControlContext;
    .param p7, "inheritThreadLocals"    # Z

    .line 817
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/lang/Thread;->daemon:Z

    .line 238
    iput-boolean v0, p0, Ljava/lang/Thread;->stillborn:Z

    .line 269
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/lang/Thread;->threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 275
    iput-object v1, p0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 313
    iput-boolean v0, p0, Ljava/lang/Thread;->systemDaemon:Z

    .line 333
    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z

    .line 349
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/Thread;->blockerLock:Ljava/lang/Object;

    .line 818
    if-eqz p3, :cond_52

    .line 822
    iput-object p3, p0, Ljava/lang/Thread;->name:Ljava/lang/String;

    .line 824
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 827
    .local v0, "parent":Ljava/lang/Thread;
    if-nez p1, :cond_2d

    .line 842
    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object p1

    .line 863
    :cond_2d
    invoke-virtual {p1}, Ljava/lang/ThreadGroup;->addUnstarted()V

    .line 865
    iput-object p1, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    .line 866
    invoke-virtual {v0}, Ljava/lang/Thread;->isDaemon()Z

    move-result v1

    iput-boolean v1, p0, Ljava/lang/Thread;->daemon:Z

    .line 867
    iget v1, v0, Ljava/lang/Thread;->priority:I

    iput v1, p0, Ljava/lang/Thread;->priority:I

    .line 870
    iget v1, p0, Ljava/lang/Thread;->priority:I

    invoke-static {v1}, Ljava/lang/Thread;->nicenessForPriority(I)I

    move-result v1

    iput v1, p0, Ljava/lang/Thread;->niceness:I

    .line 881
    iput-object p2, p0, Ljava/lang/Thread;->target:Ljava/lang/Runnable;

    .line 889
    invoke-direct {p0, v0, p7}, Ljava/lang/Thread;->init2(Ljava/lang/Thread;Z)V

    .line 892
    iput-wide p4, p0, Ljava/lang/Thread;->stackSize:J

    .line 895
    invoke-static {}, Ljava/lang/Thread;->nextThreadID()J

    move-result-wide v1

    iput-wide v1, p0, Ljava/lang/Thread;->tid:J

    .line 896
    return-void

    .line 819
    .end local v0    # "parent":Ljava/lang/Thread;
    :cond_52
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "name cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JZ)V
    .registers 15
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "target"    # Ljava/lang/Runnable;
    .param p3, "name"    # Ljava/lang/String;
    .param p4, "stackSize"    # J
    .param p6, "inheritThreadLocals"    # Z

    .line 1338
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-wide v4, p4

    move v7, p6

    .end local p1    # "group":Ljava/lang/ThreadGroup;
    .end local p2    # "target":Ljava/lang/Runnable;
    .end local p3    # "name":Ljava/lang/String;
    .end local p4    # "stackSize":J
    .end local p6    # "inheritThreadLocals":Z
    .local v1, "group":Ljava/lang/ThreadGroup;
    .local v2, "target":Ljava/lang/Runnable;
    .local v3, "name":Ljava/lang/String;
    .local v4, "stackSize":J
    .local v7, "inheritThreadLocals":Z
    invoke-direct/range {v0 .. v7}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/security/AccessControlContext;Z)V

    .line 1339
    return-void
.end method

.method public constructor whitelist test-api <init>(Ljava/lang/ThreadGroup;Ljava/lang/String;)V
    .registers 9
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "name"    # Ljava/lang/String;

    .line 1104
    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    .end local p1    # "group":Ljava/lang/ThreadGroup;
    .end local p2    # "name":Ljava/lang/String;
    .local v1, "group":Ljava/lang/ThreadGroup;
    .local v3, "name":Ljava/lang/String;
    invoke-direct/range {v0 .. v5}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;J)V

    .line 1105
    return-void
.end method

.method constructor blacklist <init>(Ljava/lang/ThreadGroup;Ljava/lang/String;ILjava/lang/Runnable;JLjava/security/AccessControlContext;)V
    .registers 17
    .param p1, "g"    # Ljava/lang/ThreadGroup;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "characteristics"    # I
    .param p4, "task"    # Ljava/lang/Runnable;
    .param p5, "stackSize"    # J
    .param p7, "acc"    # Ljava/security/AccessControlContext;

    .line 914
    and-int/lit8 v0, p3, 0x4

    if-nez v0, :cond_7

    const/4 v0, 0x1

    :goto_5
    move v8, v0

    goto :goto_9

    :cond_7
    const/4 v0, 0x0

    goto :goto_5

    :goto_9
    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v3, p4

    move-wide v5, p5

    move-object/from16 v7, p7

    invoke-direct/range {v1 .. v8}, Ljava/lang/Thread;-><init>(Ljava/lang/ThreadGroup;Ljava/lang/Runnable;Ljava/lang/String;JLjava/security/AccessControlContext;Z)V

    .line 916
    return-void
.end method

.method constructor greylist-max-r <init>(Ljava/lang/ThreadGroup;Ljava/lang/String;IZ)V
    .registers 7
    .param p1, "group"    # Ljava/lang/ThreadGroup;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "priority"    # I
    .param p4, "daemon"    # Z

    .line 1109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 188
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    .line 231
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/lang/Thread;->daemon:Z

    .line 238
    iput-boolean v0, p0, Ljava/lang/Thread;->stillborn:Z

    .line 269
    const/4 v1, 0x0

    iput-object v1, p0, Ljava/lang/Thread;->threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 275
    iput-object v1, p0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 313
    iput-boolean v0, p0, Ljava/lang/Thread;->systemDaemon:Z

    .line 333
    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z

    .line 349
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/lang/Thread;->blockerLock:Ljava/lang/Object;

    .line 1110
    iput-object p1, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    .line 1111
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->addUnstarted()V

    .line 1113
    if-nez p2, :cond_3d

    .line 1114
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->nextThreadNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1120
    :cond_3d
    iput-object p2, p0, Ljava/lang/Thread;->name:Ljava/lang/String;

    .line 1122
    iput p3, p0, Ljava/lang/Thread;->priority:I

    .line 1123
    invoke-static {p3}, Ljava/lang/Thread;->nicenessForPriority(I)I

    move-result v0

    iput v0, p0, Ljava/lang/Thread;->niceness:I

    .line 1124
    iput-boolean p4, p0, Ljava/lang/Thread;->daemon:Z

    .line 1125
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/lang/Thread;->init2(Ljava/lang/Thread;Z)V

    .line 1126
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljava/lang/Thread;->stackSize:J

    .line 1127
    invoke-static {}, Ljava/lang/Thread;->nextThreadID()J

    move-result-wide v0

    iput-wide v0, p0, Ljava/lang/Thread;->tid:J

    .line 1128
    return-void
.end method

.method public static whitelist test-api activeCount()I
    .registers 1

    .line 2115
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v0

    return v0
.end method

.method private static blacklist afterSleep(Ljdk/internal/event/ThreadSleepEvent;)V
    .registers 2
    .param p0, "event"    # Ljdk/internal/event/ThreadSleepEvent;

    .line 753
    if-eqz p0, :cond_7

    .line 755
    :try_start_2
    invoke-virtual {p0}, Ljdk/internal/event/Event;->commit()V
    :try_end_5
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2 .. :try_end_5} :catch_6

    .line 758
    goto :goto_7

    .line 756
    :catch_6
    move-exception v0

    .line 760
    :cond_7
    :goto_7
    return-void
.end method

.method private static greylist-max-o auditSubclass(Ljava/lang/Class;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 2962
    .local p0, "subcl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    new-instance v0, Ljava/lang/Thread$1;

    invoke-direct {v0, p0}, Ljava/lang/Thread$1;-><init>(Ljava/lang/Class;)V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 2985
    .local v0, "result":Ljava/lang/Boolean;
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method private static blacklist beforeSleep(J)Ljdk/internal/event/ThreadSleepEvent;
    .registers 4
    .param p0, "nanos"    # J

    .line 736
    const/4 v0, 0x0

    .line 737
    .local v0, "event":Ljdk/internal/event/ThreadSleepEvent;
    invoke-static {}, Ljdk/internal/event/ThreadSleepEvent;->isTurnedOn()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 739
    :try_start_7
    new-instance v1, Ljdk/internal/event/ThreadSleepEvent;

    invoke-direct {v1}, Ljdk/internal/event/ThreadSleepEvent;-><init>()V

    move-object v0, v1

    .line 740
    iput-wide p0, v0, Ljdk/internal/event/ThreadSleepEvent;->time:J

    .line 741
    invoke-virtual {v0}, Ljdk/internal/event/Event;->begin()V
    :try_end_12
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_12} :catch_13

    .line 744
    goto :goto_15

    .line 742
    :catch_13
    move-exception v1

    .line 743
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    const/4 v0, 0x0

    .line 746
    .end local v1    # "e":Ljava/lang/OutOfMemoryError;
    :cond_15
    :goto_15
    return-object v0
.end method

.method private blacklist cachingPriorityForNiceness(I)I
    .registers 7
    .param p1, "n"    # I

    .line 2004
    sget-object v0, Ljava/lang/Thread;->cachedPriorityForNiceness:[B

    .line 2005
    .local v0, "pfn":[B
    sget-object v1, Ljava/lang/Thread;->cachedPriorityForNiceness:[B

    add-int/lit8 v2, p1, 0x14

    aget-byte v1, v1, v2

    .line 2006
    .local v1, "p":I
    if-nez v1, :cond_15

    .line 2007
    invoke-static {p1}, Ljava/lang/Thread;->priorityForNiceness(I)I

    move-result v1

    .line 2009
    sget-object v2, Ljava/lang/Thread;->cachedPriorityForNiceness:[B

    add-int/lit8 v3, p1, 0x14

    int-to-byte v4, v1

    aput-byte v4, v2, v3

    .line 2011
    :cond_15
    return v1
.end method

.method static blacklist clearCarrierInterrupt()V
    .registers 0

    .line 1788
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 1789
    return-void
.end method

.method private static blacklist contextClassLoader(Ljava/lang/Thread;)Ljava/lang/ClassLoader;
    .registers 3
    .param p0, "parent"    # Ljava/lang/Thread;

    .line 932
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v0

    .line 933
    .local v0, "sm":Ljava/lang/SecurityManager;
    if-eqz v0, :cond_10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Thread;->isCCLOverridden(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_11

    :cond_10
    goto :goto_14

    .line 937
    :cond_11
    iget-object v1, p0, Ljava/lang/Thread;->contextClassLoader:Ljava/lang/ClassLoader;

    return-object v1

    .line 934
    :goto_14
    invoke-virtual {p0}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    return-object v1
.end method

.method static native blacklist currentCarrierThread()Ljava/lang/Thread;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static native whitelist test-api currentThread()Ljava/lang/Thread;
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static whitelist test-api dumpStack()V
    .registers 2

    .line 2349
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "Stack trace"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 2350
    return-void
.end method

.method public static whitelist test-api enumerate([Ljava/lang/Thread;)I
    .registers 2
    .param p0, "tarray"    # [Ljava/lang/Thread;

    .line 2145
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    move-result v0

    return v0
.end method

.method private greylist-max-o exit()V
    .registers 3

    .line 1594
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 1595
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadGroup;->threadTerminated(Ljava/lang/Thread;)V

    .line 1596
    iput-object v1, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    .line 1599
    :cond_c
    iput-object v1, p0, Ljava/lang/Thread;->target:Ljava/lang/Runnable;

    .line 1601
    invoke-virtual {p0}, Ljava/lang/Thread;->clearReferences()V

    .line 1602
    return-void
.end method

.method static blacklist genThreadName()Ljava/lang/String;
    .registers 2

    .line 1005
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Thread-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->nextThreadNum()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static whitelist test-api getAllStackTraces()Ljava/util/Map;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Thread;",
            "[",
            "Ljava/lang/StackTraceElement;",
            ">;"
        }
    .end annotation

    .line 2903
    invoke-static {}, Ljava/lang/Thread;->getAllThreadsInternal()Ljava/lang/Thread$AllThreadsRecord;

    move-result-object v0

    .line 2904
    .local v0, "r":Ljava/lang/Thread$AllThreadsRecord;
    invoke-static {v0}, Ljava/lang/Thread$AllThreadsRecord;->-$$Nest$fgetcount(Ljava/lang/Thread$AllThreadsRecord;)I

    move-result v1

    .line 2905
    .local v1, "count":I
    invoke-static {v0}, Ljava/lang/Thread$AllThreadsRecord;->-$$Nest$fgetthreads(Ljava/lang/Thread$AllThreadsRecord;)[Ljava/lang/Thread;

    move-result-object v2

    .line 2908
    .local v2, "threads":[Ljava/lang/Thread;
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 2909
    .local v3, "m":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/Thread;[Ljava/lang/StackTraceElement;>;"
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_12
    if-ge v4, v1, :cond_22

    .line 2910
    aget-object v5, v2, v4

    invoke-virtual {v5}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v5

    .line 2911
    .local v5, "stackTrace":[Ljava/lang/StackTraceElement;
    aget-object v6, v2, v4

    invoke-interface {v3, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2909
    .end local v5    # "stackTrace":[Ljava/lang/StackTraceElement;
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    :cond_22
    nop

    .line 2914
    .end local v4    # "i":I
    return-object v3
.end method

.method static blacklist getAllThreads()[Ljava/lang/Thread;
    .registers 5

    .line 2994
    invoke-static {}, Ljava/lang/Thread;->getAllThreadsInternal()Ljava/lang/Thread$AllThreadsRecord;

    move-result-object v0

    .line 2995
    .local v0, "r":Ljava/lang/Thread$AllThreadsRecord;
    invoke-static {v0}, Ljava/lang/Thread$AllThreadsRecord;->-$$Nest$fgetcount(Ljava/lang/Thread$AllThreadsRecord;)I

    move-result v1

    .line 2996
    .local v1, "count":I
    new-array v2, v1, [Ljava/lang/Thread;

    .line 2997
    .local v2, "threads":[Ljava/lang/Thread;
    invoke-static {v0}, Ljava/lang/Thread$AllThreadsRecord;->-$$Nest$fgetthreads(Ljava/lang/Thread$AllThreadsRecord;)[Ljava/lang/Thread;

    move-result-object v3

    const/4 v4, 0x0

    invoke-static {v3, v4, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2998
    return-object v2
.end method

.method private static blacklist getAllThreadsInternal()Ljava/lang/Thread$AllThreadsRecord;
    .registers 4

    .line 3008
    sget-object v0, Ljava/lang/ThreadGroup;->systemThreadGroup:Ljava/lang/ThreadGroup;

    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->activeCount()I

    move-result v0

    .line 3009
    .local v0, "count":I
    div-int/lit8 v1, v0, 0x2

    add-int/2addr v1, v0

    new-array v1, v1, [Ljava/lang/Thread;

    .line 3012
    .local v1, "threads":[Ljava/lang/Thread;
    sget-object v2, Ljava/lang/ThreadGroup;->systemThreadGroup:Ljava/lang/ThreadGroup;

    invoke-virtual {v2, v1}, Ljava/lang/ThreadGroup;->enumerate([Ljava/lang/Thread;)I

    move-result v0

    .line 3013
    new-instance v2, Ljava/lang/Thread$AllThreadsRecord;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v0, v3}, Ljava/lang/Thread$AllThreadsRecord;-><init>([Ljava/lang/Thread;ILjava/lang/Thread-IA;)V

    return-object v2
.end method

.method public static blacklist getCurrentVirtualThreadContext()Ldalvik/system/VirtualThreadContext;
    .registers 2
    .annotation build Ldalvik/annotation/optimization/NeverInline;
    .end annotation

    .line 419
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 420
    .local v0, "t":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->getVirtualThreadContext()Ldalvik/system/VirtualThreadContext;

    move-result-object v1

    return-object v1
.end method

.method public static whitelist test-api getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    .registers 1

    .line 3284
    sget-object v0, Ljava/lang/Thread;->defaultUncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object v0
.end method

.method public static greylist test-api getUncaughtExceptionPreHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    .registers 1

    .line 3317
    sget-object v0, Ljava/lang/Thread;->uncaughtExceptionPreHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    return-object v0
.end method

.method public static native whitelist test-api holdsLock(Ljava/lang/Object;)Z
.end method

.method private blacklist init2(Ljava/lang/Thread;Z)V
    .registers 4
    .param p1, "parent"    # Ljava/lang/Thread;
    .param p2, "inheritThreadLocals"    # Z

    .line 1132
    invoke-virtual {p1}, Ljava/lang/Thread;->getContextClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    iput-object v0, p0, Ljava/lang/Thread;->contextClassLoader:Ljava/lang/ClassLoader;

    .line 1133
    invoke-static {}, Ljava/security/AccessController;->getContext()Ljava/security/AccessControlContext;

    move-result-object v0

    iput-object v0, p0, Ljava/lang/Thread;->inheritedAccessControlContext:Ljava/security/AccessControlContext;

    .line 1134
    if-eqz p2, :cond_1a

    iget-object v0, p1, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    if-eqz v0, :cond_1a

    .line 1135
    iget-object v0, p1, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 1136
    invoke-static {v0}, Ljava/lang/ThreadLocal;->createInheritedMap(Ljava/lang/ThreadLocal$ThreadLocalMap;)Ljava/lang/ThreadLocal$ThreadLocalMap;

    move-result-object v0

    iput-object v0, p0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 1138
    :cond_1a
    return-void
.end method

.method private native blacklist interrupt0()V
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static native whitelist test-api interrupted()Z
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private static greylist-max-o isCCLOverridden(Ljava/lang/Class;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class<",
            "*>;)Z"
        }
    .end annotation

    .line 2941
    .local p0, "cl":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const-class v0, Ljava/lang/Thread;

    if-ne p0, v0, :cond_6

    .line 2942
    const/4 v0, 0x0

    return v0

    .line 2944
    :cond_6
    sget-object v0, Ljava/lang/Thread$Caches;->subclassAuditsQueue:Ljava/lang/ref/ReferenceQueue;

    sget-object v1, Ljava/lang/Thread$Caches;->subclassAudits:Ljava/util/concurrent/ConcurrentMap;

    invoke-static {v0, v1}, Ljava/lang/Thread;->processQueue(Ljava/lang/ref/ReferenceQueue;Ljava/util/concurrent/ConcurrentMap;)V

    .line 2945
    new-instance v0, Ljava/lang/Thread$WeakClassKey;

    sget-object v1, Ljava/lang/Thread$Caches;->subclassAuditsQueue:Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread$WeakClassKey;-><init>(Ljava/lang/Class;Ljava/lang/ref/ReferenceQueue;)V

    .line 2946
    .local v0, "key":Ljava/lang/Thread$WeakClassKey;
    sget-object v1, Ljava/lang/Thread$Caches;->subclassAudits:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 2947
    .local v1, "result":Ljava/lang/Boolean;
    if-nez v1, :cond_2b

    .line 2948
    invoke-static {p0}, Ljava/lang/Thread;->auditSubclass(Ljava/lang/Class;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 2949
    sget-object v2, Ljava/lang/Thread$Caches;->subclassAudits:Ljava/util/concurrent/ConcurrentMap;

    invoke-interface {v2, v0, v1}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2952
    :cond_2b
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    return v2
.end method

.method private static native greylist-max-o nativeCreate(Ljava/lang/Thread;JZ)V
.end method

.method private native greylist-max-o nativeGetStatus(Z)I
.end method

.method private static declared-synchronized greylist-max-o nextThreadID()J
    .registers 5

    const-class v0, Ljava/lang/Thread;

    monitor-enter v0

    .line 308
    :try_start_3
    sget-wide v1, Ljava/lang/Thread;->threadSeqNumber:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    sput-wide v1, Ljava/lang/Thread;->threadSeqNumber:J
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_c

    monitor-exit v0

    return-wide v1

    :catchall_c
    move-exception v1

    :try_start_d
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_d .. :try_end_e} :catchall_c

    throw v1
.end method

.method private static declared-synchronized greylist-max-o nextThreadNum()I
    .registers 3

    const-class v0, Ljava/lang/Thread;

    monitor-enter v0

    .line 264
    :try_start_3
    sget v1, Ljava/lang/Thread;->threadInitNumber:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Ljava/lang/Thread;->threadInitNumber:I
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v1
.end method

.method public static native blacklist nicenessForPriority(I)I
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method public static blacklist ofPlatform()Ljava/lang/Thread$Builder$OfPlatform;
    .registers 1

    .line 2470
    new-instance v0, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;

    invoke-direct {v0}, Ljava/lang/ThreadBuilders$PlatformThreadBuilder;-><init>()V

    return-object v0
.end method

.method public static blacklist ofVirtual()Ljava/lang/Thread$Builder$OfVirtual;
    .registers 1

    .line 2490
    new-instance v0, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;

    invoke-direct {v0}, Ljava/lang/ThreadBuilders$VirtualThreadBuilder;-><init>()V

    return-object v0
.end method

.method public static whitelist test-api onSpinWait()V
    .registers 0

    .line 799
    return-void
.end method

.method public static blacklist parkVirtual()V
    .registers 3

    .line 399
    invoke-static {}, Ljava/lang/Thread;->getCurrentVirtualThreadContext()Ldalvik/system/VirtualThreadContext;

    move-result-object v0

    .line 400
    .local v0, "context":Ldalvik/system/VirtualThreadContext;
    new-instance v1, Ldalvik/system/VirtualThreadParkedStates;

    invoke-direct {v1}, Ldalvik/system/VirtualThreadParkedStates;-><init>()V

    .line 402
    .local v1, "parkedStates":Ldalvik/system/VirtualThreadParkedStates;
    sget-object v2, Ldalvik/system/VirtualThreadParkingError;->INSTANCE:Ldalvik/system/VirtualThreadParkingError;

    .line 403
    .local v2, "error":Ldalvik/system/VirtualThreadParkingError;
    invoke-static {v0, v1, v2}, Ljava/lang/Thread;->parkVirtualInternal(Ldalvik/system/VirtualThreadContext;Ldalvik/system/VirtualThreadParkedStates;Ldalvik/system/VirtualThreadParkingError;)V

    .line 406
    invoke-virtual {v0}, Ldalvik/system/VirtualThreadContext;->parkOnCarrierThreadIfPinned()V

    .line 407
    return-void
.end method

.method private static native blacklist parkVirtualInternal(Ldalvik/system/VirtualThreadContext;Ldalvik/system/VirtualThreadParkedStates;Ldalvik/system/VirtualThreadParkingError;)V
.end method

.method public static native blacklist priorityForNiceness(I)I
    .annotation build Ldalvik/annotation/optimization/CriticalNative;
    .end annotation
.end method

.method static greylist-max-o processQueue(Ljava/lang/ref/ReferenceQueue;Ljava/util/concurrent/ConcurrentMap;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/ref/ReferenceQueue<",
            "Ljava/lang/Class<",
            "*>;>;",
            "Ljava/util/concurrent/ConcurrentMap<",
            "+",
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Class<",
            "*>;>;*>;)V"
        }
    .end annotation

    .line 3427
    .local p0, "queue":Ljava/lang/ref/ReferenceQueue;, "Ljava/lang/ref/ReferenceQueue<Ljava/lang/Class<*>;>;"
    .local p1, "map":Ljava/util/concurrent/ConcurrentMap;, "Ljava/util/concurrent/ConcurrentMap<+Ljava/lang/ref/WeakReference<Ljava/lang/Class<*>;>;*>;"
    nop

    :goto_1
    invoke-virtual {p0}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v0

    move-object v1, v0

    .local v1, "ref":Ljava/lang/ref/Reference;, "Ljava/lang/ref/Reference<+Ljava/lang/Class<*>;>;"
    if-eqz v0, :cond_c

    .line 3428
    invoke-interface {p1, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 3430
    :cond_c
    return-void
.end method

.method private static native blacklist setCurrentThreadNative(Ljava/lang/Thread;)V
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static whitelist test-api setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 1
    .param p0, "eh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3272
    sput-object p0, Ljava/lang/Thread;->defaultUncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3273
    return-void
.end method

.method static blacklist setHeadStackableScope(Ljdk/internal/vm/StackableScope;)V
    .registers 2
    .param p0, "scope"    # Ljdk/internal/vm/StackableScope;

    .line 3566
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object p0, v0, Ljava/lang/Thread;->headStackableScopes:Ljdk/internal/vm/StackableScope;

    .line 3567
    return-void
.end method

.method private native blacklist setNativeName(Ljava/lang/String;)V
.end method

.method private native blacklist setNiceness0(I)I
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method private native blacklist setPriority0(II)V
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static greylist-max-o test-api setUncaughtExceptionPreHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 1
    .param p0, "eh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3303
    sput-object p0, Ljava/lang/Thread;->uncaughtExceptionPreHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3304
    return-void
.end method

.method public static whitelist test-api sleep(J)V
    .registers 3
    .param p0, "millis"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 572
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Ljava/lang/Thread;->sleep(JI)V

    .line 573
    return-void
.end method

.method public static whitelist test-api sleep(JI)V
    .registers 7
    .param p0, "millis"    # J
    .param p2, "nanos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 615
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-ltz v2, :cond_75

    .line 618
    if-ltz p2, :cond_5e

    .line 621
    const v2, 0xf423f

    if-gt p2, v2, :cond_47

    .line 639
    cmp-long v0, p0, v0

    if-nez v0, :cond_20

    if-nez p2, :cond_20

    .line 641
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 644
    return-void

    .line 642
    :cond_1a
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0

    .line 648
    :cond_20
    const-wide v0, 0x8637bd05af5L

    cmp-long v0, p0, v0

    if-ltz v0, :cond_2f

    .line 650
    const-wide v0, 0x7fffffffffffffffL

    .local v0, "totalNanos":J
    goto :goto_35

    .line 652
    .end local v0    # "totalNanos":J
    :cond_2f
    const-wide/32 v0, 0xf4240

    mul-long/2addr v0, p0

    int-to-long v2, p2

    add-long/2addr v0, v2

    .line 656
    .restart local v0    # "totalNanos":J
    :goto_35
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    instance-of v3, v2, Ljava/lang/VirtualThread;

    if-eqz v3, :cond_43

    check-cast v2, Ljava/lang/VirtualThread;

    .line 657
    .local v2, "vthread":Ljava/lang/VirtualThread;
    invoke-virtual {v2, v0, v1}, Ljava/lang/VirtualThread;->sleepNanos(J)V

    goto :goto_46

    .line 659
    .end local v2    # "vthread":Ljava/lang/VirtualThread;
    :cond_43
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep0(J)V

    .line 661
    :goto_46
    return-void

    .line 622
    .end local v0    # "totalNanos":J
    :cond_47
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nanos > 999999: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 619
    :cond_5e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nanos < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 616
    :cond_75
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "millis < 0: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static native greylist-max-o sleep(Ljava/lang/Object;JI)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method public static blacklist sleep(Ljava/time/Duration;)V
    .registers 6
    .param p0, "duration"    # Ljava/time/Duration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 703
    sget-object v0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/TimeUnit;->convert(Ljava/time/Duration;)J

    move-result-wide v0

    .line 704
    .local v0, "nanos":J
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gez v4, :cond_d

    .line 705
    return-void

    .line 711
    :cond_d
    cmp-long v2, v0, v2

    if-nez v2, :cond_1e

    .line 713
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v2

    if-nez v2, :cond_18

    .line 716
    return-void

    .line 714
    :cond_18
    new-instance v2, Ljava/lang/InterruptedException;

    invoke-direct {v2}, Ljava/lang/InterruptedException;-><init>()V

    throw v2

    .line 719
    :cond_1e
    invoke-static {v0, v1}, Ljava/lang/Thread;->beforeSleep(J)Ljdk/internal/event/ThreadSleepEvent;

    move-result-object v2

    .line 721
    .local v2, "event":Ljdk/internal/event/ThreadSleepEvent;
    :try_start_22
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    instance-of v4, v3, Ljava/lang/VirtualThread;

    if-eqz v4, :cond_32

    check-cast v3, Ljava/lang/VirtualThread;

    .line 722
    .local v3, "vthread":Ljava/lang/VirtualThread;
    invoke-virtual {v3, v0, v1}, Ljava/lang/VirtualThread;->sleepNanos(J)V

    goto :goto_35

    .line 727
    .end local v3    # "vthread":Ljava/lang/VirtualThread;
    :catchall_30
    move-exception v3

    goto :goto_3a

    .line 724
    :cond_32
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep0(J)V
    :try_end_35
    .catchall {:try_start_22 .. :try_end_35} :catchall_30

    .line 727
    :goto_35
    invoke-static {v2}, Ljava/lang/Thread;->afterSleep(Ljdk/internal/event/ThreadSleepEvent;)V

    .line 728
    nop

    .line 729
    return-void

    .line 727
    :goto_3a
    invoke-static {v2}, Ljava/lang/Thread;->afterSleep(Ljdk/internal/event/ThreadSleepEvent;)V

    .line 728
    throw v3
.end method

.method private static blacklist sleep0(J)V
    .registers 13
    .param p0, "durationNanos"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 668
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 670
    .local v0, "startNanos":J
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    iget-object v2, v2, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    .line 675
    .local v2, "lock":Ljava/lang/Object;
    monitor-enter v2

    .line 676
    const-wide/16 v3, 0x0

    .local v3, "elapsed":J
    :goto_d
    cmp-long v5, v3, p0

    if-gez v5, :cond_27

    .line 678
    sub-long v5, p0, v3

    .line 679
    .local v5, "remaining":J
    const-wide/32 v7, 0xf4240

    :try_start_16
    div-long v9, v5, v7

    .line 680
    .local v9, "millis":J
    rem-long v7, v5, v7

    long-to-int v7, v7

    .line 681
    .local v7, "nanos":I
    invoke-static {v2, v9, v10, v7}, Ljava/lang/Thread;->sleep(Ljava/lang/Object;JI)V

    .line 677
    .end local v5    # "remaining":J
    .end local v7    # "nanos":I
    .end local v9    # "millis":J
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    sub-long v3, v5, v0

    goto :goto_d

    .line 683
    .end local v3    # "elapsed":J
    :catchall_25
    move-exception v3

    goto :goto_2a

    .line 676
    .restart local v3    # "elapsed":J
    :cond_27
    nop

    .line 683
    .end local v3    # "elapsed":J
    monitor-exit v2

    .line 684
    return-void

    .line 683
    :goto_2a
    monitor-exit v2
    :try_end_2b
    .catchall {:try_start_16 .. :try_end_2b} :catchall_25

    throw v3
.end method

.method private static blacklist startVirtual(Ldalvik/system/VirtualThreadContext;)Ljava/lang/Thread;
    .registers 3
    .param p0, "context"    # Ldalvik/system/VirtualThreadContext;

    .line 383
    invoke-static {}, Lcom/android/art/flags/Flags;->virtualThreadImplV1()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 386
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ldalvik/system/VirtualThreadContext;->carrierName:Ljava/lang/String;

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 387
    .local v0, "carrier":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 388
    return-object v0

    .line 384
    .end local v0    # "carrier":Ljava/lang/Thread;
    :cond_11
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Virtual Thread isn\'t supported."

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist startVirtual(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 4
    .param p0, "task"    # Ljava/lang/Runnable;

    .line 359
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 360
    new-instance v0, Ldalvik/system/VirtualThreadContext;

    invoke-static {}, Ljava/lang/Thread;->nextThreadID()J

    move-result-wide v1

    invoke-direct {v0, p0, v1, v2}, Ldalvik/system/VirtualThreadContext;-><init>(Ljava/lang/Runnable;J)V

    .line 361
    .local v0, "vContext":Ldalvik/system/VirtualThreadContext;
    invoke-static {v0}, Ljava/lang/Thread;->startVirtual(Ldalvik/system/VirtualThreadContext;)Ljava/lang/Thread;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist startVirtualThread(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3
    .param p0, "task"    # Ljava/lang/Runnable;

    .line 1353
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1354
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, v0, v1, p0}, Ljava/lang/ThreadBuilders;->newVirtualThread(Ljava/util/concurrent/Executor;Ljava/lang/String;ILjava/lang/Runnable;)Ljava/lang/Thread;

    move-result-object v0

    .line 1355
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1356
    return-object v0
.end method

.method public static blacklist unparkVirtual(Ldalvik/system/VirtualThreadContext;)Ljava/lang/Thread;
    .registers 3
    .param p0, "context"    # Ldalvik/system/VirtualThreadContext;

    .line 372
    invoke-virtual {p0}, Ldalvik/system/VirtualThreadContext;->isParked()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 375
    invoke-virtual {p0}, Ldalvik/system/VirtualThreadContext;->isPinned()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 376
    invoke-virtual {p0}, Ldalvik/system/VirtualThreadContext;->unparkOnCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    return-object v0

    .line 378
    :cond_11
    invoke-static {p0}, Ljava/lang/Thread;->startVirtual(Ldalvik/system/VirtualThreadContext;)Ljava/lang/Thread;

    move-result-object v0

    return-object v0

    .line 373
    :cond_16
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This virtual thread isn\'t parked."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static whitelist test-api yield()V
    .registers 2

    .line 544
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    instance-of v1, v0, Ljava/lang/VirtualThread;

    if-eqz v1, :cond_e

    check-cast v0, Ljava/lang/VirtualThread;

    .line 545
    .local v0, "vthread":Ljava/lang/VirtualThread;
    invoke-virtual {v0}, Ljava/lang/VirtualThread;->tryYield()V

    goto :goto_11

    .line 547
    .end local v0    # "vthread":Ljava/lang/VirtualThread;
    :cond_e
    invoke-static {}, Ljava/lang/Thread;->yield0()V

    .line 549
    :goto_11
    return-void
.end method

.method private static native blacklist yield0()V
.end method


# virtual methods
.method blacklist alive()Z
    .registers 5

    .line 1872
    iget-wide v0, p0, Ljava/lang/Thread;->nativePeer:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public greylist-max-o blockedOn(Lsun/nio/ch/Interruptible;)V
    .registers 4
    .param p1, "b"    # Lsun/nio/ch/Interruptible;

    .line 441
    iget-object v0, p0, Ljava/lang/Thread;->blockerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 442
    :try_start_3
    iput-object p1, p0, Ljava/lang/Thread;->blocker:Lsun/nio/ch/Interruptible;

    .line 443
    monitor-exit v0

    .line 444
    return-void

    .line 443
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public final whitelist test-api checkAccess()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "17"
    .end annotation

    .line 2418
    return-void
.end method

.method blacklist clearReferences()V
    .registers 2

    .line 1581
    const/4 v0, 0x0

    iput-object v0, p0, Ljava/lang/Thread;->threadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 1582
    iput-object v0, p0, Ljava/lang/Thread;->inheritableThreadLocals:Ljava/lang/ThreadLocal$ThreadLocalMap;

    .line 1583
    iput-object v0, p0, Ljava/lang/Thread;->inheritedAccessControlContext:Ljava/security/AccessControlContext;

    .line 1584
    iput-object v0, p0, Ljava/lang/Thread;->blocker:Lsun/nio/ch/Interruptible;

    .line 1585
    iput-object v0, p0, Ljava/lang/Thread;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 1586
    return-void
.end method

.method protected whitelist test-api clone()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    .line 996
    new-instance v0, Ljava/lang/CloneNotSupportedException;

    invoke-direct {v0}, Ljava/lang/CloneNotSupportedException;-><init>()V

    throw v0
.end method

.method public greylist countStackFrames()I
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 2165
    invoke-virtual {p0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    array-length v0, v0

    return v0
.end method

.method blacklist daemon(Z)V
    .registers 2
    .param p1, "on"    # Z

    .line 2378
    iput-boolean p1, p0, Ljava/lang/Thread;->daemon:Z

    .line 2379
    return-void
.end method

.method public greylist destroy()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "16"
    .end annotation

    .line 1839
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final greylist-max-r dispatchUncaughtException(Ljava/lang/Throwable;)V
    .registers 4
    .param p1, "e"    # Ljava/lang/Throwable;

    .line 3369
    invoke-static {}, Ljava/lang/Thread;->getUncaughtExceptionPreHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 3370
    .local v0, "initialUeh":Ljava/lang/Thread$UncaughtExceptionHandler;
    if-eqz v0, :cond_b

    .line 3372
    :try_start_6
    invoke-interface {v0, p0, p1}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_6 .. :try_end_9} :catch_a
    .catch Ljava/lang/Error; {:try_start_6 .. :try_end_9} :catch_a

    .line 3375
    goto :goto_b

    .line 3373
    :catch_a
    move-exception v1

    .line 3378
    :cond_b
    :goto_b
    invoke-virtual {p0}, Ljava/lang/Thread;->getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v1

    invoke-interface {v1, p0, p1}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    .line 3379
    return-void
.end method

.method public whitelist test-api getContextClassLoader()Ljava/lang/ClassLoader;
    .registers 2
    .annotation runtime Ljdk/internal/reflect/CallerSensitive;
    .end annotation

    .line 2723
    iget-object v0, p0, Ljava/lang/Thread;->contextClassLoader:Ljava/lang/ClassLoader;

    return-object v0
.end method

.method public blacklist getContinuation()Ljdk/internal/vm/Continuation;
    .registers 2

    .line 471
    iget-object v0, p0, Ljava/lang/Thread;->cont:Ljdk/internal/vm/Continuation;

    return-object v0
.end method

.method public whitelist test-api getId()J
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
        since = "19"
    .end annotation

    .line 3039
    iget-wide v0, p0, Ljava/lang/Thread;->tid:J

    return-wide v0
.end method

.method public final whitelist test-api getName()Ljava/lang/String;
    .registers 2

    .line 2075
    iget-object v0, p0, Ljava/lang/Thread;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final blacklist getPosixNicenessInternal()I
    .registers 2

    .line 2037
    iget v0, p0, Ljava/lang/Thread;->niceness:I

    return v0
.end method

.method public final whitelist test-api getPriority()I
    .registers 2

    .line 2021
    invoke-virtual {p0}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 2022
    const/4 v0, 0x5

    return v0

    .line 2026
    :cond_8
    iget v0, p0, Ljava/lang/Thread;->priority:I

    return v0
.end method

.method public whitelist test-api getStackTrace()[Ljava/lang/StackTraceElement;
    .registers 3

    .line 2843
    invoke-static {p0}, Ldalvik/system/VMStack;->getThreadStackTrace(Ljava/lang/Thread;)[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 2844
    .local v0, "ste":[Ljava/lang/StackTraceElement;
    if-eqz v0, :cond_8

    move-object v1, v0

    goto :goto_a

    :cond_8
    sget-object v1, Llibcore/util/EmptyArray;->STACK_TRACE_ELEMENT:[Ljava/lang/StackTraceElement;

    :goto_a
    return-object v1
.end method

.method public whitelist test-api getState()Ljava/lang/Thread$State;
    .registers 2

    .line 3163
    invoke-virtual {p0}, Ljava/lang/Thread;->threadState()Ljava/lang/Thread$State;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api getThreadGroup()Ljava/lang/ThreadGroup;
    .registers 3

    .line 2091
    invoke-virtual {p0}, Ljava/lang/Thread;->getState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-ne v0, v1, :cond_a

    .line 2092
    const/4 v0, 0x0

    return-object v0

    .line 2095
    :cond_a
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    return-object v0
.end method

.method public whitelist test-api getUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;
    .registers 2

    .line 3331
    iget-object v0, p0, Ljava/lang/Thread;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    if-eqz v0, :cond_7

    .line 3332
    iget-object v0, p0, Ljava/lang/Thread;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    .line 3331
    :goto_9
    return-object v0
.end method

.method public blacklist getVirtualThreadContext()Ldalvik/system/VirtualThreadContext;
    .registers 3

    .line 427
    iget-object v0, p0, Ljava/lang/Thread;->target:Ljava/lang/Runnable;

    instance-of v1, v0, Ldalvik/system/VirtualThreadContext;

    if-eqz v1, :cond_9

    check-cast v0, Ldalvik/system/VirtualThreadContext;

    .line 431
    .local v0, "context":Ldalvik/system/VirtualThreadContext;
    return-object v0

    .line 428
    .end local v0    # "context":Ldalvik/system/VirtualThreadContext;
    :cond_9
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    const-string v1, "getVirtualThreadContext() can\'t be called on a regular thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist headStackableScopes()Ljdk/internal/vm/StackableScope;
    .registers 2

    .line 3563
    iget-object v0, p0, Ljava/lang/Thread;->headStackableScopes:Ljdk/internal/vm/StackableScope;

    return-object v0
.end method

.method public whitelist test-api interrupt()V
    .registers 3

    .line 1715
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    if-eq p0, v0, :cond_1f

    .line 1716
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 1719
    iget-object v0, p0, Ljava/lang/Thread;->blockerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1720
    :try_start_c
    iget-object v1, p0, Ljava/lang/Thread;->blocker:Lsun/nio/ch/Interruptible;

    .line 1721
    .local v1, "b":Lsun/nio/ch/Interruptible;
    if-eqz v1, :cond_1a

    .line 1724
    invoke-direct {p0}, Ljava/lang/Thread;->interrupt0()V

    .line 1725
    invoke-interface {v1, p0}, Lsun/nio/ch/Interruptible;->interrupt(Ljava/lang/Thread;)V

    .line 1726
    monitor-exit v0

    return-void

    .line 1728
    .end local v1    # "b":Lsun/nio/ch/Interruptible;
    :catchall_18
    move-exception v1

    goto :goto_1d

    .line 1721
    .restart local v1    # "b":Lsun/nio/ch/Interruptible;
    :cond_1a
    nop

    .line 1728
    .end local v1    # "b":Lsun/nio/ch/Interruptible;
    monitor-exit v0

    goto :goto_1f

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_c .. :try_end_1e} :catchall_18

    throw v1

    .line 1733
    :cond_1f
    :goto_1f
    invoke-direct {p0}, Ljava/lang/Thread;->interrupt0()V

    .line 1734
    return-void
.end method

.method public final whitelist test-api isAlive()Z
    .registers 2

    .line 1862
    invoke-virtual {p0}, Ljava/lang/Thread;->alive()Z

    move-result v0

    return v0
.end method

.method public final whitelist test-api isDaemon()Z
    .registers 2

    .line 2389
    iget-boolean v0, p0, Ljava/lang/Thread;->daemon:Z

    return v0
.end method

.method public native whitelist test-api isInterrupted()Z
    .annotation build Ldalvik/annotation/optimization/FastNative;
    .end annotation
.end method

.method blacklist isTerminated()Z
    .registers 3

    .line 3183
    invoke-virtual {p0}, Ljava/lang/Thread;->threadState()Ljava/lang/Thread$State;

    move-result-object v0

    sget-object v1, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public final whitelist test-api isVirtual()Z
    .registers 2

    .line 1373
    iget-object v0, p0, Ljava/lang/Thread;->target:Ljava/lang/Runnable;

    instance-of v0, v0, Ldalvik/system/VirtualThreadContext;

    if-nez v0, :cond_a

    instance-of v0, p0, Ljava/lang/BaseVirtualThread;

    if-eqz v0, :cond_b

    :cond_a
    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method public final whitelist test-api join()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 2292
    const-wide/16 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/Thread;->join(J)V

    .line 2293
    return-void
.end method

.method public final whitelist test-api join(J)V
    .registers 13
    .param p1, "millis"    # J
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 2190
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_60

    .line 2193
    instance-of v2, p0, Ljava/lang/VirtualThread;

    if-eqz v2, :cond_1d

    move-object v0, p0

    check-cast v0, Ljava/lang/VirtualThread;

    .line 2194
    .local v0, "vthread":Ljava/lang/VirtualThread;
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 2195
    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, p1, p2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v1

    .line 2196
    .local v1, "nanos":J
    invoke-virtual {v0, v1, v2}, Ljava/lang/VirtualThread;->joinNanos(J)Z

    .line 2198
    .end local v1    # "nanos":J
    :cond_1c
    return-void

    .line 2205
    .end local v0    # "vthread":Ljava/lang/VirtualThread;
    :cond_1d
    iget-object v2, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    monitor-enter v2

    .line 2206
    cmp-long v3, p1, v0

    if-lez v3, :cond_50

    .line 2207
    :try_start_24
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 2208
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    .line 2209
    .local v3, "startTime":J
    move-wide v5, p1

    .line 2212
    .local v5, "delay":J
    :cond_2f
    iget-object v7, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    invoke-virtual {v7, v5, v6}, Ljava/lang/Object;->wait(J)V

    .line 2213
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v7

    if-eqz v7, :cond_4f

    sget-object v7, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    .line 2214
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    sub-long/2addr v8, v3

    invoke-virtual {v7, v8, v9}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v7

    sub-long v7, p1, v7

    move-wide v5, v7

    cmp-long v7, v7, v0

    if-gtz v7, :cond_2f

    goto :goto_4f

    .line 2222
    .end local v3    # "startTime":J
    .end local v5    # "delay":J
    :catchall_4d
    move-exception v0

    goto :goto_5e

    .line 2215
    :cond_4f
    :goto_4f
    goto :goto_5c

    .line 2217
    :cond_50
    :goto_50
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 2219
    iget-object v3, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    invoke-virtual {v3, v0, v1}, Ljava/lang/Object;->wait(J)V

    goto :goto_50

    .line 2222
    :cond_5c
    :goto_5c
    monitor-exit v2

    .line 2224
    return-void

    .line 2222
    :goto_5e
    monitor-exit v2
    :try_end_5f
    .catchall {:try_start_24 .. :try_end_5f} :catchall_4d

    throw v0

    .line 2191
    :cond_60
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "timeout value is negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api join(JI)V
    .registers 7
    .param p1, "millis"    # J
    .param p3, "nanos"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 2257
    iget-object v0, p0, Ljava/lang/Thread;->lock:Ljava/lang/Object;

    monitor-enter v0

    .line 2258
    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-ltz v1, :cond_2d

    .line 2262
    if-ltz p3, :cond_25

    const v1, 0xf423f

    if-gt p3, v1, :cond_25

    .line 2267
    if-lez p3, :cond_1e

    const-wide v1, 0x7fffffffffffffffL

    cmp-long v1, p1, v1

    if-gez v1, :cond_1e

    .line 2268
    const-wide/16 v1, 0x1

    add-long/2addr p1, v1

    .line 2271
    :cond_1e
    :try_start_1e
    invoke-virtual {p0, p1, p2}, Ljava/lang/Thread;->join(J)V

    .line 2272
    monitor-exit v0

    .line 2273
    return-void

    .line 2272
    :catchall_23
    move-exception v1

    goto :goto_35

    .line 2263
    :cond_25
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "nanosecond timeout value out of range"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "millis":J
    .end local p3    # "nanos":I
    throw v1

    .line 2259
    .restart local p0    # "this":Ljava/lang/Thread;
    .restart local p1    # "millis":J
    .restart local p3    # "nanos":I
    :cond_2d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "timeout value is negative"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "millis":J
    .end local p3    # "nanos":I
    throw v1

    .line 2272
    .restart local p0    # "this":Ljava/lang/Thread;
    .restart local p1    # "millis":J
    .restart local p3    # "nanos":I
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_1e .. :try_end_36} :catchall_23

    throw v1
.end method

.method public final blacklist join(Ljava/time/Duration;)Z
    .registers 9
    .param p1, "duration"    # Ljava/time/Duration;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InterruptedException;
        }
    .end annotation

    .line 2319
    sget-object v0, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/TimeUnit;->convert(Ljava/time/Duration;)J

    move-result-wide v0

    .line 2321
    .local v0, "nanos":J
    invoke-virtual {p0}, Ljava/lang/Thread;->threadState()Ljava/lang/Thread$State;

    move-result-object v2

    .line 2322
    .local v2, "state":Ljava/lang/Thread$State;
    sget-object v3, Ljava/lang/Thread$State;->NEW:Ljava/lang/Thread$State;

    if-eq v2, v3, :cond_47

    .line 2324
    sget-object v3, Ljava/lang/Thread$State;->TERMINATED:Ljava/lang/Thread$State;

    if-ne v2, v3, :cond_14

    .line 2325
    const/4 v3, 0x1

    return v3

    .line 2326
    :cond_14
    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-gtz v3, :cond_1c

    .line 2327
    const/4 v3, 0x0

    return v3

    .line 2329
    :cond_1c
    instance-of v3, p0, Ljava/lang/VirtualThread;

    if-eqz v3, :cond_28

    move-object v3, p0

    check-cast v3, Ljava/lang/VirtualThread;

    .line 2330
    .local v3, "vthread":Ljava/lang/VirtualThread;
    invoke-virtual {v3, v0, v1}, Ljava/lang/VirtualThread;->joinNanos(J)Z

    move-result v4

    return v4

    .line 2334
    .end local v3    # "vthread":Ljava/lang/VirtualThread;
    :cond_28
    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v0, v1, v4}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v3

    .line 2335
    .local v3, "millis":J
    sget-object v5, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v3, v4, v6}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v5

    cmp-long v5, v0, v5

    if-lez v5, :cond_3f

    .line 2336
    const-wide/16 v5, 0x1

    add-long/2addr v3, v5

    .line 2338
    :cond_3f
    invoke-virtual {p0, v3, v4}, Ljava/lang/Thread;->join(J)V

    .line 2339
    invoke-virtual {p0}, Ljava/lang/Thread;->isTerminated()Z

    move-result v5

    return v5

    .line 2323
    .end local v3    # "millis":J
    :cond_47
    new-instance v3, Ljava/lang/IllegalThreadStateException;

    const-string v4, "Thread not started"

    invoke-direct {v3, v4}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    throw v3
.end method

.method blacklist priority(I)V
    .registers 5
    .param p1, "newPriority"    # I

    .line 1957
    invoke-virtual {p0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    .line 1958
    .local v0, "g":Ljava/lang/ThreadGroup;
    if-eqz v0, :cond_2c

    .line 1959
    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->getMaxPriority()I

    move-result v1

    .line 1960
    .local v1, "maxPriority":I
    if-le p1, v1, :cond_f

    .line 1961
    move p1, v1

    move v2, p1

    goto :goto_10

    .line 1960
    :cond_f
    move v2, p1

    .line 1967
    .end local p1    # "newPriority":I
    .local v2, "newPriority":I
    :goto_10
    monitor-enter p0

    .line 1968
    :try_start_11
    iput v2, p0, Ljava/lang/Thread;->priority:I

    .line 1969
    invoke-static {v2}, Ljava/lang/Thread;->nicenessForPriority(I)I

    move-result p1

    iput p1, p0, Ljava/lang/Thread;->niceness:I

    .line 1970
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 1971
    iget p1, p0, Ljava/lang/Thread;->niceness:I

    invoke-direct {p0, v2, p1}, Ljava/lang/Thread;->setPriority0(II)V

    goto :goto_27

    .line 1973
    :catchall_25
    move-exception p1

    goto :goto_2a

    :cond_27
    :goto_27
    monitor-exit p0

    move p1, v2

    goto :goto_2c

    :goto_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_25

    throw p1

    .line 1975
    .end local v1    # "maxPriority":I
    .end local v2    # "newPriority":I
    .restart local p1    # "newPriority":I
    :cond_2c
    :goto_2c
    return-void
.end method

.method public final greylist resume()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 1918
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api run()V
    .registers 2

    .line 1563
    iget-object v0, p0, Ljava/lang/Thread;->target:Ljava/lang/Runnable;

    if-eqz v0, :cond_9

    .line 1564
    iget-object v0, p0, Ljava/lang/Thread;->target:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1566
    :cond_9
    return-void
.end method

.method final blacklist runWith(Ljava/lang/Object;Ljava/lang/Runnable;)V
    .registers 3
    .param p1, "bindings"    # Ljava/lang/Object;
    .param p2, "op"    # Ljava/lang/Runnable;
    .annotation runtime Ljdk/internal/vm/annotation/Hidden;
    .end annotation

    .line 1573
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 1575
    return-void
.end method

.method public whitelist test-api setContextClassLoader(Ljava/lang/ClassLoader;)V
    .registers 2
    .param p1, "cl"    # Ljava/lang/ClassLoader;

    .line 2755
    iput-object p1, p0, Ljava/lang/Thread;->contextClassLoader:Ljava/lang/ClassLoader;

    .line 2756
    return-void
.end method

.method public blacklist setContinuation(Ljdk/internal/vm/Continuation;)V
    .registers 2
    .param p1, "cont"    # Ljdk/internal/vm/Continuation;

    .line 479
    iput-object p1, p0, Ljava/lang/Thread;->cont:Ljdk/internal/vm/Continuation;

    .line 480
    return-void
.end method

.method final blacklist setCurrentThread(Ljava/lang/Thread;)V
    .registers 4
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 508
    invoke-static {}, Ljava/lang/Thread;->currentCarrierThread()Ljava/lang/Thread;

    move-result-object v0

    if-ne p0, v0, :cond_19

    .line 513
    if-eq p1, p0, :cond_c

    instance-of v0, p1, Ljava/lang/VirtualThread;

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_15

    .line 514
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must be a VirtualThread or the current carrier thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 518
    :goto_15
    invoke-static {p1}, Ljava/lang/Thread;->setCurrentThreadNative(Ljava/lang/Thread;)V

    .line 519
    return-void

    .line 509
    :cond_19
    new-instance v0, Ljava/lang/WrongThreadException;

    const-string v1, "setCurrentThread(Thread) can only be called on the current carrier thread."

    invoke-direct {v0, v1}, Ljava/lang/WrongThreadException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final whitelist test-api setDaemon(Z)V
    .registers 3
    .param p1, "on"    # Z

    .line 2370
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 2371
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_c

    .line 2374
    iput-boolean p1, p0, Ljava/lang/Thread;->daemon:Z

    .line 2375
    return-void

    .line 2372
    :cond_c
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    throw v0
.end method

.method final blacklist setInterrupt()V
    .registers 1

    .line 1844
    nop

    .line 1851
    invoke-direct {p0}, Ljava/lang/Thread;->interrupt0()V

    .line 1852
    return-void
.end method

.method public final declared-synchronized whitelist test-api setName(Ljava/lang/String;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;

    monitor-enter p0

    .line 2054
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 2055
    if-eqz p1, :cond_16

    .line 2059
    iput-object p1, p0, Ljava/lang/Thread;->name:Ljava/lang/String;

    .line 2063
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 2064
    invoke-direct {p0, p1}, Ljava/lang/Thread;->setNativeName(Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_12

    goto :goto_14

    .line 2053
    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "name":Ljava/lang/String;
    :catchall_12
    move-exception p1

    goto :goto_1e

    .line 2066
    .restart local p1    # "name":Ljava/lang/String;
    :cond_14
    :goto_14
    monitor-exit p0

    return-void

    .line 2056
    :cond_16
    :try_start_16
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "name cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2053
    .end local p1    # "name":Ljava/lang/String;
    :goto_1e
    monitor-exit p0
    :try_end_1f
    .catchall {:try_start_16 .. :try_end_1f} :catchall_12

    throw p1
.end method

.method public final blacklist setPosixNicenessInternal(I)I
    .registers 3
    .param p1, "newNiceness"    # I

    .line 1988
    monitor-enter p0

    .line 1989
    :try_start_1
    iput p1, p0, Ljava/lang/Thread;->niceness:I

    .line 1992
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 1993
    invoke-direct {p0, p1}, Ljava/lang/Thread;->setNiceness0(I)I

    move-result v0

    monitor-exit p0

    return v0

    .line 1995
    :catchall_f
    move-exception v0

    goto :goto_14

    :cond_11
    monitor-exit p0

    .line 1996
    const/4 v0, 0x0

    return v0

    .line 1995
    :goto_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_f

    throw v0
.end method

.method public final whitelist test-api setPriority(I)V
    .registers 5
    .param p1, "newPriority"    # I

    .line 1945
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 1946
    const/16 v0, 0xa

    if-gt p1, v0, :cond_14

    const/4 v0, 0x1

    if-lt p1, v0, :cond_14

    .line 1950
    invoke-virtual {p0}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    if-nez v0, :cond_13

    .line 1951
    invoke-virtual {p0, p1}, Ljava/lang/Thread;->priority(I)V

    .line 1953
    :cond_13
    return-void

    .line 1948
    :cond_14
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Priority out of range: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final blacklist setSystemDaemon(Z)V
    .registers 3
    .param p1, "on"    # Z

    .line 3410
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 3411
    invoke-virtual {p0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p0}, Ljava/lang/Thread;->isDaemon()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 3414
    iput-boolean p1, p0, Ljava/lang/Thread;->systemDaemon:Z

    .line 3415
    return-void

    .line 3412
    :cond_12
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    throw v0
.end method

.method blacklist setThreadContainer(Ljdk/internal/vm/ThreadContainer;)V
    .registers 2
    .param p1, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 3557
    iput-object p1, p0, Ljava/lang/Thread;->container:Ljdk/internal/vm/ThreadContainer;

    .line 3558
    return-void
.end method

.method public whitelist test-api setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 2
    .param p1, "eh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3351
    invoke-virtual {p0}, Ljava/lang/Thread;->checkAccess()V

    .line 3352
    iput-object p1, p0, Ljava/lang/Thread;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3353
    return-void
.end method

.method public declared-synchronized whitelist test-api start()V
    .registers 4

    monitor-enter p0

    .line 1408
    :try_start_1
    iget-boolean v0, p0, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_39

    .line 1414
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadGroup;->add(Ljava/lang/Thread;)V

    .line 1421
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_37

    .line 1425
    :try_start_d
    iget-wide v0, p0, Ljava/lang/Thread;->stackSize:J

    iget-boolean v2, p0, Ljava/lang/Thread;->daemon:Z

    invoke-static {p0, v0, v1, v2}, Ljava/lang/Thread;->nativeCreate(Ljava/lang/Thread;JZ)V

    .line 1426
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_28

    .line 1429
    :try_start_17
    iget-boolean v0, p0, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_23

    .line 1430
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadGroup;->threadStartFailed(Ljava/lang/Thread;)V
    :try_end_20
    .catchall {:try_start_17 .. :try_end_20} :catchall_21

    goto :goto_23

    .line 1432
    :catchall_21
    move-exception v0

    goto :goto_24

    .line 1435
    :cond_23
    :goto_23
    goto :goto_26

    .line 1432
    :goto_24
    nop

    .line 1436
    nop

    .line 1437
    :goto_26
    monitor-exit p0

    return-void

    .line 1428
    :catchall_28
    move-exception v0

    .line 1429
    :try_start_29
    iget-boolean v1, p0, Ljava/lang/Thread;->started:Z

    if-nez v1, :cond_35

    .line 1430
    iget-object v1, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v1, p0}, Ljava/lang/ThreadGroup;->threadStartFailed(Ljava/lang/Thread;)V
    :try_end_32
    .catchall {:try_start_29 .. :try_end_32} :catchall_33

    goto :goto_35

    .line 1432
    :catchall_33
    move-exception v1

    goto :goto_36

    .line 1435
    :cond_35
    :goto_35
    nop

    .line 1436
    :goto_36
    :try_start_36
    throw v0

    .line 1407
    .end local p0    # "this":Ljava/lang/Thread;
    :catchall_37
    move-exception v0

    goto :goto_3f

    .line 1409
    :cond_39
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    throw v0

    .line 1407
    :goto_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_36 .. :try_end_40} :catchall_37

    throw v0
.end method

.method blacklist start(Ljdk/internal/vm/ThreadContainer;)V
    .registers 5
    .param p1, "container"    # Ljdk/internal/vm/ThreadContainer;

    .line 1462
    invoke-virtual {p0}, Ljava/lang/Thread;->isVirtual()Z

    move-result v0

    nop

    if-nez v0, :cond_52

    invoke-static {}, Ldalvik/system/VMRuntime;->getSdkVersion()I

    move-result v0

    const/16 v1, 0x2710

    nop

    if-lt v0, v1, :cond_19

    .line 1463
    const-wide/32 v0, 0x18f8482c

    invoke-static {v0, v1}, Landroid/compat/Compatibility;->isChangeEnabled(J)Z

    move-result v0

    if-nez v0, :cond_52

    .line 1464
    :cond_19
    monitor-enter p0

    .line 1471
    :try_start_1a
    iget-object v0, p0, Ljava/lang/Thread;->container:Ljdk/internal/vm/ThreadContainer;

    if-nez v0, :cond_4a

    .line 1474
    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setThreadContainer(Ljdk/internal/vm/ThreadContainer;)V

    .line 1475
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onStart(Ljava/lang/Thread;)V

    .line 1478
    monitor-exit p0
    :try_end_25
    .catchall {:try_start_1a .. :try_end_25} :catchall_48

    .line 1480
    :try_start_25
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_38

    .line 1482
    monitor-enter p0

    .line 1483
    :try_start_29
    iget-boolean v0, p0, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_33

    .line 1484
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onExit(Ljava/lang/Thread;)V

    goto :goto_33

    .line 1486
    :catchall_31
    move-exception v0

    goto :goto_36

    :cond_33
    :goto_33
    monitor-exit p0

    .line 1487
    nop

    .line 1488
    return-void

    .line 1486
    :goto_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_29 .. :try_end_37} :catchall_31

    throw v0

    .line 1482
    :catchall_38
    move-exception v0

    monitor-enter p0

    .line 1483
    :try_start_3a
    iget-boolean v1, p0, Ljava/lang/Thread;->started:Z

    if-nez v1, :cond_44

    .line 1484
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onExit(Ljava/lang/Thread;)V

    goto :goto_44

    .line 1486
    :catchall_42
    move-exception v0

    goto :goto_46

    :cond_44
    :goto_44
    monitor-exit p0
    :try_end_45
    .catchall {:try_start_3a .. :try_end_45} :catchall_42

    .line 1487
    throw v0

    .line 1486
    :goto_46
    :try_start_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_42

    throw v0

    .line 1478
    :catchall_48
    move-exception v0

    goto :goto_50

    .line 1472
    :cond_4a
    :try_start_4a
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    throw v0

    .line 1478
    .restart local p0    # "this":Ljava/lang/Thread;
    .restart local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    :goto_50
    monitor-exit p0
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_48

    throw v0

    .line 1492
    :cond_52
    monitor-enter p0

    .line 1497
    :try_start_53
    iget-boolean v0, p0, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_ab

    .line 1501
    iget-object v0, p0, Ljava/lang/Thread;->container:Ljdk/internal/vm/ThreadContainer;

    if-nez v0, :cond_a5

    .line 1508
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadGroup;->add(Ljava/lang/Thread;)V

    .line 1510
    invoke-virtual {p0, p1}, Ljava/lang/Thread;->setThreadContainer(Ljdk/internal/vm/ThreadContainer;)V

    .line 1514
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z

    .line 1515
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onStart(Ljava/lang/Thread;)V
    :try_end_69
    .catchall {:try_start_53 .. :try_end_69} :catchall_7b

    .line 1523
    :try_start_69
    iget-wide v0, p0, Ljava/lang/Thread;->stackSize:J

    iget-boolean v2, p0, Ljava/lang/Thread;->daemon:Z

    invoke-static {p0, v0, v1, v2}, Ljava/lang/Thread;->nativeCreate(Ljava/lang/Thread;JZ)V

    .line 1524
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/lang/Thread;->started:Z
    :try_end_73
    .catchall {:try_start_69 .. :try_end_73} :catchall_8e

    .line 1526
    :try_start_73
    iget-boolean v0, p0, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_7d

    .line 1527
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onExit(Ljava/lang/Thread;)V
    :try_end_7a
    .catchall {:try_start_73 .. :try_end_7a} :catchall_7b

    goto :goto_7d

    .line 1539
    :catchall_7b
    move-exception v0

    goto :goto_b1

    .line 1531
    :cond_7d
    :goto_7d
    :try_start_7d
    iget-boolean v0, p0, Ljava/lang/Thread;->started:Z

    if-nez v0, :cond_89

    .line 1532
    iget-object v0, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v0, p0}, Ljava/lang/ThreadGroup;->threadStartFailed(Ljava/lang/Thread;)V
    :try_end_86
    .catchall {:try_start_7d .. :try_end_86} :catchall_87

    goto :goto_89

    .line 1534
    :catchall_87
    move-exception v0

    goto :goto_8a

    .line 1537
    :cond_89
    :goto_89
    goto :goto_8c

    .line 1534
    :goto_8a
    nop

    .line 1538
    nop

    .line 1539
    :goto_8c
    :try_start_8c
    monitor-exit p0

    .line 1540
    return-void

    .line 1526
    :catchall_8e
    move-exception v0

    iget-boolean v1, p0, Ljava/lang/Thread;->started:Z

    if-nez v1, :cond_96

    .line 1527
    invoke-virtual {p1, p0}, Ljdk/internal/vm/ThreadContainer;->onExit(Ljava/lang/Thread;)V
    :try_end_96
    .catchall {:try_start_8c .. :try_end_96} :catchall_7b

    .line 1531
    :cond_96
    :try_start_96
    iget-boolean v1, p0, Ljava/lang/Thread;->started:Z

    if-nez v1, :cond_a2

    .line 1532
    iget-object v1, p0, Ljava/lang/Thread;->group:Ljava/lang/ThreadGroup;

    invoke-virtual {v1, p0}, Ljava/lang/ThreadGroup;->threadStartFailed(Ljava/lang/Thread;)V
    :try_end_9f
    .catchall {:try_start_96 .. :try_end_9f} :catchall_a0

    goto :goto_a2

    .line 1534
    :catchall_a0
    move-exception v1

    goto :goto_a3

    .line 1537
    :cond_a2
    :goto_a2
    nop

    .line 1538
    :goto_a3
    nop

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    :try_start_a4
    throw v0

    .line 1502
    .restart local p0    # "this":Ljava/lang/Thread;
    .restart local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    :cond_a5
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    throw v0

    .line 1498
    .restart local p0    # "this":Ljava/lang/Thread;
    .restart local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    :cond_ab
    new-instance v0, Ljava/lang/IllegalThreadStateException;

    invoke-direct {v0}, Ljava/lang/IllegalThreadStateException;-><init>()V

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    throw v0

    .line 1539
    .restart local p0    # "this":Ljava/lang/Thread;
    .restart local p1    # "container":Ljdk/internal/vm/ThreadContainer;
    :goto_b1
    monitor-exit p0
    :try_end_b2
    .catchall {:try_start_a4 .. :try_end_b2} :catchall_7b

    throw v0
.end method

.method public final whitelist test-api stop()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        since = "1.2"
    .end annotation

    .line 1649
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final declared-synchronized greylist stop(Ljava/lang/Throwable;)V
    .registers 3
    .param p1, "obj"    # Ljava/lang/Throwable;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    monitor-enter p0

    .line 1669
    :try_start_1
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0

    .end local p0    # "this":Ljava/lang/Thread;
    .end local p1    # "obj":Ljava/lang/Throwable;
    :catchall_7
    move-exception p1

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_7

    throw p1
.end method

.method public final greylist suspend()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
        forRemoval = true
        since = "1.2"
    .end annotation

    .line 1898
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method blacklist threadContainer()Ljdk/internal/vm/ThreadContainer;
    .registers 2

    .line 3553
    iget-object v0, p0, Ljava/lang/Thread;->container:Ljdk/internal/vm/ThreadContainer;

    return-object v0
.end method

.method public final whitelist test-api threadId()J
    .registers 3

    .line 3051
    iget-wide v0, p0, Ljava/lang/Thread;->tid:J

    return-wide v0
.end method

.method blacklist threadState()Ljava/lang/Thread$State;
    .registers 3

    .line 3176
    invoke-static {}, Ljava/lang/Thread$State;->values()[Ljava/lang/Thread$State;

    move-result-object v0

    iget-boolean v1, p0, Ljava/lang/Thread;->started:Z

    invoke-direct {p0, v1}, Ljava/lang/Thread;->nativeGetStatus(Z)I

    move-result v1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 5

    .line 2427
    invoke-virtual {p0}, Ljava/lang/Thread;->getThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    .line 2428
    .local v0, "group":Ljava/lang/ThreadGroup;
    const-string v1, "Thread["

    const-string v2, ","

    if-eqz v0, :cond_37

    .line 2429
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->getPriority()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2430
    invoke-virtual {v0}, Ljava/lang/ThreadGroup;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2429
    return-object v1

    .line 2432
    :cond_37
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Thread;->getPriority()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",]"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method blacklist uncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 2
    .param p1, "ueh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3356
    iput-object p1, p0, Ljava/lang/Thread;->uncaughtExceptionHandler:Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 3357
    return-void
.end method
