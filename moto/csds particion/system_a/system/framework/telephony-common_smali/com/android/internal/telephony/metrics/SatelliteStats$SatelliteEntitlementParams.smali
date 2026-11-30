.class public Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;
.super Ljava/lang/Object;
.source "SatelliteStats.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/metrics/SatelliteStats;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "SatelliteEntitlementParams"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;
    }
.end annotation


# instance fields
.field private final blacklist mCarrierId:I

.field private final blacklist mCount:I

.field private final blacklist mEntitlementStatus:I

.field private final blacklist mIsRetry:Z

.field private final blacklist mResult:I

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/metrics/SatelliteStats;


# direct methods
.method private constructor blacklist <init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1777
    iput-object p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->this$0:Lcom/android/internal/telephony/metrics/SatelliteStats;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1778
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->-$$Nest$fgetmCarrierId(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mCarrierId:I

    .line 1779
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->-$$Nest$fgetmResult(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mResult:I

    .line 1780
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->-$$Nest$fgetmEntitlementStatus(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mEntitlementStatus:I

    .line 1781
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->-$$Nest$fgetmIsRetry(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mIsRetry:Z

    .line 1782
    invoke-static {p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;->-$$Nest$fgetmCount(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)I

    move-result p1

    iput p1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mCount:I

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;-><init>(Lcom/android/internal/telephony/metrics/SatelliteStats;Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams$Builder;)V

    return-void
.end method


# virtual methods
.method public blacklist getCarrierId()I
    .registers 1

    .line 1786
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mCarrierId:I

    return p0
.end method

.method public blacklist getCount()I
    .registers 1

    .line 1802
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mCount:I

    return p0
.end method

.method public blacklist getEntitlementStatus()I
    .registers 1

    .line 1794
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mEntitlementStatus:I

    return p0
.end method

.method public blacklist getIsRetry()Z
    .registers 1

    .line 1798
    iget-boolean p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mIsRetry:Z

    return p0
.end method

.method public blacklist getResult()I
    .registers 1

    .line 1790
    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mResult:I

    return p0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 1872
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SatelliteEntitlementParams(carrierId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mCarrierId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", result="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mResult:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", entitlementStatus="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mEntitlementStatus:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", isRetry="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mIsRetry:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteEntitlementParams;->mCount:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
