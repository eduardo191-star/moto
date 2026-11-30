.class public Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;
.super Ljava/lang/Object;
.source "UwbAdvertiseManager.java"


# instance fields
.field private final mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

.field private final mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDeviceConfigFacade(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;)Lcom/android/server/uwb/DeviceConfigFacade;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    return-object p0
.end method

.method public constructor <init>(Lcom/android/server/uwb/UwbInjector;Lcom/android/server/uwb/DeviceConfigFacade;)V
    .registers 4

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 41
    iput-object p1, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    .line 42
    iput-object p2, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    return-void
.end method

.method private addAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;
    .registers 5

    .line 157
    new-instance v0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;-><init>(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;JLcom/android/server/uwb/advertisement/UwbAdvertiseManager-IA;)V

    .line 158
    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private checkAndRemoveStaleAdvertiseTarget([B)V
    .registers 4

    .line 104
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->macAddressByteArrayToLong([B)J

    move-result-wide v0

    .line 105
    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->getAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    move-result-object p1

    if-nez p1, :cond_b

    goto :goto_14

    .line 110
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->isWithinTimeThreshold(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z

    move-result p1

    if-nez p1, :cond_14

    .line 111
    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->removeAdvertiseTarget(J)V

    :cond_14
    :goto_14
    return-void
.end method

.method private getOrAddAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;
    .registers 4

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->isAdvertiseTargetExist(J)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 145
    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    return-object p0

    .line 147
    :cond_13
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->addAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    move-result-object p0

    return-object p0
.end method

.method private isAdvertiseTargetExist(J)Z
    .registers 3

    .line 153
    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private isWithinCriterionVariance(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z
    .registers 8

    .line 88
    invoke-virtual {p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->isVarianceCalculated()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 92
    :cond_8
    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getAdvertiseTrustedVarianceValue()I

    move-result p0

    .line 93
    invoke-static {p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->-$$Nest$mgetVarianceOfAzimuth(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)D

    move-result-wide v2

    int-to-double v4, p0

    cmpl-double p0, v2, v4

    if-lez p0, :cond_18

    return v1

    .line 97
    :cond_18
    invoke-static {p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->-$$Nest$mgetVarianceOfElevation(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)D

    move-result-wide p0

    cmpl-double p0, p0, v4

    if-lez p0, :cond_21

    return v1

    :cond_21
    const/4 p0, 0x1

    return p0
.end method

.method private isWithinTimeThreshold(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z
    .registers 6

    .line 116
    iget-object v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 117
    invoke-static {p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->-$$Nest$mgetLastUpdatedTime(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mDeviceConfigFacade:Lcom/android/server/uwb/DeviceConfigFacade;

    .line 118
    invoke-virtual {p0}, Lcom/android/server/uwb/DeviceConfigFacade;->getAdvertiseTimeThresholdMillis()I

    move-result p0

    int-to-long p0, p0

    cmp-long p0, v0, p0

    if-lez p0, :cond_18

    const/4 p0, 0x0

    return p0

    :cond_18
    const/4 p0, 0x1

    return p0
.end method

.method private updateAdvertiseTargetInfo(Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;
    .registers 6

    .line 126
    iget-object v0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    .line 127
    invoke-virtual {p1}, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->getMacAddress()[B

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->macAddressByteArrayToLong([B)J

    move-result-wide v2

    .line 129
    invoke-direct {p0, v2, v3}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->getOrAddAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    move-result-object p0

    .line 130
    invoke-static {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->-$$Nest$mcalculateAoaVariance(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V

    .line 131
    invoke-static {p0, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->-$$Nest$mupdateLastMeasuredTime(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;J)V

    return-object p0
.end method


# virtual methods
.method public getAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;
    .registers 4

    .line 139
    invoke-direct {p0, p1, p2}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->isAdvertiseTargetExist(J)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    return-object p0

    :cond_13
    const/4 p0, 0x0

    return-object p0
.end method

.method public isPointedTarget([B)Z
    .registers 4

    .line 51
    invoke-static {p1}, Lcom/android/server/uwb/util/DataTypeConversionUtil;->macAddressByteArrayToLong([B)J

    move-result-wide v0

    .line 50
    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->getAdvertiseTarget(J)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_c

    return v0

    .line 56
    :cond_c
    invoke-static {p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;->-$$Nest$misWithinCriterionAngle(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z

    move-result v1

    if-nez v1, :cond_13

    return v0

    .line 59
    :cond_13
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->isWithinCriterionVariance(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z

    move-result v1

    if-nez v1, :cond_1a

    return v0

    .line 63
    :cond_1a
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->isWithinTimeThreshold(Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;)Z

    move-result p0

    if-nez p0, :cond_21

    return v0

    :cond_21
    const/4 p0, 0x1

    return p0
.end method

.method public removeAdvertiseTarget(J)V
    .registers 3

    .line 84
    iget-object p0, p0, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->mAdvertiseTargetMap:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public updateAdvertiseTarget(Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)V
    .registers 3

    .line 74
    iget-object v0, p1, Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;->mMacAddress:[B

    invoke-direct {p0, v0}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->checkAndRemoveStaleAdvertiseTarget([B)V

    .line 77
    invoke-direct {p0, p1}, Lcom/android/server/uwb/advertisement/UwbAdvertiseManager;->updateAdvertiseTargetInfo(Lcom/android/server/uwb/data/UwbOwrAoaMeasurement;)Lcom/android/server/uwb/advertisement/UwbAdvertiseManager$UwbAdvertiseTarget;

    return-void
.end method
