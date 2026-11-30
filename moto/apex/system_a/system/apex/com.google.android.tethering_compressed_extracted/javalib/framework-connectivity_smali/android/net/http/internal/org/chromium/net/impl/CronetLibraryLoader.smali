.class public Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;
.super Ljava/lang/Object;
.source "CronetLibraryLoader.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist LIBRARY_NAME:Ljava/lang/String;

.field public static final blacklist TAG:Ljava/lang/String;

.field private static final blacklist TESTING_LIBRARY_NAME:Ljava/lang/String;

.field public static final blacklist TRACE_NET_LOG_SYSTEM_PROPERTY_KEY:Ljava/lang/String; = "debug.cronet.trace_netlog"

.field private static final blacklist sHttpFlagsLoaded:Landroid/os/ConditionVariable;

.field private static final blacklist sInitThread:Landroid/os/HandlerThread;

.field private static blacklist sInitialized:Z

.field private static final blacklist sLoadLock:Ljava/lang/Object;

.field private static blacklist sSwitchToTestLibrary:Z

.field private static final blacklist sWaitForLibLoad:Landroid/os/ConditionVariable;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 35
    nop

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sLoadLock:Ljava/lang/Object;

    .line 44
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mainlinecronet."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->LIBRARY_NAME:Ljava/lang/String;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->LIBRARY_NAME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_for_testing"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TESTING_LIBRARY_NAME:Ljava/lang/String;

    .line 47
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TAG:Ljava/lang/String;

    .line 51
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "CronetInit"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    .line 54
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    .line 56
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sHttpFlagsLoaded:Landroid/os/ConditionVariable;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist ensureInitialized(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;)Z
    .registers 3
    .param p0, "applicationContext"    # Landroid/content/Context;
    .param p1, "builder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;

    .line 70
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->ensureInitialized(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;Z)Z

    move-result v0

    return v0
.end method

