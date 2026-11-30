.class public final synthetic Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/perf/monitor/TopAppMonitor$AppState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    check-cast p1, Lcom/android/server/perf/monitor/TopAppListener;

    invoke-static {v0, p1}, Lcom/android/server/perf/monitor/TopAppMonitor;->lambda$updateTopApp$0(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;Lcom/android/server/perf/monitor/TopAppListener;)V

    return-void
.end method
