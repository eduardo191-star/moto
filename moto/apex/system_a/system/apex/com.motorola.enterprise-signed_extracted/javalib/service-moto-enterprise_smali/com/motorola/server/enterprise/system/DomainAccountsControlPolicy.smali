.class public Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;
.super Ljava/lang/Object;
.source "DomainAccountsControlPolicy.java"


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "DomainAccountsControlPolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;


# direct methods
.method static bridge synthetic -$$Nest$fgetmContext(Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMotoDevicePolicyInternalAdapter(Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;)Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mContext:Landroid/content/Context;

    .line 43
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 44
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    .line 45
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getMotoDevicePolicyInternalAdapter()Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyInternalAdapter:Lcom/motorola/internal/enterprise/devicepolicyadapter/MotoDevicePolicyInternalAdapter;

    return-void
.end method

.method private enforce(ILjava/util/List;)V
    .registers 7

    .line 106
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 107
    iget-object v2, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v2

    .line 108
    iget-object v3, v2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainList:Ljava/lang/String;

    .line 109
    invoke-static {v3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 111
    iget v2, v2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    if-ne v2, p1, :cond_22

    .line 112
    invoke-static {p2, v3}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->isListEquals(Ljava/util/List;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 113
    sget-object p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    const-string p1, "setDomainAccountsControl call with values equal to saved values"

    invoke-static {p0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 116
    :cond_22
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->setDomainAccountsControl(ILjava/util/List;)V

    .line 117
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 118
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->setData(ILjava/util/List;)V

    return-void
.end method

.method private getFilterType()I
    .registers 4

    .line 136
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    .line 137
    iget p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    .line 138
    sget-object v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getFilterType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return p0
.end method

.method private release()V
    .registers 3

    .line 122
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 123
    const-string v1, ""

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainList:Ljava/lang/String;

    const/4 v1, 0x3

    .line 124
    iput v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    .line 125
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setData(ILjava/util/List;)V
    .registers 4

    .line 129
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 130
    invoke-static {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainList:Ljava/lang/String;

    .line 131
    iput p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainAccountsControlFilterType:I

    .line 132
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private setDomainAccountsControl(ILjava/util/List;)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    .line 49
    iget-object v3, v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mContext:Landroid/content/Context;

    const-class v4, Landroid/accounts/AccountManager;

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/accounts/AccountManager;

    .line 50
    invoke-virtual {v3}, Landroid/accounts/AccountManager;->getAccounts()[Landroid/accounts/Account;

    move-result-object v10

    .line 51
    iget-object v4, v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    invoke-virtual {v4}, Lcom/motorola/server/enterprise/a11n/Authorizer;->getManagedProfileContext()Landroid/content/Context;

    move-result-object v11

    .line 52
    const-string v12, "verifyThinkShieldDomainControl remove account"

    const/4 v13, 0x0

    if-eqz v11, :cond_5c

    .line 53
    invoke-virtual {v11}, Landroid/content/Context;->getUserId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/accounts/AccountManager;->getAccountsAsUser(I)[Landroid/accounts/Account;

    move-result-object v14

    .line 54
    array-length v15, v14

    move v9, v13

    :goto_29
    if-ge v9, v15, :cond_5c

    aget-object v5, v14, v9

    .line 55
    invoke-virtual {v0, v5, v1, v2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyThinkShieldDomainControl(Landroid/accounts/Account;ILjava/util/List;)Z

    move-result v4

    if-nez v4, :cond_57

    .line 56
    sget-object v4, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v8, 0x0

    .line 57
    invoke-virtual {v11}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    move-result-object v16

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, v3

    move/from16 v17, v9

    move-object/from16 v9, v16

    invoke-virtual/range {v4 .. v9}, Landroid/accounts/AccountManager;->removeAccountAsUser(Landroid/accounts/Account;Landroid/app/Activity;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;Landroid/os/UserHandle;)Landroid/accounts/AccountManagerFuture;

    goto :goto_59

    :cond_57
    move/from16 v17, v9

    :goto_59
    add-int/lit8 v9, v17, 0x1

    goto :goto_29

    .line 61
    :cond_5c
    array-length v4, v10

    :goto_5d
    if-ge v13, v4, :cond_82

    aget-object v5, v10, v13

    .line 62
    invoke-virtual {v0, v5, v1, v2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyThinkShieldDomainControl(Landroid/accounts/Account;ILjava/util/List;)Z

    move-result v6

    if-nez v6, :cond_7f

    .line 63
    sget-object v6, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v6, 0x0

    .line 64
    invoke-virtual {v3, v5, v6, v6, v6}, Landroid/accounts/AccountManager;->removeAccount(Landroid/accounts/Account;Landroid/app/Activity;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;

    :cond_7f
    add-int/lit8 v13, v13, 0x1

    goto :goto_5d

    :cond_82
    return-void
.end method

.method private showToast()V
    .registers 4

    .line 184
    :try_start_0
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy$1;

    invoke-direct {v1, p0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy$1;-><init>(Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_29

    :catch_12
    move-exception p0

    .line 193
    sget-object v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_29
    return-void
.end method

.method private verifyAllowList(Landroid/accounts/Account;Ljava/util/List;Z)Z
    .registers 7

    .line 143
    iget-object p1, p1, Landroid/accounts/Account;->name:Ljava/lang/String;

    .line 144
    sget-object v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "verifyAllowList() -> Account: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 145
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_30

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 146
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 p0, 0x1

    return p0

    :cond_30
    if-eqz p3, :cond_35

    .line 157
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->showToast()V

    :cond_35
    const/4 p0, 0x0

    return p0
.end method

.method private verifyBlockList(Landroid/accounts/Account;Ljava/util/List;Z)Z
    .registers 7

    .line 163
    iget-object p1, p1, Landroid/accounts/Account;->name:Ljava/lang/String;

    .line 164
    sget-object v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "verifyBlockList() -> Account: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 166
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1c
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_35

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 167
    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    if-eqz p3, :cond_33

    .line 172
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->showToast()V

    :cond_33
    const/4 p0, 0x0

    return p0

    :cond_35
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public set(ILjava/util/List;)V
    .registers 6

    .line 70
    sget-object v0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->LOG_TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set() -> Filter type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "set() -> Domains to be added to the policy: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    invoke-static {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformListToString(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 71
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_3b

    .line 73
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_37

    goto :goto_3b

    .line 76
    :cond_37
    invoke-direct {p0, p1, p2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->enforce(ILjava/util/List;)V

    goto :goto_3e

    .line 74
    :cond_3b
    :goto_3b
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->release()V

    :goto_3e
    return-void
.end method

.method public verifyThinkShieldDomainControl(Landroid/accounts/Account;)Z
    .registers 6

    .line 81
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 82
    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mDomainList:Ljava/lang/String;

    invoke-static {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataHandle;->transformStringToList(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 84
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->getFilterType()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1c

    const/4 v3, 0x2

    if-eq v1, v3, :cond_17

    return v2

    .line 88
    :cond_17
    invoke-direct {p0, p1, v0, v2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyBlockList(Landroid/accounts/Account;Ljava/util/List;Z)Z

    move-result p0

    return p0

    .line 86
    :cond_1c
    invoke-direct {p0, p1, v0, v2}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyAllowList(Landroid/accounts/Account;Ljava/util/List;Z)Z

    move-result p0

    return p0
.end method

.method public verifyThinkShieldDomainControl(Landroid/accounts/Account;ILjava/util/List;)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p2, v1, :cond_d

    const/4 v2, 0x2

    if-eq p2, v2, :cond_8

    return v1

    .line 99
    :cond_8
    invoke-direct {p0, p1, p3, v0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyBlockList(Landroid/accounts/Account;Ljava/util/List;Z)Z

    move-result p0

    return p0

    .line 97
    :cond_d
    invoke-direct {p0, p1, p3, v0}, Lcom/motorola/server/enterprise/system/DomainAccountsControlPolicy;->verifyAllowList(Landroid/accounts/Account;Ljava/util/List;Z)Z

    move-result p0

    return p0
.end method
