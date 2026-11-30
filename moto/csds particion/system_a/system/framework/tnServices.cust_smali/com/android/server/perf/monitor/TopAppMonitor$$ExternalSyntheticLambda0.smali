.class public final synthetic Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/perf/monitor/TopAppMonitor;

.field public final synthetic f$1:Lcom/android/server/perf/monitor/TopAppMonitor$AppState;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/perf/monitor/TopAppMonitor;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/perf/monitor/TopAppMonitor;

    iput-object p2, p0, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/perf/monitor/TopAppMonitor;

    iget-object v1, p0, Lcom/android/server/perf/monitor/TopAppMonitor$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/perf/monitor/TopAppMonitor$AppState;

    invoke-static {v0, v1}, Lcom/android/server/perf/monitor/TopAppMonitor;->$r8$lambda$v098Zp9SbEZuTTfnBcUsftqmUIc(Lcom/android/server/perf/monitor/TopAppMonitor;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method
