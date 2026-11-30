.class public Lcom/android/service/ims/RcsSettingUtils;
.super Ljava/lang/Object;
.source "RcsSettingUtils.java"


# static fields
.field private static final blacklist DEFAULT_AVAILABILITY_CACHE_EXPIRATION_SEC:I = 0x1e

.field private static final blacklist DEFAULT_CAPABILITY_POLL_LIST_SUB_EXPIRATION_SEC:I = 0x1e

.field private static final blacklist DEFAULT_NUM_ENTRIES_IN_RCL:I = 0x64

.field private static final blacklist DEFAULT_PUBLISH_THROTTLE_MS:I = 0xea60

.field private static final blacklist TIMEOUT_GET_CONFIGURATION_MS:I = 0x1388

.field private static blacklist logger:Lcom/android/ims/internal/Logger;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 53
    const-string v0, "RcsSettingUtils"

    invoke-static {v0}, Lcom/android/ims/internal/Logger;->getLogger(Ljava/lang/String;)Lcom/android/ims/internal/Logger;

    move-result-object v0

    sput-object v0, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getAvailabilityCacheExpiration(I)I
    .registers 6
    .param p0, "subId"    # I

    .line 237
    const/16 v0, 0x1e

    .line 239
    .local v0, "availabilityCacheExpiration":I
    :try_start_2
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 240
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/16 v2, 0x13

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningIntValue(I)I

    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_e

    move v0, v2

    .line 245
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_2b

    .line 242
    :catch_e
    move-exception v1

    .line 244
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getAvailabilityCacheExpiration: exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 246
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2b
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getAvailabilityCacheExpiration="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 247
    return v0
.end method

.method public static blacklist getCapabPollListSubExp(I)I
    .registers 6
    .param p0, "subId"    # I

    .line 220
    const/16 v0, 0x1e

    .line 222
    .local v0, "capabPollListSubExp":I
    :try_start_2
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 223
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/16 v2, 0x17

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningIntValue(I)I

    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_e

    move v0, v2

    .line 228
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_2b

    .line 225
    :catch_e
    move-exception v1

    .line 227
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getCapabPollListSubExp: exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 229
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2b
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getCapabPollListSubExp="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 230
    return v0
.end method

.method public static blacklist getCapabilityDiscoveryEnabled(I)Z
    .registers 6
    .param p0, "subId"    # I

    .line 185
    const/4 v0, 0x0

    .line 187
    .local v0, "capabilityDiscoveryEnabled":Z
    :try_start_1
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 188
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningIntValue(I)I

    move-result v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_b} :catch_12

    const/4 v3, 0x1

    if-ne v2, v3, :cond_f

    goto :goto_10

    :cond_f
    const/4 v3, 0x0

    :goto_10
    move v0, v3

    .line 194
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_2f

    .line 191
    :catch_12
    move-exception v1

    .line 193
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "capabilityDiscoveryEnabled: exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 195
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2f
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "capabilityDiscoveryEnabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 196
    return v0
.end method

.method public static blacklist getDefaultSubscriptionId(Landroid/content/Context;)I
    .registers 7
    .param p0, "context"    # Landroid/content/Context;

    .line 362
    const-class v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 363
    .local v0, "sm":Landroid/telephony/SubscriptionManager;
    const/4 v1, -0x1

    if-nez v0, :cond_c

    return v1

    .line 364
    :cond_c
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->createForAllUserProfiles()Landroid/telephony/SubscriptionManager;

    move-result-object v0

    .line 366
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v2

    .line 367
    .local v2, "infos":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    if-eqz v2, :cond_4e

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1d

    goto :goto_4e

    .line 373
    :cond_1d
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultVoiceSubscriptionId()I

    move-result v1

    .line 374
    .local v1, "defaultSub":I
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    if-nez v3, :cond_2b

    .line 376
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 379
    :cond_2b
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    if-nez v3, :cond_4d

    .line 380
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_35
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    .line 381
    .local v4, "info":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->isOpportunistic()Z

    move-result v5

    if-nez v5, :cond_4c

    .line 382
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v1

    .line 383
    goto :goto_4d

    .line 385
    .end local v4    # "info":Landroid/telephony/SubscriptionInfo;
    :cond_4c
    goto :goto_35

    .line 387
    :cond_4d
    :goto_4d
    return v1

    .line 369
    .end local v1    # "defaultSub":I
    :cond_4e
    :goto_4e
    return v1
