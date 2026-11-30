.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;
.super Ljava/lang/Object;
.source "AmapiDevicePolicyImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DevicePolicy;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "AmapiDevicePolicyImpl"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;)V
    .registers 3

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->mContext:Landroid/content/Context;

    .line 23
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method


# virtual methods
.method public isMaxTimeToScreenLockEnabled()Z
    .registers 9

    .line 29
    iget-object v0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->mContext:Landroid/content/Context;

    const-string v1, "device_policy"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    .line 32
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    .line 34
    :try_start_11
    invoke-virtual {v0, v3}, Landroid/app/admin/DevicePolicyManager;->getMaximumTimeToLock(Landroid/content/ComponentName;)J

    move-result-wide v6
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_15} :catch_1b
    .catchall {:try_start_11 .. :try_end_15} :catchall_19

    .line 39
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_29

    :catchall_19
    move-exception p0

    goto :goto_49

    :catch_1b
    move-exception v0

    .line 36
    :try_start_1c
    const-string v3, "Error during method isMaxTimeToScreenLockEnabled"

    .line 37
    iget-object v6, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v7, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->LOG_TAG:Ljava/lang/String;

    invoke-interface {v6, v7, v3, v0}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_25
    .catchall {:try_start_1c .. :try_end_25} :catchall_19

    .line 39
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    move-wide v6, v4

    :goto_29
    cmp-long v0, v6, v4

    if-eqz v0, :cond_2f

    const/4 v0, 0x1

    goto :goto_30

    :cond_2f
    const/4 v0, 0x0

    .line 43
    :goto_30
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v1, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/AmapiDevicePolicyImpl;->LOG_TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "maxTimeToScreenLockPolicyState: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1, v2}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    .line 39
    :goto_49
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 40
    throw p0
.end method
