.class public Lcom/android/server/perf/monitor/TopAppMonitor;
.super Lcom/android/server/perf/monitor/Monitor;
.source "TopAppMonitor.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/perf/monitor/TopAppMonitor$AppState;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/perf/monitor/Monitor<",
        "Lcom/android/server/perf/monitor/TopAppListener;",
        ">;"
    }
.end annotation


# static fields
.field private static mInstance:Lcom/android/server/perf/monitor/TopAppMonitor;


# direct methods
.method public static synthetic $r8$lambda$v098Zp9SbEZuTTfnBcUsftqmUIc(Lcom/android/server/perf/monitor/TopAppMonitor;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/perf/monitor/TopAppMonitor;->lambda$updateTopApp$1(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 9
    invoke-direct {p0}, Lcom/android/server/perf/monitor/Monitor;-><init>()V

    .line 10
    return-void
.end method

.method public static getInstance()Lcom/android/server/perf/monitor/TopAppMonitor;
    .registers 1

    .line 13
    sget-object v0, Lcom/android/server/perf/monitor/TopAppMonitor;->mInstance:Lcom/android/server/perf/monitor/TopAppMonitor;

    if-nez v0, :cond_b

    .line 14
    new-instance v0, Lcom/android/server/perf/monitor/TopAppMonitor;

    invoke-direct {v0}, Lcom/android/server/perf/monitor/TopAppMonitor;-><init>()V

    sput-object v0, Lcom/android/server/perf/monitor/TopAppMonitor;->mInstance:Lcom/android/server/perf/monitor/TopAppMonitor;

    .line 16
    :cond_b
    sget-object v0, Lcom/android/server/perf/monitor/TopAppMonitor;->mInstance:Lcom/android/server/perf/monitor/TopAppMonitor;

    return-object v0
.end method

.method static synthetic lambda$updateTopApp$0(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;Lcom/android/server/perf/monitor/TopAppListener;)V
    .registers 2
    .param p0, "appState"    # Lcom/android/server/perf/monitor/TopAppMonitor$AppState;
    .param p1, "l"    # Lcom/android/server/perf/monitor/TopAppListener;

    .line 21
    invoke-interface {p1, p0}, Lcom/android/server/perf/monitor/TopAppListener;->onTopAppChanged(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method

.method private synthetic lambda$updateTopApp$1(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 4
    .param p1, "appState"    # Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    .line 21
    iget-object v0, p0, Lcom/android/server/perf/monitor/TopAppMonitor;->mListeners:Ljava/util/Set;

    new-instance v1, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1}, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method


# virtual methods
.method public updateTopApp(Lcom/android/server/wm/ActivityRecord;ZLjava/lang/String;I)V
    .registers 8
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "isTop"    # Z
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "userId"    # I

    .line 20
    new-instance v0, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    iget v1, v1, Lcom/android/server/wm/WindowProcessController;->mPid:I

    invoke-direct {v0, v1, p3, p4, p2}, Lcom/android/server/perf/monitor/TopAppMonitor$AppState;-><init>(ILjava/lang/String;IZ)V

    .line 21
    .local v0, "appState":Lcom/android/server/perf/monitor/TopAppMonitor$AppState;
    iget-object v1, p0, Lcom/android/server/perf/monitor/TopAppMonitor;->mBgHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/perf/monitor/TopAppMonitor;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 22
    return-void
.end method