.end method

.method public static blacklist getMaxNumbersInRCL(I)I
    .registers 6
    .param p0, "subId"    # I

    .line 203
    const/16 v0, 0x64

    .line 205
    .local v0, "maxNumbersInRCL":I
    :try_start_2
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 206
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/16 v2, 0x16

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningIntValue(I)I

    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_c} :catch_e

    move v0, v2

    .line 211
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_2b

    .line 208
    :catch_e
    move-exception v1

    .line 210
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getMaxNumbersInRCL: exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 212
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2b
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getMaxNumbersInRCL="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 213
    return v0
.end method

.method public static blacklist getPublishThrottle(I)I
    .registers 6
    .param p0, "subId"    # I

    .line 252
    const v0, 0xea60

    .line 254
    .local v0, "publishThrottle":I
    :try_start_3
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 255
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/16 v2, 0x15

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningIntValue(I)I

    move-result v2
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_d} :catch_f

    move v0, v2

    .line 260
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_2c

    .line 257
    :catch_f
    move-exception v1

    .line 259
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "publishThrottle: exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 261
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2c
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "publishThrottle="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 262
    return v0
.end method

.method public static blacklist getSIPT1Timer(I)I
    .registers 6
    .param p0, "subId"    # I

    .line 169
    const/4 v0, 0x0

    .line 171
    .local v0, "sipT1Timer":I
    :try_start_1
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 172
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningIntValue(I)I

    move-result v2
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_c

    move v0, v2

    .line 176
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_29

    .line 173
    :catch_c
    move-exception v1

    .line 175
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getSIPT1Timer: exception="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 177
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_29
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getSIPT1Timer="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 178
    return v0
.end method

.method public static blacklist hasUserEnabledContactDiscovery(Landroid/content/Context;I)Z
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I

    .line 154
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_c

    .line 155
    sget-object v0, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    const-string v2, "hasUserEnabledContactDiscovery: no valid subscriptions!"

    invoke-virtual {v0, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 156
    return v1

    .line 159
    :cond_c
    :try_start_c
    const-class v0, Landroid/telephony/ims/ImsManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/ims/ImsManager;

    .line 160
    .local v0, "imsManager":Landroid/telephony/ims/ImsManager;
    invoke-virtual {v0, p1}, Landroid/telephony/ims/ImsManager;->getImsRcsManager(I)Landroid/telephony/ims/ImsRcsManager;

    move-result-object v2

    .line 161
    .local v2, "rcsManager":Landroid/telephony/ims/ImsRcsManager;
    invoke-virtual {v2}, Landroid/telephony/ims/ImsRcsManager;->getUceAdapter()Landroid/telephony/ims/RcsUceAdapter;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/ims/RcsUceAdapter;->isUceSettingEnabled()Z

    move-result v1
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_20} :catch_21

    return v1

    .line 162
    .end local v0    # "imsManager":Landroid/telephony/ims/ImsManager;
    .end local v2    # "rcsManager":Landroid/telephony/ims/ImsRcsManager;
    :catch_21
    move-exception v0

    .line 163
    .local v0, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "hasUserEnabledContactDiscovery: Exception = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 164
    return v1
.end method

