.class public final Ljdk/internal/misc/VirtualThreads;
.super Ljava/lang/Object;
.source "VirtualThreads.java"


# static fields
.field private static final blacklist JLA:Ljava/lang/JavaLangAccess;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 41
    invoke-static {}, Ljdk/internal/access/SharedSecrets;->getJavaLangAccess()Ljava/lang/JavaLangAccess;

    move-result-object v0

    sput-object v0, Ljdk/internal/misc/VirtualThreads;->JLA:Ljava/lang/JavaLangAccess;

    .line 42
    sget-object v0, Ljdk/internal/misc/VirtualThreads;->JLA:Ljava/lang/JavaLangAccess;

    if-eqz v0, :cond_b

    .line 45
    return-void

    .line 43
    :cond_b
    new-instance v0, Ljava/lang/InternalError;

    const-string v1, "JavaLangAccess not setup"

    invoke-direct {v0, v1}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist park()V
    .registers 1

    .line 56
    sget-object v0, Ljdk/internal/misc/VirtualThreads;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0}, Ljava/lang/JavaLangAccess;->parkVirtualThread()V

    .line 57
    return-void
.end method

.method public static blacklist park(J)V
    .registers 3
    .param p0, "nanos"    # J

    .line 69
    sget-object v0, Ljdk/internal/misc/VirtualThreads;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0, p1}, Ljava/lang/JavaLangAccess;->parkVirtualThread(J)V

    .line 70
    return-void
.end method

.method public static blacklist parkUntil(J)V
    .registers 6
    .param p0, "deadline"    # J

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long v0, p0, v0

    .line 83
    .local v0, "millis":J
    sget-object v2, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, v0, v1, v3}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v2

    .line 84
    .local v2, "nanos":J
    invoke-static {v2, v3}, Ljdk/internal/misc/VirtualThreads;->park(J)V

    .line 85
    return-void
.end method

.method public static blacklist unpark(Ljava/lang/Thread;)V
    .registers 2
    .param p0, "thread"    # Ljava/lang/Thread;

    .line 95
    sget-object v0, Ljdk/internal/misc/VirtualThreads;->JLA:Ljava/lang/JavaLangAccess;

    invoke-virtual {v0, p0}, Ljava/lang/JavaLangAccess;->unparkVirtualThread(Ljava/lang/Thread;)V

    .line 96
    return-void
.end method
