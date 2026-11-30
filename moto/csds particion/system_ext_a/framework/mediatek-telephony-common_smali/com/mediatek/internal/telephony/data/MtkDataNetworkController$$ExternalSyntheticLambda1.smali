.class public final synthetic Lcom/mediatek/internal/telephony/data/MtkDataNetworkController$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final whitelist test-api test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Lcom/android/internal/telephony/data/DataNetwork;

    invoke-static {p1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->lambda$areAllDataDisconnectedExceptIms$2(Lcom/android/internal/telephony/data/DataNetwork;)Z

    move-result p1

    return p1
.end method
