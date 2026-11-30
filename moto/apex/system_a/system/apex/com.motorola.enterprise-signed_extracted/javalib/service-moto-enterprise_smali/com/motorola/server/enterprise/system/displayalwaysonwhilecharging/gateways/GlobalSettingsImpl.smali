.class public Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;
.super Ljava/lang/Object;
.source "GlobalSettingsImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/domain/interfaces/DeviceSettings;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "GlobalSettingsImpl"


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

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p1, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;->mContext:Landroid/content/Context;

    .line 25
    iput-object p2, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    return-void
.end method

.method private convertPolicyStateToSettingValue(Z)I
    .registers 2

    .line 0
    if-eqz p1, :cond_5

    const/16 p0, 0xf

    goto :goto_6

    :cond_5
    const/4 p0, 0x0

    :goto_6
    return p0
.end method


# virtual methods
.method public setDisplayAlwaysOnState(Z)V
    .registers 7

    .line 30
    invoke-direct {p0, p1}, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;->convertPolicyStateToSettingValue(Z)I

    move-result p1

    .line 32
    const-string v0, "stay_on_while_plugged_in"

    .line 34
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 36
    :try_start_a
    iget-object v3, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v0, p1}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_13} :catch_19
    .catchall {:try_start_a .. :try_end_13} :catchall_17

    .line 43
    :goto_13
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_38

    :catchall_17
    move-exception p0

    goto :goto_39

    :catch_19
    move-exception p1

    .line 39
    :try_start_1a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error setting "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " property."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 41
    iget-object p0, p0, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;->mLogger:Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;

    sget-object v3, Lcom/motorola/server/enterprise/system/displayalwaysonwhilecharging/gateways/GlobalSettingsImpl;->LOG_TAG:Ljava/lang/String;

    invoke-interface {p0, v3, v0, p1}, Lcom/motorola/server/enterprise/common/domain/interfaces/Logger;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_37
    .catchall {:try_start_1a .. :try_end_37} :catchall_17

    goto :goto_13

    :goto_38
    return-void

    .line 43
    :goto_39
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 44
    throw p0
.end method
