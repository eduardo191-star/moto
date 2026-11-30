.class Lcom/motorola/server/security/securevault/GoogleAccountPolicy;
.super Lcom/motorola/server/security/securevault/BasePolicy;
.source "GoogleAccountPolicy.java"


# instance fields
.field private mAccountMigrationState:Z


# direct methods
.method public static synthetic $r8$lambda$EJbR5q4YntBYBMH7k_Le_8JWNpE(Lcom/motorola/server/security/securevault/GoogleAccountPolicy;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->lambda$setAccountMigrationState$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$LBOWAHWH_k5hh899YCIJ52jXwZo(Lcom/motorola/server/security/securevault/GoogleAccountPolicy;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->lambda$migrateGoogleAccountUnchecked$2(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VITMn27I4j2pQzBoSi5UAAFE3tE(Lcom/motorola/server/security/securevault/GoogleAccountPolicy;)[Landroid/accounts/Account;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->lambda$getGoogleAccounts$0()[Landroid/accounts/Account;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Lcom/motorola/server/security/securevault/BasePolicy;-><init>()V

    return-void
.end method

.method private getGoogleAccountsAsUser(I)[Landroid/accounts/Account;
    .registers 3

    .line 104
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getAccountManager()Landroid/accounts/AccountManager;

    move-result-object p0

    if-eqz p0, :cond_15

    .line 106
    const-string v0, "com.google"

    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Landroid/accounts/AccountManager;->getAccountsByTypeAsUser(Ljava/lang/String;Landroid/os/UserHandle;)[Landroid/accounts/Account;

    move-result-object p0

    return-object p0

    :cond_15
    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic lambda$getGoogleAccounts$0()[Landroid/accounts/Account;
    .registers 2

    const/4 v0, 0x0

    .line 27
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->getGoogleAccountsAsUser(I)[Landroid/accounts/Account;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$migrateGoogleAccountUnchecked$2(Ljava/lang/String;)V
    .registers 8

    if-eqz p1, :cond_5c

    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_5c

    .line 64
    :cond_d
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_22

    .line 67
    const-string p1, "No vault profile"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 70
    :cond_22
    invoke-direct {p0, v1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->getGoogleAccountsAsUser(I)[Landroid/accounts/Account;

    move-result-object v2

    if-eqz v2, :cond_56

    .line 71
    array-length v3, v2

    if-nez v3, :cond_2c

    goto :goto_56

    .line 75
    :cond_2c
    array-length v3, v2

    :goto_2d
    if-ge v1, v3, :cond_50

    aget-object v4, v2, v1

    if-eqz v4, :cond_4d

    .line 76
    iget-object v5, v4, Landroid/accounts/Account;->name:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4d

    .line 77
    invoke-direct {p0, v4, v0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->migrateAccountToUser(Landroid/accounts/Account;I)Z

    move-result p1

    if-eqz p1, :cond_47

    .line 78
    const-string p1, "Migrate account with sucess"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    goto :goto_4c

    .line 80
    :cond_47
    const-string p1, "Account migration failed"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    :goto_4c
    return-void

    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    .line 85
    :cond_50
    const-string p1, "Account to migrate was not found"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 72
    :cond_56
    :goto_56
    const-string p1, "No google accounts to migrate"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 61
    :cond_5c
    :goto_5c
    const-string p1, "Invalid email"

    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$setAccountMigrationState$1()V
    .registers 4

    .line 44
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getUserManager()Landroid/os/UserManager;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/motorola/server/security/securevault/utils/Utils;->getVaultProfileUserId(Landroid/os/UserManager;I)I

    move-result v0

    if-gez v0, :cond_15

    .line 47
    const-string v0, "No vault profile"

    invoke-virtual {p0, v0}, Lcom/motorola/server/security/securevault/BasePolicy;->slogd(Ljava/lang/String;)V

    return-void

    .line 50
    :cond_15
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.motorola.securevault.action.ACTION_ACCOUNT_MIGRATION_UPDATED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 51
    const-string v2, "com.motorola.securevault"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 52
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    const-string v2, "com.motorola.permission.SECURE_VAULT"

    invoke-virtual {p0, v1, v0, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;)V

    return-void
.end method

.method private migrateAccountToUser(Landroid/accounts/Account;I)Z
    .registers 9

    .line 91
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/Injector;->getAccountManager()Landroid/accounts/AccountManager;

    move-result-object v0

    const/4 p0, 0x0

    if-nez v0, :cond_c

    return p0

    .line 97
    :cond_c
    invoke-static {p0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    .line 98
    invoke-static {p2}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    .line 95
    invoke-virtual/range {v0 .. v5}, Landroid/accounts/AccountManager;->copyAccountToUser(Landroid/accounts/Account;Landroid/os/UserHandle;Landroid/os/UserHandle;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;

    move-result-object p0

    const-wide/16 p1, 0xb4

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 100
    invoke-interface {p0, p1, p2, v0}, Landroid/accounts/AccountManagerFuture;->getResult(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private setAccountMigrationState(Z)V
    .registers 2

    .line 42
    iput-boolean p1, p0, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->mAccountMigrationState:Z

    .line 43
    new-instance p1, Lcom/motorola/server/security/securevault/GoogleAccountPolicy$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy$$ExternalSyntheticLambda2;-><init>(Lcom/motorola/server/security/securevault/GoogleAccountPolicy;)V

    invoke-static {p1}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    return-void
.end method


# virtual methods
.method public getGoogleAccounts()[Landroid/accounts/Account;
    .registers 3

    .line 25
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 26
    new-instance v0, Lcom/motorola/server/security/securevault/GoogleAccountPolicy$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy$$ExternalSyntheticLambda0;-><init>(Lcom/motorola/server/security/securevault/GoogleAccountPolicy;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCallingReturnable(Lcom/motorola/server/security/securevault/invoker/Callable;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Landroid/accounts/Account;

    return-object p0
.end method

.method public isMigratingGoogleAccount()Z
    .registers 3

    .line 37
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 38
    iget-boolean p0, p0, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->mAccountMigrationState:Z

    return p0
.end method

.method public migrateGoogleAccount(Ljava/lang/String;)V
    .registers 4

    .line 32
    invoke-virtual {p0}, Lcom/motorola/server/security/securevault/BasePolicy;->getInjector()Lcom/motorola/server/security/securevault/Injector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/motorola/server/security/securevault/Injector;->getAuthorizer()Lcom/motorola/server/security/securevault/Authorizer;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/motorola/server/security/securevault/Authorizer;->checkCallerApp(I)V

    .line 33
    invoke-virtual {p0, p1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->migrateGoogleAccountUnchecked(Ljava/lang/String;)V

    return-void
.end method

.method public declared-synchronized migrateGoogleAccountUnchecked(Ljava/lang/String;)V
    .registers 3

    monitor-enter p0

    const/4 v0, 0x1

    .line 58
    :try_start_2
    invoke-direct {p0, v0}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->setAccountMigrationState(Z)V

    .line 59
    new-instance v0, Lcom/motorola/server/security/securevault/GoogleAccountPolicy$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy$$ExternalSyntheticLambda1;-><init>(Lcom/motorola/server/security/securevault/GoogleAccountPolicy;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/motorola/server/security/securevault/invoker/SafeInvoker;->invokeWithClearCalling(Lcom/motorola/server/security/securevault/invoker/CallableWithVoidReturn;)V

    const/4 p1, 0x0

    .line 87
    invoke-direct {p0, p1}, Lcom/motorola/server/security/securevault/GoogleAccountPolicy;->setAccountMigrationState(Z)V
    :try_end_11
    .catchall {:try_start_2 .. :try_end_11} :catchall_13

    .line 88
    monitor-exit p0

    return-void

    :catchall_13
    move-exception p1

    monitor-exit p0

    throw p1
.end method
