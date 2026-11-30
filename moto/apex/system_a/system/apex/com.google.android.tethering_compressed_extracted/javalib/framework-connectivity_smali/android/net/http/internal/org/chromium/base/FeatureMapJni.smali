.class Landroid/net/http/internal/org/chromium/base/FeatureMapJni;
.super Ljava/lang/Object;
.source "FeatureMapJni.java"

# interfaces
.implements Landroid/net/http/internal/org/chromium/base/FeatureMap$Natives;


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static blacklist sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 12
    return-void
.end method

.method constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist get()Landroid/net/http/internal/org/chromium/base/FeatureMap$Natives;
    .registers 2

    .line 18
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureMapJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 19
    .local v0, "holder":Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;
    if-eqz v0, :cond_d

    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    if-eqz v1, :cond_d

    .line 20
    iget-object v1, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    check-cast v1, Landroid/net/http/internal/org/chromium/base/FeatureMap$Natives;

    return-object v1

    .line 22
    :cond_d
    new-instance v1, Landroid/net/http/internal/org/chromium/base/FeatureMapJni;

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/base/FeatureMapJni;-><init>()V

    return-object v1
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/base/FeatureMap$Natives;)V
    .registers 2
    .param p0, "impl"    # Landroid/net/http/internal/org/chromium/base/FeatureMap$Natives;

    .line 26
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureMapJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    if-nez v0, :cond_a

    .line 27
    invoke-static {}, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->create()Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/base/FeatureMapJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    .line 29
    :cond_a
    sget-object v0, Landroid/net/http/internal/org/chromium/base/FeatureMapJni;->sOverride:Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;

    iput-object p0, v0, Landroid/net/http/internal/org/jni_zero/JniTestInstanceHolder;->value:Ljava/lang/Object;

    .line 30
    return-void
.end method


# virtual methods
.method public blacklist getFieldTrialParamByFeature(JLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "featureMap"    # J
    .param p3, "featureName"    # Ljava/lang/String;
    .param p4, "paramName"    # Ljava/lang/String;

    .line 35
    nop

    .line 36
    nop

    .line 37
    invoke-static {p1, p2, p3, p4}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeature(JLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getFieldTrialParamByFeatureAsBoolean(JLjava/lang/String;Ljava/lang/String;Z)Z
    .registers 7
    .param p1, "featureMap"    # J
    .param p3, "featureName"    # Ljava/lang/String;
    .param p4, "paramName"    # Ljava/lang/String;
    .param p5, "defaultValue"    # Z

    .line 45
    nop

    .line 46
    nop

    .line 47
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeatureAsBoolean(JLjava/lang/Object;Ljava/lang/Object;Z)Z

    move-result v0

    return v0
.end method

.method public blacklist getFieldTrialParamByFeatureAsDouble(JLjava/lang/String;Ljava/lang/String;D)D
    .registers 9
    .param p1, "featureMap"    # J
    .param p3, "featureName"    # Ljava/lang/String;
    .param p4, "paramName"    # Ljava/lang/String;
    .param p5, "defaultValue"    # D

    .line 56
    nop

    .line 57
    nop

    .line 58
    invoke-static/range {p1 .. p6}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeatureAsDouble(JLjava/lang/Object;Ljava/lang/Object;D)D

    move-result-wide v0

    return-wide v0
.end method

.method public blacklist getFieldTrialParamByFeatureAsInt(JLjava/lang/String;Ljava/lang/String;I)I
    .registers 7
    .param p1, "featureMap"    # J
    .param p3, "featureName"    # Ljava/lang/String;
    .param p4, "paramName"    # Ljava/lang/String;
    .param p5, "defaultValue"    # I

    .line 67
    nop

    .line 68
    nop

    .line 69
    invoke-static {p1, p2, p3, p4, p5}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_FeatureMap_getFieldTrialParamByFeatureAsInt(JLjava/lang/Object;Ljava/lang/Object;I)I

    move-result v0

    return v0
.end method

.method public blacklist getFlattedFieldTrialParamsForFeature(JLjava/lang/String;)[Ljava/lang/String;
    .registers 5
    .param p1, "featureMap"    # J
    .param p3, "featureName"    # Ljava/lang/String;

    .line 78
    nop

    .line 79
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_FeatureMap_getFlattedFieldTrialParamsForFeature(JLjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isEnabled(JLjava/lang/String;)Z
    .registers 5
    .param p1, "featureMap"    # J
    .param p3, "featureName"    # Ljava/lang/String;

    .line 86
    nop

    .line 87
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/org/jni_zero/GEN_JNI;->android_net_http_internal_org_chromium_base_FeatureMap_isEnabled(JLjava/lang/Object;)Z

    move-result v0

    return v0
.end method
