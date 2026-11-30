.class Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;
.super Ljava/lang/Object;
.source "PasspointManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiConfigManager$OnNetworkUpdateListener;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V
    .registers 2

    .line 285
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/hotspot2/PasspointManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V

    return-void
.end method


# virtual methods
.method public onConnectChoiceRemoved(Ljava/lang/String;)V
    .registers 2

    if-nez p1, :cond_3

    return-void

    .line 297
    :cond_3
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$monUserConnectChoiceRemove(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/lang/String;)V

    return-void
.end method

.method public onConnectChoiceSet(Ljava/util/List;Ljava/lang/String;I)V
    .registers 4

    .line 290
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$OnNetworkUpdateListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$monUserConnectChoiceSet(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/util/List;Ljava/lang/String;I)V

    return-void
.end method
