.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda6;->f$0:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    check-cast p1, Lcom/android/server/wifi/ScanDetail;

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->$r8$lambda$RefnzOUQ8HXsMbFnVTv7KTmbUyE(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Lcom/android/server/wifi/ScanDetail;)Z

    move-result p0

    return p0
.end method
