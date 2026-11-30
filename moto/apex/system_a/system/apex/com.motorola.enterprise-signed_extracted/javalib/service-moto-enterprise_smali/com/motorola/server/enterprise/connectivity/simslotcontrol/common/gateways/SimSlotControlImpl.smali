.class public Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;
.super Ljava/lang/Object;
.source "SimSlotControlImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/interfaces/SimSlotControl;


# static fields
.field private static final TAG:Ljava/lang/String; = "SimSlotControlImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mTelephonyManager:Landroid/telephony/TelephonyManager;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mContext:Landroid/content/Context;

    .line 35
    invoke-static {p1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getTelephonyManager(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object p1

    iput-object p1, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-void
.end method


# virtual methods
.method public deleteSubscription(Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;)V
    .registers 5

    .line 117
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v0, :cond_28

    invoke-static {}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/DeviceInfoAdapter;->isDeleteSubscriptionPropSetToCanDelete()Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_28

    .line 124
    :cond_b
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/euicc/EuiccManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/euicc/EuiccManager;

    .line 126
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 127
    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;->getSubscriptionId()I

    move-result v2

    invoke-virtual {p1}, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/domain/model/DeleteSubscriptionInfo;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    invoke-virtual {p0, v2, p1}, Landroid/telephony/euicc/EuiccManager;->deleteSubscription(ILandroid/app/PendingIntent;)V

    .line 128
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    .line 118
    :cond_28
    :goto_28
    sget-object p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->TAG:Ljava/lang/String;

    const-string p1, "Cannot delete subscription. On user-debug or eng build set property to be able to delete subscription: adb shell setprop persist.sys.enterprise.delete_subscription 1"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public disableSlot(I)V
    .registers 5

    .line 75
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 77
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Landroid/telephony/TelephonyManager;->setSimPowerStateForSlot(II)V

    .line 79
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public enableSlot(I)V
    .registers 5

    .line 66
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 68
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Landroid/telephony/TelephonyManager;->setSimPowerStateForSlot(II)V

    .line 70
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void
.end method

.method public getIccId(I)Ljava/lang/String;
    .registers 4

    .line 84
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 86
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mContext:Landroid/content/Context;

    invoke-static {p0, p1}, Lcom/motorola/server/enterprise/utils/TelephonyUtils;->getIccId(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    .line 88
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-object p0
.end method

.method public getSlotsIds()Ljava/util/List;
    .registers 4

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 42
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p0

    const/4 v1, 0x0

    :goto_c
    if-ge v1, p0, :cond_18

    .line 45
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_18
    return-object v0
.end method

.method public isEsimSlot(I)Z
    .registers 8

    .line 95
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    .line 97
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->getUiccSlotsInfo()[Landroid/telephony/UiccSlotInfo;

    move-result-object p0

    .line 99
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_11
    if-ge v2, v0, :cond_37

    aget-object v3, p0, v2

    .line 100
    invoke-virtual {v3}, Landroid/telephony/UiccSlotInfo;->getPorts()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_34

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/telephony/UiccPortInfo;

    .line 101
    invoke-virtual {v5}, Landroid/telephony/UiccPortInfo;->getLogicalSlotIndex()I

    move-result v5

    if-ne v5, p1, :cond_1d

    .line 102
    invoke-virtual {v3}, Landroid/telephony/UiccSlotInfo;->getIsEuicc()Z

    move-result p0

    return p0

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_37
    return v1
.end method

.method public isMultiSim()Z
    .registers 6

    .line 53
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 55
    iget-object v2, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->isMultiSimEnabled()Z

    move-result v2

    .line 56
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 57
    invoke-virtual {p0}, Landroid/telephony/TelephonyManager;->isMultiSimSupported()I

    move-result p0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez p0, :cond_16

    move p0, v4

    goto :goto_17

    :cond_16
    move p0, v3

    .line 59
    :goto_17
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz v2, :cond_1f

    if-eqz p0, :cond_1f

    move v3, v4

    :cond_1f
    return v3
.end method

.method public isSubscriptionActive(I)Z
    .registers 3

    .line 111
    iget-object p0, p0, Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/SimSlotControlImpl;->mContext:Landroid/content/Context;

    const-class v0, Landroid/telephony/SubscriptionManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/SubscriptionManager;

    .line 112
    invoke-virtual {p0, p1}, Landroid/telephony/SubscriptionManager;->isActiveSubscriptionId(I)Z

    move-result p0

    return p0
.end method
