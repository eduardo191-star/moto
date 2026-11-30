.class public final synthetic Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda21;->f$0:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine$$ExternalSyntheticLambda21;->f$0:Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;

    check-cast p1, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-static {p0, p1}, Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;->$r8$lambda$bQWFChDNksscnxXQL0lv_o0f1Fg(Lcom/android/server/ranging/engine/UwbMakeBeforeBreakEngine;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method
