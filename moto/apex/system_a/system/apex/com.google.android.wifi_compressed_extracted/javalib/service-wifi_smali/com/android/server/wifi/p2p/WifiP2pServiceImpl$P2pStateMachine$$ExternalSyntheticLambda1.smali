.class public final synthetic Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/coex/CoexManager$CoexListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    return-void
.end method


# virtual methods
.method public final onCoexUnsafeChannelsChanged()V
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;

    invoke-virtual {p0}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->checkCoexUnsafeChannels()V

    return-void
.end method
