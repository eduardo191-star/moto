.class public Landroid/net/http/internal/org/chromium/base/BaseFeatureList;
.super Ljava/lang/Object;
.source "BaseFeatureList.java"


# static fields
.field public static final blacklist sBackgroundNotPerceptibleBinding:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

.field public static final blacklist sEffectiveBindingState:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

.field public static final blacklist sMaxDeferredSharedRebindServiceConnection:Landroid/net/http/internal/org/chromium/base/MutableIntParamWithSafeDefault;

.field public static final blacklist sRebindServiceBatchApi:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

.field public static final blacklist sRebindServiceBatchApiBatchSize:Landroid/net/http/internal/org/chromium/base/MutableIntParamWithSafeDefault;

.field public static final blacklist sRebindServiceBatchApiFlushOnIdle:Landroid/net/http/internal/org/chromium/base/MutableBooleanParamWithSafeDefault;

.field public static final blacklist sRebindingChildServiceConnectionController:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

.field public static final blacklist sUpdateStateBeforeUnbinding:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

.field public static final blacklist sUseIsUnboundCheck:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

.field public static final blacklist sUseSharedRebindServiceConnection:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 5

    .line 14
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 16
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "BackgroundNotPerceptibleBinding"

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sBackgroundNotPerceptibleBinding:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 20
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 22
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "EffectiveBindingState"

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v4}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sEffectiveBindingState:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 24
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 26
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "RebindingChildServiceConnectionController"

    invoke-direct {v0, v1, v2, v4}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sRebindingChildServiceConnectionController:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 30
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 32
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "RebindServiceBatchApi"

    invoke-direct {v0, v1, v2, v4}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sRebindServiceBatchApi:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 34
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sRebindServiceBatchApi:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 35
    const-string v1, "flush-on-idle"

    invoke-virtual {v0, v1, v3}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;->newBooleanParam(Ljava/lang/String;Z)Landroid/net/http/internal/org/chromium/base/MutableBooleanParamWithSafeDefault;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sRebindServiceBatchApiFlushOnIdle:Landroid/net/http/internal/org/chromium/base/MutableBooleanParamWithSafeDefault;

    .line 37
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sRebindServiceBatchApi:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 38
    const-string v1, "batch-size"

    const/16 v2, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;->newIntParam(Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/MutableIntParamWithSafeDefault;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sRebindServiceBatchApiBatchSize:Landroid/net/http/internal/org/chromium/base/MutableIntParamWithSafeDefault;

    .line 40
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 42
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "UpdateStateBeforeUnbinding"

    invoke-direct {v0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sUpdateStateBeforeUnbinding:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 44
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 46
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "UseIsUnboundCheck"

    invoke-direct {v0, v1, v2, v4}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sUseIsUnboundCheck:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 48
    new-instance v0, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 50
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;->getInstance()Landroid/net/http/internal/org/chromium/base/BaseFeatureMap;

    move-result-object v1

    const-string v2, "UseSharedRebindServiceConnection"

    invoke-direct {v0, v1, v2, v4}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;-><init>(Landroid/net/http/internal/org/chromium/base/FeatureMap;Ljava/lang/String;Z)V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sUseSharedRebindServiceConnection:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 54
    sget-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sUseSharedRebindServiceConnection:Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;

    .line 55
    const-string v1, "max-deferred-bindings"

    const/16 v2, 0xa

    invoke-virtual {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/MutableFlagWithSafeDefault;->newIntParam(Ljava/lang/String;I)Landroid/net/http/internal/org/chromium/base/MutableIntParamWithSafeDefault;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/BaseFeatureList;->sMaxDeferredSharedRebindServiceConnection:Landroid/net/http/internal/org/chromium/base/MutableIntParamWithSafeDefault;

    .line 54
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
