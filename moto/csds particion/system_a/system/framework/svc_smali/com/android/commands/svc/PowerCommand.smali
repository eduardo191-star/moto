.class public Lcom/android/commands/svc/PowerCommand;
.super Lcom/android/commands/svc/Svc$Command;
.source "PowerCommand.java"


# static fields
.field private static final FORCE_SUSPEND_DELAY_DEFAULT_MILLIS:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 31
    const-string v0, "power"

    invoke-direct {p0, v0}, Lcom/android/commands/svc/Svc$Command;-><init>(Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method private maybeLogRemoteException(Ljava/lang/String;)V
    .registers 2
    .param p1, "msg"    # Ljava/lang/String;

    .line 148
    return-void
.end method


# virtual methods
.method public longHelp()Ljava/lang/String;
    .registers 3

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/commands/svc/PowerCommand;->shortHelp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nusage: svc power stayon [true|false|usb|ac|wireless|dock]\n         Set the \'keep awake while plugged in\' setting.\n       svc power reboot [reason]\n         Perform a runtime shutdown and reboot device with specified reason.\n       svc power shutdown\n         Perform a runtime shutdown and power off the device.\n       svc power forcesuspend [t]\n         Force the system into suspend, ignoring all wakelocks.\n         t - Number of milliseconds to wait before issuing force-suspend.\n             Helps with devices that can\'t suspend while plugged in.\n             Defaults to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".\n             When using a delay, you must use the nohup shell modifier:\n             \'adb shell nohup svc power forcesuspend [time]\'\n         Use caution; this is dangerous. It puts the device to sleep\n         immediately without giving apps or the system an opportunity to\n         save their state.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public run([Ljava/lang/String;)V
    .registers 10
    .param p1, "args"    # [Ljava/lang/String;

    .line 61
    array-length v0, p1

    const/4 v1, 0x2

    if-lt v0, v1, :cond_13f

    .line 62
    nop

    .line 63
    const-string v0, "power"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 62
    invoke-static {v0}, Landroid/os/IPowerManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPowerManager;

    move-result-object v0

    .line 64
    .local v0, "pm":Landroid/os/IPowerManager;
    const-string v2, "stayon"

    const/4 v3, 0x1

    aget-object v4, p1, v3

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x3

    if-eqz v2, :cond_93

    array-length v2, p1

    if-ne v2, v4, :cond_93

    .line 66
    const-string v2, "true"

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b

    .line 67
    const/16 v1, 0xf

    .local v1, "val":I
    goto :goto_67

    .line 72
    .end local v1    # "val":I
    :cond_2b
    const-string v2, "false"

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    .line 73
    const/4 v1, 0x0

    .restart local v1    # "val":I
    goto :goto_67

    .line 74
    .end local v1    # "val":I
    :cond_37
    const-string v2, "usb"

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_43

    .line 75
    const/4 v1, 0x2

    .restart local v1    # "val":I
    goto :goto_67

    .line 76
    .end local v1    # "val":I
    :cond_43
    const-string v2, "ac"

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    .line 77
    const/4 v1, 0x1

    .restart local v1    # "val":I
    goto :goto_67

    .line 78
    .end local v1    # "val":I
    :cond_4f
    const-string v2, "wireless"

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5b

    .line 79
    const/4 v1, 0x4

    .restart local v1    # "val":I
    goto :goto_67

    .line 80
    .end local v1    # "val":I
    :cond_5b
    const-string v2, "dock"

    aget-object v1, p1, v1

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13f

    .line 81
    const/16 v1, 0x8

    .line 86
    .restart local v1    # "val":I
    :goto_67
    if-eqz v1, :cond_75

    .line 89
    :try_start_69
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    const-string v6, "PowerCommand"

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, v0

    invoke-interface/range {v2 .. v7}, Landroid/os/IPowerManager;->wakeUp(JILjava/lang/String;Ljava/lang/String;)V

    .line 92
    :cond_75
    invoke-interface {v0, v1}, Landroid/os/IPowerManager;->setStayOnSetting(I)V
    :try_end_78
    .catch Landroid/os/RemoteException; {:try_start_69 .. :try_end_78} :catch_79

    .line 96
    goto :goto_92

    .line 94
    :catch_79
    move-exception v2

    .line 95
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Faild to set setting: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 97
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_92
    return-void

    .line 98
    .end local v1    # "val":I
    :cond_93
    const-string v2, "reboot"

    aget-object v5, p1, v3

    invoke-virtual {v2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v5, 0x0

    if-eqz v2, :cond_ce

    .line 99
    const/4 v2, 0x0

    .line 100
    .local v2, "mode":Ljava/lang/String;
    array-length v6, p1

    if-ne v6, v4, :cond_a4

    .line 101
    aget-object v2, p1, v1

    .line 105
    :cond_a4
    :try_start_a4
    invoke-interface {v0, v5, v2, v3}, Landroid/os/IPowerManager;->reboot(ZLjava/lang/String;Z)V
    :try_end_a7
    .catch Landroid/os/RemoteException; {:try_start_a4 .. :try_end_a7} :catch_c6
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_a7} :catch_a8

    .line 110
    :goto_a7
    goto :goto_cd

    .line 108
    :catch_a8
    move-exception v1

    .line 109
    .local v1, "e":Ljava/lang/Exception;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to reboot: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_cd

    .line 106
    .end local v1    # "e":Ljava/lang/Exception;
    :catch_c6
    move-exception v1

    .line 107
    .local v1, "e":Landroid/os/RemoteException;
    const-string v3, "Failed to reboot."

    invoke-direct {p0, v3}, Lcom/android/commands/svc/PowerCommand;->maybeLogRemoteException(Ljava/lang/String;)V

    .end local v1    # "e":Landroid/os/RemoteException;
    goto :goto_a7

    .line 111
    :goto_cd
    return-void

    .line 112
    .end local v2    # "mode":Ljava/lang/String;
    :cond_ce
    const-string v2, "shutdown"

    aget-object v4, p1, v3

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e4

    .line 115
    const/4 v1, 0x0

    :try_start_d9
    invoke-interface {v0, v5, v1, v3}, Landroid/os/IPowerManager;->shutdown(ZLjava/lang/String;Z)V
    :try_end_dc
    .catch Landroid/os/RemoteException; {:try_start_d9 .. :try_end_dc} :catch_dd

    .line 118
    goto :goto_e3

    .line 116
    :catch_dd
    move-exception v1

    .line 117
    .restart local v1    # "e":Landroid/os/RemoteException;
    const-string v2, "Failed to shutdown."

    invoke-direct {p0, v2}, Lcom/android/commands/svc/PowerCommand;->maybeLogRemoteException(Ljava/lang/String;)V

    .line 119
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_e3
    return-void

    .line 120
    :cond_e4
    const-string v2, "forcesuspend"

    aget-object v3, p1, v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13f

    .line 121
    array-length v2, p1

    if-le v2, v1, :cond_f8

    .line 122
    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_f9

    :cond_f8
    nop

    :goto_f9
    move v1, v5

    .line 124
    .local v1, "delayMillis":I
    int-to-long v2, v1

    :try_start_fb
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    .line 125
    invoke-interface {v0}, Landroid/os/IPowerManager;->forceSuspend()Z

    move-result v2

    if-nez v2, :cond_13d

    .line 126
    sget-object v2, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v3, "Failed to force suspend."

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V
    :try_end_10b
    .catch Ljava/lang/InterruptedException; {:try_start_fb .. :try_end_10b} :catch_124
    .catch Landroid/os/RemoteException; {:try_start_fb .. :try_end_10b} :catch_10c

    goto :goto_13d

    .line 130
    :catch_10c
    move-exception v2

    .line 131
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed to force-suspend with exception: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/commands/svc/PowerCommand;->maybeLogRemoteException(Ljava/lang/String;)V

    goto :goto_13e

    .line 128
    .end local v2    # "e":Landroid/os/RemoteException;
    :catch_124
    move-exception v2

    .line 129
    .local v2, "e":Ljava/lang/InterruptedException;
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to force suspend: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 132
    .end local v2    # "e":Ljava/lang/InterruptedException;
    :cond_13d
    :goto_13d
    nop

    .line 133
    :goto_13e
    return-void

    .line 137
    .end local v0    # "pm":Landroid/os/IPowerManager;
    .end local v1    # "delayMillis":I
    :cond_13f
    sget-object v0, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {p0}, Lcom/android/commands/svc/PowerCommand;->longHelp()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 138
    return-void
.end method

.method public shortHelp()Ljava/lang/String;
    .registers 2

    .line 35
    const-string v0, "Control the power manager"

    return-object v0
.end method
