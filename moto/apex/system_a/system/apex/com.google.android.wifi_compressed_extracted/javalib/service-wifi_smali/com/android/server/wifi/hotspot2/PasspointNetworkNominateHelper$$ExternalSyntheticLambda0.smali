.class public final synthetic Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;

    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper;->$r8$lambda$olzun73l0lqnLKaRf74EXD3iexk(Lcom/android/server/wifi/hotspot2/PasspointNetworkNominateHelper$PasspointNetworkCandidate;)I

    move-result p0

    return p0
.end method
