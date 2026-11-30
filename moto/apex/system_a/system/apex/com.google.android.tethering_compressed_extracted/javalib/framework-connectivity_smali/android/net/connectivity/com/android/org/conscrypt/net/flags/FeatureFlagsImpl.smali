.class public final Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlags;


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "FeatureFlagsImplExport"

.field private static blacklist certificateTransparencyDefaultEnabled:Z

.field private static blacklist encryptedClientHelloPlatform:Z

.field private static volatile blacklist isCached:Z

.field private static blacklist networkSecurityConfig:Z

.field private static blacklist networkSecurityConfigLocalhost:Z


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 9
    const/4 v0, 0x0

    sput-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->isCached:Z

    .line 11
    sput-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->certificateTransparencyDefaultEnabled:Z

    .line 12
    sput-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->encryptedClientHelloPlatform:Z

    .line 13
    sput-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->networkSecurityConfig:Z

    .line 14
    sput-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->networkSecurityConfigLocalhost:Z

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist init()V
    .registers 5

    .line 17
    const-string v0, "FeatureFlagsImplExport"

    :try_start_2
    const-string v1, "com.android.org.conscrypt.net.flags"

    invoke-static {v1}, Landroid/os/flagging/AconfigPackage;->load(Ljava/lang/String;)Landroid/os/flagging/AconfigPackage;

    move-result-object v1

    .line 18
    .local v1, "reader":Landroid/os/flagging/AconfigPackage;
    const-string v2, "certificate_transparency_default_enabled"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->certificateTransparencyDefaultEnabled:Z

    .line 19
    const-string v2, "encrypted_client_hello_platform"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->encryptedClientHelloPlatform:Z

    .line 20
    const-string v2, "network_security_config"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->networkSecurityConfig:Z

    .line 21
    const-string v2, "network_security_config_localhost"

    invoke-virtual {v1, v2, v3}, Landroid/os/flagging/AconfigPackage;->getBooleanFlagValue(Ljava/lang/String;Z)Z

    move-result v2

    sput-boolean v2, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->networkSecurityConfigLocalhost:Z
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_29} :catch_33
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_29} :catch_2a

    .end local v1    # "reader":Landroid/os/flagging/AconfigPackage;
    goto :goto_3b

    .line 25
    :catch_2a
    move-exception v1

    .line 28
    .local v1, "e":Ljava/lang/LinkageError;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3c

    .line 22
    .end local v1    # "e":Ljava/lang/LinkageError;
    :catch_33
    move-exception v1

    .line 24
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_3b
    nop

    .line 30
    :goto_3c
    const/4 v0, 0x1

    sput-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->isCached:Z

    .line 31
    return-void
.end method


# virtual methods
.method public blacklist certificateTransparencyDefaultEnabled()Z
    .registers 2

    .line 35
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 36
    invoke-direct {p0}, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->init()V

    .line 38
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->certificateTransparencyDefaultEnabled:Z

    return v0
.end method

.method public blacklist encryptedClientHelloPlatform()Z
    .registers 2

    .line 43
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 44
    invoke-direct {p0}, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->init()V

    .line 46
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->encryptedClientHelloPlatform:Z

    return v0
.end method

.method public blacklist networkSecurityConfig()Z
    .registers 2

    .line 51
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 52
    invoke-direct {p0}, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->init()V

    .line 54
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->networkSecurityConfig:Z

    return v0
.end method

.method public blacklist networkSecurityConfigLocalhost()Z
    .registers 2

    .line 59
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->isCached:Z

    if-nez v0, :cond_7

    .line 60
    invoke-direct {p0}, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->init()V

    .line 62
    :cond_7
    sget-boolean v0, Landroid/net/connectivity/com/android/org/conscrypt/net/flags/FeatureFlagsImpl;->networkSecurityConfigLocalhost:Z

    return v0
.end method
