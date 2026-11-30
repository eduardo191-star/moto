.class Lcom/journey/system/SystemLagEvent$H;
.super Landroid/os/Handler;
.source "SystemLagEvent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/journey/system/SystemLagEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "H"
.end annotation


# static fields
.field public static final blacklist MSG_DUMP_SCALING_LOAD:I = 0x64


# instance fields
.field blacklist mLastDumpCpuTime:J


# direct methods
.method public constructor blacklist <init>(Landroid/os/Looper;)V
    .registers 4
    .param p1, "looper"    # Landroid/os/Looper;

    .line 69
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 66
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/journey/system/SystemLagEvent$H;->mLastDumpCpuTime:J

    .line 70
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 26
    .param p1, "msg"    # Landroid/os/Message;

    .line 74
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v2, Landroid/os/Message;->what:I

    const-string v3, "SystemLagEvent"

    packed-switch v0, :pswitch_data_130

    .line 123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unknow message: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v4, v2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_12e

    .line 76
    :pswitch_25
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 77
    .local v4, "now":J
    const-wide/16 v6, 0x7530

    .line 80
    .local v6, "limit":J
    iget-wide v8, v1, Lcom/journey/system/SystemLagEvent$H;->mLastDumpCpuTime:J

    sub-long v10, v4, v6

    cmp-long v0, v8, v10

    if-lez v0, :cond_3d

    iget-wide v8, v1, Lcom/journey/system/SystemLagEvent$H;->mLastDumpCpuTime:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-eqz v0, :cond_3d

    .line 81
    goto/16 :goto_12e

    .line 83
    :cond_3d
    iput-wide v4, v1, Lcom/journey/system/SystemLagEvent$H;->mLastDumpCpuTime:J

    .line 84
    sget v0, Lcom/journey/system/SystemLagEvent;->mSlowCount:I

    const/4 v8, 0x1

    add-int/2addr v0, v8

    sput v0, Lcom/journey/system/SystemLagEvent;->mSlowCount:I

    .line 87
    :try_start_45
    sget-object v0, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_47} :catch_114

    if-nez v0, :cond_5b

    .line 88
    :try_start_49
    new-instance v0, Lcom/android/internal/os/ProcessCpuTracker;

    invoke-direct {v0, v8}, Lcom/android/internal/os/ProcessCpuTracker;-><init>(Z)V

    sput-object v0, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    .line 89
    sget-object v0, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->init()V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_55} :catch_56

    goto :goto_60

    .line 99
    :catch_56
    move-exception v0

    move-wide/from16 v19, v4

    goto/16 :goto_117

    .line 91
    :cond_5b
    :try_start_5b
    sget-object v0, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->update()V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_60} :catch_114

    .line 94
    :goto_60
    const-wide/16 v8, 0x3e8

    :try_start_62
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_65
    .catch Ljava/lang/InterruptedException; {:try_start_62 .. :try_end_65} :catch_66
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_65} :catch_56

    .line 96
    goto :goto_67

    .line 95
    :catch_66
    move-exception v0

    .line 97
    :goto_67
    :try_start_67
    sget-object v0, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v0}, Lcom/android/internal/os/ProcessCpuTracker;->update()V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_67 .. :try_end_6c} :catch_114

    .line 102
    nop

    .line 104
    invoke-virtual/range {p1 .. p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    .line 106
    .local v0, "bundle":Landroid/os/Bundle;
    const-string v3, "reason"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 107
    .local v3, "reason":Ljava/lang/String;
    const-string v8, "skippedFrames"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v14

    .line 108
    .local v14, "skippedFrames":I
    const-string v8, "type"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 109
    .local v15, "type":Ljava/lang/String;
    const-string v8, "timeout"

    invoke-virtual {v0, v8}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v16

    .line 111
    .local v16, "timeout":J
    sget-object v8, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v8}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentLoad()Ljava/lang/String;

    move-result-object v12

    .line 112
    .local v12, "currentLoad":Ljava/lang/String;
    sget-object v8, Lcom/journey/system/SystemLagEvent;->mProcessCpuTracker:Lcom/android/internal/os/ProcessCpuTracker;

    invoke-virtual {v8, v4, v5}, Lcom/android/internal/os/ProcessCpuTracker;->printCurrentState(J)Ljava/lang/String;

    move-result-object v13

    .line 113
    .local v13, "CurrentState":Ljava/lang/String;
    invoke-static {}, Lcom/journey/system/SystemLagEvent;->pirntCpuInfo()Ljava/lang/String;

    move-result-object v11

    .line 114
    .local v11, "CPUInfo":Ljava/lang/String;
    invoke-static {}, Lcom/journey/system/SystemLagEvent;->getMemoryInfo()Ljava/lang/String;

    move-result-object v10

    .line 115
    .local v10, "meminfo":Ljava/lang/String;
    sget-object v8, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    if-eqz v8, :cond_108

    .line 116
    sget-object v8, Lcom/journey/system/SystemLagEvent;->mContext:Landroid/content/Context;

    const-string v9, "dropbox"

    invoke-virtual {v8, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Landroid/os/DropBoxManager;

    .line 117
    .local v9, "dropbox":Landroid/os/DropBoxManager;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v0

    .end local v0    # "bundle":Landroid/os/Bundle;
    .local v18, "bundle":Landroid/os/Bundle;
    const-string v0, "SLOW_DUMPSYS_CPU_AND_MEM"

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v19, v4

    .end local v4    # "now":J
    .local v19, "now":J
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    .local v0, "tag":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n \n \n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v0, v4}, Landroid/os/DropBoxManager;->addText(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v4, v9

    .end local v9    # "dropbox":Landroid/os/DropBoxManager;
    .local v4, "dropbox":Landroid/os/DropBoxManager;
    move-object v9, v3

    move-object v5, v10

    .end local v10    # "meminfo":Ljava/lang/String;
    .local v5, "meminfo":Ljava/lang/String;
    move v10, v14

    move-object/from16 v21, v11

    .end local v11    # "CPUInfo":Ljava/lang/String;
    .local v21, "CPUInfo":Ljava/lang/String;
    move-object v11, v15

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    .end local v12    # "currentLoad":Ljava/lang/String;
    .end local v13    # "CurrentState":Ljava/lang/String;
    .local v22, "currentLoad":Ljava/lang/String;
    .local v23, "CurrentState":Ljava/lang/String;
    move-wide/from16 v12, v16

    invoke-static/range {v8 .. v13}, Lcom/journey/system/SystemLagEvent;->dataSmartEvent(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;J)V

    .line 120
    .end local v0    # "tag":Ljava/lang/String;
    .end local v4    # "dropbox":Landroid/os/DropBoxManager;
    goto :goto_12e

    .line 115
    .end local v5    # "meminfo":Ljava/lang/String;
    .end local v18    # "bundle":Landroid/os/Bundle;
    .end local v19    # "now":J
    .end local v21    # "CPUInfo":Ljava/lang/String;
    .end local v22    # "currentLoad":Ljava/lang/String;
    .end local v23    # "CurrentState":Ljava/lang/String;
    .local v0, "bundle":Landroid/os/Bundle;
    .local v4, "now":J
    .restart local v10    # "meminfo":Ljava/lang/String;
    .restart local v11    # "CPUInfo":Ljava/lang/String;
    .restart local v12    # "currentLoad":Ljava/lang/String;
    .restart local v13    # "CurrentState":Ljava/lang/String;
    :cond_108
    move-object/from16 v18, v0

    move-wide/from16 v19, v4

    move-object v5, v10

    move-object/from16 v21, v11

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v4    # "now":J
    .end local v10    # "meminfo":Ljava/lang/String;
    .end local v11    # "CPUInfo":Ljava/lang/String;
    .end local v12    # "currentLoad":Ljava/lang/String;
    .end local v13    # "CurrentState":Ljava/lang/String;
    .restart local v5    # "meminfo":Ljava/lang/String;
    .restart local v18    # "bundle":Landroid/os/Bundle;
    .restart local v19    # "now":J
    .restart local v21    # "CPUInfo":Ljava/lang/String;
    .restart local v22    # "currentLoad":Ljava/lang/String;
    .restart local v23    # "CurrentState":Ljava/lang/String;
    goto :goto_12e

    .line 99
    .end local v3    # "reason":Ljava/lang/String;
    .end local v5    # "meminfo":Ljava/lang/String;
    .end local v14    # "skippedFrames":I
    .end local v15    # "type":Ljava/lang/String;
    .end local v16    # "timeout":J
    .end local v18    # "bundle":Landroid/os/Bundle;
    .end local v19    # "now":J
    .end local v21    # "CPUInfo":Ljava/lang/String;
    .end local v22    # "currentLoad":Ljava/lang/String;
    .end local v23    # "CurrentState":Ljava/lang/String;
    .restart local v4    # "now":J
    :catch_114
    move-exception v0

    move-wide/from16 v19, v4

    .line 100
    .end local v4    # "now":J
    .local v0, "e":Ljava/lang/Exception;
    .restart local v19    # "now":J
    :goto_117
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mProcessCpuTracker.update failed with "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 101
    nop

    .line 126
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v6    # "limit":J
    .end local v19    # "now":J
    :goto_12e
    return-void

    nop

    :pswitch_data_130
    .packed-switch 0x64
        :pswitch_25
    .end packed-switch
.end method
