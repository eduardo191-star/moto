.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;Ljava/util/Map;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;->f$1:Ljava/util/Map;

    iput-object p3, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;->f$2:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object v1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;->f$1:Ljava/util/Map;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda7;->f$2:Ljava/util/Map;

    invoke-static {v0, v1, p0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$JJT8aXKEzD_YKzBpJJjbID7utYY(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    return-object p0
.end method
