.class public abstract Llibcore/net/NetworkSecurityPolicy;
.super Ljava/lang/Object;
.source "NetworkSecurityPolicy.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
    client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Llibcore/net/NetworkSecurityPolicy$DefaultNetworkSecurityPolicy;,
        Llibcore/net/NetworkSecurityPolicy$DomainEncryptionMode;,
        Llibcore/net/NetworkSecurityPolicy$CertificateTransparencyReason;
    }
.end annotation


# static fields
.field public static final blacklist CERTIFICATE_TRANSPARENCY_REASON_APP_OPT_IN:I = 0x2

.field public static final blacklist CERTIFICATE_TRANSPARENCY_REASON_DOMAIN_OPT_IN:I = 0x3

.field public static final blacklist CERTIFICATE_TRANSPARENCY_REASON_SDK_TARGET_DEFAULT_ENABLED:I = 0x1

.field public static final blacklist CERTIFICATE_TRANSPARENCY_REASON_UNKNOWN:I = 0x0

.field public static final blacklist DOMAIN_ENCRYPTION_DISABLED:I = 0x1

.field public static final blacklist DOMAIN_ENCRYPTION_FAIL_CLOSED:I = 0x4

.field public static final blacklist DOMAIN_ENCRYPTION_OPPORTUNISTIC:I = 0x2

.field public static final blacklist DOMAIN_ENCRYPTION_SETTING_UNKNOWN:I = 0x0

.field public static final blacklist DOMAIN_ENCRYPTION_STRICT:I = 0x3

.field private static volatile blacklist instance:Llibcore/net/NetworkSecurityPolicy;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 47
    new-instance v0, Llibcore/net/NetworkSecurityPolicy$DefaultNetworkSecurityPolicy;

    invoke-direct {v0}, Llibcore/net/NetworkSecurityPolicy$DefaultNetworkSecurityPolicy;-><init>()V

    sput-object v0, Llibcore/net/NetworkSecurityPolicy;->instance:Llibcore/net/NetworkSecurityPolicy;

    return-void
.end method

.method public constructor blacklist test-api <init>()V
    .registers 1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    return-void
.end method

.method public static blacklist test-api getInstance()Llibcore/net/NetworkSecurityPolicy;
    .registers 1
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 70
    sget-object v0, Llibcore/net/NetworkSecurityPolicy;->instance:Llibcore/net/NetworkSecurityPolicy;

    return-object v0
.end method

.method public static blacklist test-api setInstance(Llibcore/net/NetworkSecurityPolicy;)V
    .registers 3
    .param p0, "policy"    # Llibcore/net/NetworkSecurityPolicy;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 82
    if-eqz p0, :cond_5

    .line 85
    sput-object p0, Llibcore/net/NetworkSecurityPolicy;->instance:Llibcore/net/NetworkSecurityPolicy;

    .line 86
    return-void

    .line 83
    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "policy == null"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist getCertificateTransparencyVerificationReason(Ljava/lang/String;)I
    .registers 3
    .param p1, "hostname"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 200
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getDomainEncryptionMode(Ljava/lang/String;)I
    .registers 3
    .param p1, "hostname"    # Ljava/lang/String;
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .line 258
    const/4 v0, 0x0

    return v0
.end method

.method public abstract blacklist test-api isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end method

.method public abstract greylist test-api isCleartextTrafficPermitted()Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation

    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation
.end method

.method public abstract blacklist test-api isCleartextTrafficPermitted(Ljava/lang/String;)Z
    .annotation runtime Landroid/annotation/SystemApi;
        client = .enum Landroid/annotation/SystemApi$Client;->MODULE_LIBRARIES:Landroid/annotation/SystemApi$Client;
    .end annotation
.end method
