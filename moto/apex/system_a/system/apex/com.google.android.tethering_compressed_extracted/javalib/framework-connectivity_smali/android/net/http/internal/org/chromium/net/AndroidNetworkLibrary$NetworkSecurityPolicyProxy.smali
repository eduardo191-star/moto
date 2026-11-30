.class public Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;
.super Ljava/lang/Object;
.source "AndroidNetworkLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NetworkSecurityPolicyProxy"
.end annotation


# static fields
.field private static blacklist sInstance:Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 367
    new-instance v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->sInstance:Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 366
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;
    .registers 1

    .line 370
    sget-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->sInstance:Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    return-object v0
.end method

.method static synthetic blacklist lambda$setInstanceForTesting$0(Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;)V
    .registers 1
    .param p0, "oldValue"    # Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    .line 377
    sput-object p0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->sInstance:Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    return-void
.end method

.method public static blacklist setInstanceForTesting(Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;)V
    .registers 3
    .param p0, "networkSecurityPolicyProxy"    # Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    .line 375
    sget-object v0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->sInstance:Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    .line 376
    .local v0, "oldValue":Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;
    sput-object p0, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;->sInstance:Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;

    .line 377
    new-instance v1, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0}, Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/net/AndroidNetworkLibrary$NetworkSecurityPolicyProxy;)V

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 378
    return-void
.end method


# virtual methods
.method public blacklist isCleartextTrafficPermitted()Z
    .registers 2

    .line 391
    nop

    .line 395
    invoke-static {}, Landroid/security/NetworkSecurityPolicy;->getInstance()Landroid/security/NetworkSecurityPolicy;

    move-result-object v0

    invoke-virtual {v0}, Landroid/security/NetworkSecurityPolicy;->isCleartextTrafficPermitted()Z

    move-result v0

    return v0
.end method

.method public blacklist isCleartextTrafficPermitted(Ljava/lang/String;)Z
    .registers 3
    .param p1, "host"    # Ljava/lang/String;

    .line 382
    nop

    .line 386
    invoke-static {}, Landroid/security/NetworkSecurityPolicy;->getInstance()Landroid/security/NetworkSecurityPolicy;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/security/NetworkSecurityPolicy;->isCleartextTrafficPermitted(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method
