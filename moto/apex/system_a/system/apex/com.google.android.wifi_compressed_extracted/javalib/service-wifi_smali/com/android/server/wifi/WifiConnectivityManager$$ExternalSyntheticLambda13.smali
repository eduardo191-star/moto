.class public final synthetic Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/ConcreteClientModeManager;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiConnectivityManager$$ExternalSyntheticLambda13;->f$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    check-cast p1, Lcom/android/server/wifi/WifiCandidates$Candidate;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConnectivityManager;->$r8$lambda$odqepYqWfFZLJTJLEhxwhffuNdk(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/WifiCandidates$Candidate;)Z

    move-result p0

    return p0
.end method
