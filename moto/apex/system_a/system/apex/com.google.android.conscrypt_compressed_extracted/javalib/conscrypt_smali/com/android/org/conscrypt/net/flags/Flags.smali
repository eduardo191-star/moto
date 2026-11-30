.class public final Lcom/android/org/conscrypt/net/flags/Flags;
.super Ljava/lang/Object;
.source "Flags.java"


# static fields
.field private static blacklist FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags; = null

.field public static final blacklist FLAG_CERTIFICATE_TRANSPARENCY_DEFAULT_ENABLED:Ljava/lang/String; = "com.android.org.conscrypt.net.flags.certificate_transparency_default_enabled"

.field public static final blacklist FLAG_CONSCRYPTX509TRUSTMANAGER:Ljava/lang/String; = "com.android.org.conscrypt.net.flags.conscryptx509trustmanager"

.field public static final blacklist FLAG_ENCRYPTED_CLIENT_HELLO_PLATFORM:Ljava/lang/String; = "com.android.org.conscrypt.net.flags.encrypted_client_hello_platform"

.field public static final blacklist FLAG_NETWORK_SECURITY_CONFIG:Ljava/lang/String; = "com.android.org.conscrypt.net.flags.network_security_config"

.field public static final blacklist FLAG_NETWORK_SECURITY_CONFIG_LOCALHOST:Ljava/lang/String; = "com.android.org.conscrypt.net.flags.network_security_config_localhost"


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 42
    new-instance v0, Lcom/android/org/conscrypt/net/flags/FeatureFlagsImpl;

    invoke-direct {v0}, Lcom/android/org/conscrypt/net/flags/FeatureFlagsImpl;-><init>()V

    sput-object v0, Lcom/android/org/conscrypt/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist certificateTransparencyDefaultEnabled()Z
    .registers 1

    .line 19
    sget-object v0, Lcom/android/org/conscrypt/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/org/conscrypt/net/flags/FeatureFlags;->certificateTransparencyDefaultEnabled()Z

    move-result v0

    return v0
.end method

.method public static blacklist conscryptx509trustmanager()Z
    .registers 1

    .line 24
    sget-object v0, Lcom/android/org/conscrypt/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/org/conscrypt/net/flags/FeatureFlags;->conscryptx509trustmanager()Z

    move-result v0

    return v0
.end method

.method public static blacklist encryptedClientHelloPlatform()Z
    .registers 1

    .line 29
    sget-object v0, Lcom/android/org/conscrypt/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/org/conscrypt/net/flags/FeatureFlags;->encryptedClientHelloPlatform()Z

    move-result v0

    return v0
.end method

.method public static blacklist networkSecurityConfig()Z
    .registers 1

    .line 34
    sget-object v0, Lcom/android/org/conscrypt/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/org/conscrypt/net/flags/FeatureFlags;->networkSecurityConfig()Z

    move-result v0

    return v0
.end method

.method public static blacklist networkSecurityConfigLocalhost()Z
    .registers 1

    .line 39
    sget-object v0, Lcom/android/org/conscrypt/net/flags/Flags;->FEATURE_FLAGS:Lcom/android/org/conscrypt/net/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/org/conscrypt/net/flags/FeatureFlags;->networkSecurityConfigLocalhost()Z

    move-result v0

    return v0
.end method
