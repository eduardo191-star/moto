.class Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;
.super Ljava/lang/Object;
.source "RttMetrics.java"


# instance fields
.field public measuredDistanceHistogram:Landroid/util/SparseIntArray;

.field public numCalls:I

.field public numIndividualCalls:I

.field public numRequestsHistogram:Landroid/util/SparseIntArray;

.field public perUidInfo:Landroid/util/SparseArray;

.field public requestGapHistogram:Landroid/util/SparseIntArray;

.field public statusHistogram:Landroid/util/SparseIntArray;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/rtt/RttMetrics;)V
    .registers 2

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->perUidInfo:Landroid/util/SparseArray;

    .line 118
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numRequestsHistogram:Landroid/util/SparseIntArray;

    .line 119
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->requestGapHistogram:Landroid/util/SparseIntArray;

    .line 120
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->statusHistogram:Landroid/util/SparseIntArray;

    .line 121
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->measuredDistanceHistogram:Landroid/util/SparseIntArray;

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/rtt/RttMetrics-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;-><init>(Lcom/android/server/wifi/rtt/RttMetrics;)V

    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .registers 3

    .line 125
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "numCalls="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numCalls:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", numIndividualCalls="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numIndividualCalls:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", perUidInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->perUidInfo:Landroid/util/SparseArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", numRequestsHistogram="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->numRequestsHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", requestGapHistogram="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->requestGapHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", statusHistogram="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->statusHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", measuredDistanceHistogram="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttMetrics$PerPeerTypeInfo;->measuredDistanceHistogram:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
