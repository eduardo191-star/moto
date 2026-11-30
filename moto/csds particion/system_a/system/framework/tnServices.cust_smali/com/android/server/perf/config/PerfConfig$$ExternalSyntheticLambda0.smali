.class public final synthetic Lcom/android/server/perf/config/PerfConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/StringBuilder;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/StringBuilder;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/perf/config/PerfConfig$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/perf/config/PerfConfig$$ExternalSyntheticLambda0;->f$0:Ljava/lang/StringBuilder;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lcom/android/server/perf/config/PerfConfig$Optimization;

    invoke-static {v0, p1, p2}, Lcom/android/server/perf/config/PerfConfig;->lambda$dumpConfigOpt$0(Ljava/lang/StringBuilder;Ljava/lang/String;Lcom/android/server/perf/config/PerfConfig$Optimization;)V

    return-void
.end method
