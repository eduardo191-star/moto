.class public Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;
.super Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
.source "NativeCronetEngineBuilderImpl.java"


# static fields
.field private static final blacklist sCronetSource:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

.field private static final blacklist sLogCronetInitializationRef:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 23
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->sLogCronetInitializationRef:Ljava/util/concurrent/atomic/AtomicLong;

    .line 30
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->computeCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->sCronetSource:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 38
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->sCronetSource:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;-><init>(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)V

    .line 39
    return-void
.end method

.method private static blacklist computeCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;
    .registers 3

    .line 42
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 43
    .local v0, "implClassLoader":Ljava/lang/ClassLoader;
    sget-boolean v1, Landroid/net/http/internal/org/chromium/build/BuildConfig;->CRONET_FOR_AOSP_BUILD:Z

    if-eqz v1, :cond_d

    .line 44
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;->CRONET_SOURCE_PLATFORM:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    return-object v1

    .line 47
    :cond_d
    const-class v1, Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 48
    .local v1, "apiClassLoader":Ljava/lang/ClassLoader;
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1c

    .line 49
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;->CRONET_SOURCE_PLAY_SERVICES:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    return-object v2

    .line 52
    :cond_1c
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;->CRONET_SOURCE_STATICALLY_LINKED:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    return-object v2
.end method

.method static blacklist getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;
    .registers 1

    .line 56
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->sCronetSource:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    return-object v0
.end method


# virtual methods
.method public blacklist build()Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
    .registers 6

    .line 67
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 69
    .local v0, "startUptimeMillis":J
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getUserAgent()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_11

    .line 70
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getDefaultUserAgent()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;

    .line 73
    :cond_11
    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-direct {v2, p0, v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;J)V

    .line 77
    .local v2, "engine":Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;
    const-wide/16 v3, 0x0

    iput-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->mMockCertVerifier:J

    .line 79
    return-object v2
.end method

.method protected blacklist getLogCronetInitializationRef()J
    .registers 6

    .line 61
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->sLogCronetInitializationRef:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;->generateId()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    .line 62
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->sLogCronetInitializationRef:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    return-wide v0
.end method
