.class public Landroid/net/http/internal/org/chromium/base/ApplicationStatus;
.super Ljava/lang/Object;
.source "ApplicationStatus.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "base::android"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;,
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowCallbackProxy;,
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;,
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;,
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;,
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;,
        Landroid/net/http/internal/org/chromium/base/ApplicationStatus$Natives;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist CACHE_ACTIVITY_TASKID_KEY:Ljava/lang/String; = "cache_activity_taskid_enabled"

.field private static final blacklist TOOLBAR_CALLBACK_WRAPPER_CLASS:Ljava/lang/String; = "androidx.appcompat.app.ToolbarActionBar$ToolbarCallbackWrapper"

.field private static blacklist sActivity:Landroid/app/Activity;

.field private static final blacklist sActivityInfo:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;",
            ">;"
        }
    .end annotation
.end field

.field public static final blacklist sActivityTaskId:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/app/Activity;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sCurrentApplicationState:I

.field private static blacklist sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sNativeApplicationStateListener:Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

.field private static blacklist sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;",
            ">;"
        }
    .end annotation
.end field

.field private static blacklist sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetsActivity()Landroid/app/Activity;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsNativeApplicationStateListener()Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sNativeApplicationStateListener:Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsWindowFocusListeners()Landroid/net/http/internal/org/chromium/base/ObserverList;
    .registers 1

    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsActivity(Landroid/app/Activity;)V
    .registers 1

    sput-object p0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfputsNativeApplicationStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V
    .registers 1

    sput-object p0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sNativeApplicationStateListener:Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smonStateChange(Landroid/app/Activity;I)V
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->onStateChange(Landroid/app/Activity;I)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 47
    nop

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 82
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    .line 85
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 86
    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    .line 96
    const/4 v0, 0x0

    sput v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sCurrentApplicationState:I

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist cleanupInvalidTask(I)Z
    .registers 5
    .param p0, "taskId"    # I

    .line 608
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 609
    .local v0, "inaccessibleActivities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_31

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 610
    .local v2, "activityTaskInfo":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/app/Activity;Ljava/lang/Integer;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne p0, v3, :cond_30

    .line 611
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 613
    .end local v2    # "activityTaskInfo":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/app/Activity;Ljava/lang/Integer;>;"
    :cond_30
    goto :goto_f

    .line 614
    :cond_31
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_35
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_46

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    .line 615
    .local v2, "activity":Landroid/app/Activity;
    const/4 v3, 0x6

    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->onStateChange(Landroid/app/Activity;I)V

    .line 616
    .end local v2    # "activity":Landroid/app/Activity;
    goto :goto_35

    .line 617
    :cond_46
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method static blacklist createWindowCallbackProxy(Landroid/app/Activity;Landroid/view/Window$Callback;)Landroid/view/Window$Callback;
    .registers 6
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "callback"    # Landroid/view/Window$Callback;

    .line 343
    const-class v0, Landroid/view/Window$Callback;

    .line 345
    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Class;

    const/4 v2, 0x0

    const-class v3, Landroid/view/Window$Callback;

    aput-object v3, v1, v2

    new-instance v2, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowCallbackProxy;

    invoke-direct {v2, p0, p1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowCallbackProxy;-><init>(Landroid/app/Activity;Landroid/view/Window$Callback;)V

    .line 344
    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Window$Callback;

    .line 343
    return-object v0
.end method

.method public static blacklist destroyForJUnitTests()V
    .registers 2

    .line 709
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 710
    :try_start_3
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v1, :cond_c

    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->clear()V

    .line 711
    :cond_c
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v1, :cond_15

    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->clear()V

    .line 712
    :cond_15
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v1, :cond_1e

    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->clear()V

    .line 713
    :cond_1e
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 714
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 715
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v1, :cond_31

    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->clear()V

    .line 716
    :cond_31
    const/4 v1, 0x0

    sput v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sCurrentApplicationState:I

    .line 717
    const/4 v1, 0x0

    sput-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    .line 718
    sput-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sNativeApplicationStateListener:Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    .line 719
    monitor-exit v0

    .line 720
    return-void

    .line 719
    :catchall_3b
    move-exception v1

    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_3 .. :try_end_3d} :catchall_3b

    throw v1
.end method

