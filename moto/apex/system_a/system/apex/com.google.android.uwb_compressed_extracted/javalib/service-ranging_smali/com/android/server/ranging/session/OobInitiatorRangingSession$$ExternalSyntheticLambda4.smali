.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    check-cast p1, Ljava/util/Map;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$WLWx9nkQdQHKTVckq42IXUmg6RM(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Ljava/util/Map;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method
