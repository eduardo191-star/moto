.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/base/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

.field public final synthetic f$1:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iput-object p2, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;->f$1:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer$$ExternalSyntheticLambda3;->f$1:Ljava/util/Set;

    check-cast p1, Ljava/lang/Void;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;->$r8$lambda$m0aKxdndcCSW6Z71Qf3E6MicDl4(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/util/Set;Ljava/lang/Void;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
