.class public final synthetic Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/stream/Stream$Builder;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiBlocklistMonitor;JLjava/util/stream/Stream$Builder;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iput-wide p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;->f$1:J

    iput-object p4, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;->f$2:Ljava/util/stream/Stream$Builder;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;->f$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-wide v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;->f$1:J

    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda12;->f$2:Ljava/util/stream/Stream$Builder;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->$r8$lambda$nA8-aMYWmzkB1IF_QTiK83vkP2I(Lcom/android/server/wifi/WifiBlocklistMonitor;JLjava/util/stream/Stream$Builder;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method
