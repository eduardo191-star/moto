.class abstract Lcom/motorola/server/enterprise/connectivity/simslotcontrol/common/gateways/DeviceInfoAdapter;
.super Ljava/lang/Object;
.source "DeviceInfoAdapter.java"


# direct methods
.method static isDeleteSubscriptionPropSetToCanDelete()Z
    .registers 3

    .line 22
    const-string v0, "persist.sys.enterprise.delete_subscription"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_b

    move v1, v2

    :cond_b
    return v1
.end method
