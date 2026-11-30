.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lcom/android/server/wifi/ScanResultMatchInfo;

.field public final synthetic f$3:Landroid/net/MacAddress;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;ZLcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-boolean p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$1:Z

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$2:Lcom/android/server/wifi/ScanResultMatchInfo;

    iput-object p4, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$3:Landroid/net/MacAddress;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$1:Z

    iget-object v2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$2:Lcom/android/server/wifi/ScanResultMatchInfo;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda19;->f$3:Landroid/net/MacAddress;

    check-cast p1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    invoke-static {v0, v1, v2, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$d-Uvp2aI9BYN6w7HiS2PdB2WqSE(Lcom/android/server/wifi/WifiConnectivityManager;ZLcom/android/server/wifi/ScanResultMatchInfo;Landroid/net/MacAddress;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method
