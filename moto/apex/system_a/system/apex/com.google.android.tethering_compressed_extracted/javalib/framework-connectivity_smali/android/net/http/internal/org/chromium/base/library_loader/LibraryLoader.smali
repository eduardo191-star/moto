.class public Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
.super Ljava/lang/Object;
.source "LibraryLoader.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;,
        Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$LoadState;,
        Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$Natives;,
        Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$CreatedIn;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final blacklist DEBUG:Z = false

.field private static final blacklist TAG:Ljava/lang/String; = "LibraryLoader"

.field private static blacklist sBrowserStartupBlockedForTesting:Z

.field private static blacklist sEnableStateForTesting:Z

.field private static blacklist sInstance:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

.field public static blacklist sLoadFailedCallback:Landroid/net/http/internal/org/chromium/base/Callback;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/UnsatisfiedLinkError;",
            ">;"
        }
    .end annotation
.end field

.field public static blacklist sOverrideNativeLibraryCannotBeLoadedForTesting:Z


# instance fields
.field private blacklist mFallbackToSystemLinker:Z

.field private volatile blacklist mInitialized:Z

.field private blacklist mInitializedForTesting:Z

.field private blacklist mLibraryPreloader:Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;

.field private blacklist mLibraryPreloaderCalled:Z

.field private blacklist mLibraryProcessType:I

.field private blacklist mLinker:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

.field private volatile blacklist mLoadState:I

.field private blacklist mLoadStateForTesting:I

.field private blacklist mLoadedByZygote:Z

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mMediator:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;

.field private blacklist mUseChromiumLinker:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmFallbackToSystemLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;Z)V
    .registers 2

    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mFallbackToSystemLinker:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getLinker()Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$museChromiumLinker(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)Z
    .registers 1

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->useChromiumLinker()Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 52
    nop

    .line 61
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sInstance:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    return-void
.end method

