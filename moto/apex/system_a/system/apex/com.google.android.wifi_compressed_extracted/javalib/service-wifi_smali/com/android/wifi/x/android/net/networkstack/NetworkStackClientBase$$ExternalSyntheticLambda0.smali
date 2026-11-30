.class public final synthetic Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks;


# direct methods
.method public synthetic constructor <init>(Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase$$ExternalSyntheticLambda0;->f$0:Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks;

    check-cast p1, Lcom/android/wifi/x/android/net/INetworkStackConnector;

    invoke-static {p0, p1}, Lcom/android/wifi/x/android/net/networkstack/NetworkStackClientBase;->$r8$lambda$nJoW52h0hXyVPzlCj8sCtOVwaIg(Lcom/android/wifi/x/android/net/IIpMemoryStoreCallbacks;Lcom/android/wifi/x/android/net/INetworkStackConnector;)V

    return-void
.end method
