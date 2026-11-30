.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiConnectivityManager;

.field public final synthetic f$1:Landroid/net/wifi/WifiInfo;

.field public final synthetic f$2:Lcom/android/server/wifi/ConcreteClientModeManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iput-object p2, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;->f$1:Landroid/net/wifi/WifiInfo;

    iput-object p3, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/wifi/WifiConnectivityManager;

    iget-object v1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;->f$1:Landroid/net/wifi/WifiInfo;

    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda14;->f$2:Lcom/android/server/wifi/ConcreteClientModeManager;

    check-cast p1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    invoke-static {v0, v1, p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$YqQU4JZUp3L-QFSVk27KQh6VId0(Lcom/android/server/wifi/WifiConnectivityManager;Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method
