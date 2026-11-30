.class public final synthetic Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

.field public synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 11

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->$r8$classId:I

    .line 2
    .line 3
    const-wide/16 v1, 0x0

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_b0

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 9
    .line 10
    iget p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$1:I

    .line 11
    .line 12
    check-cast p1, Ljava/lang/Long;

    .line 13
    .line 14
    check-cast p2, Ljava/util/Map;

    .line 15
    .line 16
    iget-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 19
    .line 20
    .line 21
    move-result-wide v2

    .line 22
    invoke-static {v1, v2, v3}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_20

    .line 31
    .line 32
    goto :goto_31

    .line 33
    :cond_20
    new-instance v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;

    .line 34
    .line 35
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object v0, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 39
    .line 40
    iput-object p1, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;->f$1:Ljava/util/Optional;

    .line 41
    .line 42
    iput p0, v1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;->f$2:I

    .line 43
    .line 44
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 45
    .line 46
    .line 47
    invoke-interface {p2, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 48
    .line 49
    .line 50
    :goto_31
    return-void

    .line 51
    :pswitch_32
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 52
    .line 53
    iget p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$1:I

    .line 54
    .line 55
    check-cast p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;

    .line 56
    .line 57
    check-cast p2, Ljava/lang/Integer;

    .line 58
    .line 59
    iget-object v3, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 60
    .line 61
    iget-wide v4, p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->appId:J

    .line 62
    .line 63
    invoke-static {v3, v4, v5}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    invoke-virtual {v3}, Ljava/util/Optional;->isEmpty()Z

    .line 68
    .line 69
    .line 70
    move-result v4

    .line 71
    if-nez v4, :cond_71

    .line 72
    .line 73
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-nez v4, :cond_4f

    .line 78
    .line 79
    goto :goto_71

    .line 80
    :cond_4f
    iget-object p1, p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$SessionKey;->session:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;

    .line 81
    .line 82
    iget-wide v4, p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->endTime:J

    .line 83
    .line 84
    iget-wide v6, p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$TimeRange;->startTime:J

    .line 85
    .line 86
    sub-long/2addr v4, v6

    .line 87
    cmp-long p1, v4, v1

    .line 88
    .line 89
    if-gtz p1, :cond_5b

    .line 90
    .line 91
    goto :goto_71

    .line 92
    :cond_5b
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    int-to-long p1, p1

    .line 97
    div-long/2addr v4, p1

    .line 98
    new-instance p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;

    .line 99
    .line 100
    invoke-virtual {v3}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p2

    .line 104
    check-cast p2, Ljava/lang/String;

    .line 105
    .line 106
    invoke-direct {p1, p0, v4, v5, p2}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;-><init>(IJLjava/lang/String;)V

    .line 107
    .line 108
    .line 109
    iget-object p0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mActiveStats:Ljava/util/List;

    .line 110
    .line 111
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    :cond_71
    :goto_71
    return-void

    .line 115
    :pswitch_72
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 116
    .line 117
    iget p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda9;->f$1:I

    .line 118
    .line 119
    check-cast p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;

    .line 120
    .line 121
    check-cast p2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;

    .line 122
    .line 123
    iget-wide v3, p2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mRecordCount:J

    .line 124
    .line 125
    cmp-long v1, v3, v1

    .line 126
    .line 127
    if-nez v1, :cond_81

    .line 128
    .line 129
    goto :goto_af

    .line 130
    :cond_81
    iget-object v1, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mAppInfoHelper:Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;

    .line 131
    .line 132
    iget-wide v2, p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->appId:J

    .line 133
    .line 134
    invoke-static {v1, v2, v3}, Lcom/android/server/healthconnect/telemetry/dataquality/DataQualityUtils;->getPackageName(Lcom/android/server/healthconnect/common/metadata/AppInfoHelper;J)Ljava/util/Optional;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    invoke-virtual {v1}, Ljava/util/Optional;->isEmpty()Z

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    if-eqz v2, :cond_90

    .line 143
    .line 144
    goto :goto_af

    .line 145
    :cond_90
    iget-wide v2, p2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mTotalDuration:J

    .line 146
    .line 147
    iget-wide v4, p2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$IntervalAggregator;->mRecordCount:J

    .line 148
    .line 149
    div-long/2addr v2, v4

    .line 150
    new-instance p2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;

    .line 151
    .line 152
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    check-cast v1, Ljava/lang/String;

    .line 157
    .line 158
    invoke-direct {p2, p0, v2, v3, v1}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;-><init>(IJLjava/lang/String;)V

    .line 159
    .line 160
    .line 161
    iget-boolean p0, p1, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$StatsKey;->isActive:Z

    .line 162
    .line 163
    if-eqz p0, :cond_aa

    .line 164
    .line 165
    iget-object p0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mActiveStats:Ljava/util/List;

    .line 166
    .line 167
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    goto :goto_af

    .line 171
    :cond_aa
    iget-object p0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mPassiveStats:Ljava/util/List;

    .line 172
    .line 173
    invoke-interface {p0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    .line 175
    .line 176
    :goto_af
    return-void

    .line 177
    :pswitch_data_b0
    .packed-switch 0x0
        :pswitch_72
        :pswitch_32
    .end packed-switch
.end method
