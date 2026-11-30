.class Lcom/mediatek/internal/telephony/NrMap$MtkHandler;
.super Landroid/os/Handler;
.source "NrMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/internal/telephony/NrMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MtkHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/internal/telephony/NrMap;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/internal/telephony/NrMap;Landroid/os/Looper;)V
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

    .line 468
    iput-object p1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    .line 469
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 470
    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 474
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_150

    goto/16 :goto_14e

    .line 514
    :sswitch_8
    const/4 v0, 0x0

    .line 515
    .local v0, "listen":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$sfgetmLock()Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 516
    :try_start_e
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetlistening(Lcom/mediatek/internal/telephony/NrMap;)Z

    move-result v3

    move v0, v3

    .line 517
    monitor-exit v2
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_7a

    .line 518
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Landroid/os/AsyncResult;

    iget-object v3, v3, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, Landroid/telephony/ServiceState;

    invoke-static {v2, v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fputmSS(Lcom/mediatek/internal/telephony/NrMap;Landroid/telephony/ServiceState;)V

    .line 519
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetLOG_TAG(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SERVICE_STATE_CHANGE camp_SA="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetcamp_SA(Lcom/mediatek/internal/telephony/NrMap;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " listening="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 520
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetmSS(Lcom/mediatek/internal/telephony/NrMap;)Landroid/telephony/ServiceState;

    move-result-object v2

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v2

    .line 522
    .local v2, "wwanPsRegState":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v2, :cond_73

    .line 523
    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->getAccessNetworkTechnology()I

    move-result v3

    const/16 v5, 0x14

    if-ne v3, v5, :cond_73

    .line 524
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v1, v4}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fputcamp_SA(Lcom/mediatek/internal/telephony/NrMap;Z)V

    .line 525
    if-eqz v0, :cond_14e

    .line 526
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$mstartSingleLocationUpdate(Lcom/mediatek/internal/telephony/NrMap;)V

    goto/16 :goto_14e

    .line 529
    :cond_73
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3, v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fputcamp_SA(Lcom/mediatek/internal/telephony/NrMap;Z)V

    .line 531
    goto/16 :goto_14e

    .line 517
    .end local v2    # "wwanPsRegState":Landroid/telephony/NetworkRegistrationInfo;
    :catchall_7a
    move-exception v1

    :try_start_7b
    monitor-exit v2
    :try_end_7c
    .catchall {:try_start_7b .. :try_end_7c} :catchall_7a

    throw v1

    .line 512
    .end local v0    # "listen":Z
    :sswitch_7d
    goto/16 :goto_14e

    .line 488
    :sswitch_7f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v0}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$mcheckLocationProxyAppPermission(Lcom/mediatek/internal/telephony/NrMap;)Z

    move-result v0

    .line 489
    .local v0, "permission":Z
    const/4 v2, 0x0

    .line 490
    .local v2, "listen":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$sfgetmLock()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 491
    :try_start_8b
    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetlistening(Lcom/mediatek/internal/telephony/NrMap;)Z

    move-result v4

    move v2, v4

    .line 492
    monitor-exit v3
    :try_end_93
    .catchall {:try_start_8b .. :try_end_93} :catchall_109

    .line 493
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetLOG_TAG(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "EVENT_REQUEST_LISTENER_UPDATE listening="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " permission="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    if-nez v0, :cond_f1

    .line 497
    invoke-static {}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$sfgetmLock()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 498
    :try_start_c0
    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v4, v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fputlistening(Lcom/mediatek/internal/telephony/NrMap;Z)V

    .line 499
    monitor-exit v3
    :try_end_c6
    .catchall {:try_start_c0 .. :try_end_c6} :catchall_ee

    .line 501
    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetmPhone(Lcom/mediatek/internal/telephony/NrMap;)Lcom/android/internal/telephony/GsmCdmaPhone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v4}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetNR_MAP_SP_KEY(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 502
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetNR_MAP_SW_KEY(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "0"

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_14e

    .line 499
    :catchall_ee
    move-exception v1

    :try_start_ef
    monitor-exit v3
    :try_end_f0
    .catchall {:try_start_ef .. :try_end_f0} :catchall_ee

    throw v1

    .line 503
    :cond_f1
    if-eqz v2, :cond_f9

    .line 504
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$mstartSingleLocationUpdate(Lcom/mediatek/internal/telephony/NrMap;)V

    goto :goto_14e

    .line 506
    :cond_f9
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetmLocationManager(Lcom/mediatek/internal/telephony/NrMap;)Landroid/location/LocationManager;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetmLocationListener(Lcom/mediatek/internal/telephony/NrMap;)Landroid/location/LocationListener;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 508
    goto :goto_14e

    .line 492
    :catchall_109
    move-exception v1

    :try_start_10a
    monitor-exit v3
    :try_end_10b
    .catchall {:try_start_10a .. :try_end_10b} :catchall_109

    throw v1

    .line 476
    .end local v0    # "permission":Z
    .end local v2    # "listen":Z
    :sswitch_10c
    const/4 v0, 0x0

    .line 477
    .local v0, "start":Z
    invoke-static {}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$sfgetmLock()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 478
    :try_start_112
    iget-object v2, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v2}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetstarted(Lcom/mediatek/internal/telephony/NrMap;)Z

    move-result v2

    move v0, v2

    .line 479
    monitor-exit v1
    :try_end_11a
    .catchall {:try_start_112 .. :try_end_11a} :catchall_14b

    .line 480
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetLOG_TAG(Lcom/mediatek/internal/telephony/NrMap;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_REQUEST_LOCATION_UPDATE started="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 481
    if-eqz v0, :cond_14e

    .line 482
    iget-object v1, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v1}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetmLocationManager(Lcom/mediatek/internal/telephony/NrMap;)Landroid/location/LocationManager;

    move-result-object v1

    const-string v2, "network"

    iget-object v3, p0, Lcom/mediatek/internal/telephony/NrMap$MtkHandler;->this$0:Lcom/mediatek/internal/telephony/NrMap;

    invoke-static {v3}, Lcom/mediatek/internal/telephony/NrMap;->-$$Nest$fgetmLocationListener(Lcom/mediatek/internal/telephony/NrMap;)Landroid/location/LocationListener;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/location/LocationManager;->requestSingleUpdate(Ljava/lang/String;Landroid/location/LocationListener;Landroid/os/Looper;)V

    goto :goto_14e

    .line 479
    :catchall_14b
    move-exception v2

    :try_start_14c
    monitor-exit v1
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14b

    throw v2

    .line 534
    .end local v0    # "start":Z
    :cond_14e
    :goto_14e
    return-void

    nop

    :sswitch_data_150
    .sparse-switch
        0x1 -> :sswitch_10c
        0x2 -> :sswitch_7f
        0x65 -> :sswitch_7d
        0xc9 -> :sswitch_8
    .end sparse-switch
.end method
