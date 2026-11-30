.class public final synthetic Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/ranging/fusion/FusionEngine$Callback;


# instance fields
.field public final synthetic f$0:Lcom/android/server/ranging/session/Peer;

.field public final synthetic f$1:Lcom/android/server/ranging/fusion/FusionEngine$Callback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/fusion/FusionEngine$Callback;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/Peer;

    iput-object p2, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

    return-void
.end method


# virtual methods
.method public final onData(Landroid/ranging/RangingData;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/ranging/session/Peer;

    iget-object p0, p0, Lcom/android/server/ranging/session/Peer$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/ranging/fusion/FusionEngine$Callback;

    invoke-static {v0, p0, p1}, Lcom/android/server/ranging/session/Peer;->$r8$lambda$3mhhesVkeXYHF8Zn1uvLgyyBbfA(Lcom/android/server/ranging/session/Peer;Lcom/android/server/ranging/fusion/FusionEngine$Callback;Landroid/ranging/RangingData;)V

    return-void
.end method
