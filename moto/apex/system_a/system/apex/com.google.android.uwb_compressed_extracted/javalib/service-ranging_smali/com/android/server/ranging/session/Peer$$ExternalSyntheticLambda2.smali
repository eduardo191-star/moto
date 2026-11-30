.class public final synthetic Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/Peer;

.field public final synthetic f$1:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/ranging/session/Peer;

    iput-object p2, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/ranging/session/Peer;

    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;

    check-cast p1, Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/Peer;->$r8$lambda$tPOVbaAmdEJ-p1zRL-24Wc_c0cM(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/session/ConfigurationManager$TechnologyConfig;Lcom/android/server/ranging/heuristic/RangeHeuristicEventFactory$RangeHeuristicEvent;)V

    return-void
.end method
