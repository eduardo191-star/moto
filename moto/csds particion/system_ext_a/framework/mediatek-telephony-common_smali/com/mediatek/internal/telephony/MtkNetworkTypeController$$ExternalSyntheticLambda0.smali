.class public final synthetic Lcom/mediatek/internal/telephony/MtkNetworkTypeController$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic blacklist f$0:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor blacklist <init>(Ljava/util/ArrayList;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$$ExternalSyntheticLambda0;->f$0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkNetworkTypeController$$ExternalSyntheticLambda0;->f$0:Ljava/util/ArrayList;

    check-cast p1, Landroid/telephony/PhysicalChannelConfig;

    invoke-static {v0, p1}, Lcom/mediatek/internal/telephony/MtkNetworkTypeController;->lambda$isNrAdvanced$0(Ljava/util/ArrayList;Landroid/telephony/PhysicalChannelConfig;)V

    return-void
.end method
