.class public Ljdk/internal/misc/CarrierThread;
.super Ljava/util/concurrent/ForkJoinWorkerThread;
.source "CarrierThread.java"


# static fields
.field private static final blacklist CARRIER_THREADGROUP:Ljava/lang/ThreadGroup;

.field private static final blacklist CONTEXTCLASSLOADER:J

.field private static final blacklist INHERITABLETHREADLOCALS:J

.field private static final blacklist INHERITEDACCESSCONTROLCONTEXT:J

.field private static final blacklist INNOCUOUS_ACC:Ljava/security/AccessControlContext;

.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;

.field private static final blacklist U:Ljdk/internal/misc/Unsafe;


# instance fields
.field private blacklist blocking:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetJLA()Ljava/lang/JavaLangAccess;
    .registers 1

    .line 0
    sget-object v0, Ljdk/internal/misc/CarrierThread;->JLA:Ljava/lang/JavaLangAccess;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 40
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/CarrierThread;->JLA:Ljava/lang/JavaLangAccess;

    .line 41
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    .line 43
    invoke-static {}, Ljdk/internal/misc/CarrierThread;->carrierThreadGroup()Ljava/lang/ThreadGroup;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/CarrierThread;->CARRIER_THREADGROUP:Ljava/lang/ThreadGroup;

    .line 45
    invoke-static {}, Ljdk/internal/misc/CarrierThread;->innocuousACC()Ljava/security/AccessControlContext;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/CarrierThread;->INNOCUOUS_ACC:Ljava/security/AccessControlContext;

    .line 119
    sget-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "contextClassLoader"

    const-class v2, Ljava/lang/Thread;

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljdk/internal/misc/CarrierThread;->CONTEXTCLASSLOADER:J

    .line 121
    sget-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "inheritableThreadLocals"

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljdk/internal/misc/CarrierThread;->INHERITABLETHREADLOCALS:J

    .line 123
    sget-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    const-string v1, "inheritedAccessControlContext"

    invoke-virtual {v0, v2, v1}, Ljdk/internal/misc/Unsafe;->objectFieldOffset(Ljava/lang/Class;Ljava/lang/String;)J

    move-result-wide v0

    sput-wide v0, Ljdk/internal/misc/CarrierThread;->INHERITEDACCESSCONTROLCONTEXT:J

    .line 125
    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/concurrent/ForkJoinPool;)V
    .registers 6
    .param p1, "pool"    # Ljava/util/concurrent/ForkJoinPool;

    .line 54
    sget-object v0, Ljdk/internal/misc/CarrierThread;->CARRIER_THREADGROUP:Ljava/lang/ThreadGroup;

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Ljava/util/concurrent/ForkJoinWorkerThread;-><init>(Ljava/lang/ThreadGroup;Ljava/util/concurrent/ForkJoinPool;Z)V

    .line 55
    sget-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljdk/internal/misc/CarrierThread;->CONTEXTCLASSLOADER:J

    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v3

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->putReference(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 56
    sget-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljdk/internal/misc/CarrierThread;->INHERITABLETHREADLOCALS:J

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->putReference(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 57
    sget-object v0, Ljdk/internal/misc/CarrierThread;->U:Ljdk/internal/misc/Unsafe;

    sget-wide v1, Ljdk/internal/misc/CarrierThread;->INHERITEDACCESSCONTROLCONTEXT:J

    sget-object v3, Ljdk/internal/misc/CarrierThread;->INNOCUOUS_ACC:Ljava/security/AccessControlContext;

    invoke-virtual {v0, p0, v1, v2, v3}, Ljdk/internal/misc/Unsafe;->putReferenceRelease(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 58
    return-void
.end method

.method private static final blacklist carrierThreadGroup()Ljava/lang/ThreadGroup;
    .registers 1

    .line 97
    new-instance v0, Ljdk/internal/misc/CarrierThread$1;

    invoke-direct {v0}, Ljdk/internal/misc/CarrierThread$1;-><init>()V

    invoke-static {v0}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedAction;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/ThreadGroup;

    return-object v0
.end method

.method private static blacklist innocuousACC()Ljava/security/AccessControlContext;
    .registers 3

    .line 113
    new-instance v0, Ljava/security/AccessControlContext;

    new-instance v1, Ljava/security/ProtectionDomain;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Ljava/security/ProtectionDomain;-><init>(Ljava/security/CodeSource;Ljava/security/PermissionCollection;)V

    filled-new-array {v1}, [Ljava/security/ProtectionDomain;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/security/AccessControlContext;-><init>([Ljava/security/ProtectionDomain;)V

    return-object v0
.end method


# virtual methods
.method blacklist beginBlocking()V
    .registers 2

    .line 73
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljdk/internal/misc/CarrierThread;->blocking:Z

    .line 74
    return-void
.end method

.method blacklist endBlocking()V
    .registers 2

    .line 81
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljdk/internal/misc/CarrierThread;->blocking:Z

    .line 82
    return-void
.end method

.method blacklist inBlocking()Z
    .registers 2

    .line 65
    iget-boolean v0, p0, Ljdk/internal/misc/CarrierThread;->blocking:Z

    return v0
.end method

.method public whitelist test-api setContextClassLoader(Ljava/lang/ClassLoader;)V
    .registers 4
    .param p1, "cl"    # Ljava/lang/ClassLoader;

    .line 89
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "setContextClassLoader"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist test-api setUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V
    .registers 2
    .param p1, "ueh"    # Ljava/lang/Thread$UncaughtExceptionHandler;

    .line 85
    return-void
.end method
