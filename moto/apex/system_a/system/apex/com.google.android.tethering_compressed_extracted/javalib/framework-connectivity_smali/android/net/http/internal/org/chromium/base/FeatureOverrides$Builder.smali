.class public Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
.super Ljava/lang/Object;
.source "FeatureOverrides.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/base/FeatureOverrides;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mLastFeatureName:Ljava/lang/String;

.field private final blacklist mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;


# direct methods
.method private constructor blacklist <init>()V
    .registers 3

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureOverrides-IA;)V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 38
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/FeatureOverrides-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;-><init>()V

    return-void
.end method

.method private blacklist getLastFeatureName()Ljava/lang/String;
    .registers 3

    .line 111
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mLastFeatureName:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 115
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mLastFeatureName:Ljava/lang/String;

    return-object v0

    .line 112
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "param(paramName, value) should be used after enable()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist apply()V
    .registers 3

    .line 46
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->-$$Nest$smmergeTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V

    .line 47
    return-void
.end method

.method public blacklist applyNoResetForTesting()V
    .registers 2

    .line 60
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->-$$Nest$smsetTestValuesNoResetForTesting(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V

    .line 61
    return-void
.end method

.method public blacklist applyWithoutOverwrite()V
    .registers 3

    .line 55
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->-$$Nest$smmergeTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V

    .line 56
    return-void
.end method

.method public blacklist disable(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 4
    .param p1, "featureName"    # Ljava/lang/String;

    .line 74
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->addFeatureFlagOverride(Ljava/lang/String;Z)V

    .line 75
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mLastFeatureName:Ljava/lang/String;

    .line 76
    return-object p0
.end method

.method public blacklist enable(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 4
    .param p1, "featureName"    # Ljava/lang/String;

    .line 66
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->addFeatureFlagOverride(Ljava/lang/String;Z)V

    .line 67
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mLastFeatureName:Ljava/lang/String;

    .line 68
    return-object p0
.end method

.method public blacklist flag(Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 4
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .line 82
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    invoke-virtual {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->addFeatureFlagOverride(Ljava/lang/String;Z)V

    .line 83
    return-object p0
.end method

.method public blacklist isEmpty()Z
    .registers 2

    .line 144
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public blacklist param(Ljava/lang/String;D)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 6
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "value"    # D

    .line 101
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->getLastFeatureName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist param(Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 5
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "value"    # I

    .line 95
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->getLastFeatureName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist param(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 4
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    .line 107
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->getLastFeatureName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist param(Ljava/lang/String;Ljava/lang/String;D)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 6
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "paramName"    # Ljava/lang/String;
    .param p3, "value"    # D

    .line 133
    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist param(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 5
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "paramName"    # Ljava/lang/String;
    .param p3, "value"    # I

    .line 127
    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 5
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "paramName"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .line 139
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->mTestValues:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->addFieldTrialParamOverride(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    return-object p0
.end method

.method public blacklist param(Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 5
    .param p1, "featureName"    # Ljava/lang/String;
    .param p2, "paramName"    # Ljava/lang/String;
    .param p3, "value"    # Z

    .line 121
    invoke-static {p3}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist param(Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 5
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "value"    # Z

    .line 89
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->getLastFeatureName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, p1, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    return-object v0
.end method
