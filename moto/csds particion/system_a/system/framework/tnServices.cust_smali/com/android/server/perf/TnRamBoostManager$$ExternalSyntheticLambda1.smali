.class public final synthetic Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/perf/monitor/TopAppListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/perf/TnRamBoostManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/perf/TnRamBoostManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/perf/TnRamBoostManager;

    return-void
.end method


# virtual methods
.method public final onTopAppChanged(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/perf/TnRamBoostManager$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/perf/TnRamBoostManager;

    invoke-static {v0, p1}, Lcom/android/server/perf/TnRamBoostManager;->$r8$lambda$cZJ2Obe7fBR4cIBVWYyHkWM5aBM(Lcom/android/server/perf/TnRamBoostManager;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method
