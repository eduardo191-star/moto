.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;


# direct methods
.method public synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1$$ExternalSyntheticLambda0;->f$0:Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    check-cast p1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->$r8$lambda$HhtgudpNytUClkisTlfAp4C41tc(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V

    return-void
.end method
