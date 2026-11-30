.class public Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;
.super Ljava/lang/Object;
.source "PolicyFactory.java"


# static fields
.field private static ARRAY_DUMPABLE_BASED_POLICIES:Ljava/util/List; = null

.field private static final ARRAY_ENFORCEABLE_BASED_POLICIES:[Ljava/lang/String;

.field private static final ARRAY_INTENT_BLOCKABLE_BASED_POLICIES:[Ljava/lang/String;

.field private static ARRAY_MEASURABLE_BASED_POLICIES:Ljava/util/List; = null

.field private static ARRAY_RESETABLE_BASED_POLICIES:Ljava/util/List; = null

.field private static ARRAY_STATEFUL_BASED_POLICIES:Ljava/util/List; = null

.field private static final LOG_TAG:Ljava/lang/String; = "PolicyFactory"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final policies:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 13

    .line 241
    const-string v11, "outgoing_sms_block_list"

    const-string v12, "wifi_calling_control"

    const-string v0, "disallow_navigation_mode"

    const-string v1, "disallow_recent_apps"

    const-string v2, "set_grid_layout_key"

    const-string v3, "add_folders_to_app_tray"

    const-string v4, "data_roaming_by_app"

    const-string v5, "biometric_face_auth_control"

    const-string v6, "disallow_settings_actions_bar"

    const-string v7, "policy_status"

    const-string v8, "incoming_call_block_list"

    const-string v9, "outgoing_call_block_list"

    const-string v10, "incoming_sms_block_list"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_ENFORCEABLE_BASED_POLICIES:[Ljava/lang/String;

    .line 264
    const-string v0, "wifi_calling_control"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_INTENT_BLOCKABLE_BASED_POLICIES:[Ljava/lang/String;

    .line 275
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_STATEFUL_BASED_POLICIES:Ljava/util/List;

    .line 284
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_MEASURABLE_BASED_POLICIES:Ljava/util/List;

    .line 293
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_RESETABLE_BASED_POLICIES:Ljava/util/List;

    .line 295
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_DUMPABLE_BASED_POLICIES:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/gateways/LoggerImpl;)V
    .registers 7

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    .line 57
    iput-object p1, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    .line 58
    iput-object p2, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 59
    iput-object p3, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    .line 60
    iput-object p4, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 61
    iput-object p5, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    .line 63
    invoke-direct {p0}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->initPolicies()V

    return-void
.end method

.method public static getDumpablePolicyArray()[Ljava/lang/String;
    .registers 2

    .line 314
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_DUMPABLE_BASED_POLICIES:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getEnforceablePolicyArray()[Ljava/lang/String;
    .registers 1

    .line 298
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_ENFORCEABLE_BASED_POLICIES:[Ljava/lang/String;

    return-object v0
.end method

.method public static getIntentBlockablePolicyArray()[Ljava/lang/String;
    .registers 1

    .line 318
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_INTENT_BLOCKABLE_BASED_POLICIES:[Ljava/lang/String;

    return-object v0
.end method

.method public static getMeasurablePolicyArray()[Ljava/lang/String;
    .registers 2

    .line 306
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_MEASURABLE_BASED_POLICIES:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getResetablePolicyArray()[Ljava/lang/String;
    .registers 2

    .line 310
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_RESETABLE_BASED_POLICIES:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static getStatefulPolicyArray()[Ljava/lang/String;
    .registers 2

    .line 302
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_STATEFUL_BASED_POLICIES:Ljava/util/List;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method private initPolicies()V
    .registers 14

    .line 67
    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_ENFORCEABLE_BASED_POLICIES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_1ea

    aget-object v4, v0, v3

    .line 68
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_1ec

    goto/16 :goto_9c

    :sswitch_12
    const-string v5, "outgoing_call_block_list"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/16 v5, 0x9

    goto/16 :goto_9d

    :sswitch_1e
    const-string v5, "biometric_face_auth_control"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x5

    goto/16 :goto_9d

    :sswitch_29
    const-string v5, "disallow_navigation_mode"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    move v5, v2

    goto/16 :goto_9d

    :sswitch_34
    const-string v5, "outgoing_sms_block_list"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/16 v5, 0xb

    goto :goto_9d

    :sswitch_3f
    const-string v5, "set_grid_layout_key"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x2

    goto :goto_9d

    :sswitch_49
    const-string v5, "incoming_call_block_list"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/16 v5, 0x8

    goto :goto_9d

    :sswitch_54
    const-string v5, "disallow_settings_actions_bar"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x6

    goto :goto_9d

    :sswitch_5e
    const-string v5, "disallow_recent_apps"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x1

    goto :goto_9d

    :sswitch_68
    const-string v5, "wifi_calling_control"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/16 v5, 0xc

    goto :goto_9d

    :sswitch_73
    const-string v5, "add_folders_to_app_tray"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x3

    goto :goto_9d

    :sswitch_7d
    const-string v5, "policy_status"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x7

    goto :goto_9d

    :sswitch_87
    const-string v5, "incoming_sms_block_list"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/16 v5, 0xa

    goto :goto_9d

    :sswitch_92
    const-string v5, "data_roaming_by_app"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9c

    const/4 v5, 0x4

    goto :goto_9d

    :cond_9c
    :goto_9c
    const/4 v5, -0x1

    :goto_9d
    packed-switch v5, :pswitch_data_222

    .line 149
    iget-object v4, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v5, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->LOG_TAG:Ljava/lang/String;

    const-string v6, "initPolicies: Invalid policy key"

    invoke-interface {v4, v5, v6}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1e6

    .line 142
    :pswitch_ab
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/connectivity/wificallingcontrol/domain/WifiCallingControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 145
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 146
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 136
    :pswitch_c5
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/OutgoingSMSBlock;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/OutgoingSMSBlock;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 138
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 139
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 130
    :pswitch_df
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingSMSBlock;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 132
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 133
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 124
    :pswitch_f9
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/OutgoingCallBlock;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/OutgoingCallBlock;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 126
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 127
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 118
    :pswitch_113
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingCallBlock;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/connectivity/callandmessagecontrol/IncomingCallBlock;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 120
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 121
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 112
    :pswitch_12d
    new-instance v5, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/debugtools/PolicyStatus;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 114
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 115
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 105
    :pswitch_147
    new-instance v5, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/system/disallowsettingsactionsbar/DisallowSettingsActionsBarPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 108
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 109
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1e6

    .line 98
    :pswitch_161
    new-instance v5, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/system/biometricsauthcontrol/face/domain/FaceAuthControlPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 101
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 102
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e6

    .line 91
    :pswitch_17a
    new-instance v5, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/connectivity/dataroaming/domain/DataRoamingByAppPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 94
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 95
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e6

    .line 87
    :pswitch_193
    new-instance v5, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;

    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    invoke-direct {v5, v6, v7, v8}, Lcom/motorola/server/enterprise/motocustomization/domain/AddFoldersToAppTrayPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 88
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e6

    .line 83
    :pswitch_1a4
    new-instance v5, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;

    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v7, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    invoke-direct {v5, v6, v7, v8}, Lcom/motorola/server/enterprise/motocustomization/domain/SetGridLayoutPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 84
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e6

    .line 76
    :pswitch_1b5
    new-instance v5, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/system/disallowrecentapps/domain/DisallowRecentAppsPolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 79
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 80
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e6

    .line 70
    :pswitch_1ce
    new-instance v5, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;

    iget-object v8, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mContext:Landroid/content/Context;

    iget-object v9, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    iget-object v10, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLicenseManager:Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    iget-object v11, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    iget-object v12, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    move-object v7, v5

    invoke-direct/range {v7 .. v12}, Lcom/motorola/server/enterprise/customization/navigationmode/NavigationModePolicy;-><init>(Landroid/content/Context;Lcom/motorola/server/enterprise/a11n/Authorizer;Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V

    .line 72
    invoke-direct {p0, v5, v4}, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V

    .line 73
    iget-object v6, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v6, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1e6
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_5

    :cond_1ea
    return-void

    nop

    :sswitch_data_1ec
    .sparse-switch
        -0x7e9cd5ac -> :sswitch_92
        -0x7aa12f11 -> :sswitch_87
        -0x71e8b461 -> :sswitch_7d
        -0x6dca2840 -> :sswitch_73
        -0x32ae2448 -> :sswitch_68
        -0x9803cee -> :sswitch_5e
        0x2c089f9 -> :sswitch_54
        0x15960b78 -> :sswitch_49
        0x19a05486 -> :sswitch_3f
        0x249ee0e9 -> :sswitch_34
        0x3b3adc2a -> :sswitch_29
        0x47940ca1 -> :sswitch_1e
        0x5e57fabe -> :sswitch_12
    .end sparse-switch

    :pswitch_data_222
    .packed-switch 0x0
        :pswitch_1ce
        :pswitch_1b5
        :pswitch_1a4
        :pswitch_193
        :pswitch_17a
        :pswitch_161
        :pswitch_147
        :pswitch_12d
        :pswitch_113
        :pswitch_f9
        :pswitch_df
        :pswitch_c5
        :pswitch_ab
    .end packed-switch
.end method

.method private populatePolicyArrays(Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;Ljava/lang/String;)V
    .registers 3

    .line 220
    instance-of p0, p1, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;

    if-eqz p0, :cond_9

    .line 221
    sget-object p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_STATEFUL_BASED_POLICIES:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 223
    :cond_9
    instance-of p0, p1, Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;

    if-eqz p0, :cond_12

    .line 224
    sget-object p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_MEASURABLE_BASED_POLICIES:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 226
    :cond_12
    instance-of p0, p1, Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;

    if-eqz p0, :cond_1b

    .line 227
    sget-object p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_RESETABLE_BASED_POLICIES:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    :cond_1b
    instance-of p0, p1, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;

    if-eqz p0, :cond_24

    .line 230
    sget-object p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->ARRAY_DUMPABLE_BASED_POLICIES:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_24
    return-void
.end method


# virtual methods
.method public getDumpPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;
    .registers 4

    .line 198
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/enterprise/debugtools/interfaces/Dumpable;
    :try_end_8
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 201
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to cast policy to Dumpable"

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getEnforceablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;
    .registers 2

    .line 156
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/server/enterprise/common/domain/interfaces/Enforceable;

    return-object p0
.end method

.method public getIntentBlockablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/IntentBlockable;
    .registers 4

    .line 210
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/enterprise/common/domain/interfaces/IntentBlockable;
    :try_end_8
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 213
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to cast policy to IntentBlocking"

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getMeasurablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;
    .registers 4

    .line 162
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/enterprise/analytics/interfaces/Measurable;
    :try_end_8
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 165
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to cast policy to Measurable"

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getResettablePolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;
    .registers 4

    .line 186
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/enterprise/resetter/interfaces/Resettable;
    :try_end_8
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 189
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to cast policy to Resettable"

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method public getStatefulPolicy(Ljava/lang/String;)Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;
    .registers 4

    .line 174
    :try_start_0
    iget-object v0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->policies:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/motorola/server/enterprise/common/domain/interfaces/Stateful;
    :try_end_8
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception p1

    .line 177
    iget-object p0, p0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v0, Lcom/motorola/server/enterprise/policytemplate/PolicyFactory;->LOG_TAG:Ljava/lang/String;

    const-string v1, "Failed to cast policy to Stateful"

    invoke-interface {p0, v0, v1, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return-object p0
.end method
