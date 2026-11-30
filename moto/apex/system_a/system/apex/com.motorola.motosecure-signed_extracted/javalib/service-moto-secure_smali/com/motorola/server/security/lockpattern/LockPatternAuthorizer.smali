.class public Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;
.super Ljava/lang/Object;
.source "LockPatternAuthorizer.java"


# instance fields
.field private final mSecureVaultAuthorizer:Lcom/motorola/server/security/securevault/Authorizer;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    new-instance v0, Lcom/motorola/server/security/securevault/Authorizer;

    invoke-direct {v0, p1}, Lcom/motorola/server/security/securevault/Authorizer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;->mSecureVaultAuthorizer:Lcom/motorola/server/security/securevault/Authorizer;

    return-void
.end method

.method private isCallerSecurityHub()Z
    .registers 2

    .line 32
    iget-object p0, p0, Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;->mSecureVaultAuthorizer:Lcom/motorola/server/security/securevault/Authorizer;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/Authorizer;->isSecurityHub(Z)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public checkCallerIsSecurityHub()V
    .registers 2

    .line 26
    invoke-direct {p0}, Lcom/motorola/server/security/lockpattern/LockPatternAuthorizer;->isCallerSecurityHub()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 27
    :cond_7
    new-instance p0, Ljava/lang/SecurityException;

    const-string v0, "Caller is not SecurityHub/ThinkShieldApp"

    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
