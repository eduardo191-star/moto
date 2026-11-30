.class Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$ModeChangeCallback;
.super Ljava/lang/Object;
.source "ClientModeManagerBroadcastQueue.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;)V
    .registers 2

    .line 141
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$ModeChangeCallback;->this$0:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$ModeChangeCallback;-><init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;)V

    return-void
.end method


# virtual methods
.method public onActiveModeManagerAdded(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 0
    return-void
.end method

.method public onActiveModeManagerRemoved(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 3

    .line 155
    instance-of v0, p1, Lcom/android/server/wifi/ClientModeManager;

    if-nez v0, :cond_5

    return-void

    .line 158
    :cond_5
    check-cast p1, Lcom/android/server/wifi/ClientModeManager;

    .line 159
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$ModeChangeCallback;->this$0:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->clearQueue(Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method

.method public onActiveModeManagerRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 0
    return-void
.end method
