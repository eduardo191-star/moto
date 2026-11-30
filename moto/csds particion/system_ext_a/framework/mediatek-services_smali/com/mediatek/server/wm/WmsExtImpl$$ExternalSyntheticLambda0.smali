.class public final synthetic Lcom/mediatek/server/wm/WmsExtImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    check-cast p1, Ljava/lang/Long;

    invoke-static {p1}, Lcom/mediatek/server/wm/WmsExtImpl;->lambda$loadResolutionTunerAppList$0(Ljava/lang/Long;)Z

    move-result p1

    return p1
.end method
