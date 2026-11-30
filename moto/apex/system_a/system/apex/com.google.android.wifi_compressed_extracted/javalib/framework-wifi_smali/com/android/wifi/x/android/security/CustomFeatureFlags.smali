.class public Lcom/android/wifi/x/android/security/CustomFeatureFlags;
.super Ljava/lang/Object;
.source "CustomFeatureFlags.java"

# interfaces
.implements Lcom/android/wifi/x/android/security/FeatureFlags;


# instance fields
.field private blacklist mFinalizedFlags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mGetValueImpl:Ljava/util/function/BiPredicate;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/wifi/x/android/security/FeatureFlags;",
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
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/BiPredicate<",
            "Ljava/lang/String;",
            "Ljava/util/function/Predicate<",
            "Lcom/android/wifi/x/android/security/FeatureFlags;",
            ">;>;)V"
        }
    .end annotation

    .line 18
    .local p1, "getValueImpl":Ljava/util/function/BiPredicate;, "Ljava/util/function/BiPredicate<Ljava/lang/String;Ljava/util/function/Predicate<Lcom/android/wifi/x/android/security/FeatureFlags;>;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 193
    new-instance v0, Ljava/util/HashSet;

    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    .line 194
    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->mReadOnlyFlagsSet:Ljava/util/Set;

    .line 199
    new-instance v0, Ljava/util/HashMap;

    const/16 v2, 0x10

    new-array v2, v2, [Ljava/util/Map$Entry;

    .line 201
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x24

    if-lt v3, v6, :cond_24

    move v3, v4

    goto :goto_25

    :cond_24
    move v3, v5

    :goto_25
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.security.aapm_api"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v5

    .line 202
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_37

    move v3, v4

    goto :goto_38

    :cond_37
    move v3, v5

    :goto_38
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.security.afl_api"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    aput-object v3, v2, v4

    .line 203
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x23

    if-lt v3, v7, :cond_4c

    move v3, v4

    goto :goto_4d

    :cond_4c
    move v3, v5

    :goto_4d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.asm_restrictions_enabled"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x2

    aput-object v3, v2, v8

    .line 204
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_60

    move v3, v4

    goto :goto_61

    :cond_60
    move v3, v5

    :goto_61
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.certificate_transparency_configuration"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x3

    aput-object v3, v2, v8

    .line 205
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_74

    move v3, v4

    goto :goto_75

    :cond_74
    move v3, v5

    :goto_75
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.content_uri_permission_apis"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x4

    aput-object v3, v2, v8

    .line 206
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_88

    move v3, v4

    goto :goto_89

    :cond_88
    move v3, v5

    :goto_89
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.enable_intent_matching_flags"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x5

    aput-object v3, v2, v8

    .line 207
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_9c

    move v3, v4

    goto :goto_9d

    :cond_9c
    move v3, v5

    :goto_9d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.enforce_intent_filter_match"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x6

    aput-object v3, v2, v8

    .line 208
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_b0

    move v3, v4

    goto :goto_b1

    :cond_b0
    move v3, v5

    :goto_b1
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.frp_enforcement"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/4 v8, 0x7

    aput-object v3, v2, v8

    .line 209
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_c4

    move v3, v4

    goto :goto_c5

    :cond_c4
    move v3, v5

    :goto_c5
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v8, "android.security.fsverity_api"

    invoke-static {v8, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v8, 0x8

    aput-object v3, v2, v8

    .line 210
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const v8, 0x36ee81

    if-lt v3, v6, :cond_e2

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v8, :cond_e2

    move v3, v4

    goto :goto_e3

    :cond_e2
    move v3, v5

    :goto_e3
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.security.keyinfo_unlocked_device_required"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0x9

    aput-object v3, v2, v9

    .line 211
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_f7

    move v3, v4

    goto :goto_f8

    :cond_f7
    move v3, v5

    :goto_f8
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v9, "android.security.keystore_grant_api"

    invoke-static {v9, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v9, 0xa

    aput-object v3, v2, v9

    .line 212
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v7, :cond_10c

    move v3, v4

    goto :goto_10d

    :cond_10c
    move v3, v5

    :goto_10d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.security.mgf1_digest_setter_v2"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v7, 0xb

    aput-object v3, v2, v7

    .line 213
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_121

    move v3, v4

    goto :goto_122

    :cond_121
    move v3, v5

    :goto_122
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.security.prevent_intent_redirect"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v7, 0xc

    aput-object v3, v2, v7

    .line 214
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_13c

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v8, :cond_13c

    move v3, v4

    goto :goto_13d

    :cond_13c
    move v3, v5

    :goto_13d
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v7, "android.security.secure_lock_device"

    invoke-static {v7, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v7, 0xd

    aput-object v3, v2, v7

    .line 215
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v6, :cond_156

    invoke-static {}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticBackportWithForwarding0;->m()I

    move-result v3

    if-lt v3, v8, :cond_156

    goto :goto_157

    :cond_156
    move v4, v5

    :goto_157
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "android.security.secure_lockdown"

    invoke-static {v4, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v3

    const/16 v4, 0xe

    aput-object v3, v2, v4

    .line 216
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v1, v3}, Ljava/util/Map;->entry(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    const/16 v3, 0xf

    aput-object v1, v2, v3

    .line 200
    invoke-static {v2}, Ljava/util/Map;->ofEntries([Ljava/util/Map$Entry;)Ljava/util/Map;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iput-object v0, p0, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    .line 19
    iput-object p1, p0, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    .line 20
    return-void
.end method


# virtual methods
.method public blacklist aapmApi()Z
    .registers 3

    .line 24
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "android.security.aapm_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist aapmApiV2()Z
    .registers 3

    .line 30
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda9;-><init>()V

    const-string v1, "android.security.aapm_api_v2"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist aapmFeatureDisableInsecureWifiAutojoin()Z
    .registers 3

    .line 36
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda7;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda7;-><init>()V

    const-string v1, "android.security.aapm_feature_disable_insecure_wifi_autojoin"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist aflApi()Z
    .registers 3

    .line 42
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda21;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda21;-><init>()V

    const-string v1, "android.security.afl_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist appLockApis()Z
    .registers 3

    .line 48
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "android.security.app_lock_apis"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist asmRestrictionsEnabled()Z
    .registers 3

    .line 54
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda3;-><init>()V

    const-string v1, "android.security.asm_restrictions_enabled"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist autoSimPinManagement()Z
    .registers 3

    .line 60
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda22;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda22;-><init>()V

    const-string v1, "android.security.auto_sim_pin_management"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist certificateTransparencyConfiguration()Z
    .registers 3

    .line 66
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "android.security.certificate_transparency_configuration"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist conscryptNetworkSecurityConfig()Z
    .registers 3

    .line 72
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda2;-><init>()V

    const-string v1, "android.security.conscrypt_network_security_config"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist contentUriPermissionApis()Z
    .registers 3

    .line 78
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda19;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda19;-><init>()V

    const-string v1, "android.security.content_uri_permission_apis"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist deprecateUsesCleartextTraffic2()Z
    .registers 3

    .line 84
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda1;-><init>()V

    const-string v1, "android.security.deprecate_uses_cleartext_traffic2"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enableIntentMatchingFlags()Z
    .registers 3

    .line 90
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda16;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda16;-><init>()V

    const-string v1, "android.security.enable_intent_matching_flags"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist encryptedClientHelloConfiguration()Z
    .registers 3

    .line 96
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda20;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda20;-><init>()V

    const-string v1, "android.security.encrypted_client_hello_configuration"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist enforceIntentFilterMatch()Z
    .registers 3

    .line 102
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda15;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda15;-><init>()V

    const-string v1, "android.security.enforce_intent_filter_match"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist extendAapmToA11yServices()Z
    .registers 3

    .line 108
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda12;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda12;-><init>()V

    const-string v1, "android.security.extend_aapm_to_a11y_services"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist frpEnforcement()Z
    .registers 3

    .line 114
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda8;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda8;-><init>()V

    const-string v1, "android.security.frp_enforcement"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist fsverityApi()Z
    .registers 3

    .line 120
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda11;-><init>()V

    const-string v1, "android.security.fsverity_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist getFlagNames()Ljava/util/List;
    .registers 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 166
    const-string v22, "android.security.secure_lock_device"

    const-string v23, "android.security.secure_lockdown"

    const-string v1, "android.security.aapm_api"

    const-string v2, "android.security.aapm_api_v2"

    const-string v3, "android.security.aapm_feature_disable_insecure_wifi_autojoin"

    const-string v4, "android.security.afl_api"

    const-string v5, "android.security.app_lock_apis"

    const-string v6, "android.security.asm_restrictions_enabled"

    const-string v7, "android.security.auto_sim_pin_management"

    const-string v8, "android.security.certificate_transparency_configuration"

    const-string v9, "android.security.conscrypt_network_security_config"

    const-string v10, "android.security.content_uri_permission_apis"

    const-string v11, "android.security.deprecate_uses_cleartext_traffic2"

    const-string v12, "android.security.enable_intent_matching_flags"

    const-string v13, "android.security.encrypted_client_hello_configuration"

    const-string v14, "android.security.enforce_intent_filter_match"

    const-string v15, "android.security.extend_aapm_to_a11y_services"

    const-string v16, "android.security.frp_enforcement"

    const-string v17, "android.security.fsverity_api"

    const-string v18, "android.security.keyinfo_unlocked_device_required"

    const-string v19, "android.security.keystore_grant_api"

    const-string v20, "android.security.mgf1_digest_setter_v2"

    const-string v21, "android.security.prevent_intent_redirect"

    filled-new-array/range {v1 .. v23}, [Ljava/lang/String;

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
            "Lcom/android/wifi/x/android/security/FeatureFlags;",
            ">;)Z"
        }
    .end annotation

    .line 162
    .local p2, "getter":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/wifi/x/android/security/FeatureFlags;>;"
    iget-object v0, p0, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->mGetValueImpl:Ljava/util/function/BiPredicate;

    invoke-interface {v0, p1, p2}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public blacklist isFlagFinalized(Ljava/lang/String;)Z
    .registers 3
    .param p1, "flagName"    # Ljava/lang/String;

    .line 221
    iget-object v0, p0, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 222
    const/4 v0, 0x0

    return v0

    .line 224
    :cond_a
    iget-object v0, p0, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->mFinalizedFlags:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public blacklist keyinfoUnlockedDeviceRequired()Z
    .registers 3

    .line 126
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda23;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda23;-><init>()V

    const-string v1, "android.security.keyinfo_unlocked_device_required"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist keystoreGrantApi()Z
    .registers 3

    .line 132
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda5;-><init>()V

    const-string v1, "android.security.keystore_grant_api"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist mgf1DigestSetterV2()Z
    .registers 3

    .line 138
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda6;-><init>()V

    const-string v1, "android.security.mgf1_digest_setter_v2"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist preventIntentRedirect()Z
    .registers 3

    .line 144
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda18;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda18;-><init>()V

    const-string v1, "android.security.prevent_intent_redirect"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist secureLockDevice()Z
    .registers 3

    .line 150
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda17;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda17;-><init>()V

    const-string v1, "android.security.secure_lock_device"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method

.method public blacklist secureLockdown()Z
    .registers 3

    .line 156
    new-instance v0, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags$$ExternalSyntheticLambda4;-><init>()V

    const-string v1, "android.security.secure_lockdown"

    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/android/security/CustomFeatureFlags;->getValue(Ljava/lang/String;Ljava/util/function/Predicate;)Z

    move-result v0

    return v0
.end method
