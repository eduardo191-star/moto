.class public Lcom/motorola/internal/security/MotoSecurityUtils;
.super Ljava/lang/Object;
.source "MotoSecurityUtils.java"


# static fields
.field private static final blacklist APP_NAME_RES:Ljava/lang/String; = "app_name"

.field public static whitelist EMPTY_VAULT_TAB:Ljava/lang/String; = "empty_vault_tab"

.field private static final blacklist PROPERTY_SECURE_LOCK:Ljava/lang/String; = "persist.motosecure.secure_lock_state"

.field private static final blacklist TAG:Ljava/lang/String; = "MotoSecurityUtils"

.field private static final blacklist VAULT_TAB_LABEL_RES:Ljava/lang/String; = "resolver_vault_tab"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static whitelist addVaultUserHandle(Landroid/content/Context;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/os/UserHandle;",
            ">;)V"
        }
    .end annotation

    .line 100
    invoke-static {p0}, Lcom/motorola/internal/security/MotoSecurityUtils;->hasVaultProfile(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 101
    invoke-static {p0}, Lcom/motorola/internal/security/MotoSecurityUtils;->getVaultProfileUserId(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_11
    return-void
.end method

.method public static whitelist getSecureVaultAppIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static whitelist getSecureVaultCurrentName(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 153
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 154
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/security/MotoSecurityManager;

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return-object v1

    .line 156
    :cond_c
    invoke-virtual {v0}, Lcom/motorola/internal/security/MotoSecurityManager;->getSecureVaultName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13

    goto :goto_21

    .line 158
    :cond_13
    const-string v0, "app_name"

    invoke-static {p0, v0, v1}, Lcom/motorola/internal/security/MotoSecurityUtils;->getSecureVaultString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_21
    return-object v0
.end method

.method public static whitelist getSecureVaultLockTimeout(Landroid/content/Context;)J
    .registers 3

    .line 170
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 171
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_f

    .line 173
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getSecureVaultLockTimeout()J

    move-result-wide v0

    return-wide v0

    :cond_f
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static whitelist getSecureVaultString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 141
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 142
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_11

    .line 144
    invoke-virtual {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->getSecureVaultAppStringResource(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_11

    return-object p0

    :cond_11
    return-object p2
.end method

.method public static whitelist getVaultProfileBadge(Landroid/content/Context;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;
    .registers 3

    .line 45
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 46
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz v0, :cond_1b

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    .line 49
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->getUserIconBadgeResId(I)I

    move-result p1

    .line 48
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static whitelist getVaultProfileFilePickerAction(Landroid/content/Context;I)I
    .registers 2

    .line 246
    invoke-static {p0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->shouldExcludeVaultProfile(Landroid/content/Context;I)Z

    move-result p1

    if-eqz p1, :cond_18

    .line 248
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result p1

    invoke-static {p0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_16

    const/4 p0, 0x2

    goto :goto_19

    :cond_16
    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public static whitelist getVaultProfileUserHandle(Landroid/content/Context;)Landroid/os/UserHandle;
    .registers 1

    .line 105
    invoke-static {p0}, Lcom/motorola/internal/security/MotoSecurityUtils;->getVaultProfileUserId(Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p0

    return-object p0
.end method

.method public static whitelist getVaultProfileUserId(Landroid/content/Context;)I
    .registers 2

    .line 91
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 92
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_f

    .line 94
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getVaultProfileUid()I

    move-result p0

    return p0

    :cond_f
    const/4 p0, -0x1

    return p0
.end method

.method public static whitelist getVaultTabLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 137
    const-string v0, "resolver_vault_tab"

    invoke-static {p0, v0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->getSecureVaultString(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static whitelist handleFailedActivityStart(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    .line 129
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 130
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_d

    .line 132
    invoke-virtual {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->handleFailedActivityStart(Landroid/content/Intent;)V

    :cond_d
    return-void
.end method

.method public static whitelist hasVaultProfile(Landroid/content/Context;)Z
    .registers 2

    .line 82
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 83
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_f

    .line 85
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->hasVaultProfile()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static whitelist invalidateSecureVaultBiometricAuthentication(Landroid/content/Context;)V
    .registers 2

    .line 200
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 201
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_d

    .line 203
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->invalidateSecureVaultBiometricAuthentication()V

    :cond_d
    return-void
.end method

.method public static whitelist isFeatureUnavailableForVaultApp(Landroid/content/Context;Ljava/lang/String;I)Z
    .registers 4

    .line 179
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 180
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_f

    .line 182
    invoke-virtual {p0, p1, p2}, Lcom/motorola/internal/security/MotoSecurityManager;->isFeatureUnavailableForVaultApp(Ljava/lang/String;I)Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static whitelist isSecureLockEnforcedForUid(Landroid/content/Context;I)Z
    .registers 3

    .line 260
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 261
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_f

    .line 263
    invoke-virtual {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->isSecureLockEnforcedForUid(I)Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static whitelist isSecureVaultFaceEnabled(Landroid/content/Context;)Z
    .registers 2

    .line 123
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 124
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_12

    .line 125
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->isSecureVaultFaceEnabled()Z

    move-result p0

    if-eqz p0, :cond_12

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method public static whitelist isSecureVaultFileTransferSupported(Landroid/content/Context;)Z
    .registers 2

    .line 55
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 56
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_f

    .line 58
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->isSecureVaultFileTransferSupported()Z

    move-result p0

    return p0

    :cond_f
    const/4 p0, 0x0

    return p0
.end method

.method public static whitelist isVaultProfileUserId(Landroid/content/Context;I)Z
    .registers 3

    .line 72
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 73
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    const/4 v0, 0x0

    if-eqz p0, :cond_14

    .line 75
    invoke-virtual {p0}, Lcom/motorola/internal/security/MotoSecurityManager;->getVaultProfileUid()I

    move-result p0

    if-lez p0, :cond_14

    if-ne p0, p1, :cond_14

    const/4 v0, 0x1

    :cond_14
    return v0
.end method

.method public static whitelist isVaultProfileWithFaceEnabled(Landroid/content/Context;I)Z
    .registers 3

    .line 116
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 117
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz v0, :cond_18

    .line 118
    invoke-static {p0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 119
    invoke-virtual {v0}, Lcom/motorola/internal/security/MotoSecurityManager;->isSecureVaultFaceEnabled()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public static whitelist isVaultProfileWithFingerprintEnabled(Landroid/content/Context;I)Z
    .registers 3

    .line 109
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 110
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz v0, :cond_18

    .line 111
    invoke-static {p0, p1}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result p0

    if-eqz p0, :cond_18

    .line 112
    invoke-virtual {v0}, Lcom/motorola/internal/security/MotoSecurityManager;->isSecureVaultFingerprintEnabled()Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method

.method public static whitelist processShareIntentQueryList(Landroid/content/Context;Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;",
            "Landroid/content/Intent;",
            "JII)",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .line 190
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 191
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    move-object v0, p0

    check-cast v0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz v0, :cond_15

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    move v6, p6

    .line 193
    invoke-virtual/range {v0 .. v6}, Lcom/motorola/internal/security/MotoSecurityManager;->processShareIntentQueryList(Ljava/util/List;Landroid/content/Intent;JII)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_15
    return-object p1
.end method

.method public static whitelist registerEventToCheckinAnalytics(Landroid/content/Context;I)V
    .registers 3

    .line 162
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 163
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_d

    .line 165
    invoke-virtual {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->registerEventToCheckinAnalytics(I)V

    :cond_d
    return-void
.end method

.method public static whitelist setUsbFunctionsAuthenticated(Landroid/content/Context;JZ)V
    .registers 5

    .line 64
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 65
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;

    if-eqz p0, :cond_d

    .line 67
    invoke-virtual {p0, p1, p2, p3}, Lcom/motorola/internal/security/MotoSecurityManager;->setUsbFunctionsAuthenticated(JZ)V

    :cond_d
    return-void
.end method

.method public static whitelist shouldExcludeVaultProfile(Landroid/content/Context;I)Z
    .registers 6

    const/16 v0, 0x3e8

    const/4 v1, 0x0

    if-ne p1, v0, :cond_6

    return v1

    .line 215
    :cond_6
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 217
    :try_start_a
    const-class v0, Lcom/motorola/internal/security/MotoSecurityManager;

    .line 218
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/motorola/internal/security/MotoSecurityManager;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_12} :catch_22
    .catchall {:try_start_a .. :try_end_12} :catchall_20

    if-nez p0, :cond_18

    .line 226
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    .line 222
    :cond_18
    :try_start_18
    invoke-virtual {p0, p1}, Lcom/motorola/internal/security/MotoSecurityManager;->shouldExcludeVaultProfile(I)Z

    move-result p0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1c} :catch_22
    .catchall {:try_start_18 .. :try_end_1c} :catchall_20

    .line 226
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_20
    move-exception p0

    goto :goto_2e

    :catch_22
    move-exception p0

    .line 224
    :try_start_23
    const-string p1, "MotoSecurityUtils"

    const-string v0, "could not call shouldExcludeVaultProfile"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2a
    .catchall {:try_start_23 .. :try_end_2a} :catchall_20

    .line 226
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :goto_2e
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 227
    throw p0
.end method
