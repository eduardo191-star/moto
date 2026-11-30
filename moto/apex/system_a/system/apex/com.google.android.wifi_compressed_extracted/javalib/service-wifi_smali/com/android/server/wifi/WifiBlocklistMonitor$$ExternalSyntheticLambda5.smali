.class public final synthetic Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Ljava/util/Set;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Set;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda5;->f$0:Ljava/util/Set;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$$ExternalSyntheticLambda5;->f$0:Ljava/util/Set;

    check-cast p1, Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->$r8$lambda$LtjA6MPCKZrGgCe9GBa8QxKIc1I(Ljava/util/Set;Lcom/android/server/wifi/WifiBlocklistMonitor$BssidStatus;)Z

    move-result p0

    return p0
.end method
