.class public Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;
.super Ljava/lang/Object;
.source "WifiBlocklistMonitor.java"


# instance fields
.field public final displayNotification:Z

.field public final durationMs:I

.field public final threshold:I


# direct methods
.method public constructor <init>(IIZ)V
    .registers 4

    .line 1252
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1253
    iput p1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    .line 1254
    iput p2, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    .line 1255
    iput-boolean p3, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 1268
    :cond_4
    instance-of v1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 1271
    :cond_a
    check-cast p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;

    .line 1272
    iget v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    iget v3, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    if-ne v1, v3, :cond_1f

    iget v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    iget v3, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    if-ne v1, v3, :cond_1f

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    iget-boolean p1, p1, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    if-ne p0, p1, :cond_1f

    return v0

    :cond_1f
    return v2
.end method

.method public hashCode()I
    .registers 3

    .line 1260
    iget v0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 1278
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "threshold="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1279
    iget v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->threshold:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " durationMs="

    .line 1280
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->durationMs:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " displayNotification="

    .line 1281
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lcom/android/server/wifi/WifiBlocklistMonitor$CarrierSpecificEapFailureConfig;->displayNotification:Z

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1282
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
