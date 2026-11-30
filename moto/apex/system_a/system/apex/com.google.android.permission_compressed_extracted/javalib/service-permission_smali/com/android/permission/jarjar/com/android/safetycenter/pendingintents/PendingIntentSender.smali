.class public abstract Lcom/android/permission/jarjar/com/android/safetycenter/pendingintents/PendingIntentSender;
.super Ljava/lang/Object;
.source "PendingIntentSender.java"


# direct methods
.method private static createActivityOptions(Landroid/app/PendingIntent;Ljava/lang/Integer;)Landroid/app/ActivityOptions;
    .registers 3

    .line 113
    invoke-virtual {p0}, Landroid/app/PendingIntent;->isActivity()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return-object v0

    :cond_8
    if-nez p1, :cond_11

    .line 116
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-nez p0, :cond_11

    return-object v0

    .line 119
    :cond_11
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p0

    if-eqz p1, :cond_1e

    .line 121
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/app/ActivityOptions;->setLaunchTaskId(I)V

    .line 123
    :cond_1e
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 124
    invoke-static {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/pendingintents/PendingIntentSender;->setBackgroundActivityStartModeAllowed(Landroid/app/ActivityOptions;)V

    :cond_27
    return-object p0
.end method

.method private static send(Landroid/app/PendingIntent;Landroid/app/ActivityOptions;)V
    .registers 10

    if-nez p1, :cond_6

    .line 62
    invoke-virtual {p0}, Landroid/app/PendingIntent;->send()V

    return-void

    :cond_6
    const/4 v6, 0x0

    .line 72
    invoke-virtual {p1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v7

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    .line 65
    invoke-virtual/range {v0 .. v7}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;Ljava/lang/String;Landroid/os/Bundle;)V

    return-void
.end method

.method private static setBackgroundActivityStartModeAllowed(Landroid/app/ActivityOptions;)V
    .registers 2

    const/4 v0, 0x1

    .line 131
    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    return-void
.end method

.method private static trySend(Landroid/app/PendingIntent;Landroid/app/ActivityOptions;)Z
    .registers 5

    .line 96
    :try_start_0
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/pendingintents/PendingIntentSender;->send(Landroid/app/PendingIntent;Landroid/app/ActivityOptions;)V
    :try_end_3
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_3} :catch_5

    const/4 p0, 0x1

    return p0

    :catch_5
    move-exception v0

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Couldn\'t send PendingIntent: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " with ActivityOptions:"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "PendingIntentSender"

    invoke-static {p1, p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method public static trySend(Landroid/app/PendingIntent;Ljava/lang/Integer;)Z
    .registers 2

    .line 90
    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/pendingintents/PendingIntentSender;->createActivityOptions(Landroid/app/PendingIntent;Ljava/lang/Integer;)Landroid/app/ActivityOptions;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/permission/jarjar/com/android/safetycenter/pendingintents/PendingIntentSender;->trySend(Landroid/app/PendingIntent;Landroid/app/ActivityOptions;)Z

    move-result p0

    return p0
.end method
