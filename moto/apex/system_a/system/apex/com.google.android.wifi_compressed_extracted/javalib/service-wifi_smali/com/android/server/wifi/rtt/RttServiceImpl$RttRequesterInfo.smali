.class Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"


# instance fields
.field public lastRangingExecuted:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1956
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 4

    .line 1961
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RttRequesterInfo: lastRangingExecuted="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;->lastRangingExecuted:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 1962
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
