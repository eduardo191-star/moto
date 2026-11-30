.class Lcom/android/server/wifi/WifiDiagnostics$PacketFates;
.super Ljava/lang/Object;
.source "WifiDiagnostics.java"


# instance fields
.field public final clientModeManagerInfo:Ljava/lang/String;

.field public final mergedFates:Ljava/util/List;


# direct methods
.method public static synthetic $r8$lambda$dqvdzOZBcH2ZSEnW2wQCXa5gjfs(Lcom/android/server/wifi/WifiNative$FateReport;)Ljava/lang/Long;
    .registers 3

    .line 819
    iget-wide v0, p0, Lcom/android/server/wifi/WifiNative$FateReport;->mDriverTimestampUSec:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/wifi/ClientModeManager;)V
    .registers 3

    .line 814
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 815
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;->clientModeManagerInfo:Ljava/lang/String;

    .line 816
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$PacketFates;->mergedFates:Ljava/util/List;

    .line 817
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getTxPktFates()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 818
    invoke-interface {p1}, Lcom/android/server/wifi/ClientMode;->getRxPktFates()Ljava/util/List;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 819
    new-instance p0, Lcom/android/server/wifi/WifiDiagnostics$PacketFates$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiDiagnostics$PacketFates$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p0}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-void
.end method
