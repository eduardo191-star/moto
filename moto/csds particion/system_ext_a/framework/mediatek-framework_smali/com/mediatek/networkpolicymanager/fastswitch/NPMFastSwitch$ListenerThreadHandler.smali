.class final Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;
.super Landroid/os/Handler;
.source "NPMFastSwitch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ListenerThreadHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 386
    iput-object p1, p0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    .line 387
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 388
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 19
    .param p1, "msg"    # Landroid/os/Message;

    .line 392
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;

    .line 393
    .local v3, "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    new-instance v0, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;

    invoke-direct {v0, v3}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;-><init>(Ljava/lang/Object;)V

    move-object v4, v0

    .line 394
    .local v4, "newreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    iget v0, v2, Landroid/os/Message;->what:I

    sparse-switch v0, :sswitch_data_1d2

    .line 485
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[FastSwitch]: subact:"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v5, v2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " receive nothing from report"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    goto/16 :goto_1cb

    .line 410
    :sswitch_34
    iget v0, v2, Landroid/os/Message;->arg2:I

    add-int/lit8 v0, v0, -0x3

    int-to-long v5, v0

    .line 411
    .local v5, "timeoutInMs":J
    iget-object v0, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$fgetmGeneralReportCallbackLock(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7

    .line 412
    :try_start_40
    iget-object v0, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    iget v8, v2, Landroid/os/Message;->what:I

    iget v9, v2, Landroid/os/Message;->arg1:I

    iget v10, v2, Landroid/os/Message;->arg2:I

    invoke-virtual {v1, v8, v9, v10, v4}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$fputmGeneralReportCallback(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Landroid/os/Message;)V

    .line 413
    monitor-exit v7
    :try_end_50
    .catchall {:try_start_40 .. :try_end_50} :catchall_1c8

    .line 415
    monitor-enter v4

    .line 416
    :try_start_51
    iget v0, v2, Landroid/os/Message;->arg2:I

    if-ltz v0, :cond_81

    .line 418
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    .line 420
    .local v7, "now":J
    const-wide/16 v9, 0x2

    cmp-long v0, v5, v9

    if-gtz v0, :cond_60

    goto :goto_61

    :cond_60
    move-wide v9, v5

    :goto_61
    add-long/2addr v9, v7

    .line 421
    .local v9, "deadline":J
    :goto_62
    iget v0, v4, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I
    :try_end_64
    .catchall {:try_start_51 .. :try_end_64} :catchall_1c5

    if-nez v0, :cond_80

    cmp-long v0, v7, v9

    if-gez v0, :cond_80

    .line 423
    sub-long v11, v9, v7

    :try_start_6c
    invoke-virtual {v4, v11, v12}, Ljava/lang/Object;->wait(J)V
    :try_end_6f
    .catch Ljava/lang/InterruptedException; {:try_start_6c .. :try_end_6f} :catch_7e
    .catchall {:try_start_6c .. :try_end_6f} :catchall_75

    .line 427
    :goto_6f
    :try_start_6f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    move-wide v7, v11

    .line 428
    goto :goto_62

    .line 427
    :catchall_75
    move-exception v0

    move-object v11, v0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v12

    move-wide v7, v12

    .line 428
    nop

    .end local v3    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v4    # "newreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .end local v5    # "timeoutInMs":J
    .end local p0    # "this":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;
    .end local p1    # "msg":Landroid/os/Message;
    throw v11

    .line 424
    .restart local v3    # "request":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .restart local v4    # "newreq":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;
    .restart local v5    # "timeoutInMs":J
    .restart local p0    # "this":Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;
    .restart local p1    # "msg":Landroid/os/Message;
    :catch_7e
    move-exception v0

    goto :goto_6f

    .line 430
    .end local v7    # "now":J
    .end local v9    # "deadline":J
    :cond_80
    goto :goto_8b

    .line 432
    :cond_81
    :goto_81
    iget v0, v4, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I
    :try_end_83
    .catchall {:try_start_6f .. :try_end_83} :catchall_1c5

    if-nez v0, :cond_8b

    .line 434
    :try_start_85
    invoke-virtual {v4}, Ljava/lang/Object;->wait()V
    :try_end_88
    .catch Ljava/lang/InterruptedException; {:try_start_85 .. :try_end_88} :catch_89
    .catchall {:try_start_85 .. :try_end_88} :catchall_1c5

    .line 437
    :goto_88
    goto :goto_81

    .line 435
    :catch_89
    move-exception v0

    goto :goto_88

    .line 440
    :cond_8b
    :goto_8b
    :try_start_8b
    monitor-exit v4
    :try_end_8c
    .catchall {:try_start_8b .. :try_end_8c} :catchall_1c5

    .line 441
    iget-object v0, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$fgetmGeneralReportCallbackLock(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;)Ljava/lang/Object;

    move-result-object v7

    monitor-enter v7

    .line 442
    :try_start_93
    iget-object v0, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    const/4 v8, 0x0

    invoke-static {v0, v8}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$fputmGeneralReportCallback(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Landroid/os/Message;)V

    .line 443
    monitor-exit v7
    :try_end_9a
    .catchall {:try_start_93 .. :try_end_9a} :catchall_1c2

    .line 444
    iget v0, v4, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    if-gtz v0, :cond_cc

    .line 445
    iget v0, v4, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    iput v0, v3, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    .line 446
    iget-object v0, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-static {v0, v3}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$mnotifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V

    .line 447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[FastSwitch]: subact:"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", newreq.result: "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v4, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    .line 449
    return-void

    .line 452
    :cond_cc
    iget-object v0, v4, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->ret:Ljava/lang/Object;

    check-cast v0, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 453
    .local v0, "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    iget-object v7, v3, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->argument:Ljava/lang/Object;

    check-cast v7, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;

    .line 455
    .local v7, "origInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    sget-object v8, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->MAP_SUBACT_SUBREP:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_de
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_19a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .line 456
    .local v9, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    .line 457
    .local v10, "mKey":Ljava/lang/String;
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 458
    .local v11, "mVal":Ljava/lang/String;
    invoke-virtual {v7}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v12

    const-string v13, "parmactext"

    invoke-virtual {v12, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_194

    .line 459
    invoke-virtual {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v12

    const-string v13, "parmactext"

    invoke-virtual {v12, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_191

    .line 461
    invoke-virtual {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v8

    .line 462
    .local v8, "rb":Landroid/os/Bundle;
    invoke-virtual {v7}, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->getBundle()Landroid/os/Bundle;

    move-result-object v12

    .line 464
    .local v12, "ob":Landroid/os/Bundle;
    sget-object v13, Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;->MAP_BKS_SUBACT:Ljava/util/Map;

    invoke-interface {v13}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v13

    invoke-interface {v13}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_128
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_18e

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/util/Map$Entry;

    .line 465
    .local v14, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 466
    .local v15, "kstr":Ljava/lang/String;
    move-object/from16 v16, v0

    .end local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .local v16, "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    const-string v0, "parmactext"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18b

    .line 467
    invoke-virtual {v8, v15}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_18b

    .line 468
    invoke-virtual {v8, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_18b

    .line 469
    invoke-virtual {v8, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v15, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 470
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[FastSwitch]: subact:"

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v13, v2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, " receive key: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, " and val: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 471
    invoke-virtual {v8, v15}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 470
    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$smlogi(Ljava/lang/String;)V

    .line 472
    const/4 v0, 0x1

    iput v0, v3, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    .line 473
    goto :goto_190

    .line 475
    .end local v14    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/Integer;>;"
    .end local v15    # "kstr":Ljava/lang/String;
    :cond_18b
    move-object/from16 v0, v16

    goto :goto_128

    .line 464
    .end local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_18e
    move-object/from16 v16, v0

    .line 476
    .end local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :goto_190
    goto :goto_19c

    .line 459
    .end local v8    # "rb":Landroid/os/Bundle;
    .end local v12    # "ob":Landroid/os/Bundle;
    .end local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_191
    move-object/from16 v16, v0

    .end local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    goto :goto_196

    .line 458
    .end local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_194
    move-object/from16 v16, v0

    .line 478
    .end local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .end local v9    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v10    # "mKey":Ljava/lang/String;
    .end local v11    # "mVal":Ljava/lang/String;
    .restart local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :goto_196
    move-object/from16 v0, v16

    goto/16 :goto_de

    .line 455
    .end local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :cond_19a
    move-object/from16 v16, v0

    .line 479
    .end local v0    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .restart local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :goto_19c
    iget v0, v3, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    if-nez v0, :cond_1cb

    .line 480
    const/4 v0, -0x1

    iput v0, v3, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;->result:I

    .line 481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[FastSwitch]: subact:"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v8, v2, Landroid/os/Message;->what:I

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, ", receive nothing, fail"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$smloge(Ljava/lang/String;)V

    goto :goto_1cb

    .line 443
    .end local v7    # "origInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    .end local v16    # "reportInfo":Lcom/mediatek/networkpolicymanager/fastswitch/FastSwitchInfo;
    :catchall_1c2
    move-exception v0

    :try_start_1c3
    monitor-exit v7
    :try_end_1c4
    .catchall {:try_start_1c3 .. :try_end_1c4} :catchall_1c2

    throw v0

    .line 440
    :catchall_1c5
    move-exception v0

    :try_start_1c6
    monitor-exit v4
    :try_end_1c7
    .catchall {:try_start_1c6 .. :try_end_1c7} :catchall_1c5

    throw v0

    .line 413
    :catchall_1c8
    move-exception v0

    :try_start_1c9
    monitor-exit v7
    :try_end_1ca
    .catchall {:try_start_1c9 .. :try_end_1ca} :catchall_1c8

    throw v0

    .line 488
    .end local v5    # "timeoutInMs":J
    :cond_1cb
    :goto_1cb
    iget-object v0, v1, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadHandler;->this$0:Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;

    invoke-static {v0, v3}, Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;->-$$Nest$mnotifyRequester(Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch;Lcom/mediatek/networkpolicymanager/fastswitch/NPMFastSwitch$ListenerThreadRequest;)V

    .line 489
    return-void

    nop

    :sswitch_data_1d2
    .sparse-switch
        0x2 -> :sswitch_34
        0x3 -> :sswitch_34
        0x5 -> :sswitch_34
        0x6 -> :sswitch_34
        0x8 -> :sswitch_34
        0x9 -> :sswitch_34
        0xb -> :sswitch_34
        0xc -> :sswitch_34
        0xe -> :sswitch_34
        0xf -> :sswitch_34
        0x11 -> :sswitch_34
        0x12 -> :sswitch_34
        0x1f6 -> :sswitch_34
        0x1f7 -> :sswitch_34
    .end sparse-switch
.end method
