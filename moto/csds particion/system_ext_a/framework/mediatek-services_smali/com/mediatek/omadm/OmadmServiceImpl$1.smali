.class Lcom/mediatek/omadm/OmadmServiceImpl$1;
.super Landroid/content/BroadcastReceiver;
.source "OmadmServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/omadm/OmadmServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mediatek/omadm/OmadmServiceImpl;


# direct methods
.method constructor <init>(Lcom/mediatek/omadm/OmadmServiceImpl;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/omadm/OmadmServiceImpl;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 452
    iput-object p1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 455
    const-string v0, "OmadmServiceImpl"

    const-string v1, "BroadcastReceiver::onReceive()"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 457
    .local v0, "action":Ljava/lang/String;
    monitor-enter p0

    .line 458
    :try_start_c
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-static {v1}, Lcom/mediatek/omadm/OmadmServiceImpl;->-$$Nest$fgetmOmadmProxy(Lcom/mediatek/omadm/OmadmServiceImpl;)Lvendor/mediatek/hardware/omadm/IOmadm;

    move-result-object v1

    if-eqz v1, :cond_cf

    .line 459
    const-string v1, "android.provider.Telephony.WAP_PUSH_RECEIVED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-static {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->-$$Nest$misOmadmWapPush(Lcom/mediatek/omadm/OmadmServiceImpl;Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 460
    sget-boolean v1, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v1, :cond_2f

    const-string v1, "OmadmServiceImpl"

    const-string v2, "WAP PUSH received"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    :cond_2f
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->checkOmadmWapPush(Landroid/content/Intent;)V

    .line 462
    invoke-virtual {p0}, Lcom/mediatek/omadm/OmadmServiceImpl$1;->abortBroadcast()V

    goto/16 :goto_cf

    .line 463
    :cond_39
    const-string v1, "android.intent.action.DATA_SMS_RECEIVED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    .line 464
    sget-boolean v1, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v1, :cond_4c

    const-string v1, "OmadmServiceImpl"

    const-string v2, "DATA SMS received"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 465
    :cond_4c
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->checkDataSms(Landroid/content/Intent;)V

    goto/16 :goto_cf

    .line 466
    :cond_53
    const-string v1, "android.provider.Telephony.SMS_RECEIVED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6c

    .line 467
    sget-boolean v1, Lcom/mediatek/omadm/OmadmServiceImpl;->DEBUG:Z

    if-eqz v1, :cond_66

    const-string v1, "OmadmServiceImpl"

    const-string v2, "DATA SMS received"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 468
    :cond_66
    iget-object v1, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-virtual {v1, p2}, Lcom/mediatek/omadm/OmadmServiceImpl;->checkDataSms(Landroid/content/Intent;)V

    goto :goto_cf

    .line 469
    :cond_6c
    const-string v1, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    .line 470
    const-string v1, "OmadmServiceImpl"

    const-string v2, "ACTION_BOOT_COMPLETED received"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_cf

    .line 473
    :cond_7c
    const-string v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_cf

    .line 474
    const-string v1, "ss"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 475
    .local v1, "state":Ljava/lang/String;
    const-string v2, "OmadmServiceImpl"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SIM_STATE_CHANGED received, state = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 476
    const-string v2, "LOADED"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cf

    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-static {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->-$$Nest$fgetmFactoyMode(Lcom/mediatek/omadm/OmadmServiceImpl;)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_cf

    .line 477
    const-string v2, "OmadmServiceImpl"

    const-string v3, "SIM_STATE_CHANGED Loaded & is factory mode check APN NVsettings"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ba
    .catchall {:try_start_c .. :try_end_ba} :catchall_d1

    .line 480
    :try_start_ba
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    invoke-static {v2}, Lcom/mediatek/omadm/OmadmServiceImpl;->-$$Nest$fgetmOmadmProxy(Lcom/mediatek/omadm/OmadmServiceImpl;)Lvendor/mediatek/hardware/omadm/IOmadm;

    move-result-object v2

    const/4 v3, 0x6

    invoke-interface {v2, v3}, Lvendor/mediatek/hardware/omadm/IOmadm;->writeInt(I)V
    :try_end_c4
    .catch Ljava/lang/Exception; {:try_start_ba .. :try_end_c4} :catch_c5
    .catchall {:try_start_ba .. :try_end_c4} :catchall_d1

    .line 483
    goto :goto_c9

    .line 481
    :catch_c5
    move-exception v2

    .line 482
    .local v2, "e":Ljava/lang/Exception;
    :try_start_c6
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 484
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_c9
    iget-object v2, p0, Lcom/mediatek/omadm/OmadmServiceImpl$1;->this$0:Lcom/mediatek/omadm/OmadmServiceImpl;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lcom/mediatek/omadm/OmadmServiceImpl;->-$$Nest$fputmFactoyMode(Lcom/mediatek/omadm/OmadmServiceImpl;I)V

    .line 488
    .end local v1    # "state":Ljava/lang/String;
    :cond_cf
    :goto_cf
    monitor-exit p0

    .line 489
    return-void

    .line 488
    :catchall_d1
    move-exception v1

    monitor-exit p0
    :try_end_d3
    .catchall {:try_start_c6 .. :try_end_d3} :catchall_d1

    throw v1
.end method
