.class final Lcom/android/server/thread/NsdPublisher$RegistrationListener;
.super Ljava/lang/Object;
.source "NsdPublisher.java"

# interfaces
.implements Landroid/net/nsd/NsdManager$RegistrationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/thread/NsdPublisher;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RegistrationListener"
.end annotation


# instance fields
.field private final mListenerId:I

.field private final mRegistrationReceiver:Lcom/android/server/thread/openthread/INsdStatusReceiver;

.field private final mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

.field private final mUnregistrationReceivers:Ljava/util/List;

.field final synthetic this$0:Lcom/android/server/thread/NsdPublisher;


# direct methods
.method static bridge synthetic -$$Nest$fgetmServiceInfo(Lcom/android/server/thread/NsdPublisher$RegistrationListener;)Landroid/net/nsd/NsdServiceInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/thread/NsdPublisher;Landroid/net/nsd/NsdServiceInfo;ILcom/android/server/thread/openthread/INsdStatusReceiver;)V
    .registers 5

    .line 404
    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 405
    iput-object p2, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mServiceInfo:Landroid/net/nsd/NsdServiceInfo;

    .line 406
    iput p3, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    .line 407
    iput-object p4, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mRegistrationReceiver:Lcom/android/server/thread/openthread/INsdStatusReceiver;

    .line 408
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mUnregistrationReceivers:Ljava/util/List;

    return-void
.end method


# virtual methods
.method addUnregistrationReceiver(Lcom/android/server/thread/openthread/INsdStatusReceiver;)V
    .registers 2

    .line 412
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mUnregistrationReceivers:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onRegistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 6

    .line 417
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V

    .line 418
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmRegistrationListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object v0

    iget v1, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->remove(I)V

    .line 419
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to register listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " error code: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " serviceInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 427
    :try_start_37
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mRegistrationReceiver:Lcom/android/server/thread/openthread/INsdStatusReceiver;

    invoke-interface {p0, p2}, Lcom/android/server/thread/openthread/INsdStatusReceiver;->onError(I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_37 .. :try_end_3c} :catch_3c

    :catch_3c
    return-void
.end method

.method public onServiceRegistered(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 5

    .line 455
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V

    .line 456
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Registered successfully. Listener ID: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", serviceInfo: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 463
    :try_start_24
    iget-object p0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mRegistrationReceiver:Lcom/android/server/thread/openthread/INsdStatusReceiver;

    invoke-interface {p0}, Lcom/android/server/thread/openthread/INsdStatusReceiver;->onSuccess()V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_29} :catch_29

    :catch_29
    return-void
.end method

.method public onServiceUnregistered(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 7

    .line 471
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V

    .line 472
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mUnregistrationReceivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/thread/openthread/INsdStatusReceiver;

    .line 473
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unregistered successfully. Listener ID: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", serviceInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 480
    :try_start_36
    invoke-interface {v1}, Lcom/android/server/thread/openthread/INsdStatusReceiver;->onSuccess()V
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_36 .. :try_end_39} :catch_b

    goto :goto_b

    .line 485
    :cond_3a
    iget-object p1, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {p1}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$fgetmRegistrationListeners(Lcom/android/server/thread/NsdPublisher;)Landroid/util/SparseArray;

    move-result-object p1

    iget p0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    invoke-virtual {p1, p0}, Landroid/util/SparseArray;->remove(I)V

    return-void
.end method

.method public onUnregistrationFailed(Landroid/net/nsd/NsdServiceInfo;I)V
    .registers 8

    .line 435
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->this$0:Lcom/android/server/thread/NsdPublisher;

    invoke-static {v0}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$mcheckOnHandlerThread(Lcom/android/server/thread/NsdPublisher;)V

    .line 436
    iget-object v0, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mUnregistrationReceivers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_b
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/thread/openthread/INsdStatusReceiver;

    .line 437
    invoke-static {}, Lcom/android/server/thread/NsdPublisher;->-$$Nest$sfgetLOG()Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Failed to unregister.Listener ID: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/android/server/thread/NsdPublisher$RegistrationListener;->mListenerId:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", error code: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", serviceInfo: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 446
    :try_start_3e
    invoke-interface {v1, p2}, Lcom/android/server/thread/openthread/INsdStatusReceiver;->onError(I)V
    :try_end_41
    .catch Landroid/os/RemoteException; {:try_start_3e .. :try_end_41} :catch_b

    goto :goto_b

    :cond_42
    return-void
.end method
