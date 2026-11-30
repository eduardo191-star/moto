.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

.field public final synthetic f$1:Ljava/util/Set;

.field public final synthetic f$2:Lcom/android/server/wifi/ScanDetail;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Ljava/util/Set;Lcom/android/server/wifi/ScanDetail;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;

    iput-object p3, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/wifi/ScanDetail;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;->f$1:Ljava/util/Set;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/wifi/ScanDetail;

    check-cast p1, Landroid/util/Pair;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->$r8$lambda$8fUH_ZVaVITITfTlqpHT7SWK_cA(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;Ljava/util/Set;Lcom/android/server/wifi/ScanDetail;Landroid/util/Pair;)Z

    move-result p0

    return p0
.end method
