.class public final synthetic Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics$$ExternalSyntheticLambda2;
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
    check-cast p1, Landroid/net/NetworkRequest$Type;

    invoke-static {p1}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;->$r8$lambda$WfofehIQAUHRyRuVdxUNqEIgD7I(Landroid/net/NetworkRequest$Type;)Landroid/util/SparseIntArray;

    move-result-object p0

    return-object p0
.end method
