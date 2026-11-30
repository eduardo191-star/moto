.class public Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;
.super Ljava/lang/Object;
.source "LockScreenCustomizationPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "LockScreenCustomizationPolicy"


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mSettingsObserver:Landroid/database/ContentObserver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyDataDAO(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mslogd(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDeviceControlsState(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->updateDeviceControlsState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateScreenSaverState(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->updateScreenSaverState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateShowWalletState(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->updateShowWalletState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 262
    new-instance v0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy$1;-><init>(Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mSettingsObserver:Landroid/database/ContentObserver;

    .line 43
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->setContext(Landroid/content/Context;)V

    .line 44
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 45
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->registerContentObserver()V

    return-void
.end method

.method private allowPeekDisplay(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 3

    .line 147
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setPeekDisplayOnLockScreen(I)V

    return-void
.end method

.method private allowScreenSaver(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "allowScreenSaver: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getScreenSaverOnLockScreenState()I

    move-result v0

    if-ne p1, v0, :cond_20

    .line 130
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_20
    const/4 v0, 0x1

    if-lt p1, v0, :cond_3a

    const/4 v1, 0x3

    if-le p1, v1, :cond_27

    goto :goto_3a

    .line 138
    :cond_27
    const-string v1, "screensaver_enabled"

    if-ne p1, v0, :cond_2f

    .line 139
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    goto :goto_36

    :cond_2f
    const/4 v0, 0x2

    if-ne p1, v0, :cond_36

    const/4 v0, 0x0

    .line 141
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 143
    :cond_36
    :goto_36
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setScreenSaverOnLockScreen(I)V

    return-void

    .line 134
    :cond_3a
    :goto_3a
    const-string p1, "invalid input for allowScreenSaver"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private allowShowDeviceControls(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "allowShowDeviceControls"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result v0

    if-ne p1, v0, :cond_20

    .line 174
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_20
    const/4 v0, 0x1

    if-lt p1, v0, :cond_3f

    const/4 v1, 0x3

    if-le p1, v1, :cond_27

    goto :goto_3f

    .line 183
    :cond_27
    const-string v1, "lockscreen_show_controls"

    if-ne p1, v0, :cond_2f

    .line 184
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    goto :goto_3b

    :cond_2f
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3b

    const/4 v0, 0x0

    .line 186
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 187
    const-string v1, "lockscreen_allow_trivial_controls"

    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 190
    :cond_3b
    :goto_3b
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setShowDeviceControlsOnLockScreen(I)V

    return-void

    .line 179
    :cond_3f
    :goto_3f
    const-string p1, "invalid input for allowShowDeviceControls"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private allowShowWallet(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 151
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "allowShowWallet: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 153
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowWalletOnLockScreenState()I

    move-result v0

    if-ne p1, v0, :cond_20

    .line 154
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void

    :cond_20
    const/4 v0, 0x1

    if-lt p1, v0, :cond_3a

    const/4 v1, 0x3

    if-le p1, v1, :cond_27

    goto :goto_3a

    .line 162
    :cond_27
    const-string v1, "lockscreen_show_wallet"

    if-ne p1, v0, :cond_2f

    .line 163
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    goto :goto_36

    :cond_2f
    const/4 v0, 0x2

    if-ne p1, v0, :cond_36

    const/4 v0, 0x0

    .line 165
    invoke-direct {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    .line 167
    :cond_36
    :goto_36
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setShowWalletOnLockScreen(I)V

    return-void

    .line 158
    :cond_3a
    :goto_3a
    const-string p1, "invalid input for allowShowWallet"

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private applyLockScreenStatus(Landroid/content/Context;I)V
    .registers 6

    .line 306
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 307
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 308
    invoke-virtual {p0, p2, v2}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getLockScreenFeatureCustomizationStatus(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result p0

    const/4 v2, 0x1

    if-ne p0, v2, :cond_12

    goto :goto_13

    :cond_12
    const/4 v2, 0x0

    :goto_13
    if-eqz p2, :cond_3b

    const/4 p0, 0x2

    if-eq p2, p0, :cond_31

    const/4 p0, 0x3

    if-eq p2, p0, :cond_1c

    goto :goto_44

    .line 319
    :cond_1c
    :try_start_1c
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p2, "lockscreen_show_controls"

    invoke-static {p0, p2, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 320
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "lockscreen_allow_trivial_controls"

    invoke-static {p0, p1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_44

    :catchall_2f
    move-exception p0

    goto :goto_48

    .line 316
    :cond_31
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "lockscreen_show_wallet"

    invoke-static {p0, p1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    goto :goto_44

    .line 313
    :cond_3b
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "screensaver_enabled"

    invoke-static {p0, p1, v2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_44
    .catchall {:try_start_1c .. :try_end_44} :catchall_2f

    .line 325
    :goto_44
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :goto_48
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 326
    throw p0
.end method

.method private checkValuesToSave(ZLjava/lang/String;I)V
    .registers 5

    const/4 v0, 0x1

    if-eq p3, v0, :cond_19

    const/4 v0, 0x2

    if-eq p3, v0, :cond_12

    const/4 p0, 0x3

    if-ne p3, p0, :cond_a

    goto :goto_1e

    .line 236
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Could not recognize state"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_12
    if-eqz p1, :cond_1e

    const/4 p1, 0x0

    .line 231
    invoke-direct {p0, p2, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    goto :goto_1e

    :cond_19
    if-nez p1, :cond_1e

    .line 228
    invoke-direct {p0, p2, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->putRestrictionSetting(Ljava/lang/String;I)V

    :cond_1e
    :goto_1e
    return-void
.end method

.method private getRestrictionSetting(Ljava/lang/String;)Z
    .registers 7

    .line 250
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 253
    :try_start_5
    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, p1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_f
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_5 .. :try_end_f} :catch_15
    .catchall {:try_start_5 .. :try_end_f} :catchall_13

    .line 257
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_32

    :catchall_13
    move-exception p0

    goto :goto_37

    :catch_15
    move-exception p1

    .line 255
    :try_start_16
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SettingNotFoundException"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/provider/Settings$SettingNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V
    :try_end_2e
    .catchall {:try_start_16 .. :try_end_2e} :catchall_13

    .line 257
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    move p0, v2

    :goto_32
    const/4 p1, 0x1

    if-ne p0, p1, :cond_36

    move v2, p1

    :cond_36
    return v2

    :goto_37
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 258
    throw p0
.end method

.method private putRestrictionSetting(Ljava/lang/String;I)V
    .registers 5

    .line 241
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 243
    :try_start_4
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_d
    .catchall {:try_start_4 .. :try_end_d} :catchall_11

    .line 245
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_11
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 246
    throw p0
.end method

.method private registerContentObserver()V
    .registers 5

    .line 274
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "screensaver_enabled"

    .line 275
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mSettingsObserver:Landroid/database/ContentObserver;

    const/4 v3, 0x0

    .line 274
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 277
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "lockscreen_show_controls"

    .line 278
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mSettingsObserver:Landroid/database/ContentObserver;

    .line 277
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 280
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "lockscreen_allow_trivial_controls"

    .line 281
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mSettingsObserver:Landroid/database/ContentObserver;

    .line 280
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 283
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "lockscreen_show_wallet"

    .line 284
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mSettingsObserver:Landroid/database/ContentObserver;

    .line 283
    invoke-virtual {v0, v1, v3, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method private sendLockScreenRestrictionChangeBroadcast()V
    .registers 4

    .line 194
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 195
    const-string v1, "com.motorola.enterprise.LOCK_SCREEN_RESTRICTION_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 196
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    const-string v2, "com.motorola.enterprise.permission.MOTO_DEVICE_POLICY_CHANGED"

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 197
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method

.method private setContext(Landroid/content/Context;)V
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 2

    .line 330
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 331
    sget-object p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method

.method private updateDeviceControlsState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 208
    const-string v0, "updateDeviceControlsState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 209
    const-string v0, "lockscreen_show_controls"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getRestrictionSetting(Ljava/lang/String;)Z

    move-result v1

    .line 210
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result p1

    .line 211
    invoke-direct {p0, v1, v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->checkValuesToSave(ZLjava/lang/String;I)V

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1e

    .line 213
    const-string v0, "lockscreen_allow_trivial_controls"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getRestrictionSetting(Ljava/lang/String;)Z

    move-result v1

    invoke-direct {p0, v1, v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->checkValuesToSave(ZLjava/lang/String;I)V

    :cond_1e
    return-void
.end method

.method private updateScreenSaverState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 201
    const-string v0, "updateScreenSaverState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 202
    const-string v0, "screensaver_enabled"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getRestrictionSetting(Ljava/lang/String;)Z

    move-result v1

    .line 203
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getScreenSaverOnLockScreenState()I

    move-result p1

    .line 204
    invoke-direct {p0, v1, v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->checkValuesToSave(ZLjava/lang/String;I)V

    return-void
.end method

.method private updateShowWalletState(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 4

    .line 219
    const-string v0, "updateShowWalletState"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 220
    const-string v0, "lockscreen_show_wallet"

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getRestrictionSetting(Ljava/lang/String;)Z

    move-result v1

    .line 221
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowWalletOnLockScreenState()I

    move-result p1

    .line 222
    invoke-direct {p0, v1, v0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->checkValuesToSave(ZLjava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public applyLockScreenRestrictions(I)V
    .registers 6

    .line 289
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 290
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->mContext:Landroid/content/Context;

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p1

    .line 291
    invoke-virtual {p0, v2, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getLockScreenFeatureCustomizationStatus(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result v1

    const/4 v3, 0x3

    if-eq v1, v3, :cond_1b

    .line 293
    invoke-direct {p0, p1, v2}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->applyLockScreenStatus(Landroid/content/Context;I)V

    .line 295
    :cond_1b
    invoke-virtual {p0, v3, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getLockScreenFeatureCustomizationStatus(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result v1

    if-eq v1, v3, :cond_24

    .line 297
    invoke-direct {p0, p1, v3}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->applyLockScreenStatus(Landroid/content/Context;I)V

    :cond_24
    const/4 v1, 0x2

    .line 299
    invoke-virtual {p0, v1, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->getLockScreenFeatureCustomizationStatus(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I

    move-result v0

    if-eq v0, v3, :cond_2e

    .line 301
    invoke-direct {p0, p1, v1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->applyLockScreenStatus(Landroid/content/Context;I)V

    :cond_2e
    return-void
.end method

.method public disallowLockScreenCustomization(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disallowLockScreenCustomization: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isUserDisallowedChangeLockScreen()Z

    move-result v0

    if-ne p1, v0, :cond_20

    .line 94
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 98
    :cond_20
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisallowUserToChangeLockScreen(Z)V

    .line 100
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide p1

    .line 102
    :try_start_27
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->sendLockScreenRestrictionChangeBroadcast()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2e

    .line 104
    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_2e
    move-exception p0

    invoke-static {p1, p2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 105
    throw p0
.end method

.method public disallowQuickSettingsOnLockScreen(ZLcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    .line 113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "disallowQuickSettingsOnLockScreen: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isDisallowedQuickSettingsOnLockScreen()Z

    move-result v0

    if-ne p1, v0, :cond_20

    .line 116
    const-string p1, "New value equals to previous one."

    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 119
    :cond_20
    invoke-virtual {p2, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->setDisallowQuickSettingsOnLockScreen(Z)V

    return-void
.end method

.method public getLockScreenFeatureCustomizationStatus(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)I
    .registers 3

    if-eqz p1, :cond_22

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1d

    const/4 p0, 0x2

    if-eq p1, p0, :cond_18

    const/4 p0, 0x3

    if-ne p1, p0, :cond_10

    .line 84
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowDeviceControlsOnLockScreenState()I

    move-result p0

    return p0

    .line 86
    :cond_10
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Could not recognize feature"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 82
    :cond_18
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getShowWalletOnLockScreenState()I

    move-result p0

    return p0

    .line 80
    :cond_1d
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getPeekDisplayOnLockScreenState()I

    move-result p0

    return p0

    .line 78
    :cond_22
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->getScreenSaverOnLockScreenState()I

    move-result p0

    return p0
.end method

.method public isDisallowedQuickSettingsOnLockScreen(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 2

    .line 123
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isDisallowedQuickSettingsOnLockScreen()Z

    move-result p0

    return p0
.end method

.method public isUserDisallowedToChangeLockScreen(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)Z
    .registers 2

    .line 109
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->isUserDisallowedChangeLockScreen()Z

    move-result p0

    return p0
.end method

.method public setLockScreenCustomization(IILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V
    .registers 5

    if-eqz p1, :cond_1f

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_17

    const/4 v0, 0x3

    if-ne p1, v0, :cond_f

    .line 65
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->allowShowDeviceControls(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_22

    .line 68
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Could not recognize feature"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :cond_17
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->allowShowWallet(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_22

    .line 59
    :cond_1b
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->allowPeekDisplay(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    goto :goto_22

    .line 56
    :cond_1f
    invoke-direct {p0, p2, p3}, Lcom/motorola/server/enterprise/customization/LockScreenCustomizationPolicy;->allowScreenSaver(ILcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    :goto_22
    return-void
.end method