.method public static blacklist ensureInitialized(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;Z)Z
    .registers 9
    .param p0, "applicationContext"    # Landroid/content/Context;
    .param p1, "builder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .param p2, "libAlreadyLoaded"    # Z

    .line 103
    const-string v0, "CronetLibraryLoader#ensureInitialized"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 104
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sLoadLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_9
    .catchall {:try_start_6 .. :try_end_9} :catchall_f3

    .line 105
    :try_start_9
    sget-boolean v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitialized:Z

    if-eqz v2, :cond_15

    monitor-exit v1
    :try_end_e
    .catchall {:try_start_9 .. :try_end_e} :catchall_f0

    .line 169
    if-eqz v0, :cond_13

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 105
    :cond_13
    const/4 v1, 0x0

    return v1

    .line 110
    :cond_15
    :try_start_15
    const-string v2, "cronet"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/CommandLine;->init([Ljava/lang/String;)V

    .line 112
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->initApplicationContext(Landroid/content/Context;)V

    .line 120
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->isAlive()Z

    move-result v2

    if-nez v2, :cond_4e

    .line 121
    const-string v2, "CronetLibraryLoader#ensureInitialized starting init thread"

    .line 122
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2
    :try_end_2f
    .catchall {:try_start_15 .. :try_end_2f} :catchall_f0

    .line 124
    .local v2, "startInitThreadTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_2f
    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->start()V

    .line 125
    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->postToInitThread(Ljava/lang/Runnable;)V
    :try_end_3c
    .catchall {:try_start_2f .. :try_end_3c} :catchall_42

    .line 129
    if-eqz v2, :cond_4e

    :try_start_3e
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_f0

    goto :goto_4e

    .line 121
    :catchall_42
    move-exception v3

    if-eqz v2, :cond_4d

    :try_start_45
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_4d

    :catchall_49
    move-exception v4

    :try_start_4a
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "applicationContext":Landroid/content/Context;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "libAlreadyLoaded":Z
    :cond_4d
    :goto_4d
    throw v3

    .line 131
    .end local v2    # "startInitThreadTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "applicationContext":Landroid/content/Context;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "libAlreadyLoaded":Z
    :cond_4e
    :goto_4e
    if-nez p2, :cond_7b

    .line 132
    const-string v2, "CronetLibraryLoader#ensureInitialized loading native library"

    .line 133
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2
    :try_end_56
    .catchall {:try_start_4a .. :try_end_56} :catchall_f0

    .line 136
    .local v2, "loadLibTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_56
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->libraryLoader()Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$LibraryLoader;

    move-result-object v3

    if-eqz v3, :cond_66

    .line 137
    invoke-virtual {p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->libraryLoader()Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$LibraryLoader;

    move-result-object v3

    sget-object v4, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->LIBRARY_NAME:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$LibraryLoader;->loadLibrary(Ljava/lang/String;)V

    goto :goto_69

    .line 139
    :cond_66
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->loadLibrary()V
    :try_end_69
    .catchall {:try_start_56 .. :try_end_69} :catchall_6f

    .line 141
    :goto_69
    if-eqz v2, :cond_7b

    :try_start_6b
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_f0

    goto :goto_7b

    .line 132
    :catchall_6f
    move-exception v3

    if-eqz v2, :cond_7a

    :try_start_72
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_76

    goto :goto_7a

    :catchall_76
    move-exception v4

    :try_start_77
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "applicationContext":Landroid/content/Context;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "libAlreadyLoaded":Z
    :cond_7a
    :goto_7a
    throw v3

    .line 143
    .end local v2    # "loadLibTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "applicationContext":Landroid/content/Context;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "libAlreadyLoaded":Z
    :cond_7b
    :goto_7b
    const-string v2, "CronetLibraryLoader#ensureInitialized calling nativeInit"

    .line 144
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2
    :try_end_81
    .catchall {:try_start_77 .. :try_end_81} :catchall_f0

    .line 146
    .local v2, "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_81
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getInstance()Landroid/net/http/internal/org/chromium/base/CommandLine;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/CommandLine;->switchToNativeImpl()V

    .line 147
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v3

    .line 148
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetManifest;->shouldUsePerfetto(Landroid/content/Context;)Z

    move-result v4

    invoke-interface {v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->nativeInit(Z)V
    :try_end_93
    .catchall {:try_start_81 .. :try_end_93} :catchall_e4

    .line 149
    if-eqz v2, :cond_98

    :try_start_95
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 150
    .end local v2    # "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_98
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v2

    .line 151
    .local v2, "implVersion":Ljava/lang/String;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v3

    invoke-interface {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->getCronetVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_cc

    .line 158
    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TAG:Ljava/lang/String;

    const-string v4, "Cronet version: %s, arch: %s"

    const-string v5, "os.arch"

    .line 162
    invoke-static {v5}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 158
    invoke-static {v3, v4, v2, v5}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 163
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->setNativeLoggingLevel()V

    .line 164
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->onNativeTracingReady()V

    .line 165
    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    invoke-virtual {v3}, Landroid/os/ConditionVariable;->open()V

    .line 166
    const/4 v3, 0x1

    sput-boolean v3, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitialized:Z

    .line 167
    monitor-exit v1
    :try_end_c6
    .catchall {:try_start_95 .. :try_end_c6} :catchall_f0

    .line 169
    if-eqz v0, :cond_cb

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 167
    :cond_cb
    return v3

    .line 152
    :cond_cc
    :try_start_cc
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "Expected Cronet version number %s, actual version number %s."

    .line 156
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v5

    invoke-interface {v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->getCronetVersion()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v2, v5}, [Ljava/lang/Object;

    move-result-object v5

    .line 153
    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "applicationContext":Landroid/content/Context;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "libAlreadyLoaded":Z
    throw v3
    :try_end_e4
    .catchall {:try_start_cc .. :try_end_e4} :catchall_f0

    .line 143
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .local v2, "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "applicationContext":Landroid/content/Context;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "libAlreadyLoaded":Z
    :catchall_e4
    move-exception v3

    if-eqz v2, :cond_ef

    :try_start_e7
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_ea
    .catchall {:try_start_e7 .. :try_end_ea} :catchall_eb

    goto :goto_ef

    :catchall_eb
    move-exception v4

    :try_start_ec
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "applicationContext":Landroid/content/Context;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "libAlreadyLoaded":Z
    :cond_ef
    :goto_ef
    throw v3

    .line 168
    .end local v2    # "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "applicationContext":Landroid/content/Context;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "libAlreadyLoaded":Z
    :catchall_f0
    move-exception v2

    monitor-exit v1
    :try_end_f2
    .catchall {:try_start_ec .. :try_end_f2} :catchall_f0

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "applicationContext":Landroid/content/Context;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "libAlreadyLoaded":Z
    :try_start_f2
    throw v2
    :try_end_f3
    .catchall {:try_start_f2 .. :try_end_f3} :catchall_f3

    .line 103
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "applicationContext":Landroid/content/Context;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "libAlreadyLoaded":Z
    :catchall_f3
    move-exception v1

    if-eqz v0, :cond_fe

    :try_start_f6
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_f9
    .catchall {:try_start_f6 .. :try_end_f9} :catchall_fa

    goto :goto_fe

    :catchall_fa
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_fe
    :goto_fe
    throw v1
.end method

.method private static blacklist ensureInitializedFromNative()V
    .registers 3

    .line 350
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 351
    .local v0, "applicationContext":Landroid/content/Context;
    nop

    .line 352
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->ensureInitialized(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;Z)Z

    .line 353
    return-void
.end method

.method private static blacklist getBaseFeatureOverrides()[B
    .registers 2

    .line 316
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 317
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v1

    .line 315
    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/HttpFlagsForImpl;->getHttpFlags(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    move-result-object v0

    .line 314
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeature;->getOverrides(Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;)Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/BaseFeatureOverrides;->toByteArray()[B

    move-result-object v0

    .line 314
    return-object v0
.end method

.method private static blacklist getDefaultUserAgent()Ljava/lang/String;
    .registers 1

    .line 331
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/UserAgent;->getDefault()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getTraceNetLogCaptureMode()I
    .registers 6

    .line 203
    const/4 v0, 0x0

    .line 204
    .local v0, "traceNetLogCaptureMode":I
    nop

    .line 205
    const-string v1, "debug.cronet.trace_netlog"

    const-string v2, "heavily_redacted"

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsSystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 207
    .local v3, "requestedTraceNetLogCaptureMode":Ljava/lang/String;
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    .line 208
    const/4 v0, 0x0

    goto :goto_37

    .line 209
    :cond_12
    const-string v2, "on"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    .line 212
    const/4 v0, 0x1

    goto :goto_37

    .line 213
    :cond_1c
    const-string v2, "include_sensitive"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_26

    .line 214
    const/4 v0, 0x2

    goto :goto_37

    .line 215
    :cond_26
    const-string v2, "everything"

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    .line 216
    const/4 v0, 0x3

    goto :goto_37

    .line 218
    :cond_30
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TAG:Ljava/lang/String;

    const-string v4, "Unknown value for %s system property, ignoring: %s"

    invoke-static {v2, v4, v1, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 225
    :goto_37
    if-lez v0, :cond_67

    .line 226
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->get()Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/AndroidOsBuild;->getType()Ljava/lang/String;

    move-result-object v2

    .line 227
    .local v2, "buildType":Ljava/lang/String;
    const-string v4, "userdebug"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_67

    .line 228
    const-string v4, "eng"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_67

    .line 229
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v4, v4, 0x2

    if-nez v4, :cond_67

    .line 232
    sget-object v4, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TAG:Ljava/lang/String;

    const-string v5, "Ignoring requested Cronet trace netlog capture mode (%s=%s) because neither the device nor app are debuggable"

    invoke-static {v4, v5, v1, v3}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 238
    const/4 v0, 0x0

    .line 242
    .end local v2    # "buildType":Ljava/lang/String;
    :cond_67
    return v0
.end method

.method public static blacklist getTraceNetLogCaptureModeForTesting()I
    .registers 1

    .line 289
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v0

    invoke-interface {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->getTraceNetLogCaptureModeForTesting()I

    move-result v0

    return v0
.end method

.method static blacklist initializeOnInitThread()V
    .registers 5

    .line 250
    nop

    .line 251
    const-string v0, "CronetLibraryLoader#initializeOnInitThread"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 252
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    nop

    .line 259
    :try_start_8
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 260
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v2

    .line 258
    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/impl/HttpFlagsForImpl;->getHttpFlags(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    .line 261
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sHttpFlagsLoaded:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->open()V

    .line 262
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->init()Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;

    .line 263
    new-instance v1, Landroid/net/http/internal/org/chromium/net/RegistrationPolicyAlwaysRegister;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/RegistrationPolicyAlwaysRegister;-><init>()V

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifier;->setAutoDetectConnectivityState(Landroid/net/http/internal/org/chromium/net/NetworkChangeNotifierAutoDetect$RegistrationPolicy;Z)V

    .line 266
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->getTraceNetLogCaptureMode()I

    move-result v1

    .line 268
    .local v1, "traceNetLogCaptureMode":I
    const-string v2, "CronetLibraryLoader#initializeOnInitThread waiting on library load"

    .line 269
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2
    :try_end_2e
    .catchall {:try_start_8 .. :try_end_2e} :catchall_68

    .line 272
    .local v2, "libLoadTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_2e
    sget-object v3, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sWaitForLibLoad:Landroid/os/ConditionVariable;

    invoke-virtual {v3}, Landroid/os/ConditionVariable;->block()V
    :try_end_33
    .catchall {:try_start_2e .. :try_end_33} :catchall_5c

    .line 273
    if-eqz v2, :cond_38

    :try_start_35
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 275
    .end local v2    # "libLoadTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_38
    const-string v2, "CronetLibraryLoader#ensureInitialized calling cronetInitOnInitThread"

    .line 276
    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2
    :try_end_3e
    .catchall {:try_start_35 .. :try_end_3e} :catchall_68

    .line 283
    .local v2, "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_3e
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v3

    invoke-interface {v3, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->cronetInitOnInitThread(I)V
    :try_end_45
    .catchall {:try_start_3e .. :try_end_45} :catchall_50

    .line 284
    if-eqz v2, :cond_4a

    :try_start_47
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_4a
    .catchall {:try_start_47 .. :try_end_4a} :catchall_68

    .line 285
    .end local v1    # "traceNetLogCaptureMode":I
    .end local v2    # "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_4a
    if-eqz v0, :cond_4f

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 286
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_4f
    return-void

    .line 275
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v1    # "traceNetLogCaptureMode":I
    .restart local v2    # "nativeInitTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_50
    move-exception v3

    if-eqz v2, :cond_5b

    :try_start_53
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    :catchall_57
    move-exception v4

    :try_start_58
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_5b
    :goto_5b
    throw v3
    :try_end_5c
    .catchall {:try_start_58 .. :try_end_5c} :catchall_68

    .line 268
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .local v2, "libLoadTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_5c
    move-exception v3

    if-eqz v2, :cond_67

    :try_start_5f
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_62
    .catchall {:try_start_5f .. :try_end_62} :catchall_63

    goto :goto_67

    :catchall_63
    move-exception v4

    :try_start_64
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_67
    :goto_67
    throw v3
    :try_end_68
    .catchall {:try_start_64 .. :try_end_68} :catchall_68

    .line 250
    .end local v1    # "traceNetLogCaptureMode":I
    .end local v2    # "libLoadTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_68
    move-exception v1

    if-eqz v0, :cond_73

    :try_start_6b
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_6f

    goto :goto_73

    :catchall_6f
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_73
    :goto_73
    throw v1
.end method

.method static synthetic blacklist lambda$ensureInitialized$0()V
    .registers 0

    .line 127
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->initializeOnInitThread()V

    .line 128
    return-void
.end method

.method public static blacklist loadLibrary()V
    .registers 2

    .line 83
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sSwitchToTestLibrary:Z

    if-eqz v0, :cond_12

    .line 84
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TESTING_LIBRARY_NAME:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 88
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v0

    const/4 v1, -0x2

    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->setMinLogLevel(I)V

    goto :goto_17

    .line 90
    :cond_12
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->LIBRARY_NAME:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 92
    :goto_17
    return-void
.end method

.method private static blacklist onInitThread()Z
    .registers 2

    .line 199
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public static blacklist postToInitThread(Ljava/lang/Runnable;)V
    .registers 3
    .param p0, "r"    # Ljava/lang/Runnable;

    .line 294
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->onInitThread()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 295
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    goto :goto_18

    .line 297
    :cond_a
    new-instance v0, Landroid/os/Handler;

    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sInitThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 299
    :goto_18
    return-void
.end method

.method public static blacklist preload()V
    .registers 0

    .line 78
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->loadLibrary()V

    .line 79
    return-void
.end method

.method private static blacklist setNativeLoggingLevel()V
    .registers 3

    .line 173
    sget-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sSwitchToTestLibrary:Z

    if-eqz v0, :cond_5

    .line 175
    return-void

    .line 179
    :cond_5
    const-string v0, "chromium"

    .line 185
    .local v0, "nativeLogTag":Ljava/lang/String;
    const/4 v1, 0x2

    const-string v2, "chromium"

    invoke-static {v2, v1}, Landroid/net/http/internal/org/chromium/base/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 186
    const/4 v1, -0x2

    .local v1, "loggingLevel":I
    goto :goto_1a

    .line 187
    .end local v1    # "loggingLevel":I
    :cond_12
    const/4 v1, 0x3

    invoke-static {v2, v1}, Landroid/net/http/internal/org/chromium/base/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 188
    const/4 v1, -0x1

    .line 194
    .restart local v1    # "loggingLevel":I
    :goto_1a
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader$Natives;->setMinLogLevel(I)V

    .line 195
    return-void

    .line 192
    .end local v1    # "loggingLevel":I
    :cond_22
    return-void
.end method

.method private static blacklist setNetworkThreadPriorityOnNetworkThread(I)V
    .registers 4
    .param p0, "priority"    # I

    .line 357
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setting network thread priority to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/Log;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 358
    invoke-static {p0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 359
    return-void
.end method

.method public static blacklist switchToTestLibrary()V
    .registers 1

    .line 96
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->sSwitchToTestLibrary:Z

    .line 97
    return-void
.end method