.method public static blacklist isAdvancedCallingEnabledByUser(I)Z
    .registers 5
    .param p0, "subId"    # I

    .line 287
    :try_start_0
    invoke-static {p0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v0

    .line 288
    .local v0, "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    invoke-virtual {v0}, Landroid/telephony/ims/ImsMmTelManager;->isAdvancedCallingSettingEnabled()Z

    move-result v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return v1

    .line 289
    .end local v0    # "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    :catch_9
    move-exception v0

    .line 290
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isAdvancedCallingEnabledByUser exception = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 291
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isEabProvisioned(Landroid/content/Context;I)Z
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I

    .line 111
    const/4 v0, 0x0

    .line 112
    .local v0, "isProvisioned":Z
    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p1, v1, :cond_d

    .line 113
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    const-string v3, "isEabProvisioned: no valid subscriptions!"

    invoke-virtual {v1, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 114
    return v2

    .line 116
    :cond_d
    nop

    .line 117
    const-string v1, "carrier_config"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    .line 118
    .local v1, "configManager":Landroid/telephony/CarrierConfigManager;
    if-eqz v1, :cond_28

    .line 119
    invoke-virtual {v1, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v3

    .line 120
    .local v3, "config":Landroid/os/PersistableBundle;
    if-eqz v3, :cond_28

    const-string v4, "carrier_volte_provisioned_bool"

    invoke-virtual {v3, v4}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_28

    .line 123
    const/4 v2, 0x1

    return v2

    .line 127
    .end local v3    # "config":Landroid/os/PersistableBundle;
    :cond_28
    :try_start_28
    invoke-static {p1}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v3

    .line 128
    .local v3, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v2}, Landroid/telephony/ims/ProvisioningManager;->getRcsProvisioningStatusForCapability(II)Z

    move-result v2
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_31} :catch_33

    move v0, v2

    .line 133
    .end local v3    # "manager":Landroid/telephony/ims/ProvisioningManager;
    goto :goto_50

    .line 131
    :catch_33
    move-exception v2

    .line 132
    .local v2, "e":Ljava/lang/Exception;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isEabProvisioned: exception="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 134
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_50
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isEabProvisioned="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 135
    return v0
.end method

.method public static blacklist isLvcProvisioned(I)Z
    .registers 7
    .param p0, "subId"    # I

    .line 98
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 99
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/4 v2, 0x2

    invoke-virtual {v1, v2, v0}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningStatusForCapability(II)Z

    move-result v2

    .line 102
    .local v2, "isProvisioned":Z
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isLvcProvisioned="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_22} :catch_23

    .line 103
    return v2

    .line 104
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    .end local v2    # "isProvisioned":Z
    :catch_23
    move-exception v1

    .line 105
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isLvcProvisioned, exception = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 106
    return v0
.end method

.method public static blacklist isPublishEnabled(Landroid/content/Context;I)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I

    .line 139
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_c

    .line 140
    sget-object v0, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    const-string v2, "isPublishEnabled: no valid subscriptions!"

    invoke-virtual {v0, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 141
    return v1

    .line 143
    :cond_c
    nop

    .line 144
    const-string v0, "carrier_config"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 145
    .local v0, "configManager":Landroid/telephony/CarrierConfigManager;
    if-eqz v0, :cond_27

    .line 146
    invoke-virtual {v0, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v2

    .line 147
    .local v2, "config":Landroid/os/PersistableBundle;
    if-eqz v2, :cond_26

    const-string v3, "ims.enable_presence_publish_bool"

    invoke-virtual {v2, v3, v1}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_26

    const/4 v1, 0x1

    :cond_26
    return v1

    .line 150
    .end local v2    # "config":Landroid/os/PersistableBundle;
    :cond_27
    return v1
.end method

.method public static blacklist isVoLteProvisioned(I)Z
    .registers 7
    .param p0, "subId"    # I

    .line 68
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v1

    .line 69
    .local v1, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningStatusForCapability(II)Z

    move-result v2

    .line 72
    .local v2, "isProvisioned":Z
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVoLteProvisioned="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_22} :catch_23

    .line 73
    return v2

    .line 74
    .end local v1    # "manager":Landroid/telephony/ims/ProvisioningManager;
    .end local v2    # "isProvisioned":Z
    :catch_23
    move-exception v1

    .line 75
    .local v1, "e":Ljava/lang/Exception;
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isVoLteProvisioned, exception = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 76
    return v0
.end method

.method public static blacklist isVoLteSupported(I)Z
    .registers 7
    .param p0, "subId"    # I

    .line 296
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 297
    return v1

    .line 299
    :cond_8
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    .line 301
    .local v0, "resultQueue":Ljava/util/concurrent/LinkedBlockingQueue;, "Ljava/util/concurrent/LinkedBlockingQueue<Ljava/lang/Boolean;>;"
    :try_start_e
    invoke-static {p0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v3

    .line 302
    .local v3, "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    new-instance v4, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;-><init>()V

    .line 303
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/service/ims/RcsSettingUtils$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0}, Lcom/android/service/ims/RcsSettingUtils$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/LinkedBlockingQueue;)V

    .line 302
    invoke-virtual {v3, v2, v2, v4, v5}, Landroid/telephony/ims/ImsMmTelManager;->isSupported(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_22
    .catch Landroid/telephony/ims/ImsException; {:try_start_e .. :try_end_22} :catch_52

    .line 307
    .end local v3    # "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    nop

    .line 309
    :try_start_23
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    .line 310
    .local v2, "result":Ljava/lang/Boolean;
    if-eqz v2, :cond_33

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_33
    .catch Ljava/lang/InterruptedException; {:try_start_23 .. :try_end_33} :catch_34

    :cond_33
    return v1

    .line 311
    .end local v2    # "result":Ljava/lang/Boolean;
    :catch_34
    move-exception v2

    .line 312
    .local v2, "e":Ljava/lang/InterruptedException;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVoLteSupported, InterruptedException="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 313
    return v1

    .line 304
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :catch_52
    move-exception v2

    .line 305
    .local v2, "e":Landroid/telephony/ims/ImsException;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVoLteSupported: ImsException = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/telephony/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 306
    return v1
.end method

.method public static blacklist isVoWiFiSupported(I)Z
    .registers 8
    .param p0, "subId"    # I

    .line 318
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 319
    return v1

    .line 321
    :cond_8
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    .line 323
    .local v0, "resultQueue":Ljava/util/concurrent/LinkedBlockingQueue;, "Ljava/util/concurrent/LinkedBlockingQueue<Ljava/lang/Boolean;>;"
    :try_start_e
    invoke-static {p0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v3

    .line 324
    .local v3, "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    new-instance v4, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;-><init>()V

    .line 325
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/service/ims/RcsSettingUtils$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0}, Lcom/android/service/ims/RcsSettingUtils$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/LinkedBlockingQueue;)V

    .line 324
    const/4 v6, 0x2

    invoke-virtual {v3, v2, v6, v4, v5}, Landroid/telephony/ims/ImsMmTelManager;->isSupported(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_23
    .catch Landroid/telephony/ims/ImsException; {:try_start_e .. :try_end_23} :catch_53

    .line 329
    .end local v3    # "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    nop

    .line 331
    :try_start_24
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    .line 332
    .local v2, "result":Ljava/lang/Boolean;
    if-eqz v2, :cond_34

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_34
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_34} :catch_35

    :cond_34
    return v1

    .line 333
    .end local v2    # "result":Ljava/lang/Boolean;
    :catch_35
    move-exception v2

    .line 334
    .local v2, "e":Ljava/lang/InterruptedException;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVoWiFiSupported, InterruptedException="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 335
    return v1

    .line 326
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :catch_53
    move-exception v2

    .line 327
    .local v2, "e":Landroid/telephony/ims/ImsException;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVoWiFiSupported: ImsException = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/telephony/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 328
    return v1
.end method

.method public static blacklist isVowifiProvisioned(I)Z
    .registers 6
    .param p0, "subId"    # I

    .line 83
    :try_start_0
    invoke-static {p0}, Landroid/telephony/ims/ProvisioningManager;->createForSubscriptionId(I)Landroid/telephony/ims/ProvisioningManager;

    move-result-object v0

    .line 84
    .local v0, "manager":Landroid/telephony/ims/ProvisioningManager;
    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/telephony/ims/ProvisioningManager;->getProvisioningStatusForCapability(II)Z

    move-result v1

    .line 87
    .local v1, "isProvisioned":Z
    sget-object v2, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isVowifiProvisioned="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_21} :catch_22

    .line 88
    return v1

    .line 89
    .end local v0    # "manager":Landroid/telephony/ims/ProvisioningManager;
    .end local v1    # "isProvisioned":Z
    :catch_22
    move-exception v0

    .line 90
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isVowifiProvisioned, exception = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->debug(Ljava/lang/String;)V

    .line 91
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isVtEnabledByUser(I)Z
    .registers 5
    .param p0, "subId"    # I

    .line 267
    :try_start_0
    invoke-static {p0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v0

    .line 268
    .local v0, "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    invoke-virtual {v0}, Landroid/telephony/ims/ImsMmTelManager;->isVtSettingEnabled()Z

    move-result v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return v1

    .line 269
    .end local v0    # "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    :catch_9
    move-exception v0

    .line 270
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isVtEnabledByUser exception = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 271
    const/4 v1, 0x0

    return v1
.end method

.method public static blacklist isVtSupported(I)Z
    .registers 8
    .param p0, "subId"    # I

    .line 340
    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 341
    return v1

    .line 343
    :cond_8
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    .line 345
    .local v0, "resultQueue":Ljava/util/concurrent/LinkedBlockingQueue;, "Ljava/util/concurrent/LinkedBlockingQueue<Ljava/lang/Boolean;>;"
    :try_start_e
    invoke-static {p0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v3

    .line 346
    .local v3, "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    new-instance v4, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lcom/android/ims/ImsEcbmStateListener$$ExternalSyntheticLambda0;-><init>()V

    .line 347
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/service/ims/RcsSettingUtils$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0}, Lcom/android/service/ims/RcsSettingUtils$$ExternalSyntheticLambda0;-><init>(Ljava/util/concurrent/LinkedBlockingQueue;)V

    .line 346
    const/4 v6, 0x2

    invoke-virtual {v3, v6, v2, v4, v5}, Landroid/telephony/ims/ImsMmTelManager;->isSupported(IILjava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_23
    .catch Landroid/telephony/ims/ImsException; {:try_start_e .. :try_end_23} :catch_53

    .line 351
    .end local v3    # "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    nop

    .line 353
    :try_start_24
    sget-object v2, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v3, 0x1388

    invoke-virtual {v0, v3, v4, v2}, Ljava/util/concurrent/LinkedBlockingQueue;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    .line 354
    .local v2, "result":Ljava/lang/Boolean;
    if-eqz v2, :cond_34

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1
    :try_end_34
    .catch Ljava/lang/InterruptedException; {:try_start_24 .. :try_end_34} :catch_35

    :cond_34
    return v1

    .line 355
    .end local v2    # "result":Ljava/lang/Boolean;
    :catch_35
    move-exception v2

    .line 356
    .local v2, "e":Ljava/lang/InterruptedException;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVtSupported, InterruptedException="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 357
    return v1

    .line 348
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :catch_53
    move-exception v2

    .line 349
    .local v2, "e":Landroid/telephony/ims/ImsException;
    sget-object v3, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isVoWiFiSupported: ImsException = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v2}, Landroid/telephony/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 350
    return v1
.end method

.method public static blacklist isWfcEnabledByUser(I)Z
    .registers 5
    .param p0, "subId"    # I

    .line 277
    :try_start_0
    invoke-static {p0}, Landroid/telephony/ims/ImsMmTelManager;->createForSubscriptionId(I)Landroid/telephony/ims/ImsMmTelManager;

    move-result-object v0

    .line 278
    .local v0, "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    invoke-virtual {v0}, Landroid/telephony/ims/ImsMmTelManager;->isVoWiFiSettingEnabled()Z

    move-result v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_9

    return v1

    .line 279
    .end local v0    # "mmTelManager":Landroid/telephony/ims/ImsMmTelManager;
    :catch_9
    move-exception v0

    .line 280
    .local v0, "e":Ljava/lang/Exception;
    sget-object v1, Lcom/android/service/ims/RcsSettingUtils;->logger:Lcom/android/ims/internal/Logger;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isWfcEnabledByUser exception = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/ims/internal/Logger;->warn(Ljava/lang/String;)V

    .line 281
    const/4 v1, 0x0

    return v1
.end method
