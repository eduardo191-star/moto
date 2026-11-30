.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
.source "AbstractFuture.java"


# static fields
.field static final LISTENERS_OFFSET:J

.field static final UNSAFE:Lsun/misc/Unsafe;

.field static final VALUE_OFFSET:J

.field static final WAITERS_OFFSET:J

.field static final WAITER_NEXT_OFFSET:J

.field static final WAITER_THREAD_OFFSET:J


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 1356
    const-class v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    .line 1358
    :try_start_2
    invoke-static {}, Lsun/misc/Unsafe;->getUnsafe()Lsun/misc/Unsafe;

    move-result-object v1
    :try_end_6
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_6} :catch_7

    goto :goto_12

    .line 1361
    :catch_7
    :try_start_7
    new-instance v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper$1;

    invoke-direct {v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper$1;-><init>()V

    .line 1362
    invoke-static {v1}, Ljava/security/AccessController;->doPrivileged(Ljava/security/PrivilegedExceptionAction;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lsun/misc/Unsafe;
    :try_end_12
    .catch Ljava/security/PrivilegedActionException; {:try_start_7 .. :try_end_12} :catch_5a

    .line 1382
    :goto_12
    :try_start_12
    const-class v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;

    .line 1383
    const-string v3, "waiters"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v1, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->WAITERS_OFFSET:J

    .line 1384
    const-string v3, "listeners"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    invoke-virtual {v1, v3}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v3

    sput-wide v3, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->LISTENERS_OFFSET:J

    .line 1385
    const-string v3, "value"

    invoke-virtual {v2, v3}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->VALUE_OFFSET:J

    .line 1386
    const-string v2, "thread"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v1, v2}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->WAITER_THREAD_OFFSET:J

    .line 1387
    const-string v2, "next"

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v1, v0}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    move-result-wide v2

    sput-wide v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->WAITER_NEXT_OFFSET:J

    .line 1388
    sput-object v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->UNSAFE:Lsun/misc/Unsafe;
    :try_end_52
    .catch Ljava/lang/NoSuchFieldException; {:try_start_12 .. :try_end_52} :catch_53

    return-void

    :catch_53
    move-exception v0

    .line 1390
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :catch_5a
    move-exception v0

    .line 1378
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Could not initialize intrinsics"

    invoke-virtual {v0}, Ljava/security/PrivilegedActionException;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 1347
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$1;)V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$1;)V
    .registers 2

    .line 1347
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;-><init>()V

    return-void
.end method


# virtual methods
.method casListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Z
    .registers 10

    .line 1414
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->UNSAFE:Lsun/misc/Unsafe;

    sget-wide v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->LISTENERS_OFFSET:J

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method casValue(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 10

    .line 1448
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->UNSAFE:Lsun/misc/Unsafe;

    sget-wide v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->VALUE_OFFSET:J

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method casWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Z
    .registers 10

    .line 1408
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->UNSAFE:Lsun/misc/Unsafe;

    sget-wide v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->WAITERS_OFFSET:J

    move-object v1, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method gasListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    .registers 5

    .line 1421
    :cond_0
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->listeners:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$700(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    move-result-object v0

    if-ne p2, v0, :cond_7

    goto :goto_d

    .line 1425
    :cond_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->casListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_d
    return-object v0
.end method

.method gasWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    .registers 5

    .line 1435
    :cond_0
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->waiters:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    invoke-static {p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$800(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    move-result-object v0

    if-ne p2, v0, :cond_7

    goto :goto_d

    .line 1439
    :cond_7
    invoke-virtual {p0, p1, v0, p2}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->casWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_d
    return-object v0
.end method

.method putNext(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)V
    .registers 5

    .line 1401
    sget-object p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->UNSAFE:Lsun/misc/Unsafe;

    sget-wide v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->WAITER_NEXT_OFFSET:J

    invoke-virtual {p0, p1, v0, v1, p2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method

.method putThread(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Ljava/lang/Thread;)V
    .registers 5

    .line 1396
    sget-object p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->UNSAFE:Lsun/misc/Unsafe;

    sget-wide v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$UnsafeAtomicHelper;->WAITER_THREAD_OFFSET:J

    invoke-virtual {p0, p1, v0, v1, p2}, Lsun/misc/Unsafe;->putObject(Ljava/lang/Object;JLjava/lang/Object;)V

    return-void
.end method
