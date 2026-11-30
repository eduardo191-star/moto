.class public final synthetic Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;

    .line 4
    .line 5
    check-cast p1, Ljava/lang/Integer;

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    packed-switch v0, :pswitch_data_be

    .line 12
    .line 13
    .line 14
    sget-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->INTERNAL_HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 15
    .line 16
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 21
    .line 22
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    new-instance v1, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string p1, " AS record_type_id"

    .line 35
    .line 36
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 44
    .line 45
    invoke-direct {v1, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const/4 v2, 0x1

    .line 49
    iput-boolean v2, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 50
    .line 51
    const-string v2, "model"

    .line 52
    .line 53
    const-string v3, "device_type"

    .line 54
    .line 55
    const-string v4, "app_info_id"

    .line 56
    .line 57
    const-string v5, "manufacturer"

    .line 58
    .line 59
    invoke-static {v4, p1, v5, v2, v3}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    iput-object p1, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 64
    .line 65
    new-instance p1, Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 66
    .line 67
    const-string v2, "device_info_id"

    .line 68
    .line 69
    const-string v3, "row_id"

    .line 70
    .line 71
    const-string v4, "device_info_table"

    .line 72
    .line 73
    invoke-direct {p1, v0, v4, v2, v3}, Lcom/android/server/healthconnect/storage/utils/SqlJoin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    iput-object p1, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mJoinClause:Lcom/android/server/healthconnect/storage/utils/SqlJoin;

    .line 77
    .line 78
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mClock:Ljava/time/Clock;

    .line 79
    .line 80
    invoke-virtual {p0}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    const-wide/16 v2, 0x7

    .line 85
    .line 86
    sget-object p1, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 87
    .line 88
    invoke-virtual {p0, v2, v3, p1}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    .line 93
    .line 94
    .line 95
    move-result-wide p0

    .line 96
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 97
    .line 98
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 99
    .line 100
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 101
    .line 102
    .line 103
    const-string v2, "last_modified_time"

    .line 104
    .line 105
    invoke-virtual {v0, v2, p0, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    .line 106
    .line 107
    .line 108
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 109
    .line 110
    return-object v1

    .line 111
    :pswitch_6e
    sget-object v0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->INTERNAL_HEALTH_CONNECT_MAPPINGS:Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;

    .line 112
    .line 113
    invoke-virtual {v0, p1}, Lcom/android/server/healthconnect/fitness/mappings/InternalHealthConnectMappings;->getDescriptorFor(I)Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;

    .line 114
    .line 115
    .line 116
    move-result-object v0

    .line 117
    iget-object v0, v0, Lcom/android/server/healthconnect/fitness/mappings/InternalDataTypeDescriptor;->mRecordHelper:Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;

    .line 118
    .line 119
    invoke-virtual {v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/RecordHelper;->getMainTableName()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    new-instance v1, Ljava/lang/StringBuilder;

    .line 124
    .line 125
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    const-string p1, " AS record_type_id"

    .line 132
    .line 133
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    new-instance v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;

    .line 141
    .line 142
    invoke-direct {v1, v0}, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    const/4 v0, 0x1

    .line 146
    iput-boolean v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mDistinct:Z

    .line 147
    .line 148
    const-string v0, "app_info_id"

    .line 149
    .line 150
    const-string v2, "recording_method"

    .line 151
    .line 152
    invoke-static {v0, v2, p1}, Ljava/util/List;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/List;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    iput-object p1, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mColumnNames:Ljava/util/List;

    .line 157
    .line 158
    iget-object p0, p0, Lcom/android/server/healthconnect/telemetry/dataquality/CompletenessStatsCollector;->mClock:Ljava/time/Clock;

    .line 159
    .line 160
    invoke-virtual {p0}, Ljava/time/Clock;->instant()Ljava/time/Instant;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    const-wide/16 v2, 0x7

    .line 165
    .line 166
    sget-object p1, Ljava/time/temporal/ChronoUnit;->DAYS:Ljava/time/temporal/ChronoUnit;

    .line 167
    .line 168
    invoke-virtual {p0, v2, v3, p1}, Ljava/time/Instant;->minus(JLjava/time/temporal/TemporalUnit;)Ljava/time/Instant;

    .line 169
    .line 170
    .line 171
    move-result-object p0

    .line 172
    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    .line 173
    .line 174
    .line 175
    move-result-wide p0

    .line 176
    new-instance v0, Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 177
    .line 178
    sget-object v2, Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;->AND:Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;

    .line 179
    .line 180
    invoke-direct {v0, v2}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;-><init>(Lcom/android/server/healthconnect/storage/utils/WhereClauses$LogicalOperator;)V

    .line 181
    .line 182
    .line 183
    const-string v2, "last_modified_time"

    .line 184
    .line 185
    invoke-virtual {v0, v2, p0, p1}, Lcom/android/server/healthconnect/storage/utils/WhereClauses;->addWhereLaterThanTimeClause(Ljava/lang/String;J)V

    .line 186
    .line 187
    .line 188
    iput-object v0, v1, Lcom/android/server/healthconnect/storage/request/ReadTableRequest;->mWhereClauses:Lcom/android/server/healthconnect/storage/utils/WhereClauses;

    .line 189
    .line 190
    return-object v1

    .line 191
    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_6e
    .end packed-switch
.end method