.method protected constructor blacklist <init>()V
    .registers 2

    .line 410
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/NativeLibraries;->sUseLinker:Z

    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mUseChromiumLinker:Z

    .line 109
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;-><init>(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mMediator:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;

    .line 112
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    .line 414
    return-void
.end method

.method private blacklist ensureCommandLineSwitched()V
    .registers 2

    .line 742
    nop

    .line 744
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_b

    .line 745
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->init([Ljava/lang/String;)V

    .line 747
    :cond_b
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getInstance()Landroid/net/http/internal/org/chromium/base/CommandLine;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->switchToNativeImpl()V

    .line 748
    return-void
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .registers 1

    .line 406
    sget-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sInstance:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    return-object v0
.end method

.method private blacklist getLinker()Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
    .registers 3

    .line 493
    nop

    .line 494
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 495
    :try_start_4
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLinker:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    if-nez v1, :cond_f

    new-instance v1, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;-><init>()V

    iput-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLinker:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    .line 496
    :cond_f
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLinker:Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    monitor-exit v0

    return-object v1

    .line 497
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_4 .. :try_end_15} :catchall_13

    throw v1
.end method

.method private blacklist initializeAlreadyLocked()V
    .registers 4

    .line 761
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitialized:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    .line 762
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v0, :cond_b

    .line 763
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitializedForTesting:Z

    .line 765
    :cond_b
    return-void

    .line 767
    :cond_c
    nop

    .line 769
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->ensureCommandLineSwitched()V

    .line 773
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoaderJni;->get()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$Natives;

    move-result-object v0

    iget v2, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryProcessType:I

    invoke-interface {v0, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$Natives;->libraryLoaded(I)Z

    move-result v0

    const-string v2, "LibraryLoader"

    if-eqz v0, :cond_32

    .line 781
    const-string v0, "Successfully loaded native library"

    invoke-static {v2, v0}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/metrics/UmaRecorderHolder;->onLibraryLoaded()V

    .line 785
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->onNativeTracingReady()V

    .line 791
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitialized:Z

    .line 792
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v0, :cond_31

    .line 793
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitializedForTesting:Z

    .line 795
    :cond_31
    return-void

    .line 774
    :cond_32
    const-string v0, "error calling LibraryLoaderJni.get().libraryLoaded"

    invoke-static {v2, v0}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 775
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/ProcessInitException;

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/ProcessInitException;-><init>(I)V

    throw v0
.end method

.method public static blacklist isBrowserProcessStartupBlockedForTesting()Z
    .registers 1

    .line 867
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sBrowserStartupBlockedForTesting:Z

    return v0
.end method

.method private blacklist isMainDexLoaded()Z
    .registers 3

    .line 582
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_e

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v0, :cond_d

    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    if-lt v0, v1, :cond_e

    :cond_d
    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    return v1
.end method

.method static synthetic blacklist lambda$setLibraryLoaderForTesting$0(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)V
    .registers 1
    .param p0, "oldValue"    # Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    .line 808
    sput-object p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sInstance:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    return-void
.end method

.method static synthetic blacklist lambda$setLoadFailedCallbackForTesting$2()V
    .registers 1

    .line 859
    const/4 v0, 0x0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sLoadFailedCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    return-void
.end method

.method static synthetic blacklist lambda$setOverrideNativeLibraryCannotBeLoadedForTesting$1()V
    .registers 1

    .line 854
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sOverrideNativeLibraryCannotBeLoadedForTesting:Z

    return-void
.end method

.method private blacklist loadWithChromiumLinker(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V
    .registers 7
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "library"    # Ljava/lang/String;

    .line 652
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getLinker()Landroid/net/http/internal/org/chromium/base/library_loader/Linker;

    move-result-object v0

    .line 653
    .local v0, "linker":Landroid/net/http/internal/org/chromium/base/library_loader/Linker;
    iget-object v1, p1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 654
    .local v1, "sourceDir":Ljava/lang/String;
    const-string v2, "LibraryLoader"

    const-string v3, "Loading %s from within %s"

    invoke-static {v2, v3, p2, v1}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 655
    invoke-virtual {v0, p2}, Landroid/net/http/internal/org/chromium/base/library_loader/Linker;->loadLibrary(Ljava/lang/String;)V

    .line 656
    return-void
.end method

.method private blacklist loadWithSystemLinkerAlreadyLocked(Landroid/content/pm/ApplicationInfo;Z)V
    .registers 7
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "inZygote"    # Z

    .line 661
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->setEnvForNative()V

    .line 662
    iget-object v0, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->preloadAlreadyLocked(Ljava/lang/String;Z)V

    .line 663
    sget-object v0, Landroid/net/http/internal/org/chromium/build/NativeLibraries;->LIBRARIES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_16

    aget-object v3, v0, v2

    .line 664
    .local v3, "library":Ljava/lang/String;
    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 663
    .end local v3    # "library":Ljava/lang/String;
    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 666
    :cond_16
    return-void
.end method

.method private blacklist logLinkerUsed()V
    .registers 4

    .line 470
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->useChromiumLinker()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const-string v1, "LibraryLoader"

    const-string v2, "Configuration: useChromiumLinker() = %b"

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 471
    return-void
.end method

.method public static blacklist mainProcessIntendsToProvideRelroFd()Z
    .registers 2

    .line 151
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-gt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private blacklist preloadAlreadyLocked(Ljava/lang/String;Z)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "inZygote"    # Z

    .line 558
    const-string v0, "LibraryLoader.preloadAlreadyLocked"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0

    .line 560
    .local v0, "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    nop

    .line 561
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryPreloader:Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;

    if-eqz v1, :cond_17

    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryPreloaderCalled:Z

    if-nez v1, :cond_17

    .line 562
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryPreloader:Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;->loadLibrary(Ljava/lang/String;)I

    .line 563
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryPreloaderCalled:Z
    :try_end_17
    .catchall {:try_start_7 .. :try_end_17} :catchall_1d

    .line 565
    :cond_17
    if-eqz v0, :cond_1c

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V

    .line 566
    .end local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_1c
    return-void

    .line 558
    .restart local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :catchall_1d
    move-exception v1

    if-eqz v0, :cond_28

    :try_start_20
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_23
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    goto :goto_28

    :catchall_24
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_28
    :goto_28
    throw v1
.end method

.method public static blacklist setBrowserProcessStartupBlockedForTesting()V
    .registers 1

    .line 863
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sBrowserStartupBlockedForTesting:Z

    .line 864
    return-void
.end method

.method public static blacklist setEnvForNative()V
    .registers 3

    .line 819
    sget-boolean v0, Landroid/net/http/internal/org/chromium/build/BuildConfig;->IS_UBSAN:Z

    if-eqz v0, :cond_15

    .line 822
    :try_start_4
    const-string v0, "UBSAN_OPTIONS"

    const-string v1, "print_stacktrace=1 stack_trace_format=\'#%n pc %o %m\' handle_segv=0 handle_sigbus=0 handle_sigfpe=0"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Landroid/system/Os;->setenv(Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_c} :catch_d

    .line 829
    goto :goto_15

    .line 827
    :catch_d
    move-exception v0

    .line 828
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "LibraryLoader"

    const-string v2, "failed to set UBSAN_OPTIONS"

    invoke-static {v1, v2, v0}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 831
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_15
    :goto_15
    return-void
.end method

.method protected static blacklist setLibrariesLoadedForNativeTests()V
    .registers 4

    .line 843
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getInstance()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    move-result-object v0

    .line 844
    .local v0, "self":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    const/4 v1, 0x2

    iput v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    .line 845
    const/4 v2, 0x1

    iput-boolean v2, v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitialized:Z

    .line 846
    sget-boolean v3, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v3, :cond_12

    .line 847
    iput-boolean v2, v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitializedForTesting:Z

    .line 848
    iput v1, v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    .line 850
    :cond_12
    return-void
.end method

.method public static blacklist setLibraryLoaderForTesting(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)V
    .registers 3
    .param p0, "loader"    # Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 806
    sget-object v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sInstance:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    .line 807
    .local v0, "oldValue":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    sput-object p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sInstance:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;

    .line 808
    new-instance v1, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$$ExternalSyntheticLambda2;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 809
    return-void
.end method

.method public static blacklist setLoadFailedCallbackForTesting(Landroid/net/http/internal/org/chromium/base/Callback;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/http/internal/org/chromium/base/Callback<",
            "Ljava/lang/UnsatisfiedLinkError;",
            ">;)V"
        }
    .end annotation

    .line 858
    .local p0, "callback":Landroid/net/http/internal/org/chromium/base/Callback;, "Landroid/net/http/internal/org/chromium/base/Callback<Ljava/lang/UnsatisfiedLinkError;>;"
    sput-object p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sLoadFailedCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    .line 859
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 860
    return-void
.end method

.method public static blacklist setOverrideNativeLibraryCannotBeLoadedForTesting()V
    .registers 1

    .line 853
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sOverrideNativeLibraryCannotBeLoadedForTesting:Z

    .line 854
    new-instance v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 855
    return-void
.end method

.method private blacklist useChromiumLinker()Z
    .registers 2

    .line 478
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mUseChromiumLinker:Z

    return v0
.end method


# virtual methods
.method public blacklist assertCompatibleProcessType(I)V
    .registers 2
    .param p1, "libraryProcessType"    # I

    .line 756
    nop

    .line 757
    return-void
.end method

.method public blacklist ensureInitialized()V
    .registers 2

    .line 513
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 514
    :cond_7
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->ensureMainDexInitialized()V

    .line 515
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadNonMainDex()V

    .line 516
    return-void
.end method

.method public blacklist ensureMainDexInitialized()V
    .registers 4

    .line 529
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 531
    nop

    .line 532
    :try_start_4
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    .line 531
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadMainDexAlreadyLocked(Landroid/content/pm/ApplicationInfo;Z)V

    .line 533
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->initializeAlreadyLocked()V

    .line 534
    monitor-exit v0

    .line 535
    return-void

    .line 534
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_4 .. :try_end_17} :catchall_15

    throw v1
.end method

.method public blacklist getLibraryProcessType()I
    .registers 2

    .line 436
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryProcessType:I

    return v0
.end method

.method public final blacklist getMediator()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;
    .registers 2

    .line 402
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mMediator:Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;

    return-object v0
.end method

.method public blacklist initialize()V
    .registers 3

    .line 646
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 647
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->initializeAlreadyLocked()V

    .line 648
    monitor-exit v0

    .line 649
    return-void

    .line 648
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public blacklist isInitialized()Z
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 594
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitialized:Z

    if-eqz v0, :cond_14

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->isLoaded()Z

    move-result v0

    if-eqz v0, :cond_14

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitializedForTesting:Z

    if-eqz v0, :cond_14

    :cond_12
    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public blacklist isLoaded()Z
    .registers 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 577
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_f

    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v0, :cond_d

    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    if-ne v0, v1, :cond_f

    :cond_d
    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method public blacklist isLoadedByZygote()Z
    .registers 3

    .line 502
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 503
    :try_start_3
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadedByZygote:Z

    monitor-exit v0

    return v1

    .line 504
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method protected blacklist loadMainDexAlreadyLocked(Landroid/content/pm/ApplicationInfo;Z)V
    .registers 11
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;
    .param p2, "inZygote"    # Z

    .line 673
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_10

    .line 674
    sget-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v0, :cond_f

    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    if-nez v0, :cond_f

    .line 675
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    .line 677
    :cond_f
    return-void

    .line 679
    :cond_10
    :try_start_10
    const-string v0, "LibraryLoader.loadMainDexAlreadyLocked"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/TraceEvent;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_10 .. :try_end_16} :catch_73

    .line 680
    .local v0, "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    nop

    .line 681
    nop

    .line 683
    :try_start_18
    new-instance v2, Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;

    invoke-direct {v2}, Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;-><init>()V

    .line 684
    .local v2, "uptimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;
    new-instance v3, Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;

    invoke-direct {v3}, Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;-><init>()V

    .line 686
    .local v3, "threadTimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;
    sget-boolean v4, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sOverrideNativeLibraryCannotBeLoadedForTesting:Z

    if-nez v4, :cond_61

    .line 690
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->useChromiumLinker()Z

    move-result v4

    if-eqz v4, :cond_3a

    iget-boolean v4, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mFallbackToSystemLinker:Z

    if-nez v4, :cond_3a

    .line 694
    nop

    .line 695
    sget-object v4, Landroid/net/http/internal/org/chromium/build/NativeLibraries;->LIBRARIES:[Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    .line 696
    .local v4, "library":Ljava/lang/String;
    invoke-direct {p0, p1, v4}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadWithChromiumLinker(Landroid/content/pm/ApplicationInfo;Ljava/lang/String;)V

    .line 697
    .end local v4    # "library":Ljava/lang/String;
    goto :goto_3d

    .line 699
    :cond_3a
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadWithSystemLinkerAlreadyLocked(Landroid/content/pm/ApplicationInfo;Z)V

    .line 702
    :goto_3d
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;->getElapsedMillis()J

    move-result-wide v4

    .line 705
    .local v4, "loadTimeMs":J
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    .line 706
    sget-boolean v6, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v6, :cond_49

    .line 707
    iput v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    .line 710
    :cond_49
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getMediator()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;

    move-result-object v1

    invoke-static {v1, v4, v5}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->-$$Nest$mrecordLoadTimeHistogram(Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;J)V

    .line 711
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->getMediator()Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;

    move-result-object v1

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;->getElapsedMillis()J

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader$MultiProcessMediator;->recordLoadThreadTimeHistogram(J)V
    :try_end_5b
    .catchall {:try_start_18 .. :try_end_5b} :catchall_67

    .line 712
    .end local v2    # "uptimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;
    .end local v3    # "threadTimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;
    .end local v4    # "loadTimeMs":J
    if-eqz v0, :cond_60

    :try_start_5d
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_60
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_5d .. :try_end_60} :catch_73

    .line 718
    .end local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    :cond_60
    goto :goto_7d

    .line 687
    .restart local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .restart local v2    # "uptimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;
    .restart local v3    # "threadTimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;
    :cond_61
    :try_start_61
    new-instance v1, Ljava/lang/UnsatisfiedLinkError;

    invoke-direct {v1}, Ljava/lang/UnsatisfiedLinkError;-><init>()V

    .end local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .end local p1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local p2    # "inZygote":Z
    throw v1
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_67

    .line 679
    .end local v2    # "uptimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$UptimeMillisTimer;
    .end local v3    # "threadTimeTimer":Landroid/net/http/internal/org/chromium/base/TimeUtils$CurrentThreadTimeMillisTimer;
    .restart local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .restart local p1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p2    # "inZygote":Z
    :catchall_67
    move-exception v1

    if-eqz v0, :cond_72

    :try_start_6a
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/TraceEvent;->close()V
    :try_end_6d
    .catchall {:try_start_6a .. :try_end_6d} :catchall_6e

    goto :goto_72

    :catchall_6e
    move-exception v2

    :try_start_6f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .end local p1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local p2    # "inZygote":Z
    :cond_72
    :goto_72
    throw v1
    :try_end_73
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_6f .. :try_end_73} :catch_73

    .line 712
    .end local v0    # "te":Landroid/net/http/internal/org/chromium/base/TraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .restart local p1    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .restart local p2    # "inZygote":Z
    :catch_73
    move-exception v0

    .line 713
    .local v0, "e":Ljava/lang/UnsatisfiedLinkError;
    sget-object v1, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sLoadFailedCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    if-eqz v1, :cond_7e

    .line 714
    sget-object v1, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sLoadFailedCallback:Landroid/net/http/internal/org/chromium/base/Callback;

    invoke-interface {v1, v0}, Landroid/net/http/internal/org/chromium/base/Callback;->onResult(Ljava/lang/Object;)V

    .line 719
    .end local v0    # "e":Ljava/lang/UnsatisfiedLinkError;
    :goto_7d
    return-void

    .line 716
    .restart local v0    # "e":Ljava/lang/UnsatisfiedLinkError;
    :cond_7e
    new-instance v1, Landroid/net/http/internal/org/chromium/base/library_loader/ProcessInitException;

    const/4 v2, 0x2

    invoke-direct {v1, v2, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/ProcessInitException;-><init>(ILjava/lang/Throwable;)V

    throw v1
.end method

.method protected blacklist loadNonMainDex()V
    .registers 3

    .line 726
    const/4 v0, 0x2

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    .line 727
    sget-boolean v1, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    if-eqz v1, :cond_9

    .line 728
    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    .line 730
    :cond_9
    return-void
.end method

.method public blacklist loadNow()V
    .registers 2

    .line 603
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadNowOverrideApplicationContext(Landroid/content/Context;)V

    .line 604
    return-void
.end method

.method public blacklist loadNowInZygote(Landroid/content/pm/ApplicationInfo;)V
    .registers 4
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 632
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 633
    nop

    .line 634
    const/4 v1, 0x1

    :try_start_5
    invoke-virtual {p0, p1, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadMainDexAlreadyLocked(Landroid/content/pm/ApplicationInfo;Z)V

    .line 635
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadNonMainDex()V

    .line 636
    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadedByZygote:Z

    .line 637
    monitor-exit v0

    .line 638
    return-void

    .line 637
    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_5 .. :try_end_10} :catchall_11

    throw v1

    :catchall_11
    move-exception v1

    goto :goto_f
.end method

.method public blacklist loadNowOverrideApplicationContext(Landroid/content/Context;)V
    .registers 5
    .param p1, "appContext"    # Landroid/content/Context;

    .line 621
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 622
    :try_start_3
    iget v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadState:I

    if-eqz v1, :cond_16

    .line 623
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    if-ne p1, v1, :cond_e

    goto :goto_16

    .line 624
    :cond_e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Attempt to load again from alternate context."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .end local p1    # "appContext":Landroid/content/Context;
    throw v1

    .line 626
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;
    .restart local p1    # "appContext":Landroid/content/Context;
    :cond_16
    :goto_16
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadMainDexAlreadyLocked(Landroid/content/pm/ApplicationInfo;Z)V

    .line 627
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_23

    .line 628
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->loadNonMainDex()V

    .line 629
    return-void

    .line 627
    :catchall_23
    move-exception v1

    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v1
.end method

.method public blacklist preloadNow()V
    .registers 2

    .line 544
    nop

    .line 545
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 544
    invoke-virtual {p0, v0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->preloadNowOverridePackageName(Ljava/lang/String;)V

    .line 546
    return-void
.end method

.method public blacklist preloadNowOverridePackageName(Ljava/lang/String;)V
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 550
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 551
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->useChromiumLinker()Z

    move-result v1

    if-eqz v1, :cond_b

    monitor-exit v0

    return-void

    .line 552
    :cond_b
    const/4 v1, 0x0

    invoke-direct {p0, p1, v1}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->preloadAlreadyLocked(Ljava/lang/String;Z)V

    .line 553
    monitor-exit v0

    .line 554
    return-void

    .line 553
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public blacklist resetForTesting()V
    .registers 2

    .line 608
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLoadStateForTesting:I

    .line 609
    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mInitializedForTesting:Z

    .line 610
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->sEnableStateForTesting:Z

    .line 611
    return-void
.end method

.method public blacklist setLibraryProcessType(I)V
    .registers 5
    .param p1, "type"    # I

    .line 424
    nop

    .line 425
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryProcessType:I

    if-ne p1, v0, :cond_6

    return-void

    .line 426
    :cond_6
    iget v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryProcessType:I

    if-nez v0, :cond_d

    .line 432
    iput p1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryProcessType:I

    .line 433
    return-void

    .line 427
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryProcessType:I

    .line 430
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 428
    const-string v2, "Trying to change the LibraryProcessType from %d to %d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist setLinkerImplementation(Z)V
    .registers 2
    .param p1, "useChromiumLinker"    # Z

    .line 464
    nop

    .line 465
    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mUseChromiumLinker:Z

    .line 467
    return-void
.end method

.method public blacklist setNativeLibraryPreloader(Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;)V
    .registers 4
    .param p1, "loader"    # Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;

    .line 448
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 449
    nop

    .line 450
    nop

    .line 451
    :try_start_5
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->mLibraryPreloader:Landroid/net/http/internal/org/chromium/base/library_loader/NativeLibraryPreloader;

    .line 452
    monitor-exit v0

    .line 453
    return-void

    .line 452
    :goto_9
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_b

    throw v1

    :catchall_b
    move-exception v1

    goto :goto_9
.end method

.method public blacklist switchCommandLineForWebView()V
    .registers 1

    .line 736
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/library_loader/LibraryLoader;->ensureCommandLineSwitched()V

    .line 737
    return-void
.end method
