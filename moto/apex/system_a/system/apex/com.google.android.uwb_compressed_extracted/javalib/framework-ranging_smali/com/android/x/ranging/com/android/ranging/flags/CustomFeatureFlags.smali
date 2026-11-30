.class public Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;


# instance fields
.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;",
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
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 15
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Ljava/util/HashSet;

    const-string v6, "com.android.x.ranging.com.android.ranging.flags.ranging_technology_transitioning"

    const-string v7, ""

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_cs_enabled"

    const-string v2, "com.android.x.ranging.com.android.ranging.flags.ranging_rtt_enabled"

    const-string v3, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_enabled"

    const-string v4, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_25q4"

    const-string v5, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_26_q_2"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 84
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 16
    iput-object p1, p0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 17
    return-void
.end method

.method private blacklist isOptimizationEnabled()Z
    .registers 2

    .line 65
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public blacklist getFlagNames()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 73
    const-string v4, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_26_q_2"

    const-string v5, "com.android.x.ranging.com.android.ranging.flags.ranging_technology_transitioning"

    const-string v0, "com.android.x.ranging.com.android.ranging.flags.ranging_cs_enabled"

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_rtt_enabled"

    const-string v2, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_enabled"

    const-string v3, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_25q4"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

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
            "Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 69
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/x/ranging/com/android/ranging/flags/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagReadOnlyOptimized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 56
    iget-object v0, p0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 57
    invoke-direct {p0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->isOptimizationEnabled()Z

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

.method public blacklist rangingCsEnabled()Z
    .registers 3

    .line 21
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_cs_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rangingRttEnabled()Z
    .registers 3

    .line 27
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_rtt_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rangingStackEnabled()Z
    .registers 3

    .line 33
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rangingStackUpdates25q4()Z
    .registers 3

    .line 39
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_25q4"

    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rangingStackUpdates26Q2()Z
    .registers 3

    .line 45
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_stack_updates_26_q_2"

    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist rangingTechnologyTransitioning()Z
    .registers 3

    .line 51
    new-instance v0, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags$$ExternalSyntheticLambda0;-><init>()V

    const-string v1, "com.android.x.ranging.com.android.ranging.flags.ranging_technology_transitioning"

    invoke-virtual {p0, v1, v0}, Lcom/android/x/ranging/com/android/ranging/flags/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
