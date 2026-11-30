.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;->f$0:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$$ExternalSyntheticLambda6;->f$1:Ljava/util/concurrent/atomic/AtomicBoolean;

    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointProvider;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->$r8$lambda$mf54yQXgctsAF5IwVg1n8yIM914(Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;Lcom/android/server/wifi/hotspot2/PasspointProvider;)V

    return-void
.end method
