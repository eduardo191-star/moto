.class Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$PrimaryClientModeManagerChangedCallback;
.super Ljava/lang/Object;
.source "ClientModeManagerBroadcastQueue.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;)V
    .registers 2

    .line 126
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$PrimaryClientModeManagerChangedCallback;->this$0:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/ClientModeManagerBroadcastQueue-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$PrimaryClientModeManagerChangedCallback;-><init>(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;)V

    return-void
.end method


# virtual methods
.method public onChange(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    if-nez p2, :cond_3

    return-void

    .line 137
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue$PrimaryClientModeManagerChangedCallback;->this$0:Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;

    invoke-static {p0, p2}, Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;->-$$Nest$msendAllBroadcasts(Lcom/android/server/wifi/ClientModeManagerBroadcastQueue;Lcom/android/server/wifi/ClientModeManager;)V

    return-void
.end method
