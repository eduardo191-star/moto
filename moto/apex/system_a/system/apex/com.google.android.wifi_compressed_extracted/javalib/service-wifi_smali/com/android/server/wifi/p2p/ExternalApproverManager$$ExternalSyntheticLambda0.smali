.class public final synthetic Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/p2p/ExternalApproverManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/p2p/ExternalApproverManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/p2p/ExternalApproverManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/ExternalApproverManager$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/p2p/ExternalApproverManager;

    check-cast p1, Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;

    invoke-static {p0, p1}, Lcom/android/server/wifi/p2p/ExternalApproverManager;->$r8$lambda$UjPBeRnBPQGFacfLuCS6iA1F5M4(Lcom/android/server/wifi/p2p/ExternalApproverManager;Lcom/android/server/wifi/p2p/ExternalApproverManager$ApproverEntry;)V

    return-void
.end method
