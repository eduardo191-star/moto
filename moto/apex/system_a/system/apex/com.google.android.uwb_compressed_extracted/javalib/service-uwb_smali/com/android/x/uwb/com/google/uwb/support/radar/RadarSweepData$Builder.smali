.class public final Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;
.super Ljava/lang/Object;
.source "RadarSweepData.java"


# instance fields
.field private mSampleData:[B

.field private mSequenceNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mTimestamp:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mVendorSpecificData:[B


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSequenceNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 135
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mTimestamp:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;
    .registers 10

    .line 165
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSequenceNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_59

    .line 168
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mTimestamp:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_53

    .line 171
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSampleData:[B

    if-eqz v0, :cond_4c

    array-length v0, v0

    if-eqz v0, :cond_4c

    .line 174
    new-instance v1, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSequenceNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 175
    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mTimestamp:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    iget-object v6, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mVendorSpecificData:[B

    iget-object v7, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSampleData:[B

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;-><init>(JJ[B[BLcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$1;)V

    return-object v1

    .line 172
    :cond_4c
    const-string p0, "Empty radar sample data"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_51
    const/4 p0, 0x0

    return-object p0

    .line 169
    :cond_53
    const-string p0, "Invalid timestamp"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_51

    .line 166
    :cond_59
    const-string p0, "Invalid sequence number"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_51
.end method

.method public setSampleData([B)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;
    .registers 2

    .line 159
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSampleData:[B

    return-object p0
.end method

.method public setSequenceNumber(J)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;
    .registers 4

    .line 141
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mSequenceNumber:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setTimestamp(J)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;
    .registers 4

    .line 147
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mTimestamp:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setVendorSpecificData([B)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;
    .registers 2

    .line 153
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData$Builder;->mVendorSpecificData:[B

    return-object p0
.end method
