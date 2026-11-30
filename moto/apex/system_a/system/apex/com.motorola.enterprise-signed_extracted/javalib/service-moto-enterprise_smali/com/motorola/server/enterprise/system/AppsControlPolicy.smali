.class public Lcom/motorola/server/enterprise/system/AppsControlPolicy;
.super Ljava/lang/Object;
.source "AppsControlPolicy.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "AppsControlPolicy"


# instance fields
.field private final mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/a11n/Authorizer;)V
    .registers 4

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mContext:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 35
    iput-object p3, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mAuthorizer:Lcom/motorola/server/enterprise/a11n/Authorizer;

    return-void
.end method

.method private enforceCacheControl(Landroid/os/Bundle;)V
    .registers 6

    .line 121
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 124
    const-string v1, "clear_cache_primary_block_list"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_32

    .line 125
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_32

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    .line 126
    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 127
    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    .line 128
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clearCachePrimaryBlockList updated: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->slogd(Ljava/lang/String;)V

    .line 132
    :cond_32
    const-string v2, "clear_cache_work_block_list"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5e

    .line 133
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5e

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    .line 134
    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e

    .line 135
    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    .line 136
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clearCacheWorkBlockList updated: "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->slogd(Ljava/lang/String;)V

    .line 139
    :cond_5e
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private enforceDataControl(Landroid/os/Bundle;)V
    .registers 6

    .line 99
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 102
    const-string v1, "clear_data_primary_block_list"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_32

    .line 103
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_32

    iget-object v2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    .line 104
    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_32

    .line 105
    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    .line 106
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "clearDataPrimaryBlockList updated: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->slogd(Ljava/lang/String;)V

    .line 110
    :cond_32
    const-string v1, "clear_data_work_block_list"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_5e

    .line 111
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5e

    iget-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    .line 112
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5e

    .line 113
    iput-object p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "clearDataWorkBlockList updated: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->slogd(Ljava/lang/String;)V

    .line 117
    :cond_5e
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private releaseCacheControl()V
    .registers 3

    .line 92
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 93
    const-string v1, ""

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    .line 94
    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    .line 95
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private releaseDataControl()V
    .registers 3

    .line 85
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    .line 86
    const-string v1, ""

    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    .line 87
    iput-object v1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    .line 88
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method

.method private static slogd(Ljava/lang/String;)V
    .registers 2

    .line 143
    sget-boolean v0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz v0, :cond_9

    .line 144
    sget-object v0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->TAG:Ljava/lang/String;

    invoke-static {v0, p0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public disallowCacheControl(Landroid/os/Bundle;)V
    .registers 2

    if-nez p1, :cond_6

    .line 58
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->releaseCacheControl()V

    goto :goto_9

    .line 60
    :cond_6
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->enforceCacheControl(Landroid/os/Bundle;)V

    :goto_9
    return-void
.end method

.method public disallowDataControl(Landroid/os/Bundle;)V
    .registers 2

    if-nez p1, :cond_6

    .line 40
    invoke-direct {p0}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->releaseDataControl()V

    goto :goto_9

    .line 42
    :cond_6
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->enforceDataControl(Landroid/os/Bundle;)V

    :goto_9
    return-void
.end method

.method public isClearCachePolicyEnabled()Z
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 76
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    :goto_20
    return p0
.end method

.method public isClearDataPolicyEnabled()Z
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {v0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object v0

    iget-object v0, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 81
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 p0, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 p0, 0x1

    :goto_20
    return p0
.end method

.method public isUserDisallowedToClearCache(Ljava/lang/String;I)Z
    .registers 4

    .line 65
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result v0

    if-ne p2, v0, :cond_15

    .line 66
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCacheWorkBlockList:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_15
    if-nez p2, :cond_24

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearCachePrimaryBlockList:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method public isUserDisallowedToClearData(Ljava/lang/String;I)Z
    .registers 4

    .line 47
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/motorola/server/enterprise/utils/UserUtils;->getManagedProfileUserId(Landroid/content/Context;)I

    move-result v0

    if-ne p2, v0, :cond_15

    .line 48
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataWorkBlockList:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_15
    if-nez p2, :cond_24

    .line 50
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/AppsControlPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p0

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mClearDataPrimaryBlockList:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method
