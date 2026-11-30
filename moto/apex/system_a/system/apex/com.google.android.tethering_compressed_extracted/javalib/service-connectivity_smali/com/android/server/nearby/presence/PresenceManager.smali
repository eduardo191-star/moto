.class public Lcom/android/server/nearby/presence/PresenceManager;
.super Ljava/lang/Object;
.source "PresenceManager.java"


# instance fields
.field final mContext:Landroid/content/Context;

.field private final mIntentFilter:Landroid/content/IntentFilter;

.field final mScanCallback:Landroid/nearby/ScanCallback;

.field private final mScreenBroadcastReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static bridge synthetic -$$Nest$mgetNearbyManager(Lcom/android/server/nearby/presence/PresenceManager;)Landroid/nearby/NearbyManager;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/nearby/presence/PresenceManager;->getNearbyManager()Landroid/nearby/NearbyManager;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    new-instance v0, Lcom/android/server/nearby/presence/PresenceManager$1;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/presence/PresenceManager$1;-><init>(Lcom/android/server/nearby/presence/PresenceManager;)V

    iput-object v0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mScanCallback:Landroid/nearby/ScanCallback;

    .line 79
    new-instance v0, Lcom/android/server/nearby/presence/PresenceManager$2;

    invoke-direct {v0, p0}, Lcom/android/server/nearby/presence/PresenceManager$2;-><init>(Lcom/android/server/nearby/presence/PresenceManager;)V

    iput-object v0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mScreenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 123
    iput-object p1, p0, Lcom/android/server/nearby/presence/PresenceManager;->mContext:Landroid/content/Context;

    .line 124
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/presence/PresenceManager;->mIntentFilter:Landroid/content/IntentFilter;

    return-void
.end method

.method private getNearbyManager()Landroid/nearby/NearbyManager;
    .registers 2

    .line 130
    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mContext:Landroid/content/Context;

    .line 131
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "nearby"

    .line 132
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/nearby/NearbyManager;

    return-object p0
.end method


# virtual methods
.method public initiate()V
    .registers 3

    .line 137
    iget-object v0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 138
    iget-object v0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mIntentFilter:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 139
    iget-object v0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/server/nearby/presence/PresenceManager;->mScreenBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object p0, p0, Lcom/android/server/nearby/presence/PresenceManager;->mIntentFilter:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, p0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method
