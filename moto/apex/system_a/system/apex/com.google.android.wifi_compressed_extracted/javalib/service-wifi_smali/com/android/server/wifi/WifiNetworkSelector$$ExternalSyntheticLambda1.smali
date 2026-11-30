.class public final synthetic Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator$OnConnectableListener;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiNetworkSelector;

.field public final synthetic f$1:Lcom/android/server/wifi/WifiCandidates;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/util/List;

.field public final synthetic f$4:Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiNetworkSelector;Lcom/android/server/wifi/WifiCandidates;Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNetworkSelector;

    iput-object p2, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/WifiCandidates;

    iput-object p3, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    iput-object p5, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;

    return-void
.end method


# virtual methods
.method public final onConnectable(Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/wifi/WifiNetworkSelector;

    iget-object v1, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$1:Lcom/android/server/wifi/WifiCandidates;

    iget-object v2, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$3:Ljava/util/List;

    iget-object v4, p0, Lcom/android/server/wifi/WifiNetworkSelector$$ExternalSyntheticLambda1;->f$4:Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;

    move-object v5, p1

    move-object v6, p2

    invoke-static/range {v0 .. v6}, Lcom/android/server/wifi/WifiNetworkSelector;->$r8$lambda$Hd7mls0VEL9m3c_LLd1nQBQZJ0M(Lcom/android/server/wifi/WifiNetworkSelector;Lcom/android/server/wifi/WifiCandidates;Ljava/lang/String;Ljava/util/List;Lcom/android/server/wifi/WifiNetworkSelector$NetworkNominator;Lcom/android/server/wifi/ScanDetail;Landroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
