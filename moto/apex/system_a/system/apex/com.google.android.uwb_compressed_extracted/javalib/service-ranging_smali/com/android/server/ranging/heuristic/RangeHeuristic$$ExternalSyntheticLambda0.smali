.class public final synthetic Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/heuristic/RangeHeuristic;

.field public final synthetic f$1:D


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/heuristic/RangeHeuristic;D)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    iput-wide p2, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;->f$1:D

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/ranging/heuristic/RangeHeuristic;

    iget-wide v1, p0, Lcom/android/server/ranging/heuristic/RangeHeuristic$$ExternalSyntheticLambda0;->f$1:D

    check-cast p1, Lcom/android/server/ranging/heuristic/RangeHeuristic$Listener;

    invoke-static {v0, v1, v2, p1}, Lcom/android/server/ranging/heuristic/RangeHeuristic;->$r8$lambda$5aklZWOAQuDOpWoBPsAGVy7ghbQ(Lcom/android/server/ranging/heuristic/RangeHeuristic;DLcom/android/server/ranging/heuristic/RangeHeuristic$Listener;)V

    return-void
.end method
