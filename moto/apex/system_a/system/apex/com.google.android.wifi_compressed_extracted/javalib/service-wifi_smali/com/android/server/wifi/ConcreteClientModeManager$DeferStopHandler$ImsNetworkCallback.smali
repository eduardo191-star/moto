.class final Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "ConcreteClientModeManager.java"


# instance fields
.field private final mNetworkType:I

.field private mRegisteredImsNetworkCount:I

.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;I)V
    .registers 3

    .line 304
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    const/4 p1, 0x0

    .line 297
    iput p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    .line 305
    iput p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mNetworkType:I

    return-void
.end method


# virtual methods
.method public isNetworkLost()Z
    .registers 1

    .line 333
    iget p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public onAvailable(Landroid/net/Network;)V
    .registers 5

    .line 310
    const-string v0, "IMS network available: "

    monitor-enter p0

    .line 311
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", type: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mNetworkType:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    iget p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    .line 314
    monitor-exit p0

    return-void

    :catchall_2c
    move-exception p1

    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_3 .. :try_end_2e} :catchall_2c

    throw p1
.end method

.method public onLost(Landroid/net/Network;)V
    .registers 5

    .line 319
    const-string v0, "IMS network lost: "

    monitor-enter p0

    .line 320
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " ,isDeferring: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$fgetmIsDeferring(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)Z

    move-result p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " ,registered IMS network count: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", type: "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mNetworkType:I

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 324
    iget p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    .line 325
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$fgetmIsDeferring(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)Z

    move-result p1

    if-eqz p1, :cond_59

    iget p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    if-gtz p1, :cond_59

    const/4 p1, 0x0

    .line 326
    iput p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->mRegisteredImsNetworkCount:I

    .line 327
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler$ImsNetworkCallback;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->-$$Nest$mcheckAndContinueToStopWifi(Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;)V

    goto :goto_59

    :catchall_57
    move-exception p1

    goto :goto_5b

    .line 329
    :cond_59
    :goto_59
    monitor-exit p0

    return-void

    :goto_5b
    monitor-exit p0
    :try_end_5c
    .catchall {:try_start_3 .. :try_end_5c} :catchall_57

    throw p1
.end method
