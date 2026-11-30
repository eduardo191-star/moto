.class public Landroid/net/http/internal/org/chromium/base/PostNativeFlag;
.super Landroid/net/http/internal/org/chromium/base/Flag;
.source "PostNativeFlag.java"


# instance fields
.field private blacklist mInMemoryCachedValue:Ljava/lang/Boolean;


# direct methods
.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;)V
    .registers 3
    .param p1, "featureMap"    # Landroid/net/http/internal/org/chromium/base/FeatureMap;
    .param p2, "featureName"    # Ljava/lang/String;

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/Flag;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;)V

    .line 19
    return-void
.end method


# virtual methods
.method protected blacklist clearInMemoryCachedValueForTesting()V
    .registers 2

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mInMemoryCachedValue:Ljava/lang/Boolean;

    .line 36
    return-void
.end method

.method public blacklist isEnabled()Z
    .registers 3

    .line 23
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mInMemoryCachedValue:Ljava/lang/Boolean;

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mInMemoryCachedValue:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0

    .line 25
    :cond_b
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mFeatureName:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->hasTestFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 26
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mFeatureMap:Landroid/net/http/internal/org/chromium/base/FeatureMap;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mFeatureName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureMap;->isEnabledInNative(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 29
    :cond_1c
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mFeatureMap:Landroid/net/http/internal/org/chromium/base/FeatureMap;

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mFeatureName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureMap;->isEnabledInNative(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mInMemoryCachedValue:Ljava/lang/Boolean;

    .line 30
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/PostNativeFlag;->mInMemoryCachedValue:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
