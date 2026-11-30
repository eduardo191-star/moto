.class public final synthetic Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

.field public synthetic f$1:Ljava/util/Optional;

.field public synthetic f$2:I


# virtual methods
.method public final accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;->f$1:Ljava/util/Optional;

    .line 4
    .line 5
    iget p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$$ExternalSyntheticLambda14;->f$2:I

    .line 6
    .line 7
    check-cast p1, Ljava/lang/Integer;

    .line 8
    .line 9
    check-cast p2, Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-eqz p1, :cond_11

    .line 16
    .line 17
    return-void

    .line 18
    :cond_11
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    const/4 v2, 0x1

    .line 23
    if-ne p1, v2, :cond_1c

    .line 24
    .line 25
    const-wide/32 p1, 0x5265c00

    .line 26
    .line 27
    .line 28
    goto :goto_82

    .line 29
    :cond_1c
    invoke-static {p2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 30
    .line 31
    .line 32
    new-instance p1, Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 35
    .line 36
    .line 37
    move v3, v2

    .line 38
    :goto_25
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 39
    .line 40
    .line 41
    move-result v4

    .line 42
    if-ge v3, v4, :cond_4c

    .line 43
    .line 44
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    check-cast v4, Ljava/lang/Long;

    .line 49
    .line 50
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    .line 51
    .line 52
    .line 53
    move-result-wide v4

    .line 54
    add-int/lit8 v6, v3, -0x1

    .line 55
    .line 56
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    check-cast v6, Ljava/lang/Long;

    .line 61
    .line 62
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    .line 63
    .line 64
    .line 65
    move-result-wide v6

    .line 66
    sub-long/2addr v4, v6

    .line 67
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 68
    .line 69
    .line 70
    move-result-object v4

    .line 71
    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    add-int/lit8 v3, v3, 0x1

    .line 75
    .line 76
    goto :goto_25

    .line 77
    :cond_4c
    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 81
    .line 82
    .line 83
    move-result p2

    .line 84
    div-int/lit8 p2, p2, 0x2

    .line 85
    .line 86
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    rem-int/lit8 v3, v3, 0x2

    .line 91
    .line 92
    if-ne v3, v2, :cond_68

    .line 93
    .line 94
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    check-cast p1, Ljava/lang/Long;

    .line 99
    .line 100
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 101
    .line 102
    .line 103
    move-result-wide p1

    .line 104
    goto :goto_82

    .line 105
    :cond_68
    add-int/lit8 v2, p2, -0x1

    .line 106
    .line 107
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v2

    .line 111
    check-cast v2, Ljava/lang/Long;

    .line 112
    .line 113
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 114
    .line 115
    .line 116
    move-result-wide v2

    .line 117
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p1

    .line 121
    check-cast p1, Ljava/lang/Long;

    .line 122
    .line 123
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    .line 124
    .line 125
    .line 126
    move-result-wide p1

    .line 127
    add-long/2addr p1, v2

    .line 128
    const-wide/16 v2, 0x2

    .line 129
    .line 130
    div-long/2addr p1, v2

    .line 131
    :goto_82
    new-instance v2, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;

    .line 132
    .line 133
    invoke-virtual {v1}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    check-cast v1, Ljava/lang/String;

    .line 138
    .line 139
    invoke-direct {v2, p0, p1, p2, v1}, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector$GranularityStats;-><init>(IJLjava/lang/String;)V

    .line 140
    .line 141
    .line 142
    iget-object p0, v0, Lcom/android/server/healthconnect/telemetry/dataquality/DataGranularityStatsCollector;->mPassiveStats:Ljava/util/List;

    .line 143
    .line 144
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    return-void
.end method
