.class public final synthetic Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iput-object p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiBlocklistMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    check-cast p1, Ljava/util/Map$Entry;

    invoke-static {v0, p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->$r8$lambda$5geQTbQ1FiOGG1ftiaguZvToeGs(Lcom/android/server/wifi/WifiBlocklistMonitor;Ljava/lang/String;Ljava/util/Map$Entry;)Z

    move-result p0

    return p0
.end method
