.class public final synthetic Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/AsyncFunction;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/ranging/session/OobInitiatorRangingSession$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;

    check-cast p1, Ljava/lang/Void;

    invoke-static {p0, p1}, Lcom/android/server/ranging/session/OobInitiatorRangingSession;->$r8$lambda$Cu9x3KbUsP8NZm3VPsDuNfhOZvk(Lcom/android/server/ranging/session/OobInitiatorRangingSession$Peer;Ljava/lang/Void;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    return-object p0
.end method
