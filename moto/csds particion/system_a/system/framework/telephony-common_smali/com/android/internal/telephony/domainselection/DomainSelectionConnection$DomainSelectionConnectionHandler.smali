.class public final Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;
.super Landroid/os/Handler;
.source "DomainSelectionConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x14
    name = "DomainSelectionConnectionHandler"
.end annotation


# instance fields
.field final synthetic blacklist this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;


# direct methods
.method constructor blacklist <init>(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Landroid/os/Looper;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 243
    iput-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    .line 244
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 6

    .line 250
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_ed

    const/4 v2, 0x2

    if-eq v0, v2, :cond_d2

    const/4 v2, 0x3

    const/4 v3, 0x4

    if-eq v0, v2, :cond_8b

    if-eq v0, v3, :cond_67

    const/4 v2, 0x5

    if-eq v0, v2, :cond_2b

    .line 308
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage unexpected msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V

    goto/16 :goto_151

    .line 297
    :cond_2b
    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmLock(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 298
    :try_start_32
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    const/16 v2, 0x10

    invoke-static {v0, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mclearState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)V

    .line 299
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mcheckState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)Z

    move-result v0

    if-nez v0, :cond_63

    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmPendingScanRequest(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    move-result-object v0

    if-nez v0, :cond_4a

    goto :goto_63

    .line 303
    :cond_4a
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmPendingScanRequest(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    move-result-object v1

    iget-object v1, v1, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;->mPreferredNetworks:[I

    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmPendingScanRequest(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;

    move-result-object p0

    iget p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$ScanRequest;->mScanType:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onRequestEmergencyNetworkScan([IIZ)V

    .line 305
    monitor-exit p1

    goto/16 :goto_151

    :catchall_61
    move-exception p0

    goto :goto_65

    .line 301
    :cond_63
    :goto_63
    monitor-exit p1

    return-void

    .line 305
    :goto_65
    monitor-exit p1
    :try_end_66
    .catchall {:try_start_32 .. :try_end_66} :catchall_61

    throw p0

    .line 290
    :cond_67
    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmLock(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 291
    :try_start_6e
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mcheckState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)Z

    move-result v0

    if-nez v0, :cond_86

    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v0, v3}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mcheckState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)Z

    move-result v0

    if-eqz v0, :cond_86

    .line 292
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-virtual {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onServiceBindingTimeout()V

    goto :goto_86

    :catchall_84
    move-exception p0

    goto :goto_89

    .line 294
    :cond_86
    :goto_86
    monitor-exit p1

    goto/16 :goto_151

    :goto_89
    monitor-exit p1
    :try_end_8a
    .catchall {:try_start_6e .. :try_end_8a} :catchall_84

    throw p0

    .line 278
    :cond_8b
    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmLock(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 279
    :try_start_92
    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p1, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mcheckState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)Z

    move-result p1

    if-nez p1, :cond_c6

    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p1, v3}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mcheckState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)Z

    move-result p1

    if-nez p1, :cond_a3

    goto :goto_c6

    .line 283
    :cond_a3
    iget-object p1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmController(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/domainselection/DomainSelectionController;

    move-result-object p1

    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmSelectionAttributes(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Landroid/telephony/DomainSelectionService$SelectionAttributes;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmTransportSelectorCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/ITransportSelectorCallback;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionController;->selectDomain(Landroid/telephony/DomainSelectionService$SelectionAttributes;Lcom/android/internal/telephony/ITransportSelectorCallback;)Z

    move-result p1

    if-eqz p1, :cond_c3

    .line 285
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {p0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mclearWaitingForServiceBinding(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)V

    goto :goto_c3

    :catchall_c1
    move-exception p0

    goto :goto_d0

    .line 287
    :cond_c3
    :goto_c3
    monitor-exit v0

    goto/16 :goto_151

    .line 280
    :cond_c6
    :goto_c6
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    const-string p1, "EVENT_SERVICE_CONNECTED disposed or not waiting for binding"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V

    .line 281
    monitor-exit v0

    goto/16 :goto_151

    .line 287
    :goto_d0
    monitor-exit v0
    :try_end_d1
    .catchall {:try_start_92 .. :try_end_d1} :catchall_c1

    throw p0

    .line 270
    :cond_d2
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    if-eqz p1, :cond_e5

    .line 271
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez p1, :cond_dd

    goto :goto_e5

    .line 275
    :cond_dd
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    check-cast p1, Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->onQualifiedNetworksChanged(Ljava/util/List;)V

    goto :goto_151

    .line 272
    :cond_e5
    :goto_e5
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    const-string p1, "handleMessage EVENT_QUALIFIED_NETWORKS_CHANGED null result"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V

    goto :goto_151

    .line 252
    :cond_ed
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 253
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Landroid/telephony/EmergencyRegistrationResult;

    .line 254
    invoke-static {}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$sfgetDBG()Z

    move-result v0

    if-eqz v0, :cond_111

    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EVENT_EMERGENCY_NETWORK_SCAN_RESULT result="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->logd(Ljava/lang/String;)V

    .line 255
    :cond_111
    iget-object v0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v0}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmLock(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 256
    :try_start_118
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    const/16 v2, 0x8

    invoke-static {v1, v2}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mclearState(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;I)V

    .line 257
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmResultCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    move-result-object v1
    :try_end_125
    .catchall {:try_start_118 .. :try_end_125} :catchall_131

    if-eqz v1, :cond_150

    .line 259
    :try_start_127
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    invoke-static {v1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$fgetmResultCallback(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;)Lcom/android/internal/telephony/IWwanSelectorResultCallback;

    move-result-object v1

    invoke-interface {v1, p1}, Lcom/android/internal/telephony/IWwanSelectorResultCallback;->onComplete(Landroid/telephony/EmergencyRegistrationResult;)V
    :try_end_130
    .catch Landroid/os/RemoteException; {:try_start_127 .. :try_end_130} :catch_133
    .catchall {:try_start_127 .. :try_end_130} :catchall_131

    goto :goto_150

    :catchall_131
    move-exception p0

    goto :goto_152

    :catch_133
    move-exception p1

    .line 261
    :try_start_134
    iget-object v1, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_EMERGENCY_NETWORK_SCAN_RESULT exception="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->loge(Ljava/lang/String;)V

    .line 264
    iget-object p0, p0, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection$DomainSelectionConnectionHandler;->this$0:Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;->-$$Nest$mwaitForServiceBinding(Lcom/android/internal/telephony/domainselection/DomainSelectionConnection;Landroid/telephony/DomainSelectionService$SelectionAttributes;)V

    .line 267
    :cond_150
    :goto_150
    monitor-exit v0

    :goto_151
    return-void

    :goto_152
    monitor-exit v0
    :try_end_153
    .catchall {:try_start_134 .. :try_end_153} :catchall_131

    throw p0
.end method
