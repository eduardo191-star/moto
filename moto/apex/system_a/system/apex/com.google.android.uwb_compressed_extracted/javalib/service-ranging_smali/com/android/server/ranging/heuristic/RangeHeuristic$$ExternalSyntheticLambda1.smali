.class public final synthetic Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;

.field public final synthetic f$1:D


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;D)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;

    iput-wide p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;->f$1:D

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;

    iget-wide v1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda1;->f$1:D

    invoke-static {v0, v1, v2}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->$r8$lambda$zhTw9OvN1YV4hWr_R1kqRjeEDPk(Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;D)V

    return-void
.end method
