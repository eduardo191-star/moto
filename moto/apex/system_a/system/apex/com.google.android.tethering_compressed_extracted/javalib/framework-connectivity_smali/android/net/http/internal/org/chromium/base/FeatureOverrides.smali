.class public Landroid/net/http/internal/org/chromium/base/FeatureOverrides;
.super Ljava/lang/Object;
.source "FeatureOverrides.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;,
        Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    }
.end annotation


# static fields
.field static blacklist sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;


# direct methods
.method static bridge synthetic blacklist -$$Nest$smmergeTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V
    .registers 2

    invoke-static {p0, p1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->mergeTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smsetTestValuesNoResetForTesting(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V
    .registers 1

    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->setTestValuesNoResetForTesting(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V

    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 275
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist disable(Ljava/lang/String;)V
    .registers 2
    .param p0, "featureName"    # Ljava/lang/String;

    .line 290
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->disable(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 291
    return-void
.end method

.method public static blacklist enable(Ljava/lang/String;)V
    .registers 2
    .param p0, "featureName"    # Ljava/lang/String;

    .line 285
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->enable(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 286
    return-void
.end method

.method public static blacklist getTestValueForFeature(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3
    .param p0, "featureName"    # Ljava/lang/String;

    .line 408
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 409
    .local v0, "testValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    if-eqz v0, :cond_b

    .line 410
    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->getFeatureFlagOverride(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    .line 411
    .local v1, "override":Ljava/lang/Boolean;
    if-eqz v1, :cond_b

    .line 412
    return-object v1

    .line 415
    .end local v1    # "override":Ljava/lang/Boolean;
    :cond_b
    const/4 v1, 0x0

    return-object v1
.end method

.method public static blacklist getTestValueForFeatureStrict(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 5
    .param p0, "featureName"    # Ljava/lang/String;

    .line 386
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->getTestValueForFeature(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    .line 387
    .local v0, "testValue":Ljava/lang/Boolean;
    if-nez v0, :cond_2c

    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureList;->getDisableNativeForTesting()Z

    move-result v1

    if-nez v1, :cond_d

    goto :goto_2c

    .line 388
    :cond_d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No test value configured for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " and native is not available to provide a default value. Use @EnableFeatures or @DisableFeatures to provide test values for the flag."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 395
    :cond_2c
    :goto_2c
    return-object v0
.end method

.method public static blacklist getTestValueForFieldTrialParam(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "paramName"    # Ljava/lang/String;

    .line 430
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 431
    .local v0, "testValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    if-eqz v0, :cond_9

    .line 432
    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->getFieldTrialParamOverride(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 434
    :cond_9
    const/4 v1, 0x0

    return-object v1
.end method

.method public static blacklist getTestValuesForAllFieldTrialParamsForFeature(Ljava/lang/String;)Ljava/util/Map;
    .registers 3
    .param p0, "featureName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 449
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 450
    .local v0, "testValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    if-eqz v0, :cond_9

    .line 451
    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->getAllFieldTrialParamOverridesForFeature(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 453
    :cond_9
    const/4 v1, 0x0

    return-object v1
.end method

.method public static blacklist hasTestFeature(Ljava/lang/String;)Z
    .registers 3
    .param p0, "featureName"    # Ljava/lang/String;

    .line 364
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 365
    .local v0, "testValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    if-eqz v0, :cond_c

    invoke-virtual {v0, p0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->hasFlagOverride(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method public static blacklist hasTestParam(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "paramName"    # Ljava/lang/String;

    .line 374
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 375
    .local v0, "testValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    if-eqz v0, :cond_c

    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->hasParamOverride(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method static synthetic blacklist lambda$overwriteTestValues$0(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V
    .registers 1
    .param p0, "prevValues"    # Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 334
    sput-object p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    return-void
.end method

.method private static blacklist mergeTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V
    .registers 5
    .param p0, "testValuesToMerge"    # Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    .param p1, "replace"    # Z

    .line 348
    new-instance v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureOverrides-IA;)V

    .line 349
    .local v0, "newTestValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    sget-object v1, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    if-eqz v1, :cond_10

    .line 350
    sget-object v1, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->merge(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V

    .line 352
    :cond_10
    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;->merge(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;Z)V

    .line 353
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->overwriteTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V

    .line 354
    return-void
.end method

.method public static blacklist newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;
    .registers 2

    .line 280
    new-instance v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureOverrides-IA;)V

    return-object v0
.end method

.method public static blacklist overrideFlag(Ljava/lang/String;Z)V
    .registers 3
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "testValue"    # Z

    .line 295
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->flag(Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 296
    return-void
.end method

.method public static blacklist overrideParam(Ljava/lang/String;Ljava/lang/String;D)V
    .registers 5
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "testValue"    # D

    .line 310
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;D)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 311
    return-void
.end method

.method public static blacklist overrideParam(Ljava/lang/String;Ljava/lang/String;I)V
    .registers 4
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "testValue"    # I

    .line 305
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 306
    return-void
.end method

.method public static blacklist overrideParam(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "testValue"    # Ljava/lang/String;

    .line 315
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 316
    return-void
.end method

.method public static blacklist overrideParam(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 4
    .param p0, "featureName"    # Ljava/lang/String;
    .param p1, "paramName"    # Ljava/lang/String;
    .param p2, "testValue"    # Z

    .line 300
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->newBuilder()Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->param(Ljava/lang/String;Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$Builder;->apply()V

    .line 301
    return-void
.end method

.method private static blacklist overwriteTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V
    .registers 3
    .param p0, "testValues"    # Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 332
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 333
    .local v0, "prevValues":Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;
    sput-object p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 334
    new-instance v1, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 335
    return-void
.end method

.method public static blacklist removeAllIncludingAnnotations()V
    .registers 1

    .line 328
    const/4 v0, 0x0

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->overwriteTestValues(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V

    .line 329
    return-void
.end method

.method private static blacklist setTestValuesNoResetForTesting(Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;)V
    .registers 1
    .param p0, "testValues"    # Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 338
    sput-object p0, Landroid/net/http/internal/org/chromium/base/FeatureOverrides;->sTestFeatures:Landroid/net/http/internal/org/chromium/base/FeatureOverrides$TestValues;

    .line 339
    return-void
.end method
