.class Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;
.super Ljava/lang/Object;
.source "OobInitiatorRangingSession.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/FutureCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;


# direct methods
.method public static synthetic $r8$lambda$HhtgudpNytUClkisTlfAp4C41tc(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V
    .registers 2

    .line 240
    iget-object p1, p1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->mEngine:Lcom/android/server/ranging/engine/RangingEngine;

    invoke-interface {p1, p0}, Lcom/android/server/ranging/engine/RangingEngine;->start(Ljava/util/Set;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)V
    .registers 2

    .line 232
    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Ljava/lang/Throwable;)V
    .registers 5

    .line 246
    invoke-static {}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Oob failed: "

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 247
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1$$ExternalSyntheticTypeSwitchClass1;->switchDispatch(Ljava/lang/Object;I)I

    move-result v0

    if-eqz v0, :cond_37

    const/4 v1, 0x1

    const/4 v2, 0x5

    if-eq v0, v1, :cond_2d

    const/4 v1, 0x2

    if-eq v0, v1, :cond_23

    .line 254
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    const/4 p1, 0x6

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void

    .line 252
    :cond_23
    check-cast p1, Ljava/util/concurrent/TimeoutException;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, v2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void

    .line 250
    :cond_2d
    check-cast p1, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    .line 251
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    invoke-virtual {p0, v2}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void

    .line 248
    :cond_37
    check-cast p1, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    iget-object p0, p0, Lcom/android/server/ranging/session/BaseRangingSession;->mSessionListener:Lcom/android/server/ranging/RangingServiceManager$SessionListener;

    .line 249
    invoke-virtual {p1}, Lcom/android/server/ranging/session/ConfigurationManager$ConfigSelectionException;->getReason()I

    move-result p1

    .line 248
    invoke-virtual {p0, p1}, Lcom/android/server/ranging/RangingServiceManager$SessionListener;->onSessionClosed(I)V

    return-void
.end method

.method public onSuccess(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    .registers 4

    .line 240
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    invoke-static {v0}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->-$$Nest$fgetmPeers(Lcom/android/server/ranging/session/OobInitiatorRangingSession;)Ljava/util/concurrent/ConcurrentHashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    new-instance v1, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    invoke-interface {v0, v1}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 241
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->this$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession;

    # invokes: Lcom/android/server/ranging/session/BaseRangingSession;->start(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V
    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->access$201(Lcom/android/server/ranging/session/OobInitiatorRangingSession;Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    return-void
.end method

.method public bridge synthetic onSuccess(Ljava/lang/Object;)V
    .registers 2

    .line 232
    check-cast p1, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$1;->onSuccess(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    return-void
.end method
