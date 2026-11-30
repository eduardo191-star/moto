.class public Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;
.super Ljava/lang/Object;
.source "QuickSettingsPolicy.java"


# static fields
.field public static final LOG_TAG:Ljava/lang/String; = "QuickSettingsPolicy"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

.field private final mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;)V
    .registers 3

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mContext:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 39
    invoke-virtual {p2}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->getUserData()Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    return-void
.end method

.method private slogd(Ljava/lang/String;)V
    .registers 2

    .line 112
    sget-boolean p0, Lcom/motorola/server/enterprise/MotoDevicePolicyManagerService;->DEBUG_LOG:Z

    if-eqz p0, :cond_9

    .line 113
    sget-object p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->LOG_TAG:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    return-void
.end method


# virtual methods
.method public applyQuickSettingsTilesPolicy(Ljava/util/List;)V
    .registers 4

    .line 99
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->getQuickSettingsTilesListToBeHidden()Ljava/util/List;

    move-result-object v0

    .line 100
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->getQuickSettingsTilesListToBeShown()Ljava/util/List;

    move-result-object p0

    .line 102
    invoke-interface {p1, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 104
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 105
    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    const/4 v1, 0x0

    .line 106
    invoke-interface {p1, v1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_f

    :cond_26
    return-void
.end method

.method public getQuickSettingsTilesListToBeHidden()Ljava/util/List;
    .registers 3

    .line 75
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getQuickSettingsTilesListToBeHidden: value -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeHidden:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->slogd(Ljava/lang/String;)V

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeHidden:Ljava/lang/String;

    const-string v1, ","

    .line 79
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    .line 82
    :cond_32
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public getQuickSettingsTilesListToBeShown()Ljava/util/List;
    .registers 3

    .line 87
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 88
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getQuickSettingsTilesListToBeShown: value -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeShown:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->slogd(Ljava/lang/String;)V

    .line 90
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-object p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeShown:Ljava/lang/String;

    const-string v1, ","

    .line 91
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    .line 94
    :cond_32
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public isOldAndNewValuesSame(ZLjava/util/List;Ljava/util/List;Z)Z
    .registers 8

    .line 121
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->getQuickSettingsTilesListToBeShown()Ljava/util/List;

    move-result-object v0

    .line 122
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->getQuickSettingsTilesListToBeHidden()Ljava/util/List;

    move-result-object v1

    .line 124
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result v2

    if-eqz v2, :cond_22

    if-eqz p1, :cond_22

    .line 125
    invoke-virtual {v0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_22

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_22

    iget-object p2, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p2, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    if-eq p2, p4, :cond_2a

    .line 127
    :cond_22
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result p0

    if-nez p0, :cond_2c

    if-nez p1, :cond_2c

    :cond_2a
    const/4 p0, 0x1

    goto :goto_2d

    :cond_2c
    const/4 p0, 0x0

    :goto_2d
    return p0
.end method

.method public isQuickSettingsAllowUserEditEnabled()Z
    .registers 3

    .line 65
    invoke-virtual {p0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->isQuickSettingsTilesPolicyEnabled()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getQuickSettingsAllowUserEditState: value -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->slogd(Ljava/lang/String;)V

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    return p0

    :cond_23
    const/4 p0, 0x0

    return p0
.end method

.method public isQuickSettingsTilesPolicyEnabled()Z
    .registers 3

    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isQuickSettingsTilesEnabled: value -> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean v1, v1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->slogd(Ljava/lang/String;)V

    .line 61
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iget-boolean p0, p0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    return p0
.end method

.method public sendTilesStateChangedBroadcast()V
    .registers 4

    .line 131
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 132
    const-string v1, "com.motorola.enterprise.action.TKS_TILES_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 133
    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mContext:Landroid/content/Context;

    const-string v2, "com.motorola.permission.READ_MOTODPMS_PROVIDER"

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    .line 134
    invoke-static {}, Lcom/motorola/server/enterprise/singleton/EnterpriseSingletons;->getEnterprisePolicyChangeNotifier()Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;

    move-result-object v0

    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mContext:Landroid/content/Context;

    invoke-interface {v0, p0}, Lcom/motorola/server/enterprise/policychangenotifier/EnterprisePolicyChangeNotifier;->notifyWithPrivilege(Landroid/content/Context;)V

    return-void
.end method

.method public setQuickSettingsTilesPolicy(ZLjava/util/List;Ljava/util/List;Z)V
    .registers 7

    .line 46
    sget-object v0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->LOG_TAG:Ljava/lang/String;

    const-string v1, "setQuickSettingsTilesPolicy"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput-boolean p1, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesState:Z

    .line 48
    const-string p1, ","

    if-eqz p2, :cond_15

    .line 49
    invoke-static {p1, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeHidden:Ljava/lang/String;

    :cond_15
    if-eqz p3, :cond_1f

    .line 52
    iget-object p2, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    invoke-static {p1, p3}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsTilesToBeShown:Ljava/lang/String;

    .line 54
    :cond_1f
    iget-object p1, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mUserData:Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;

    iput-boolean p4, p1, Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;->mQuickSettingsAllowUserEditState:Z

    .line 56
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/QuickSettingsPolicy;->mMotoDevicePolicyDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    invoke-virtual {p0, p1}, Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;->saveSettings(Lcom/motorola/server/enterprise/data/MotoDevicePolicyData;)V

    return-void
.end method
