.class public final synthetic Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/internal/os/anr/AnrLatencyTracker;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lcom/android/server/am/ProcessRecord;


# direct methods
.method public synthetic constructor <init>(Lcom/android/internal/os/anr/AnrLatencyTracker;ZZLcom/android/server/am/ProcessRecord;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/internal/os/anr/AnrLatencyTracker;

    iput-boolean p2, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$1:Z

    iput-boolean p3, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$2:Z

    iput-object p4, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/am/ProcessRecord;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/internal/os/anr/AnrLatencyTracker;

    iget-boolean v1, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$1:Z

    iget-boolean v2, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$2:Z

    iget-object v3, p0, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager$$ExternalSyntheticLambda0;->f$3:Lcom/android/server/am/ProcessRecord;

    invoke-static {v0, v1, v2, v3}, Lcom/mediatek/server/anr/AnrManagerService$AnrDumpManager;->lambda$dumpAnrDebugInfoLocked$0(Lcom/android/internal/os/anr/AnrLatencyTracker;ZZLcom/android/server/am/ProcessRecord;)Ljava/util/ArrayList;

    move-result-object v0

    return-object v0
.end method
