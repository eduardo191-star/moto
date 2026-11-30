.class public Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;
.super Ljava/lang/Object;
.source "TwtManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$WifiTwtEvents;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/TwtManager;


# direct methods
.method public constructor <init>(Lcom/android/server/wifi/TwtManager;)V
    .registers 2

    .line 402
    iput-object p1, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTwtFailure(II)V
    .registers 5

    .line 405
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mgetCallback(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ITwtCallback;

    .line 406
    const-string v1, "TwtManager"

    if-nez v0, :cond_1e

    .line 407
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onTwtFailure: Command Id is not registered "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 411
    :cond_1e
    :try_start_1e
    invoke-interface {v0, p2}, Landroid/net/wifi/ITwtCallback;->onFailure(I)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1e .. :try_end_21} :catch_22

    goto :goto_2a

    :catch_22
    move-exception p2

    .line 413
    invoke-virtual {p2}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 415
    :goto_2a
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterCallback(Lcom/android/server/wifi/TwtManager;I)V

    return-void
.end method

.method public onTwtSessionCreate(IIJII)V
    .registers 16

    .line 421
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mgetCallback(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/net/wifi/ITwtCallback;

    .line 422
    const-string v8, "TwtManager"

    if-nez v1, :cond_1f

    .line 423
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "onTwtSessionCreate failed. No callback registered for "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 426
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0, p1, p6}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mregisterSession(Lcom/android/server/wifi/TwtManager;II)Z

    move-result v0

    if-nez v0, :cond_39

    .line 427
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "onTwtSessionCreate failed for session "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 431
    :cond_39
    :try_start_39
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mgetOwnerUid(Lcom/android/server/wifi/TwtManager;I)I

    move-result v6

    move v2, p2

    move-wide v3, p3

    move v5, p5

    move v7, p6

    invoke-interface/range {v1 .. v7}, Landroid/net/wifi/ITwtCallback;->onCreate(IJIII)V
    :try_end_46
    .catch Landroid/os/RemoteException; {:try_start_39 .. :try_end_46} :catch_47

    goto :goto_50

    :catch_47
    move-exception v0

    move-object p2, v0

    .line 434
    invoke-virtual {p2}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p3

    invoke-static {v8, p3, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 436
    :goto_50
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterCallback(Lcom/android/server/wifi/TwtManager;I)V

    return-void
.end method

.method public onTwtSessionStats(IILandroid/os/Bundle;)V
    .registers 5

    .line 458
    iget-object p2, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p2, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mgetCallback(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/ITwtStatsListener;

    if-nez p2, :cond_b

    return-void

    .line 463
    :cond_b
    :try_start_b
    invoke-interface {p2, p3}, Landroid/net/wifi/ITwtStatsListener;->onResult(Landroid/os/Bundle;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_e} :catch_f

    goto :goto_19

    :catch_f
    move-exception p2

    .line 465
    const-string p3, "TwtManager"

    invoke-virtual {p2}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 467
    :goto_19
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterCallback(Lcom/android/server/wifi/TwtManager;I)V

    return-void
.end method

.method public onTwtSessionTeardown(III)V
    .registers 6

    .line 441
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mgetCallback(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ITwtCallback;

    if-nez v0, :cond_15

    .line 444
    iget-object v0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {v0, p2}, Lcom/android/server/wifi/TwtManager;->-$$Nest$mgetCallbackFromSession(Lcom/android/server/wifi/TwtManager;I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/ITwtCallback;

    if-nez v0, :cond_15

    return-void

    .line 448
    :cond_15
    :try_start_15
    invoke-interface {v0, p3}, Landroid/net/wifi/ITwtCallback;->onTeardown(I)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_18} :catch_19

    goto :goto_23

    :catch_19
    move-exception p3

    .line 450
    const-string v0, "TwtManager"

    invoke-virtual {p3}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 452
    :goto_23
    iget-object p3, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p3, p1}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterCallback(Lcom/android/server/wifi/TwtManager;I)V

    .line 453
    iget-object p0, p0, Lcom/android/server/wifi/TwtManager$WifiNativeTwtEvents;->this$0:Lcom/android/server/wifi/TwtManager;

    invoke-static {p0, p2}, Lcom/android/server/wifi/TwtManager;->-$$Nest$munregisterSession(Lcom/android/server/wifi/TwtManager;I)V

    return-void
.end method
