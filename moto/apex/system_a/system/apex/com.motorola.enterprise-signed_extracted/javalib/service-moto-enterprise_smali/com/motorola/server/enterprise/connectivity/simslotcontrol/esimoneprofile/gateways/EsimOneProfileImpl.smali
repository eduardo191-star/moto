.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;
.super Ljava/lang/Object;
.source "EsimOneProfileImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/domain/interfaces/EsimOneProfile;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->mContext:Landroid/content/Context;

    .line 35
    iput-object p2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    return-void
.end method

.method private createCallbackIntent()Landroid/app/PendingIntent;
    .registers 7

    .line 109
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 112
    :try_start_4
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.motorola.enterprise.ESIM_PROFILE_DELETED"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 113
    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "com.motorola.enterprise.adapter.service"

    const-string v5, "com.motorola.enterprise.adapter.service.enterprise.receivers.EsimProfileDeletedReceiver"

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 116
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->mContext:Landroid/content/Context;

    const/4 v3, 0x0

    const/high16 v4, 0xc000000

    invoke-static {p0, v3, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0
    :try_end_20
    .catchall {:try_start_4 .. :try_end_20} :catchall_24

    .line 120
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0

    :catchall_24
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 121
    throw p0
.end method

.method private getEsimProfilesToBeDeleted()Ljava/util/List;
    .registers 8

    .line 59
    iget-object v0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->mContext:Landroid/content/Context;

    const-class v1, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionManager;

    .line 60
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getAvailableSubscriptionInfoList()Ljava/util/List;

    move-result-object v0

    .line 62
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 66
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    move-object v3, v2

    :cond_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/SubscriptionInfo;

    .line 67
    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->isEmbedded()Z

    move-result v5

    if-eqz v5, :cond_19

    .line 68
    iget-object v5, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    invoke-interface {v5, v6}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->isSubscriptionActive(I)Z

    move-result v5

    if-eqz v5, :cond_4d

    if-nez v2, :cond_3a

    goto :goto_47

    .line 71
    :cond_3a
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v5

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    if-ge v5, v6, :cond_49

    .line 72
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_47
    move-object v2, v4

    goto :goto_19

    .line 75
    :cond_49
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_4d
    if-nez v3, :cond_50

    goto :goto_5d

    .line 80
    :cond_50
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v5

    invoke-virtual {v4}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v6

    if-ge v5, v6, :cond_5f

    .line 81
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_5d
    move-object v3, v4

    goto :goto_19

    .line 84
    :cond_5f
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_63
    if-eqz v2, :cond_80

    .line 91
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MaxProfileActiveId:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logd(Ljava/lang/String;)V

    .line 92
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_80
    if-eqz v3, :cond_9a

    .line 96
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "MaxProfileNotActiveId:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 96
    invoke-static {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logd(Ljava/lang/String;)V

    :cond_9a
    return-object v1
.end method


# virtual methods
.method public deleteEsimProfilesExceptPrimaryOne()V
    .registers 6

    .line 40
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->getEsimProfilesToBeDeleted()Ljava/util/List;

    move-result-object v0

    .line 41
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/SubscriptionInfo;

    if-eqz v1, :cond_8

    .line 43
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v2

    .line 44
    invoke-virtual {v1}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v1

    .line 46
    const-string v3, "Profile deletion started"

    invoke-static {v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logi(Ljava/lang/String;)V

    .line 47
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SubId => "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logd(Ljava/lang/String;)V

    .line 48
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DisplayName => "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/util/EsimOneProfileLogger;->logd(Ljava/lang/String;)V

    .line 50
    new-instance v1, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;

    .line 51
    invoke-direct {p0}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->createCallbackIntent()Landroid/app/PendingIntent;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;-><init>(ILandroid/app/PendingIntent;)V

    .line 53
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/esimoneprofile/gateways/EsimOneProfileImpl;->mSimSlotControl:Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;

    invoke-interface {v2, v1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;->deleteSubscription(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;)V

    goto :goto_8

    :cond_5a
    return-void
.end method
