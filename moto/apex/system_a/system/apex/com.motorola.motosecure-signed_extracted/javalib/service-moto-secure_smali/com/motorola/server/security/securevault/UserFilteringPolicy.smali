.class Lcom/motorola/server/security/securevault/UserFilteringPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "UserFilteringPolicy.java"


# instance fields
.field private mVaultProfileFilterList:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$jR7E2mX-Lw2CinGTcPdwj0zFoNY(Lcom/motorola/server/security/securevault/UserFilteringPolicy;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->lambda$shouldExcludeVaultProfile$0(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 2

    .line 21
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->mVaultProfileFilterList:Ljava/util/List;

    return-void
.end method

.method private synthetic lambda$shouldExcludeVaultProfile$0(I)Ljava/lang/Boolean;
    .registers 6

    .line 35
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 36
    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26

    .line 38
    array-length v0, p1

    const/4 v1, 0x0

    :goto_14
    if-ge v1, v0, :cond_26

    aget-object v2, p1, v1

    .line 39
    iget-object v3, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->mVaultProfileFilterList:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    .line 40
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    .line 44
    :cond_26
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p0
.end method


# virtual methods
.method public setupVaultProfileFilterList()V
    .registers 3

    .line 27
    :try_start_0
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileFilterList(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/motorola/server/security/securevault/UserFilteringPolicy;->mVaultProfileFilterList:Ljava/util/List;
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_e} :catch_f
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_e} :catch_f

    goto :goto_17

    :catch_f
    move-exception p0

    .line 29
    const-string v0, "SecureVault"

    const-string v1, "setupVaultProfileFilterList"

    invoke-static {v0, v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_17
    return-void
.end method

.method public shouldExcludeVaultProfile(I)Z
    .registers 3

    .line 34
    new-instance v0, Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/UserFilteringPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/UserFilteringPolicy;I)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingWithBooleanReturn(Lcom/motorola/server/security/securevault/invoker/Callable;)Z

    move-result p0

    return p0
.end method
