.class public Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;
.super Ljava/lang/Object;
.source "MtkLoggerHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "MtkLoggerHelper"

.field private static isEnableMtkLogger:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 14
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->isEnableMtkLogger:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static notifyMtkLogger(Landroid/content/Context;Z)V
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "enable"    # Z

    .line 17
    const-string v0, "vendor.mdlogger.Running"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 18
    .local v0, "loggerRunning":Z
    if-eqz p1, :cond_19

    if-nez v0, :cond_18

    invoke-static {}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->isScreenOff()Z

    move-result v1

    if-nez v1, :cond_19

    .line 20
    :cond_18
    return-void

    .line 21
    :cond_19
    sget-boolean v1, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->isEnableMtkLogger:Z

    if-nez v1, :cond_20

    if-nez p1, :cond_20

    .line 23
    return-void

    .line 26
    :cond_20
    if-eqz p1, :cond_25

    const-string v1, "start"

    goto :goto_27

    :cond_25
    const-string v1, "stop"

    .line 27
    .local v1, "cmd":Ljava/lang/String;
    :goto_27
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.debug.loggerui.ADB_CMD"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 28
    .local v2, "intent":Landroid/content/Intent;
    const-string v3, "cmd_name"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 29
    const-string v3, "cmd_target"

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 30
    const-string v3, "com.debug.loggerui/.framework.LogReceiver"

    invoke-static {v3}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 31
    new-instance v3, Landroid/os/UserHandle;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/os/UserHandle;-><init>(I)V

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 32
    sput-boolean p1, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->isEnableMtkLogger:Z

    .line 33
    return-void
.end method

.method public static screenStatusChanged(Landroid/content/Context;)V
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 36
    invoke-static {}, Lcom/mediatek/mbrainlocalservice/screen/ScreenHelper;->isScreenOff()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 37
    .local v0, "isDisableMtkLogger":Z
    invoke-static {p0, v0}, Lcom/mediatek/mbrainlocalservice/helper/MtkLoggerHelper;->notifyMtkLogger(Landroid/content/Context;Z)V

    .line 38
    return-void
.end method