.method private static blacklist determineApplicationStateLocked()I
    .registers 8

    .line 778
    const/4 v0, 0x0

    .line 779
    .local v0, "hasPausedActivity":Z
    const/4 v1, 0x0

    .line 781
    .local v1, "hasStoppedActivity":Z
    sget-object v2, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x4

    if-eqz v3, :cond_2f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    .line 782
    .local v3, "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->getStatus()I

    move-result v5

    .line 783
    .local v5, "state":I
    const/4 v6, 0x5

    if-eq v5, v4, :cond_27

    if-eq v5, v6, :cond_27

    const/4 v7, 0x6

    if-eq v5, v7, :cond_27

    .line 786
    const/4 v2, 0x1

    return v2

    .line 787
    :cond_27
    if-ne v5, v4, :cond_2b

    .line 788
    const/4 v0, 0x1

    goto :goto_2e

    .line 789
    :cond_2b
    if-ne v5, v6, :cond_2e

    .line 790
    const/4 v1, 0x1

    .line 792
    .end local v3    # "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    .end local v5    # "state":I
    :cond_2e
    :goto_2e
    goto :goto_c

    .line 794
    :cond_2f
    if-eqz v0, :cond_33

    const/4 v2, 0x2

    return v2

    .line 795
    :cond_33
    if-eqz v1, :cond_37

    const/4 v2, 0x3

    return v2

    .line 796
    :cond_37
    return v4
.end method

.method public static blacklist getApplicationStateListenerCountForTesting()I
    .registers 1

    .line 800
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->size()I

    move-result v0

    :goto_c
    return v0
.end method

.method public static blacklist getLastTrackedFocusedActivity()Landroid/app/Activity;
    .registers 1

    .line 475
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    return-object v0
.end method

.method public static blacklist getRunningActivities()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation

    .line 483
    nop

    .line 484
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 485
    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    sget-object v2, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 486
    :catchall_11
    move-exception v1

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_4 .. :try_end_13} :catchall_11

    throw v1
.end method

.method public static blacklist getStateForActivity(Landroid/app/Activity;)I
    .registers 3
    .param p0, "activity"    # Landroid/app/Activity;

    .line 535
    nop

    .line 536
    const/4 v0, 0x6

    if-nez p0, :cond_5

    return v0

    .line 537
    :cond_5
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    .line 538
    .local v1, "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    if-eqz v1, :cond_13

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->getStatus()I

    move-result v0

    :cond_13
    return v0
.end method

.method public static blacklist getStateForApplication()I
    .registers 2

    .line 548
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 549
    :try_start_3
    sget v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sCurrentApplicationState:I

    monitor-exit v0

    return v1

    .line 550
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static blacklist getTaskId(Landroid/app/Activity;)I
    .registers 4
    .param p0, "activity"    # Landroid/app/Activity;

    .line 227
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->isCachingEnabled()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Landroid/app/Activity;->getTaskId()I

    move-result v0

    return v0

    .line 229
    :cond_b
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    .line 230
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    monitor-enter v0

    .line 231
    :try_start_16
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    invoke-virtual {p0}, Landroid/app/Activity;->getTaskId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, p0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    monitor-exit v0

    goto :goto_28

    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_16 .. :try_end_27} :catchall_25

    throw v1

    .line 234
    :cond_28
    :goto_28
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static blacklist hasVisibleActivities()Z
    .registers 3

    .line 563
    nop

    .line 564
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getStateForApplication()I

    move-result v0

    .line 565
    .local v0, "state":I
    const/4 v1, 0x1

    if-eq v0, v1, :cond_d

    const/4 v2, 0x2

    if-ne v0, v2, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :cond_d
    :goto_d
    return v1
.end method

.method public static blacklist initialize(Landroid/app/Application;)V
    .registers 3
    .param p0, "application"    # Landroid/app/Application;

    .line 304
    nop

    .line 305
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 306
    const/4 v1, 0x4

    :try_start_5
    sput v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sCurrentApplicationState:I

    .line 307
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_19

    .line 309
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$1;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$1;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->registerWindowFocusChangedListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;)V

    .line 325
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$2;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$2;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 339
    return-void

    .line 307
    :catchall_19
    move-exception v1

    :try_start_1a
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_1a .. :try_end_1b} :catchall_19

    throw v1
.end method

