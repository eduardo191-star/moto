.class public final synthetic Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;

    invoke-static {p1}, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStateMachine;->$r8$lambda$RNwN2pWXgD8MDOoJo44TS9W7UgI(Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$DeathHandlerData;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
