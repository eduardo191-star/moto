.class public final synthetic Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic blacklist f$0:I


# direct methods
.method public synthetic constructor blacklist <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver$$ExternalSyntheticLambda0;->f$0:I

    return-void
.end method


# virtual methods
.method public final whitelist test-api accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 0
    iget v0, p0, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver$$ExternalSyntheticLambda0;->f$0:I

    check-cast p2, Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;

    invoke-static {v0, p1, p2}, Lcom/mediatek/cpuloading/CpuLoadingObserver$MyUEventObserver;->lambda$onUEvent$0(ILjava/lang/Object;Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;)V

    return-void
.end method
