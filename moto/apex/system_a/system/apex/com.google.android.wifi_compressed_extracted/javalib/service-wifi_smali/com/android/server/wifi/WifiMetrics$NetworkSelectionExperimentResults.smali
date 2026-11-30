.class Lcom/android/server/wifi/WifiMetrics$NetworkSelectionExperimentResults;
.super Ljava/lang/Object;
.source "WifiMetrics.java"


# instance fields
.field public differentSelectionNumChoicesCounter:Lcom/android/server/wifi/util/IntCounter;

.field public sameSelectionNumChoicesCounter:Lcom/android/server/wifi/util/IntCounter;


# direct methods
.method constructor <init>()V
    .registers 4

    .line 716
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 719
    new-instance v0, Lcom/android/server/wifi/util/IntCounter;

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/IntCounter;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$NetworkSelectionExperimentResults;->sameSelectionNumChoicesCounter:Lcom/android/server/wifi/util/IntCounter;

    .line 720
    new-instance v0, Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/IntCounter;-><init>(II)V

    iput-object v0, p0, Lcom/android/server/wifi/WifiMetrics$NetworkSelectionExperimentResults;->differentSelectionNumChoicesCounter:Lcom/android/server/wifi/util/IntCounter;

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 724
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkSelectionExperimentResults{sameSelectionNumChoicesCounter="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/WifiMetrics$NetworkSelectionExperimentResults;->sameSelectionNumChoicesCounter:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", differentSelectionNumChoicesCounter="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/WifiMetrics$NetworkSelectionExperimentResults;->differentSelectionNumChoicesCounter:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
