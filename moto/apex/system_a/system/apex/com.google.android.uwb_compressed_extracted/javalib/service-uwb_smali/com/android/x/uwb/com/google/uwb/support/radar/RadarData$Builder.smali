.class public final Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
.super Ljava/lang/Object;
.source "RadarData.java"


# instance fields
.field private mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

.field private mSweepData:Ljava/util/List;

.field private mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 152
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 154
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 155
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 156
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 157
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 158
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepData:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addSweepData(Lcom/android/x/uwb/com/google/uwb/support/radar/RadarSweepData;)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
    .registers 3

    .line 198
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public build()Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;
    .registers 9

    .line 204
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-virtual {v0}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepData:Ljava/util/List;

    .line 205
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_1e

    .line 206
    :cond_17
    const-string p0, "No radar sweep data"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 208
    :cond_1e
    :goto_1e
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 209
    invoke-virtual {v1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 210
    invoke-virtual {v2}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 211
    invoke-virtual {v3}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 212
    invoke-virtual {v4}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iget-object v5, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    .line 213
    invoke-virtual {v5}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepData:Ljava/util/List;

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v7}, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData;-><init>(IIIIILjava/util/List;Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$1;)V

    return-object v0
.end method

.method public setBitsPerSample(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
    .registers 3

    .line 180
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mBitsPerSample:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setRadarDataType(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
    .registers 3

    .line 168
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mRadarDataType:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSamplesPerSweep(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
    .registers 3

    .line 174
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSamplesPerSweep:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setStatusCode(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
    .registers 3

    .line 162
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mStatusCode:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method

.method public setSweepOffset(I)Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;
    .registers 3

    .line 186
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/radar/RadarData$Builder;->mSweepOffset:Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/android/x/uwb/com/google/uwb/support/base/RequiredParam;->set(Ljava/lang/Object;)V

    return-object p0
.end method