.method public static blacklist isCachingEnabled()Z
    .registers 4

    .line 220
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->allowDiskReads()Landroid/net/http/internal/org/chromium/base/StrictModeContext;

    move-result-object v0

    .line 221
    .local v0, "ignored":Landroid/net/http/internal/org/chromium/base/StrictModeContext;
    :try_start_4
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getAppSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "cache_activity_taskid_enabled"

    .line 222
    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_f
    .catchall {:try_start_4 .. :try_end_f} :catchall_15

    .line 223
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V

    .line 221
    :cond_14
    return v1

    .line 220
    :catchall_15
    move-exception v1

    if-eqz v0, :cond_20

    :try_start_18
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/StrictModeContext;->close()V
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_1c

    goto :goto_20

    :catchall_1c
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_20
    :goto_20
    throw v1
.end method

.method public static blacklist isEveryActivityDestroyed()Z
    .registers 1

    .line 576
    nop

    .line 577
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public static blacklist isInitialized()Z
    .registers 2

    .line 292
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 293
    :try_start_3
    sget v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sCurrentApplicationState:I

    if-eqz v1, :cond_9

    const/4 v1, 0x1

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    monitor-exit v0

    return v1

    .line 294
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method public static blacklist isTaskVisible(I)Z
    .registers 5
    .param p0, "taskId"    # I

    .line 589
    nop

    .line 590
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 591
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/app/Activity;Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getTaskId(Landroid/app/Activity;)I

    move-result v2

    if-ne v2, p0, :cond_35

    .line 592
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->getStatus()I

    move-result v2

    .line 593
    .local v2, "state":I
    const/4 v3, 0x3

    if-eq v2, v3, :cond_33

    const/4 v3, 0x4

    if-ne v2, v3, :cond_35

    .line 594
    :cond_33
    const/4 v0, 0x1

    return v0

    .line 597
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/app/Activity;Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;>;"
    .end local v2    # "state":I
    :cond_35
    goto :goto_b

    .line 598
    :cond_36
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist onStateChange(Landroid/app/Activity;I)V
    .registers 10
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "newState"    # I

    .line 399
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    const/4 v1, 0x1

    if-eqz v0, :cond_d

    if-eq p1, v1, :cond_d

    const/4 v0, 0x3

    if-eq p1, v0, :cond_d

    const/4 v0, 0x2

    if-ne p1, v0, :cond_f

    .line 403
    :cond_d
    sput-object p0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    .line 406
    :cond_f
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getStateForApplication()I

    move-result v0

    .line 407
    .local v0, "oldApplicationState":I
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getTaskId(Landroid/app/Activity;)I

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->isTaskVisible(I)Z

    move-result v2

    .line 410
    .local v2, "oldTaskVisibility":Z
    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v3

    .line 411
    const/4 v4, 0x0

    if-ne p1, v1, :cond_2c

    .line 412
    nop

    .line 413
    :try_start_22
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    new-instance v5, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    invoke-direct {v5, v4}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;-><init>(Landroid/net/http/internal/org/chromium/base/ApplicationStatus-IA;)V

    invoke-interface {v1, p0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 416
    :cond_2c
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    .line 417
    .local v1, "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    invoke-virtual {v1, p1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->setStatus(I)V

    .line 421
    const/4 v5, 0x6

    if-ne p1, v5, :cond_4b

    .line 422
    sget-object v6, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v6, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 423
    sget-object v6, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    if-ne p0, v6, :cond_4b

    sput-object v4, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivity:Landroid/app/Activity;

    .line 426
    :cond_4b
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->determineApplicationStateLocked()I

    move-result v4

    sput v4, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sCurrentApplicationState:I

    .line 427
    monitor-exit v3
    :try_end_52
    .catchall {:try_start_22 .. :try_end_52} :catchall_db

    .line 430
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->getListeners()Landroid/net/http/internal/org/chromium/base/ObserverList;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;

    .line 431
    .local v4, "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;
    invoke-interface {v4, p0, p1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;->onActivityStateChange(Landroid/app/Activity;I)V

    .line 432
    .end local v4    # "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;
    goto :goto_5a

    .line 436
    :cond_6a
    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v3, :cond_84

    .line 437
    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_74
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_84

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;

    .line 438
    .restart local v4    # "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;
    invoke-interface {v4, p0, p1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;->onActivityStateChange(Landroid/app/Activity;I)V

    .line 439
    .end local v4    # "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;
    goto :goto_74

    .line 442
    :cond_84
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getTaskId(Landroid/app/Activity;)I

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->isTaskVisible(I)Z

    move-result v4

    .line 443
    .local v4, "taskVisibility":Z
    if-eq v4, v2, :cond_ac

    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v3, :cond_ac

    .line 444
    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_98
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_ac

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;

    .line 445
    .local v6, "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getTaskId(Landroid/app/Activity;)I

    move-result v7

    invoke-interface {v6, v7, v4}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;->onTaskVisibilityChanged(IZ)V

    .line 446
    .end local v6    # "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;
    goto :goto_98

    .line 449
    :cond_ac
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->getStateForApplication()I

    move-result v6

    .line 450
    .local v6, "applicationState":I
    if-eq v6, v0, :cond_cc

    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v3, :cond_cc

    .line 451
    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_bc
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_cc

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    .line 452
    .local v7, "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;
    invoke-interface {v7, v6}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;->onApplicationStateChange(I)V

    .line 453
    .end local v7    # "listener":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;
    goto :goto_bc

    .line 455
    :cond_cc
    sget-object v7, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    monitor-enter v7

    .line 456
    if-ne p1, v5, :cond_d6

    .line 457
    :try_start_d1
    sget-object v3, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityTaskId:Ljava/util/Map;

    invoke-interface {v3, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    :cond_d6
    monitor-exit v7

    .line 460
    return-void

    .line 459
    :catchall_d8
    move-exception v3

    monitor-exit v7
    :try_end_da
    .catchall {:try_start_d1 .. :try_end_da} :catchall_d8

    throw v3

    .line 427
    .end local v1    # "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    .end local v4    # "taskVisibility":Z
    .end local v6    # "applicationState":I
    :catchall_db
    move-exception v1

    :try_start_dc
    monitor-exit v3
    :try_end_dd
    .catchall {:try_start_dc .. :try_end_dd} :catchall_db

    throw v1
.end method

.method public static blacklist onStateChangeForTesting(Landroid/app/Activity;I)V
    .registers 2
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "newState"    # I

    .line 466
    invoke-static {p0, p1}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->onStateChange(Landroid/app/Activity;I)V

    .line 467
    return-void
.end method

.method static blacklist reachesWindowCallback(Landroid/view/Window$Callback;)Z
    .registers 11
    .param p0, "callback"    # Landroid/view/Window$Callback;

    .line 358
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 359
    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "androidx.appcompat.app.ToolbarActionBar$ToolbarCallbackWrapper"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    .line 364
    return v2

    .line 366
    :cond_16
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/reflect/Proxy;->isProxyClass(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_27

    .line 367
    invoke-static {p0}, Ljava/lang/reflect/Proxy;->getInvocationHandler(Ljava/lang/Object;)Ljava/lang/reflect/InvocationHandler;

    move-result-object v0

    instance-of v0, v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowCallbackProxy;

    return v0

    .line 370
    :cond_27
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .local v1, "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :goto_2b
    const-class v3, Ljava/lang/Object;

    if-eq v1, v3, :cond_6f

    .line 371
    invoke-virtual {v1}, Ljava/lang/Class;->getDeclaredFields()[Ljava/lang/reflect/Field;

    move-result-object v3

    array-length v4, v3

    move v5, v0

    :goto_35
    if-ge v5, v4, :cond_6a

    aget-object v6, v3, v5

    .line 372
    .local v6, "f":Ljava/lang/reflect/Field;
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v7

    const-class v8, Landroid/view/Window$Callback;

    invoke-virtual {v7, v8}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v7

    if-eqz v7, :cond_67

    .line 373
    invoke-virtual {v6}, Ljava/lang/reflect/Field;->isAccessible()Z

    move-result v7

    .line 374
    .local v7, "isAccessible":Z
    invoke-virtual {v6, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 377
    :try_start_4c
    invoke-virtual {v6, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/Window$Callback;
    :try_end_52
    .catch Ljava/lang/IllegalAccessException; {:try_start_4c .. :try_end_52} :catch_62
    .catchall {:try_start_4c .. :try_end_52} :catchall_5d

    .line 381
    .local v8, "fieldCb":Landroid/view/Window$Callback;
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 382
    nop

    .line 383
    invoke-static {v8}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->reachesWindowCallback(Landroid/view/Window$Callback;)Z

    move-result v9

    if-eqz v9, :cond_67

    .line 384
    return v2

    .line 381
    .end local v8    # "fieldCb":Landroid/view/Window$Callback;
    :catchall_5d
    move-exception v0

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 382
    throw v0

    .line 378
    :catch_62
    move-exception v8

    .line 381
    .local v8, "ex":Ljava/lang/IllegalAccessException;
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 379
    nop

    .line 371
    .end local v6    # "f":Ljava/lang/reflect/Field;
    .end local v7    # "isAccessible":Z
    .end local v8    # "ex":Ljava/lang/IllegalAccessException;
    :cond_67
    add-int/lit8 v5, v5, 0x1

    goto :goto_35

    .line 370
    :cond_6a
    invoke-virtual {v1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v1

    goto :goto_2b

    .line 389
    .end local v1    # "c":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    :cond_6f
    return v0
.end method

.method public static blacklist registerApplicationStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    .line 685
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_b

    .line 686
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 688
    :cond_b
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 689
    return-void
.end method

.method public static blacklist registerStateListenerForActivity(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;Landroid/app/Activity;)V
    .registers 4
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;
    .param p1, "activity"    # Landroid/app/Activity;

    .line 647
    nop

    .line 648
    nop

    .line 650
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    .line 651
    .local v0, "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    nop

    .line 655
    nop

    .line 656
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->getListeners()Landroid/net/http/internal/org/chromium/base/ObserverList;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 657
    return-void
.end method

.method public static blacklist registerStateListenerForAllActivities(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;

    .line 627
    nop

    .line 628
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_c

    .line 629
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 631
    :cond_c
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 632
    return-void
.end method

.method public static blacklist registerTaskVisibilityListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;

    .line 198
    nop

    .line 199
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_c

    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 200
    :cond_c
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 201
    return-void
.end method

.method private static blacklist registerThreadSafeNativeApplicationStateListener()V
    .registers 1

    .line 746
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$3;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$3;-><init>()V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 763
    return-void
.end method

.method public static blacklist registerWindowFocusChangedListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;

    .line 175
    nop

    .line 176
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_c

    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 177
    :cond_c
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 178
    return-void
.end method

.method public static blacklist resetActivitiesForInstrumentationTests()V
    .registers 4

    .line 725
    nop

    .line 727
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 729
    :try_start_4
    new-instance v1, Ljava/util/HashSet;

    sget-object v2, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    .line 730
    .local v2, "activity":Landroid/app/Activity;
    nop

    .line 733
    const/4 v3, 0x6

    invoke-static {v2, v3}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->onStateChangeForTesting(Landroid/app/Activity;I)V

    .line 734
    .end local v2    # "activity":Landroid/app/Activity;
    goto :goto_13

    .line 735
    :cond_25
    monitor-exit v0

    .line 736
    return-void

    .line 735
    :catchall_27
    move-exception v1

    monitor-exit v0
    :try_end_29
    .catchall {:try_start_4 .. :try_end_29} :catchall_27

    throw v1
.end method

.method public static blacklist setCachingEnabled(Z)V
    .registers 3
    .param p0, "enabled"    # Z

    .line 215
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getAppSharedPreferences()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 216
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    const-string v1, "cache_activity_taskid_enabled"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 217
    return-void
.end method

.method public static blacklist unregisterActivityStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;)V
    .registers 5
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityStateListener;

    .line 666
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-eqz v0, :cond_9

    .line 667
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sGeneralActivityStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 671
    :cond_9
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    monitor-enter v0

    .line 672
    :try_start_c
    sget-object v1, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sActivityInfo:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;

    .line 673
    .local v2, "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;->getListeners()Landroid/net/http/internal/org/chromium/base/ObserverList;

    move-result-object v3

    invoke-virtual {v3, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 674
    nop

    .end local v2    # "info":Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ActivityInfo;
    goto :goto_16

    .line 675
    :cond_2b
    monitor-exit v0

    .line 676
    return-void

    .line 675
    :catchall_2d
    move-exception v1

    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_c .. :try_end_2f} :catchall_2d

    throw v1
.end method

.method public static blacklist unregisterApplicationStateListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$ApplicationStateListener;

    .line 698
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_5

    return-void

    .line 699
    :cond_5
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sApplicationStateListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 700
    return-void
.end method

.method public static blacklist unregisterTaskVisibilityListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$TaskVisibilityListener;

    .line 210
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_5

    return-void

    .line 211
    :cond_5
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sTaskVisibilityListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 212
    return-void
.end method

.method public static blacklist unregisterWindowFocusChangedListener(Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;)V
    .registers 2
    .param p0, "listener"    # Landroid/net/http/internal/org/chromium/base/ApplicationStatus$WindowFocusChangedListener;

    .line 187
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    if-nez v0, :cond_5

    return-void

    .line 188
    :cond_5
    sget-object v0, Landroid/net/http/internal/org/chromium/base/ApplicationStatus;->sWindowFocusListeners:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    .line 189
    return-void
.end method
