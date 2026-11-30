.class Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;
.super Ljava/lang/Object;
.source "WakeupLock.java"

# interfaces
.implements Lcom/android/server/wifi/WakeupConfigStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WakeupLock;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WakeupLock;)V
    .registers 2

    .line 276
    iput-object p1, p0, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->this$0:Lcom/android/server/wifi/WakeupLock;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WakeupLock;Lcom/android/server/wifi/WakeupLock-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;-><init>(Lcom/android/server/wifi/WakeupLock;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic getData()Ljava/lang/Object;
    .registers 1

    .line 276
    invoke-virtual {p0}, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->getData()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public getData()Ljava/util/Set;
    .registers 1

    .line 281
    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->this$0:Lcom/android/server/wifi/WakeupLock;

    invoke-static {p0}, Lcom/android/server/wifi/WakeupLock;->-$$Nest$fgetmLockedNetworks(Lcom/android/server/wifi/WakeupLock;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic setData(Ljava/lang/Object;)V
    .registers 2

    .line 276
    check-cast p1, Ljava/util/Set;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->setData(Ljava/util/Set;)V

    return-void
.end method

.method public setData(Ljava/util/Set;)V
    .registers 5

    .line 286
    iget-object v0, p0, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->this$0:Lcom/android/server/wifi/WakeupLock;

    invoke-static {v0}, Lcom/android/server/wifi/WakeupLock;->-$$Nest$fgetmLockedNetworks(Lcom/android/server/wifi/WakeupLock;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 287
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ScanResultMatchInfo;

    .line 288
    iget-object v1, p0, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->this$0:Lcom/android/server/wifi/WakeupLock;

    invoke-static {v1}, Lcom/android/server/wifi/WakeupLock;->-$$Nest$fgetmLockedNetworks(Lcom/android/server/wifi/WakeupLock;)Ljava/util/Map;

    move-result-object v1

    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 291
    :cond_28
    iget-object p0, p0, Lcom/android/server/wifi/WakeupLock$WakeupLockDataSource;->this$0:Lcom/android/server/wifi/WakeupLock;

    const/4 p1, 0x1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WakeupLock;->-$$Nest$fputmIsInitialized(Lcom/android/server/wifi/WakeupLock;Z)V

    return-void
.end method
