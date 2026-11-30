.class public Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;
.super Ljava/lang/Object;
.source "MotoRestrictionsHandler.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "MotoRestrictionsHandler"


# instance fields
.field private final mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

.field private restrictions:Ljava/util/Map;


# direct methods
.method public static synthetic $r8$lambda$-fRSUuqwvWKSy1ub7K_W_ws2a3E(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$14(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$2drm_5P6PFkVrBMaB0IdRp0z4Jc(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$7(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4K1WGq7i8JBZoATh0YDN1rWfJlQ(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$12(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$8jQSs2sfl6pexZKvoBZGBi6jiz4(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$6(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$AFncJqAPjde-aZ9mAc2T2ACSJ-8(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$16(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$AOvMdmkTybxZrX6s3shZYC3O93k(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$9(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CdZAJt0Ai6IpYpK8Xi5Ld2lpsRU(Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$addBasedPoliciesRestrictions$23(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$CwDo7tdfshp3h4FLUiV6B7yNDIQ(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$20(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$E1CxolpPTcd6O0bW7f0Iqz0t7QE(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$10(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$EDWvyho74IhbEajrHBkUqm5oFVw(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$11(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KNSqUHuhYER7l1zcjlGhpbC-2Kc(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$4(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$L5XNN2IDQcGiS2dnWwmjwUQ5XRU(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$13(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QIMaxrv6PDmw1kaxSPp7vZdmkdQ(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$19(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UOjzq043ycNCvMdglxOkPRuSQcQ(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$3(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cqGw2kTKSpJhrxP_EQ-xAoBpDtM(I)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$15(I)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ed-PiLtedDtQc85fCYCUK0PgEgE(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$18(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$faWhGTjLp9J29P2na2MvC0DVFVg()Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$22()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$fpO7Ui9tjUOOYfUXtsqsbykwhZM(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$21(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hx7DIheC7E5pgI_GxHIdfyLVYqQ(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$0(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kWj9gxY_-Tt-pO94iFGPcFObWA8(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$2(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lcTkVP7RN9JxZhWTR3t3Bwdo3eI(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$1(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rR9wHhl9T5AAzL70jfR9hedSDDU(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$8(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$s1Dmg2lw_fbDdeyd72kP5-iHG2M(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$17(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$t4M3gQw5CwwBvt_Djm7Uqf6P6sM(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->lambda$new$5(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;Lcom/motorola/server/enterprise/system/AppsControlPolicy;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;)V
    .registers 16

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    .line 58
    iput-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    .line 61
    invoke-direct {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->addBasedPoliciesRestrictions()V

    .line 63
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string v1, "no_state_change_nfc"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda11;

    invoke-direct {v0, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda11;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string v1, "nfc_state_always_off"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda22;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda22;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string v1, "disallow_wifi_unsecure_networks"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda33;

    invoke-direct {v0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda33;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string v1, "no_wifi_connection_by_ssid"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda38;

    invoke-direct {v0, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda38;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string v1, "disallow_power_off"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda39;

    invoke-direct {v0, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda39;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string v1, "disallow_emergency_dialer"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda40;

    invoke-direct {v0, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda40;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string v1, "disallow_safe_mode"

    invoke-interface {p13, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    iget-object p13, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda41;

    invoke-direct {v0, p1, p4}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda41;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;)V

    const-string p4, "battery_optimization"

    invoke-interface {p13, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p13, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;

    invoke-direct {p13, p1, p5}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda42;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;)V

    const-string p5, "firewall_by_app_connection"

    invoke-interface {p4, p5, p13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda43;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda43;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p13, "double_press_power_key"

    invoke-interface {p4, p13, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda1;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p13, "long_press_power_key"

    invoke-interface {p4, p13, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda2;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p13, "side_key"

    invoke-interface {p4, p13, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda3;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda3;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p13, "single_press_red_key"

    invoke-interface {p4, p13, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda4;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda4;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p13, "long_press_red_key"

    invoke-interface {p4, p13, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda5;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda5;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p13, "double_press_red_key"

    invoke-interface {p4, p13, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda6;

    invoke-direct {p5, p1, p6}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda6;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)V

    const-string p6, "disallow_red_key"

    invoke-interface {p4, p6, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda7;

    invoke-direct {p5, p1, p7}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda7;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;)V

    const-string p6, "disallow_battery_saver"

    invoke-interface {p4, p6, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda8;

    invoke-direct {p5, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda8;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string p6, "proxy"

    invoke-interface {p4, p6, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    iget-object p4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda9;

    invoke-direct {p5, p3}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda9;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/disablesimcards/domain/DisableSimCardsPolicy;)V

    const-string p3, "disable_sim_cards"

    invoke-interface {p4, p3, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    .line 144
    invoke-static {p8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda10;

    invoke-direct {p4, p8}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda10;-><init>(Lcom/motorola/server/enterprise/connectivity/DisableWifiQRCodeSharingPolicy;)V

    .line 143
    const-string p5, "disable_wifi_qr_code_sharing"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-static {p9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda12;

    invoke-direct {p4, p9}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda12;-><init>(Lcom/motorola/server/enterprise/system/AppsControlPolicy;)V

    const-string p5, "clear_cache_blocked"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda13;

    invoke-direct {p4, p9}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda13;-><init>(Lcom/motorola/server/enterprise/system/AppsControlPolicy;)V

    const-string p5, "clear_data_blocked"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-static {p10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda14;

    invoke-direct {p4, p10}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda14;-><init>(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimonly/domain/EsimOnlyPolicy;)V

    const-string p5, "esim_only_enforced"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-static {p11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda15;

    invoke-direct {p4, p11}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda15;-><init>(Lcom/motorola/server/enterprise/customization/autorotation/domain/AutoRotationPolicy;)V

    const-string p5, "auto_rotation_policy"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    .line 155
    invoke-static {p12}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda16;

    invoke-direct {p4, p12}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda16;-><init>(Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/DisplayAlwaysOnWhileChargingPolicy;)V

    .line 154
    const-string p5, "display_always_on_while_charging"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda17;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda17;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "bt_profiles_pan_disabled"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda18;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda18;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "sim_slot_control"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda19;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda19;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "apn_settings"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda20;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda20;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "disallow_vibration_control"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda21;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda21;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "disallow_sound_control"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda23;

    invoke-direct {p4, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda23;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string p5, "show_device_controls"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 173
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda24;

    invoke-direct {p4, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda24;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string p5, "show_device_controls_always_on"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda25;

    invoke-direct {p4, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda25;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string p5, "show_wallet"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 183
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda26;

    invoke-direct {p4, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda26;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string p5, "screen_saver"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda27;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda27;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "disallow_lockscreen_customization"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda28;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda28;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "disallow_brightness"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 192
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    .line 193
    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda29;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda29;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    .line 192
    const-string p5, "mobile_data_restricted"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 195
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    .line 196
    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda30;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda30;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    .line 195
    const-string p5, "mobile_data_always_on"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda31;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda31;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "wifi_restricted"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda32;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda32;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "wifi_always_off"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda34;

    invoke-direct {p4, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda34;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p5, "fdr_policy_on_cope"

    invoke-interface {p3, p5, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    iget-object p3, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p4, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda35;

    invoke-direct {p4, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda35;-><init>(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V

    const-string p1, "device_key_remapping_long_press_on_power_key"

    invoke-interface {p3, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    iget-object p1, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p3, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda36;

    invoke-direct {p3, p2}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda36;-><init>(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)V

    const-string p2, "mobile_data_security"

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance p1, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda37;

    invoke-direct {p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda37;-><init>()V

    const-string p2, "secure_locked"

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private addBasedPoliciesRestrictions()V
    .registers 7

    .line 216
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getStatefulPolicyArray()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_17

    aget-object v3, v0, v2

    .line 217
    iget-object v4, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    new-instance v5, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;

    invoke-direct {v5, p0, v3}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda45;-><init>(Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;Ljava/lang/String;)V

    invoke-interface {v4, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_17
    return-void
.end method

.method private dumpPolicyInfo(Landroid/util/IndentingPrintWriter;)V
    .registers 10

    .line 274
    const-string v0, "\nPolicies Restrictions Info:\n"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 275
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 278
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpablePolicyArray()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_4c

    aget-object v5, v1, v4

    .line 279
    iget-object v6, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v6, v5}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;

    move-result-object v6

    invoke-interface {v6}, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;->getDumpsysValue()Ljava/lang/String;

    move-result-object v6

    .line 280
    iget-object v7, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v7, v5}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;

    move-result-object v7

    invoke-interface {v7}, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;->getDumpsysType()Ljava/lang/String;

    move-result-object v7

    .line 282
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 283
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    :cond_4c
    return-void
.end method

.method private dumpRestrictions(Landroid/util/IndentingPrintWriter;)V
    .registers 8

    .line 248
    const-string v0, "\nPolicies Restrictions state:\n"

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 249
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 252
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_17
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 253
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 254
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;

    const/4 v3, 0x0

    .line 257
    :try_start_30
    invoke-interface {v1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 258
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 259
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", State: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 260
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V
    :try_end_4b
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_4b} :catch_4c

    goto :goto_17

    :catch_4c
    move-exception v1

    .line 262
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 263
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", Exception occurred - "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 265
    sget-object v3, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Exception while dumping restriction for key: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_17

    .line 268
    :cond_7d
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    return-void
.end method

.method private hasUserRestriction(Ljava/lang/String;)Z
    .registers 2

    .line 222
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getStatefulPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;

    move-result-object p0

    .line 223
    invoke-interface {p0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;->hasUserRestriction()Z

    move-result p0

    return p0
.end method

.method private synthetic lambda$addBasedPoliciesRestrictions$23(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 217
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->hasUserRestriction(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$0(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;
    .registers 2

    .line 64
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getNFCState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$1(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;
    .registers 2

    .line 67
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getNFCState()I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$10(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 117
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 118
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isLongPressRedKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$11(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 122
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 123
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isDoublePressRedKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$12(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 127
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 128
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isRedKeyDisabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$13(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatterySaverPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 132
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 133
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/system/BatterySaverPolicy;->isBatterySaverDisallowed(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$14(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 137
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 138
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mGlobalProxyType:I

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$15(I)Z
    .registers 2

    .line 0
    const/4 v0, 0x5

    if-ne p0, v0, :cond_5

    const/4 p0, 0x1

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method

.method private static synthetic lambda$new$16(Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;)Ljava/lang/Boolean;
    .registers 2

    .line 158
    invoke-interface {p0}, Lcom/motorola/internal/enterprise/IMotoDevicePolicyManagerService;->getBlockedBtProfiles()[I

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object p0

    new-instance v0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda44;

    invoke-direct {v0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$$ExternalSyntheticLambda44;-><init>()V

    invoke-interface {p0, v0}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$17(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 2

    .line 169
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 170
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$18(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 2

    .line 174
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 175
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$19(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 2

    .line 179
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 180
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowWalletOnLockScreenState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$2(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 70
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 71
    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiDisallowUnsecureNetworks:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$20(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 2

    .line 184
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 185
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getScreenSaverOnLockScreenState()I

    move-result p0

    const/4 v0, 0x3

    if-eq p0, v0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$21(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 1

    .line 205
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 206
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mLongPressPwrBehavior:I

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$22()Ljava/lang/Boolean;
    .registers 1

    .line 212
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object v0
.end method

.method private static synthetic lambda$new$3(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)Ljava/lang/Boolean;
    .registers 3

    .line 75
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 76
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mWifiRestrictionsState:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_e

    const/4 v1, 0x2

    if-ne p0, v1, :cond_d

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :cond_e
    :goto_e
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$4(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 87
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 88
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/system/BatteryOptimizationPolicy;->getNonBatteryOptimizedAppList(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$5(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 92
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 93
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/connectivity/FirewallSecurityPolicy;->isFirewallByAppConnectionEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$6(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 97
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 98
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isDoublePressPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$7(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 102
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 103
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isLongPressPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$8(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 107
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 108
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSideKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$new$9(Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;)Ljava/lang/Boolean;
    .registers 2

    .line 112
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 113
    invoke-virtual {p1, p0}, Lcom/motorola/server/enterprise/customization/KeyRemappingPolicy;->isSinglePressRedKeyPolicyEnabled(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public dumpAllRestrictions(Landroid/util/IndentingPrintWriter;)V
    .registers 2

    .line 238
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 240
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->dumpRestrictions(Landroid/util/IndentingPrintWriter;)V

    .line 241
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->dumpPolicyInfo(Landroid/util/IndentingPrintWriter;)V

    .line 243
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->decreaseIndent()Landroid/util/IndentingPrintWriter;

    return-void
.end method

.method public dumpFeaturesByType(Landroid/util/IndentingPrintWriter;Ljava/lang/String;)V
    .registers 11

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " features info:\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    .line 290
    invoke-virtual {p1}, Landroid/util/IndentingPrintWriter;->increaseIndent()Landroid/util/IndentingPrintWriter;

    .line 291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 293
    invoke-static {}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpablePolicyArray()[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_23
    if-ge v4, v2, :cond_6b

    aget-object v5, v1, v4

    .line 294
    iget-object v6, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v6, v5}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;

    move-result-object v6

    invoke-interface {v6}, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;->getPolicyType()Ljava/lang/String;

    move-result-object v6

    .line 296
    invoke-virtual {p2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_68

    .line 297
    iget-object v6, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v6, v5}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;

    move-result-object v6

    invoke-interface {v6}, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;->getDumpsysValue()Ljava/lang/String;

    move-result-object v6

    .line 298
    iget-object v7, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->mPolicyFactory:Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;

    invoke-virtual {v7, v5}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->getDumpPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;

    move-result-object v7

    invoke-interface {v7}, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;->getDumpsysType()Ljava/lang/String;

    move-result-object v7

    .line 299
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 300
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ": "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 301
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/util/IndentingPrintWriter;->println(Ljava/lang/String;)V

    :cond_68
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_6b
    return-void
.end method

.method public getRestrictionValue(Ljava/lang/String;)Z
    .registers 4

    .line 227
    iget-object p0, p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->restrictions:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;

    if-nez p0, :cond_22

    .line 230
    sget-object p0, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler;->LOG_TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid restriction: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 234
    :cond_22
    invoke-interface {p0}, Lcom/motorola/server/enterprise/restrictions/MotoRestrictionsHandler$ExceptionAwareSupplier;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
