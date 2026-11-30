.class public Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;
.super Ljava/lang/Object;
.source "AnalyticsDataBuilder.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AnalyticsDataBuilder"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 6

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iput-object p1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mContext:Landroid/content/Context;

    .line 32
    iput-object p2, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 33
    iput-object p3, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    .line 34
    iput-object p4, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 35
    iput-object p5, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private appendNewFeaturesValues(Landroid/os/Bundle;)V
    .registers 10

    .line 376
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getMeasurablePolicyArray()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_39

    aget-object v3, v0, v2

    .line 377
    iget-object v4, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v4, v3}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getMeasurablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;

    move-result-object v4

    if-nez v4, :cond_2b

    .line 379
    iget-object v4, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v5, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Error retrieving analytics value for policy: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v5, v3}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_36

    .line 383
    :cond_2b
    invoke-interface {v4}, Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;->getAnalyticsParam()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4}, Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;->getAnalyticsValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :goto_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_39
    return-void
.end method

.method private appendOldFeaturesValues(Landroid/os/Bundle;)V
    .registers 6

    .line 48
    new-instance v0, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;

    iget-object v1, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object p0, p0, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-direct {v0, v1, v2, p0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    .line 52
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDeviceManaged()Z

    move-result p0

    const-string v1, "0"

    const-string v2, "1"

    if-eqz p0, :cond_17

    move-object p0, v2

    goto :goto_18

    :cond_17
    move-object p0, v1

    :goto_18
    const-string v3, "ae_do"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAndroidEnterpriseProfileOwner()Z

    move-result p0

    if-eqz p0, :cond_25

    move-object p0, v2

    goto :goto_26

    :cond_25
    move-object p0, v1

    :goto_26
    const-string v3, "ae_po"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isProfileTypeByod()Z

    move-result p0

    if-eqz p0, :cond_33

    move-object p0, v2

    goto :goto_34

    :cond_33
    move-object p0, v1

    :goto_34
    const-string v3, "ae_pb"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isProfileTypeCope()Z

    move-result p0

    if-eqz p0, :cond_41

    move-object p0, v2

    goto :goto_42

    :cond_41
    move-object p0, v1

    :goto_42
    const-string v3, "ae_pc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFdrPreventionEnabled()Z

    move-result p0

    if-nez p0, :cond_56

    .line 59
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFdrOnCopePolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_54

    goto :goto_56

    :cond_54
    move-object p0, v1

    goto :goto_57

    :cond_56
    :goto_56
    move-object p0, v2

    .line 58
    :goto_57
    const-string v3, "fdr"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isBusinessEditionPropertyEnabled()Z

    move-result p0

    if-eqz p0, :cond_64

    move-object p0, v2

    goto :goto_65

    :cond_64
    move-object p0, v1

    .line 62
    :goto_65
    const-string v3, "be"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    const-string p0, "tsv"

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getThinkshieldMobileVersion()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSetDeviceLanguageEnabled()Z

    move-result p0

    if-eqz p0, :cond_7b

    move-object p0, v2

    goto :goto_7c

    :cond_7b
    move-object p0, v1

    :goto_7c
    const-string v3, "dl"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isMobileDesktopDisabled()Z

    move-result p0

    if-eqz p0, :cond_89

    move-object p0, v2

    goto :goto_8a

    :cond_89
    move-object p0, v1

    .line 72
    :goto_8a
    const-string v3, "md"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isWebcamDisabled()Z

    move-result p0

    if-eqz p0, :cond_97

    move-object p0, v2

    goto :goto_98

    :cond_97
    move-object p0, v1

    :goto_98
    const-string v3, "wb"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isShareMobileDataDisabled()Z

    move-result p0

    if-eqz p0, :cond_a5

    move-object p0, v2

    goto :goto_a6

    :cond_a5
    move-object p0, v1

    .line 75
    :goto_a6
    const-string v3, "sm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFileTransferDisabled()Z

    move-result p0

    if-eqz p0, :cond_b3

    move-object p0, v2

    goto :goto_b4

    :cond_b3
    move-object p0, v1

    .line 77
    :goto_b4
    const-string v3, "ft"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAppStreamingDisabled()Z

    move-result p0

    if-eqz p0, :cond_c1

    move-object p0, v2

    goto :goto_c2

    :cond_c1
    move-object p0, v1

    .line 79
    :goto_c2
    const-string v3, "str"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSimPinLockEnabled()Z

    move-result p0

    if-eqz p0, :cond_cf

    move-object p0, v2

    goto :goto_d0

    :cond_cf
    move-object p0, v1

    :goto_d0
    const-string v3, "sp"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isExternalDisplayDisabled()Z

    move-result p0

    if-eqz p0, :cond_dd

    move-object p0, v2

    goto :goto_de

    :cond_dd
    move-object p0, v1

    .line 82
    :goto_de
    const-string v3, "ed"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 85
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isScreenTimeoutEnabled()Z

    move-result p0

    if-eqz p0, :cond_eb

    move-object p0, v2

    goto :goto_ec

    :cond_eb
    move-object p0, v1

    .line 84
    :goto_ec
    const-string v3, "st"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForDesktopModeDisabled()Z

    move-result p0

    if-eqz p0, :cond_f9

    move-object p0, v2

    goto :goto_fa

    :cond_f9
    move-object p0, v1

    .line 86
    :goto_fa
    const-string v3, "rfdm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForTvModeDisabled()Z

    move-result p0

    if-eqz p0, :cond_107

    move-object p0, v2

    goto :goto_108

    :cond_107
    move-object p0, v1

    .line 89
    :goto_108
    const-string v3, "rftv"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForVideoChatModeDisabled()Z

    move-result p0

    if-eqz p0, :cond_115

    move-object p0, v2

    goto :goto_116

    :cond_115
    move-object p0, v1

    .line 92
    :goto_116
    const-string v3, "rfvc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForGameModeDisabled()Z

    move-result p0

    if-eqz p0, :cond_123

    move-object p0, v2

    goto :goto_124

    :cond_123
    move-object p0, v1

    .line 95
    :goto_124
    const-string v3, "rfgm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForMirrorModeDisabled()Z

    move-result p0

    if-eqz p0, :cond_131

    move-object p0, v2

    goto :goto_132

    :cond_131
    move-object p0, v1

    .line 98
    :goto_132
    const-string v3, "rfmm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForClipboardDisabled()Z

    move-result p0

    if-eqz p0, :cond_13f

    move-object p0, v2

    goto :goto_140

    :cond_13f
    move-object p0, v1

    .line 101
    :goto_140
    const-string v3, "rfcl"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForAllDisabled()Z

    move-result p0

    if-eqz p0, :cond_14d

    move-object p0, v2

    goto :goto_14e

    :cond_14d
    move-object p0, v1

    .line 104
    :goto_14e
    const-string v3, "rfall"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 109
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForPcLockDisabled()Z

    move-result p0

    if-eqz p0, :cond_15b

    move-object p0, v2

    goto :goto_15c

    :cond_15b
    move-object p0, v1

    .line 107
    :goto_15c
    const-string v3, "rfpl"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForCrossControlDisabled()Z

    move-result p0

    if-eqz p0, :cond_169

    move-object p0, v2

    goto :goto_16a

    :cond_169
    move-object p0, v1

    .line 110
    :goto_16a
    const-string v3, "rfcc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForW365StateEnforced()Z

    move-result p0

    if-eqz p0, :cond_177

    move-object p0, v2

    goto :goto_178

    :cond_177
    move-object p0, v1

    .line 113
    :goto_178
    const-string v3, "rf365"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isHomeScreenLockEnabled()Z

    move-result p0

    if-eqz p0, :cond_185

    move-object p0, v2

    goto :goto_186

    :cond_185
    move-object p0, v1

    :goto_186
    const-string v3, "hsl"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSetAppsShortcutsEnabled()Z

    move-result p0

    if-eqz p0, :cond_193

    move-object p0, v2

    goto :goto_194

    :cond_193
    move-object p0, v1

    :goto_194
    const-string v3, "app_s"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isUnderSingleSimSlotPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_1a1

    move-object p0, v2

    goto :goto_1a2

    :cond_1a1
    move-object p0, v1

    .line 124
    :goto_1a2
    const-string v3, "sss"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFotaIndefenitelyDisallowed()Z

    move-result p0

    if-eqz p0, :cond_1af

    move-object p0, v2

    goto :goto_1b0

    :cond_1af
    move-object p0, v1

    .line 128
    :goto_1b0
    const-string v3, "fdu"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFotaAnyNetworkEnabled()Z

    move-result p0

    if-eqz p0, :cond_1bd

    move-object p0, v2

    goto :goto_1be

    :cond_1bd
    move-object p0, v1

    :goto_1be
    const-string v3, "fn"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 132
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isUpdateViaRecoveryModeDisabled()Z

    move-result p0

    if-eqz p0, :cond_1cb

    move-object p0, v2

    goto :goto_1cc

    :cond_1cb
    move-object p0, v1

    .line 131
    :goto_1cc
    const-string v3, "rfu"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isUpdateViaRecoveryModeDisabledForAsc()Z

    move-result p0

    if-eqz p0, :cond_1d9

    move-object p0, v2

    goto :goto_1da

    :cond_1d9
    move-object p0, v1

    .line 133
    :goto_1da
    const-string v3, "arfu"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 138
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isWifiSsidRestrictionEnabled()Z

    move-result p0

    if-eqz p0, :cond_1e7

    move-object p0, v2

    goto :goto_1e8

    :cond_1e7
    move-object p0, v1

    .line 137
    :goto_1e8
    const-string v3, "wf_rs"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isWifiDisallowUnsecureNetworkEnabled()Z

    move-result p0

    if-eqz p0, :cond_1f5

    move-object p0, v2

    goto :goto_1f6

    :cond_1f5
    move-object p0, v1

    .line 139
    :goto_1f6
    const-string v3, "wf_un"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isPowerOffPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_203

    move-object p0, v2

    goto :goto_204

    :cond_203
    move-object p0, v1

    :goto_204
    const-string v3, "pf"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isNfcPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_211

    move-object p0, v2

    goto :goto_212

    :cond_211
    move-object p0, v1

    :goto_212
    const-string v3, "nfc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 150
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isBatteryOptimizationEnabled()Z

    move-result p0

    if-eqz p0, :cond_21f

    move-object p0, v2

    goto :goto_220

    :cond_21f
    move-object p0, v1

    .line 149
    :goto_220
    const-string v3, "nbo"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isRemoteControlEnabled()Z

    move-result p0

    if-eqz p0, :cond_22d

    move-object p0, v2

    goto :goto_22e

    :cond_22d
    move-object p0, v1

    :goto_22e
    const-string v3, "re"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isEmergencyDialerPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_23b

    move-object p0, v2

    goto :goto_23c

    :cond_23b
    move-object p0, v1

    .line 156
    :goto_23c
    const-string v3, "emd"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    const-string p0, "uf"

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getFirewallByUrlState()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFirewallByUrlByAppEnabled()Z

    move-result p0

    if-eqz p0, :cond_252

    move-object p0, v2

    goto :goto_253

    :cond_252
    move-object p0, v1

    .line 163
    :goto_253
    const-string v3, "ufa"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 167
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isBluetoothProfilePolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_260

    move-object p0, v2

    goto :goto_261

    :cond_260
    move-object p0, v1

    :goto_261
    const-string v3, "bt"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 171
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSetBookmarkShortcutsEnabled()Z

    move-result p0

    if-eqz p0, :cond_26e

    move-object p0, v2

    goto :goto_26f

    :cond_26e
    move-object p0, v1

    .line 170
    :goto_26f
    const-string v3, "book"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isCustomShutdownLogoEnabled()Z

    move-result p0

    .line 175
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isCustomBootLogoPolicyEnabled()Z

    move-result v3

    if-eqz v3, :cond_280

    const/4 v3, 0x2

    goto :goto_281

    :cond_280
    const/4 v3, 0x0

    :goto_281
    or-int/2addr p0, v3

    .line 176
    const-string v3, "cbl"

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    const-string p0, "apn"

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getApnStatus()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    const-string p0, "dkr_ges"

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getDeviceKeyRemappingStatus()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isMobileDataEnforcedEnabled()Z

    move-result p0

    if-eqz p0, :cond_2a5

    move-object p0, v2

    goto :goto_2a6

    :cond_2a5
    move-object p0, v1

    :goto_2a6
    const-string v3, "mo_da"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isWifiEnforcedEnabled()Z

    move-result p0

    if-eqz p0, :cond_2b3

    move-object p0, v2

    goto :goto_2b4

    :cond_2b3
    move-object p0, v1

    :goto_2b4
    const-string v3, "wf"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 190
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isBatterySaverDisallowed()Z

    move-result p0

    if-eqz p0, :cond_2c1

    move-object p0, v2

    goto :goto_2c2

    :cond_2c1
    move-object p0, v1

    .line 189
    :goto_2c2
    const-string v3, "bsm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 193
    const-string p0, "fbac"

    .line 194
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getFirewallByAppConnectionState()Ljava/lang/String;

    move-result-object v3

    .line 193
    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 198
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDeviceAdminPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_2d8

    move-object p0, v2

    goto :goto_2d9

    :cond_2d8
    move-object p0, v1

    .line 197
    :goto_2d9
    const-string v3, "gda"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 202
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDisplayOverTheOtherAppsPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_2e6

    move-object p0, v2

    goto :goto_2e7

    :cond_2e6
    move-object p0, v1

    .line 201
    :goto_2e7
    const-string v3, "gdotoa"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isModifySystemSettingsPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_2f4

    move-object p0, v2

    goto :goto_2f5

    :cond_2f4
    move-object p0, v1

    .line 205
    :goto_2f5
    const-string v3, "gmss"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 210
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isUsageAccessPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_302

    move-object p0, v2

    goto :goto_303

    :cond_302
    move-object p0, v1

    .line 209
    :goto_303
    const-string v3, "gua"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 214
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAllFilesAccessPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_310

    move-object p0, v2

    goto :goto_311

    :cond_310
    move-object p0, v1

    .line 213
    :goto_311
    const-string v3, "gafa"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isQuickSettingsTilesPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_31e

    move-object p0, v2

    goto :goto_31f

    :cond_31e
    move-object p0, v1

    .line 217
    :goto_31f
    const-string v3, "qs_t"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    const-string p0, "ghp"

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getGlobalProxyStatus()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDeviceSettingsChangeDisabled()Z

    move-result p0

    if-eqz p0, :cond_335

    move-object p0, v2

    goto :goto_336

    :cond_335
    move-object p0, v1

    .line 224
    :goto_336
    const-string v3, "sac"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isPinScramblePolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_343

    move-object p0, v2

    goto :goto_344

    :cond_343
    move-object p0, v1

    :goto_344
    const-string v3, "ps"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    const-string p0, "rkr_g"

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getRedKeyRemappingStatus()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, p0, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 232
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isRedKeyDisabled()Z

    move-result p0

    if-eqz p0, :cond_35a

    move-object p0, v2

    goto :goto_35b

    :cond_35a
    move-object p0, v1

    :goto_35b
    const-string v3, "rkr_s"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isProtectedLockScreenEnabled()Z

    move-result p0

    if-eqz p0, :cond_368

    move-object p0, v2

    goto :goto_369

    :cond_368
    move-object p0, v1

    .line 235
    :goto_369
    const-string v3, "pls"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isNetworkProtecionMobileDataEnabled()Z

    move-result p0

    if-eqz p0, :cond_376

    move-object p0, v2

    goto :goto_377

    :cond_376
    move-object p0, v1

    .line 239
    :goto_377
    const-string v3, "np_md"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 244
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isNetworkProtecionWifiSecurityEnabled()Z

    move-result p0

    if-eqz p0, :cond_384

    move-object p0, v2

    goto :goto_385

    :cond_384
    move-object p0, v1

    .line 243
    :goto_385
    const-string v3, "np_w"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 248
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isNetworkProtecionHotspotSecurityEnabled()Z

    move-result p0

    if-eqz p0, :cond_392

    move-object p0, v2

    goto :goto_393

    :cond_392
    move-object p0, v1

    .line 247
    :goto_393
    const-string v3, "np_h"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 252
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isNetworkProtecionWifiBlockListEnabled()Z

    move-result p0

    if-eqz p0, :cond_3a0

    move-object p0, v2

    goto :goto_3a1

    :cond_3a0
    move-object p0, v1

    .line 251
    :goto_3a1
    const-string v3, "np_wbl"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isBrightnessPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_3ae

    move-object p0, v2

    goto :goto_3af

    :cond_3ae
    move-object p0, v1

    .line 255
    :goto_3af
    const-string v3, "bc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSoundAndVibrationEnabled()Z

    move-result p0

    if-eqz p0, :cond_3bc

    move-object p0, v2

    goto :goto_3bd

    :cond_3bc
    move-object p0, v1

    .line 259
    :goto_3bd
    const-string v3, "sav"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 263
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAirplaneModeDisallowed()Z

    move-result p0

    if-eqz p0, :cond_3ca

    move-object p0, v2

    goto :goto_3cb

    :cond_3ca
    move-object p0, v1

    :goto_3cb
    const-string v3, "apm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSafeModePolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_3d8

    move-object p0, v2

    goto :goto_3d9

    :cond_3d8
    move-object p0, v1

    :goto_3d9
    const-string v3, "sfm"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 269
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isTimeZoneSet()Z

    move-result p0

    if-eqz p0, :cond_3e6

    move-object p0, v2

    goto :goto_3e7

    :cond_3e6
    move-object p0, v1

    :goto_3e7
    const-string v3, "tz"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 270
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isTimeFormatSet()Z

    move-result p0

    if-eqz p0, :cond_3f4

    move-object p0, v2

    goto :goto_3f5

    :cond_3f4
    move-object p0, v1

    :goto_3f5
    const-string v3, "tf"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 274
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDisallowChangeLockScreenEnabled()Z

    move-result p0

    if-eqz p0, :cond_402

    move-object p0, v2

    goto :goto_403

    :cond_402
    move-object p0, v1

    .line 273
    :goto_403
    const-string v3, "ls_duc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 276
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDisallowQuickSettingsOnLockScreenEnabled()Z

    move-result p0

    if-eqz p0, :cond_410

    move-object p0, v2

    goto :goto_411

    :cond_410
    move-object p0, v1

    .line 275
    :goto_411
    const-string v3, "ls_qs"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isScreenSaverOnLockScreenEnabled()Z

    move-result p0

    if-eqz p0, :cond_41e

    move-object p0, v2

    goto :goto_41f

    :cond_41e
    move-object p0, v1

    .line 277
    :goto_41f
    const-string v3, "ls_ss"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isShowWalletOnLockScreenEnabled()Z

    move-result p0

    if-eqz p0, :cond_42c

    move-object p0, v2

    goto :goto_42d

    :cond_42c
    move-object p0, v1

    .line 279
    :goto_42d
    const-string v3, "ls_sw"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDeviceControlsOnLockScreenEnabled()Z

    move-result p0

    if-eqz p0, :cond_43a

    move-object p0, v2

    goto :goto_43b

    :cond_43a
    move-object p0, v1

    .line 281
    :goto_43b
    const-string v3, "ls_dc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isOverchargeProtectionControlEnforced()Z

    move-result p0

    if-eqz p0, :cond_448

    move-object p0, v2

    goto :goto_449

    :cond_448
    move-object p0, v1

    .line 285
    :goto_449
    const-string v3, "opc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 289
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isOptimizedChargingProtectionControlEnforced()Z

    move-result p0

    if-eqz p0, :cond_456

    move-object p0, v2

    goto :goto_457

    :cond_456
    move-object p0, v1

    .line 287
    :goto_457
    const-string v3, "ocpc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isWallpaperEnabled()Z

    move-result p0

    if-eqz p0, :cond_464

    move-object p0, v2

    goto :goto_465

    :cond_464
    move-object p0, v1

    :goto_465
    const-string v3, "sw"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 294
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isReadyForWallpaperEnabled()Z

    move-result p0

    if-eqz p0, :cond_472

    move-object p0, v2

    goto :goto_473

    :cond_472
    move-object p0, v1

    .line 293
    :goto_473
    const-string v3, "rfw"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isPhishingDetectionEnforced()Z

    move-result p0

    if-eqz p0, :cond_480

    move-object p0, v2

    goto :goto_481

    :cond_480
    move-object p0, v1

    .line 297
    :goto_481
    const-string v3, "pd"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 302
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isMacAddressRandomizationPolicyEnforced()Z

    move-result p0

    if-eqz p0, :cond_48e

    move-object p0, v2

    goto :goto_48f

    :cond_48e
    move-object p0, v1

    .line 301
    :goto_48f
    const-string v3, "rma"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isFolderOfAppsEnabled()Z

    move-result p0

    if-eqz p0, :cond_49c

    move-object p0, v2

    goto :goto_49d

    :cond_49c
    move-object p0, v1

    :goto_49d
    const-string v3, "fop"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 309
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDeleteLauncherItemsPolicyEnabled()Z

    move-result p0

    if-eqz p0, :cond_4aa

    move-object p0, v2

    goto :goto_4ab

    :cond_4aa
    move-object p0, v1

    .line 308
    :goto_4ab
    const-string v3, "dli"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDisplayAndTextCustomizationEnabled()Z

    move-result p0

    if-eqz p0, :cond_4b8

    move-object p0, v2

    goto :goto_4b9

    :cond_4b8
    move-object p0, v1

    .line 312
    :goto_4b9
    const-string v3, "dtc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 317
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSimCardsRestrictionEnabled()Z

    move-result p0

    if-eqz p0, :cond_4c6

    move-object p0, v2

    goto :goto_4c7

    :cond_4c6
    move-object p0, v1

    .line 316
    :goto_4c7
    const-string v3, "dsc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDisableWifiQRCodeSharingEnforced()Z

    move-result p0

    if-eqz p0, :cond_4d4

    move-object p0, v2

    goto :goto_4d5

    :cond_4d4
    move-object p0, v1

    .line 320
    :goto_4d5
    const-string v3, "wfqr"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 324
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isForceStopControlEnabled()Z

    move-result p0

    if-eqz p0, :cond_4e2

    move-object p0, v2

    goto :goto_4e3

    :cond_4e2
    move-object p0, v1

    :goto_4e3
    const-string v3, "fsc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDomainAccountsControlEnabled()Z

    move-result p0

    if-eqz p0, :cond_4f0

    move-object p0, v2

    goto :goto_4f1

    :cond_4f0
    move-object p0, v1

    .line 327
    :goto_4f1
    const-string v3, "dac"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 331
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isClearDataControlEnabled()Z

    move-result p0

    if-eqz p0, :cond_4fe

    move-object p0, v2

    goto :goto_4ff

    :cond_4fe
    move-object p0, v1

    :goto_4ff
    const-string v3, "cdc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isClearCacheControlEnabled()Z

    move-result p0

    if-eqz p0, :cond_50c

    move-object p0, v2

    goto :goto_50d

    :cond_50c
    move-object p0, v1

    .line 332
    :goto_50d
    const-string v3, "ccc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 336
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAppAutoLaunchEnabled()Z

    move-result p0

    if-eqz p0, :cond_51a

    move-object p0, v2

    goto :goto_51b

    :cond_51a
    move-object p0, v1

    :goto_51b
    const-string v3, "aal"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isProfileTabNamesEnabled()Z

    move-result p0

    if-eqz p0, :cond_528

    move-object p0, v2

    goto :goto_529

    :cond_528
    move-object p0, v1

    :goto_529
    const-string v3, "ptn"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isEsimOnlyEnabled()Z

    move-result p0

    if-eqz p0, :cond_536

    move-object p0, v2

    goto :goto_537

    :cond_536
    move-object p0, v1

    :goto_537
    const-string v3, "eso"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isEsimOneProfileEnabled()Z

    move-result p0

    if-eqz p0, :cond_544

    move-object p0, v2

    goto :goto_545

    :cond_544
    move-object p0, v1

    :goto_545
    const-string v3, "esop"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getPowerOffCommandState()Z

    move-result p0

    if-eqz p0, :cond_552

    move-object p0, v2

    goto :goto_553

    :cond_552
    move-object p0, v1

    :goto_553
    const-string v3, "pofc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->getAutoPowerOffState()Z

    move-result p0

    if-eqz p0, :cond_560

    move-object p0, v2

    goto :goto_561

    :cond_560
    move-object p0, v1

    :goto_561
    const-string v3, "apo"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 353
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAutoBootOnChargeEnforced()Z

    move-result p0

    if-eqz p0, :cond_56e

    move-object p0, v2

    goto :goto_56f

    :cond_56e
    move-object p0, v1

    .line 352
    :goto_56f
    const-string v3, "aboc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 357
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isAutoRotationPolicyEnforced()Z

    move-result p0

    if-eqz p0, :cond_57c

    move-object p0, v2

    goto :goto_57d

    :cond_57c
    move-object p0, v1

    .line 356
    :goto_57d
    const-string v3, "arc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 361
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isDisplayAlwaysOnWhileChargingEnabled()Z

    move-result p0

    if-eqz p0, :cond_58a

    move-object p0, v2

    goto :goto_58b

    :cond_58a
    move-object p0, v1

    .line 360
    :goto_58b
    const-string v3, "daowc"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isSetContactsEnabled()Z

    move-result p0

    if-eqz p0, :cond_598

    move-object p0, v2

    goto :goto_599

    :cond_598
    move-object p0, v1

    :goto_599
    const-string v3, "cnts"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isPlayAllSoundsOnSpeakerEnforced()Z

    move-result p0

    if-eqz p0, :cond_5a6

    move-object p0, v2

    goto :goto_5a7

    :cond_5a6
    move-object p0, v1

    .line 367
    :goto_5a7
    const-string v3, "pasos"

    invoke-virtual {p1, v3, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    invoke-virtual {v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsAdapter;->isLockSimByCarrierEnforced()Z

    move-result p0

    if-eqz p0, :cond_5b3

    move-object v1, v2

    .line 371
    :cond_5b3
    const-string p0, "lsbc"

    invoke-virtual {p1, p0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getPoliciesAnalyticsValue()Landroid/os/Bundle;
    .registers 2

    .line 39
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 41
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->appendOldFeaturesValues(Landroid/os/Bundle;)V

    .line 42
    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/analytics/AnalyticsDataBuilder;->appendNewFeaturesValues(Landroid/os/Bundle;)V

    return-object v0
.end method
