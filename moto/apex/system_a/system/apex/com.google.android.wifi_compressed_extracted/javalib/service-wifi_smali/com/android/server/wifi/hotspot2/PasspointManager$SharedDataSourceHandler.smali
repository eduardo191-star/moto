.class Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;
.super Ljava/lang/Object;
.source "PasspointManager.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/PasspointConfigSharedStoreData$DataSource;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V
    .registers 2

    .line 237
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Lcom/android/server/wifi/hotspot2/PasspointManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager;)V

    return-void
.end method


# virtual methods
.method public getProviderIndex()J
    .registers 3

    .line 240
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmProviderIndex(Lcom/android/server/wifi/hotspot2/PasspointManager;)J

    move-result-wide v0

    return-wide v0
.end method

.method public setProviderIndex(J)V
    .registers 3

    .line 245
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$SharedDataSourceHandler;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fputmProviderIndex(Lcom/android/server/wifi/hotspot2/PasspointManager;J)V

    return-void
.end method
