.class public final synthetic Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/function/Consumer;

.field public final synthetic f$1:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;


# direct methods
.method public synthetic constructor <init>(Ljava/util/function/Consumer;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/Consumer;

    iput-object p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent$$ExternalSyntheticLambda1;->f$0:Ljava/util/function/Consumer;

    iget-object p0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-static {v0, p0}, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;->$r8$lambda$Rt39pk0AztwfbrdeY9UWVcpwm1Q(Ljava/util/function/Consumer;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method
