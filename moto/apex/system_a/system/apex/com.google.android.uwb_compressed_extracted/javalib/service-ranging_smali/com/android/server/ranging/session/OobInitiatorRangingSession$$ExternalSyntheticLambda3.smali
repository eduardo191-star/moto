.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

.field public final synthetic f$1:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

.field public final synthetic f$2:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iput-object p3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;->f$2:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda3;->f$2:Ljava/util/Set;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$kDyLrrriqwt2gjg-Kn5pBEcp1ho(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method
