.class public Lcom/android/server/perf/monitor/InteractionMonitor;
.super Ljava/lang/Object;
.source "InteractionMonitor.java"


# static fields
.field private static mInstance:Lcom/android/server/perf/monitor/InteractionMonitor;


# instance fields
.field private mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/android/server/perf/monitor/InteractionMonitor;
    .registers 1

    .line 11
    sget-object v0, Lcom/android/server/perf/monitor/InteractionMonitor;->mInstance:Lcom/android/server/perf/monitor/InteractionMonitor;

    if-nez v0, :cond_b

    .line 12
    new-instance v0, Lcom/android/server/perf/monitor/InteractionMonitor;

    invoke-direct {v0}, Lcom/android/server/perf/monitor/InteractionMonitor;-><init>()V

    sput-object v0, Lcom/android/server/perf/monitor/InteractionMonitor;->mInstance:Lcom/android/server/perf/monitor/InteractionMonitor;

    .line 14
    :cond_b
    sget-object v0, Lcom/android/server/perf/monitor/InteractionMonitor;->mInstance:Lcom/android/server/perf/monitor/InteractionMonitor;

    return-object v0
.end method


# virtual methods
.method public getWindowService()Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/android/server/perf/monitor/InteractionMonitor;->mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    return-object v0
.end method

.method public setWindowService(Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;)V
    .registers 2
    .param p1, "funs"    # Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    .line 18
    iput-object p1, p0, Lcom/android/server/perf/monitor/InteractionMonitor;->mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    .line 19
    return-void
.end method
