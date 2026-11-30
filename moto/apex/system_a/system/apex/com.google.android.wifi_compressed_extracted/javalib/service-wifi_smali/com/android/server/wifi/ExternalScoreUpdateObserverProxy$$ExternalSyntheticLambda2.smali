.class public final synthetic Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

.field public final synthetic f$1:I

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;IZ)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    iput p2, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;->f$1:I

    iput-boolean p3, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;->f$2:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;

    iget v1, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;->f$1:I

    iget-boolean p0, p0, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy$$ExternalSyntheticLambda2;->f$2:Z

    invoke-static {v0, v1, p0}, Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;->$r8$lambda$6wVUCySDdcq9I-kQGI4P-GTtoL4(Lcom/android/server/wifi/ExternalScoreUpdateObserverProxy;IZ)V

    return-void
.end method
