.class public Landroid/tracing/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Landroid/tracing/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/tracing/FeatureFlags;",
            ">;>;"
        }
    .end annotation
.end field

.field private blacklist mReadOnlyFlagsSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor blacklist <init>(Ljava/util/function/BiPredicate;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/tracing/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 17
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Landroid/tracing/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/util/HashSet;

    const-string v5, "android.tracing.perfetto_view_capture_tracing"

    const-string v6, ""

    const-string v1, "android.tracing.perfetto_ime"

    const-string v2, "android.tracing.perfetto_ime_tracing"

    const-string v3, "android.tracing.perfetto_protolog_tracing"

    const-string v4, "android.tracing.perfetto_transition_tracing"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    .line 83
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/tracing/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 18
    iput-object p1, p0, Landroid/tracing/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 19
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 65
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blacklist getFlagNames()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 73
    const-string v0, "android.tracing.perfetto_transition_tracing"

    const-string v1, "android.tracing.perfetto_view_capture_tracing"

    const-string v2, "android.tracing.perfetto_ime"

    const-string v3, "android.tracing.perfetto_ime_tracing"

    const-string v4, "android.tracing.perfetto_protolog_tracing"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z
    .registers 4
    .param p1, "flagName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Landroid/tracing/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 69
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Landroid/tracing/FeatureFlags;>;"
    iget-object v0, p0, Landroid/tracing/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 56
    iget-object v0, p0, Landroid/tracing/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 57
    invoke-direct {p0}, Landroid/tracing/CustomFeatureFlags;->isOptimizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 58
    const/4 v0, 0x1

    return v0

    .line 60
    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public greylist perfettoIme()Z
    .registers 3

    .line 23
    new-instance v0, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.tracing.perfetto_ime"

    invoke-virtual {p0, v1, v0}, Landroid/tracing/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist perfettoImeTracing()Z
    .registers 3

    .line 30
    new-instance v0, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.tracing.perfetto_ime_tracing"

    invoke-virtual {p0, v1, v0}, Landroid/tracing/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist perfettoProtologTracing()Z
    .registers 3

    .line 37
    new-instance v0, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.tracing.perfetto_protolog_tracing"

    invoke-virtual {p0, v1, v0}, Landroid/tracing/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist perfettoTransitionTracing()Z
    .registers 3

    .line 44
    new-instance v0, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "android.tracing.perfetto_transition_tracing"

    invoke-virtual {p0, v1, v0}, Landroid/tracing/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public greylist perfettoViewCaptureTracing()Z
    .registers 3

    .line 51
    new-instance v0, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Landroid/tracing/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.tracing.perfetto_view_capture_tracing"

    invoke-virtual {p0, v1, v0}, Landroid/tracing/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
