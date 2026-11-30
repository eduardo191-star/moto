.class public final synthetic Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/perf/monitor/TopAppListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/perf/TnThermalPolicyManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/perf/TnThermalPolicyManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/perf/TnThermalPolicyManager;

    return-void
.end method


# virtual methods
.method public final onTopAppChanged(Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/perf/TnThermalPolicyManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/perf/TnThermalPolicyManager;

    invoke-static {v0, p1}, Lcom/android/server/perf/TnThermalPolicyManager;->$r8$lambda$OnhMbJKG1dviL5CtvI-MmXkpfFU(Lcom/android/server/perf/TnThermalPolicyManager;Lcom/android/server/perf/monitor/TopAppMonitor$AppState;)V

    return-void
.end method
