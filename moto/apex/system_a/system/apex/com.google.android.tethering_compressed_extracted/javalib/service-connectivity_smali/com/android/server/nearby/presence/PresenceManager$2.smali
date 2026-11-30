.class Lcom/android/server/nearby/presence/PresenceManager$2;
.super Landroid/content/BroadcastReceiver;
.source "PresenceManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/nearby/presence/PresenceManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/nearby/presence/PresenceManager;


# direct methods
.method constructor <init>(Lcom/android/server/nearby/presence/PresenceManager;)V
    .registers 2

    .line 80
    iput-object p1, p0, Lcom/android/server/nearby/presence/PresenceManager$2;->this$0:Lcom/android/server/nearby/presence/PresenceManager;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 11

    .line 83
    iget-object p1, p0, Lcom/android/server/nearby/presence/PresenceManager$2;->this$0:Lcom/android/server/nearby/presence/PresenceManager;

    invoke-static {p1}, Lcom/android/server/nearby/presence/PresenceManager;->-$$Nest$mgetNearbyManager(Lcom/android/server/nearby/presence/PresenceManager;)Landroid/nearby/NearbyManager;

    move-result-object p1

    .line 84
    const-string v0, "NearbyService"

    if-nez p1, :cond_10

    .line 85
    const-string p0, "Nearby Manager is null"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 88
    :cond_10
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9c

    .line 89
    const-string p2, "PresenceManager Start scan."

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    new-instance v1, Landroid/nearby/PublicCredential$Builder;

    const/4 p2, 0x1

    new-array v2, p2, [B

    const/4 v3, 0x0

    aput-byte p2, v2, v3

    move v4, v3

    new-array v3, p2, [B

    aput-byte p2, v3, v4

    move v5, v4

    new-array v4, p2, [B

    aput-byte p2, v4, v5

    move v6, v5

    new-array v5, p2, [B

    aput-byte p2, v5, v6

    move v7, v6

    new-array v6, p2, [B

    aput-byte p2, v6, v7

    invoke-direct/range {v1 .. v6}, Landroid/nearby/PublicCredential$Builder;-><init>([B[B[B[B[B)V

    .line 92
    invoke-virtual {v1}, Landroid/nearby/PublicCredential$Builder;->build()Landroid/nearby/PublicCredential;

    move-result-object v1

    .line 93
    new-instance v2, Landroid/nearby/PresenceScanFilter$Builder;

    invoke-direct {v2}, Landroid/nearby/PresenceScanFilter$Builder;-><init>()V

    const/4 v3, 0x3

    .line 95
    invoke-virtual {v2, v3}, Landroid/nearby/PresenceScanFilter$Builder;->setMaxPathLoss(I)Landroid/nearby/PresenceScanFilter$Builder;

    move-result-object v2

    .line 96
    invoke-virtual {v2, v1}, Landroid/nearby/PresenceScanFilter$Builder;->addCredential(Landroid/nearby/PublicCredential;)Landroid/nearby/PresenceScanFilter$Builder;

    move-result-object v1

    .line 97
    invoke-virtual {v1, p2}, Landroid/nearby/PresenceScanFilter$Builder;->addPresenceAction(I)Landroid/nearby/PresenceScanFilter$Builder;

    move-result-object p2

    new-instance v1, Landroid/nearby/DataElement;

    const/16 v2, 0x10

    new-array v2, v2, [B

    const/16 v3, 0x9

    invoke-direct {v1, v3, v2}, Landroid/nearby/DataElement;-><init>(I[B)V

    .line 98
    invoke-virtual {p2, v1}, Landroid/nearby/PresenceScanFilter$Builder;->addExtendedProperty(Landroid/nearby/DataElement;)Landroid/nearby/PresenceScanFilter$Builder;

    move-result-object p2

    .line 101
    invoke-virtual {p2}, Landroid/nearby/PresenceScanFilter$Builder;->build()Landroid/nearby/PresenceScanFilter;

    move-result-object p2

    .line 102
    new-instance v1, Landroid/nearby/ScanRequest$Builder;

    invoke-direct {v1}, Landroid/nearby/ScanRequest$Builder;-><init>()V

    const/4 v2, 0x2

    .line 104
    invoke-virtual {v1, v2}, Landroid/nearby/ScanRequest$Builder;->setScanType(I)Landroid/nearby/ScanRequest$Builder;

    move-result-object v1

    .line 105
    invoke-virtual {v1, p2}, Landroid/nearby/ScanRequest$Builder;->addScanFilter(Landroid/nearby/ScanFilter;)Landroid/nearby/ScanRequest$Builder;

    move-result-object p2

    .line 106
    invoke-virtual {p2}, Landroid/nearby/ScanRequest$Builder;->build()Landroid/nearby/ScanRequest;

    move-result-object p2

    .line 110
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    .line 112
    invoke-virtual {p2}, Landroid/nearby/ScanRequest;->toString()Ljava/lang/String;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 109
    const-string v3, "[PresenceManager] Start Presence scan with request: %s"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 107
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceManager$2;->this$0:Lcom/android/server/nearby/presence/PresenceManager;

    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mScanCallback:Landroid/nearby/ScanCallback;

    .line 113
    invoke-virtual {p1, p2, v0, p0}, Landroid/nearby/NearbyManager;->startScan(Landroid/nearby/ScanRequest;Ljava/util/concurrent/Executor;Landroid/nearby/ScanCallback;)I

    return-void

    .line 115
    :cond_9c
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b4

    .line 116
    const-string p2, "PresenceManager Stop scan."

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceManager$2;->this$0:Lcom/android/server/nearby/presence/PresenceManager;

    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mScanCallback:Landroid/nearby/ScanCallback;

    invoke-virtual {p1, p0}, Landroid/nearby/NearbyManager;->stopScan(Landroid/nearby/ScanCallback;)V

    :cond_b4
    return-void
.end method
