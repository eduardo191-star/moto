.class public Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;
.super Ljava/lang/Object;
.source "ConscryptNetworkSecurityPolicy.java"

# interfaces
.implements Lcom/android/org/conscrypt/NetworkSecurityPolicy;


# instance fields
.field private final blacklist policy:Llibcore/net/NetworkSecurityPolicy;


# direct methods
.method public constructor blacklist <init>(Llibcore/net/NetworkSecurityPolicy;)V
    .registers 2
    .param p1, "policy"    # Llibcore/net/NetworkSecurityPolicy;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput-object p1, p0, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->policy:Llibcore/net/NetworkSecurityPolicy;

    .line 45
    return-void
.end method

.method public static blacklist getDefault()Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;
    .registers 2

    .line 37
    new-instance v0, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;

    invoke-static {}, Llibcore/net/NetworkSecurityPolicy;->getInstance()Llibcore/net/NetworkSecurityPolicy;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;-><init>(Llibcore/net/NetworkSecurityPolicy;)V

    return-object v0
.end method

.method private static blacklist plaformCtReasonToConscryptReason(I)Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .registers 2
    .param p0, "platformReason"    # I

    .line 73
    packed-switch p0, :pswitch_data_10

    .line 82
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->UNKNOWN:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0

    .line 77
    :pswitch_6
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->DOMAIN_OPT_IN:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0

    .line 75
    :pswitch_9
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->APP_OPT_IN:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0

    .line 80
    :pswitch_c
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->SDK_TARGET_DEFAULT_ENABLED:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0

    nop

    :pswitch_data_10
    .packed-switch 0x1
        :pswitch_c
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method


# virtual methods
.method public blacklist getCertificateTransparencyVerificationReason(Ljava/lang/String;)Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;
    .registers 4
    .param p1, "hostname"    # Ljava/lang/String;

    .line 58
    const/16 v0, 0x21

    invoke-static {v0}, Lcom/android/org/conscrypt/Platform;->isSdkGreater(I)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 59
    invoke-static {}, Lcom/android/libcore/Flags;->networkSecurityPolicyReasonCtEnabledApi()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 60
    iget-object v0, p0, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->policy:Llibcore/net/NetworkSecurityPolicy;

    .line 61
    invoke-virtual {v0, p1}, Llibcore/net/NetworkSecurityPolicy;->getCertificateTransparencyVerificationReason(Ljava/lang/String;)I

    move-result v0

    .line 60
    invoke-static {v0}, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->plaformCtReasonToConscryptReason(I)Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    move-result-object v0

    return-object v0

    .line 63
    :cond_19
    iget-object v0, p0, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->policy:Llibcore/net/NetworkSecurityPolicy;

    const-string v1, ""

    invoke-virtual {v0, v1}, Llibcore/net/NetworkSecurityPolicy;->isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 64
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->APP_OPT_IN:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0

    .line 65
    :cond_26
    iget-object v0, p0, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->policy:Llibcore/net/NetworkSecurityPolicy;

    invoke-virtual {v0, p1}, Llibcore/net/NetworkSecurityPolicy;->isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 66
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->DOMAIN_OPT_IN:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0

    .line 68
    :cond_31
    sget-object v0, Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;->UNKNOWN:Lcom/android/org/conscrypt/metrics/CertificateTransparencyVerificationReason;

    return-object v0
.end method

.method public blacklist isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z
    .registers 3
    .param p1, "hostname"    # Ljava/lang/String;

    .line 49
    invoke-static {}, Lcom/android/org/conscrypt/flags/Flags;->certificateTransparencyPlatform()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 50
    iget-object v0, p0, Lcom/android/org/conscrypt/ConscryptNetworkSecurityPolicy;->policy:Llibcore/net/NetworkSecurityPolicy;

    invoke-virtual {v0, p1}, Llibcore/net/NetworkSecurityPolicy;->isCertificateTransparencyVerificationRequired(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 52
    :cond_d
    const/4 v0, 0x0

    return v0
.end method
