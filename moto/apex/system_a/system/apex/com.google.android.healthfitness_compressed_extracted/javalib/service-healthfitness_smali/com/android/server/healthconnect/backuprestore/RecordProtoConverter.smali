.class public final Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public final mDataTypeClassMap:Ljava/util/Map;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getInstance()Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Landroid/health/connect/internal/datatypes/utils/HealthConnectMappings;->getRecordIdToInternalRecordClassMap()Ljava/util/Map;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;->mDataTypeClassMap:Ljava/util/Map;

    .line 13
    .line 14
    return-void
.end method

.method public static getRecordTypeId(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;)I
    .registers 3

    .line 1
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->hasIntervalRecord()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_67

    .line 7
    .line 8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getIntervalRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    packed-switch p0, :pswitch_data_ce

    .line 21
    .line 22
    .line 23
    new-instance p0, Ljava/lang/RuntimeException;

    .line 24
    .line 25
    invoke-direct {p0, v1, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 26
    .line 27
    .line 28
    throw p0

    .line 29
    :pswitch_1c
    const-string p0, "Interval record not set"

    .line 30
    .line 31
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    :goto_21
    const/4 p0, 0x0

    .line 35
    return p0

    .line 36
    :pswitch_23
    const/4 p0, 0x6

    .line 37
    return p0

    .line 38
    :pswitch_25
    const/16 p0, 0x9

    .line 39
    .line 40
    return p0

    .line 41
    :pswitch_28
    const/16 p0, 0x2c

    .line 42
    .line 43
    return p0

    .line 44
    :pswitch_2b
    const/16 p0, 0xf

    .line 45
    .line 46
    return p0

    .line 47
    :pswitch_2e
    const/4 p0, 0x1

    .line 48
    return p0

    .line 49
    :pswitch_30
    const/16 p0, 0xe

    .line 50
    .line 51
    return p0

    .line 52
    :pswitch_33
    const/16 p0, 0x26

    .line 53
    .line 54
    return p0

    .line 55
    :pswitch_36
    const/16 p0, 0x27

    .line 56
    .line 57
    return p0

    .line 58
    :pswitch_39
    const/16 p0, 0xd

    .line 59
    .line 60
    return p0

    .line 61
    :pswitch_3c
    const/16 p0, 0x28

    .line 62
    .line 63
    return p0

    .line 64
    :pswitch_3f
    const/16 p0, 0x8

    .line 65
    .line 66
    return p0

    .line 67
    :pswitch_42
    const/16 p0, 0x2b

    .line 68
    .line 69
    return p0

    .line 70
    :pswitch_45
    const/16 p0, 0x29

    .line 71
    .line 72
    return p0

    .line 73
    :pswitch_48
    const/16 p0, 0xa

    .line 74
    .line 75
    return p0

    .line 76
    :pswitch_4b
    const/16 p0, 0x2e

    .line 77
    .line 78
    return p0

    .line 79
    :pswitch_4e
    const/4 p0, 0x3

    .line 80
    return p0

    .line 81
    :pswitch_50
    const/16 p0, 0xb

    .line 82
    .line 83
    return p0

    .line 84
    :pswitch_53
    const/4 p0, 0x5

    .line 85
    return p0

    .line 86
    :pswitch_55
    const/16 p0, 0x25

    .line 87
    .line 88
    return p0

    .line 89
    :pswitch_58
    const/4 p0, 0x4

    .line 90
    return p0

    .line 91
    :pswitch_5a
    const/4 p0, 0x7

    .line 92
    return p0

    .line 93
    :pswitch_5c
    const/16 p0, 0xc

    .line 94
    .line 95
    return p0

    .line 96
    :pswitch_5f
    const/16 p0, 0x2d

    .line 97
    .line 98
    return p0

    .line 99
    :pswitch_62
    const/16 p0, 0x2a

    .line 100
    .line 101
    return p0

    .line 102
    :pswitch_65
    const/4 p0, 0x2

    .line 103
    return p0

    .line 104
    :cond_67
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->hasInstantRecord()Z

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    if-eqz v0, :cond_c7

    .line 109
    .line 110
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getInstantRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 119
    .line 120
    .line 121
    move-result p0

    .line 122
    packed-switch p0, :pswitch_data_106

    .line 123
    .line 124
    .line 125
    new-instance p0, Ljava/lang/RuntimeException;

    .line 126
    .line 127
    invoke-direct {p0, v1, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 128
    .line 129
    .line 130
    throw p0

    .line 131
    :pswitch_82
    const-string p0, "Instant record not set"

    .line 132
    .line 133
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    goto :goto_21

    .line 137
    :pswitch_88
    const/16 p0, 0x1a

    .line 138
    .line 139
    return p0

    .line 140
    :pswitch_8b
    const/16 p0, 0x12

    .line 141
    .line 142
    return p0

    .line 143
    :pswitch_8e
    const/16 p0, 0x1c

    .line 144
    .line 145
    return p0

    .line 146
    :pswitch_91
    const/16 p0, 0x21

    .line 147
    .line 148
    return p0

    .line 149
    :pswitch_94
    const/16 p0, 0x1f

    .line 150
    .line 151
    return p0

    .line 152
    :pswitch_97
    const/16 p0, 0x16

    .line 153
    .line 154
    return p0

    .line 155
    :pswitch_9a
    const/16 p0, 0x1e

    .line 156
    .line 157
    return p0

    .line 158
    :pswitch_9d
    const/16 p0, 0x15

    .line 159
    .line 160
    return p0

    .line 161
    :pswitch_a0
    const/16 p0, 0x1b

    .line 162
    .line 163
    return p0

    .line 164
    :pswitch_a3
    const/16 p0, 0x24

    .line 165
    .line 166
    return p0

    .line 167
    :pswitch_a6
    const/16 p0, 0x18

    .line 168
    .line 169
    return p0

    .line 170
    :pswitch_a9
    const/16 p0, 0x23

    .line 171
    .line 172
    return p0

    .line 173
    :pswitch_ac
    const/16 p0, 0x13

    .line 174
    .line 175
    return p0

    .line 176
    :pswitch_af
    const/16 p0, 0x20

    .line 177
    .line 178
    return p0

    .line 179
    :pswitch_b2
    const/16 p0, 0x22

    .line 180
    .line 181
    return p0

    .line 182
    :pswitch_b5
    const/16 p0, 0x1d

    .line 183
    .line 184
    return p0

    .line 185
    :pswitch_b8
    const/16 p0, 0x11

    .line 186
    .line 187
    return p0

    .line 188
    :pswitch_bb
    const/16 p0, 0x17

    .line 189
    .line 190
    return p0

    .line 191
    :pswitch_be
    const/16 p0, 0x19

    .line 192
    .line 193
    return p0

    .line 194
    :pswitch_c1
    const/16 p0, 0x10

    .line 195
    .line 196
    return p0

    .line 197
    :pswitch_c4
    const/16 p0, 0x14

    .line 198
    .line 199
    return p0

    .line 200
    :cond_c7
    const-string p0, "Record proto doesn\'t have a sub record defined."

    .line 201
    .line 202
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    goto/16 :goto_21

    .line 206
    .line 207
    :pswitch_data_ce
    .packed-switch 0x0
        :pswitch_65
        :pswitch_62
        :pswitch_5f
        :pswitch_5c
        :pswitch_5a
        :pswitch_58
        :pswitch_55
        :pswitch_53
        :pswitch_50
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2e
        :pswitch_2b
        :pswitch_28
        :pswitch_25
        :pswitch_23
        :pswitch_1c
    .end packed-switch

    .line 208
    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    .line 214
    .line 215
    .line 216
    .line 217
    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    .line 225
    .line 226
    .line 227
    .line 228
    .line 229
    .line 230
    .line 231
    .line 232
    .line 233
    .line 234
    .line 235
    .line 236
    .line 237
    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    :pswitch_data_106
    .packed-switch 0x0
        :pswitch_c4
        :pswitch_c1
        :pswitch_be
        :pswitch_bb
        :pswitch_b8
        :pswitch_b5
        :pswitch_b2
        :pswitch_af
        :pswitch_ac
        :pswitch_a9
        :pswitch_a6
        :pswitch_a3
        :pswitch_a0
        :pswitch_9d
        :pswitch_9a
        :pswitch_97
        :pswitch_94
        :pswitch_91
        :pswitch_8e
        :pswitch_8b
        :pswitch_88
        :pswitch_82
    .end packed-switch
.end method


# virtual methods
.method public final toRecordInternal(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;)Landroid/health/connect/internal/datatypes/RecordInternal;
    .registers 7

    .line 1
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getSubRecordCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const-string v1, "Unknown record type "

    .line 10
    .line 11
    if-eqz v0, :cond_1df

    .line 12
    .line 13
    const/4 v2, 0x1

    .line 14
    if-ne v0, v2, :cond_1d6

    .line 15
    .line 16
    invoke-static {p1}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;->getRecordTypeId(Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    iget-object p0, p0, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter;->mDataTypeClassMap:Ljava/util/Map;

    .line 21
    .line 22
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    check-cast p0, Ljava/lang/Class;

    .line 31
    .line 32
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    const/4 v0, 0x0

    .line 36
    new-array v0, v0, [Ljava/lang/Class;

    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    invoke-virtual {p0, v0}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p0, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    check-cast p0, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 48
    .line 49
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getInstantRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    move-object v2, p0

    .line 54
    check-cast v2, Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 55
    .line 56
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getTime()J

    .line 57
    .line 58
    .line 59
    move-result-wide v3

    .line 60
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->setTime(J)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getZoneOffset()I

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    invoke-virtual {v3, v4}, Landroid/health/connect/internal/datatypes/InstantRecordInternal;->setZoneOffset(I)Landroid/health/connect/internal/datatypes/InstantRecordInternal;

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 72
    .line 73
    .line 74
    move-result-object v3

    .line 75
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 76
    .line 77
    .line 78
    move-result v3

    .line 79
    packed-switch v3, :pswitch_data_7c2

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord$DataCase;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-static {p0, v1}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    const/4 p0, 0x0

    .line 90
    return-object p0

    .line 91
    :pswitch_5a
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getWeight()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    check-cast v2, Landroid/health/connect/internal/datatypes/WeightRecordInternal;

    .line 96
    .line 97
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Weight;->getWeight()D

    .line 98
    .line 99
    .line 100
    move-result-wide v0

    .line 101
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/WeightRecordInternal;->setWeight(D)Landroid/health/connect/internal/datatypes/WeightRecordInternal;

    .line 102
    .line 103
    .line 104
    goto/16 :goto_760

    .line 105
    .line 106
    :pswitch_69
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getVo2Max()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    check-cast v2, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;

    .line 111
    .line 112
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;->getMeasurementMethod()I

    .line 113
    .line 114
    .line 115
    move-result v1

    .line 116
    invoke-virtual {v2, v1}, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;->setMeasurementMethod(I)Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Vo2Max;->getVo2MillilitersPerMinuteKilogram()D

    .line 121
    .line 122
    .line 123
    move-result-wide v2

    .line 124
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;->setVo2MillilitersPerMinuteKilogram(D)Landroid/health/connect/internal/datatypes/Vo2MaxRecordInternal;

    .line 125
    .line 126
    .line 127
    goto/16 :goto_760

    .line 128
    .line 129
    :pswitch_80
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getSexualActivity()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    check-cast v2, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 134
    .line 135
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SexualActivity;->getProtectionUsed()I

    .line 136
    .line 137
    .line 138
    move-result v0

    .line 139
    invoke-virtual {v2, v0}, Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;->setProtectionUsed(I)Landroid/health/connect/internal/datatypes/SexualActivityRecordInternal;

    .line 140
    .line 141
    .line 142
    goto/16 :goto_760

    .line 143
    .line 144
    :pswitch_8f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getRestingHeartRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    check-cast v2, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 149
    .line 150
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RestingHeartRate;->getBeatsPerMinute()I

    .line 151
    .line 152
    .line 153
    move-result v0

    .line 154
    invoke-virtual {v2, v0}, Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;->setBeatsPerMinute(I)Landroid/health/connect/internal/datatypes/RestingHeartRateRecordInternal;

    .line 155
    .line 156
    .line 157
    goto/16 :goto_760

    .line 158
    .line 159
    :pswitch_9e
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getRespiratoryRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    check-cast v2, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 164
    .line 165
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$RespiratoryRate;->getRate()D

    .line 166
    .line 167
    .line 168
    move-result-wide v0

    .line 169
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;->setRate(D)Landroid/health/connect/internal/datatypes/RespiratoryRateRecordInternal;

    .line 170
    .line 171
    .line 172
    goto/16 :goto_760

    .line 173
    .line 174
    :pswitch_ad
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getOxygenSaturation()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    check-cast v2, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 179
    .line 180
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OxygenSaturation;->getPercentage()D

    .line 181
    .line 182
    .line 183
    move-result-wide v0

    .line 184
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;->setPercentage(D)Landroid/health/connect/internal/datatypes/OxygenSaturationRecordInternal;

    .line 185
    .line 186
    .line 187
    goto/16 :goto_760

    .line 188
    .line 189
    :pswitch_bc
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getOvulationTest()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    check-cast v2, Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;

    .line 194
    .line 195
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$OvulationTest;->getResult()I

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    invoke-virtual {v2, v0}, Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;->setResult(I)Landroid/health/connect/internal/datatypes/OvulationTestRecordInternal;

    .line 200
    .line 201
    .line 202
    goto/16 :goto_760

    .line 203
    .line 204
    :pswitch_cb
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getMenstruationFlow()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    check-cast v2, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 209
    .line 210
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstruationFlow;->getFlow()I

    .line 211
    .line 212
    .line 213
    move-result v0

    .line 214
    invoke-virtual {v2, v0}, Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;->setFlow(I)Landroid/health/connect/internal/datatypes/MenstruationFlowRecordInternal;

    .line 215
    .line 216
    .line 217
    goto/16 :goto_760

    .line 218
    .line 219
    :pswitch_da
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getLeanBodyMass()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;

    .line 220
    .line 221
    .line 222
    move-result-object v0

    .line 223
    check-cast v2, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 224
    .line 225
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$LeanBodyMass;->getMass()D

    .line 226
    .line 227
    .line 228
    move-result-wide v0

    .line 229
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;->setMass(D)Landroid/health/connect/internal/datatypes/LeanBodyMassRecordInternal;

    .line 230
    .line 231
    .line 232
    goto/16 :goto_760

    .line 233
    .line 234
    :pswitch_e9
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getHeight()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;

    .line 235
    .line 236
    .line 237
    move-result-object v0

    .line 238
    check-cast v2, Landroid/health/connect/internal/datatypes/HeightRecordInternal;

    .line 239
    .line 240
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Height;->getHeight()D

    .line 241
    .line 242
    .line 243
    move-result-wide v0

    .line 244
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/HeightRecordInternal;->setHeight(D)Landroid/health/connect/internal/datatypes/HeightRecordInternal;

    .line 245
    .line 246
    .line 247
    goto/16 :goto_760

    .line 248
    .line 249
    :pswitch_f8
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getHeartRateVariabilityRmssd()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;

    .line 250
    .line 251
    .line 252
    move-result-object v0

    .line 253
    check-cast v2, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 254
    .line 255
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRateVariabilityRmssd;->getHeartRateVariabilityMillis()D

    .line 256
    .line 257
    .line 258
    move-result-wide v0

    .line 259
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;->setHeartRateVariabilityMillis(D)Landroid/health/connect/internal/datatypes/HeartRateVariabilityRmssdRecordInternal;

    .line 260
    .line 261
    .line 262
    goto/16 :goto_760

    .line 263
    .line 264
    :pswitch_107
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getCervicalMucus()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;

    .line 265
    .line 266
    .line 267
    move-result-object v0

    .line 268
    check-cast v2, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;

    .line 269
    .line 270
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;->getSensation()I

    .line 271
    .line 272
    .line 273
    move-result v1

    .line 274
    invoke-virtual {v2, v1}, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;->setSensation(I)Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;

    .line 275
    .line 276
    .line 277
    move-result-object v1

    .line 278
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CervicalMucus;->getAppearance()I

    .line 279
    .line 280
    .line 281
    move-result v0

    .line 282
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;->setAppearance(I)Landroid/health/connect/internal/datatypes/CervicalMucusRecordInternal;

    .line 283
    .line 284
    .line 285
    goto/16 :goto_760

    .line 286
    .line 287
    :pswitch_11e
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBoneMass()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;

    .line 288
    .line 289
    .line 290
    move-result-object v0

    .line 291
    check-cast v2, Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;

    .line 292
    .line 293
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BoneMass;->getMass()D

    .line 294
    .line 295
    .line 296
    move-result-wide v0

    .line 297
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;->setMass(D)Landroid/health/connect/internal/datatypes/BoneMassRecordInternal;

    .line 298
    .line 299
    .line 300
    goto/16 :goto_760

    .line 301
    .line 302
    :pswitch_12d
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBodyWaterMass()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;

    .line 303
    .line 304
    .line 305
    move-result-object v0

    .line 306
    check-cast v2, Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;

    .line 307
    .line 308
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyWaterMass;->getBodyWaterMass()D

    .line 309
    .line 310
    .line 311
    move-result-wide v0

    .line 312
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;->setBodyWaterMass(D)Landroid/health/connect/internal/datatypes/BodyWaterMassRecordInternal;

    .line 313
    .line 314
    .line 315
    goto/16 :goto_760

    .line 316
    .line 317
    :pswitch_13c
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBodyTemperature()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    check-cast v2, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;

    .line 322
    .line 323
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;->getTemperature()D

    .line 324
    .line 325
    .line 326
    move-result-wide v3

    .line 327
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;->setTemperature(D)Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;

    .line 328
    .line 329
    .line 330
    move-result-object v1

    .line 331
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyTemperature;->getMeasurementLocation()I

    .line 332
    .line 333
    .line 334
    move-result v0

    .line 335
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;->setMeasurementLocation(I)Landroid/health/connect/internal/datatypes/BodyTemperatureRecordInternal;

    .line 336
    .line 337
    .line 338
    goto/16 :goto_760

    .line 339
    .line 340
    :pswitch_153
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBodyFat()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;

    .line 341
    .line 342
    .line 343
    move-result-object v0

    .line 344
    check-cast v2, Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;

    .line 345
    .line 346
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BodyFat;->getPercentage()D

    .line 347
    .line 348
    .line 349
    move-result-wide v0

    .line 350
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;->setPercentage(D)Landroid/health/connect/internal/datatypes/BodyFatRecordInternal;

    .line 351
    .line 352
    .line 353
    goto/16 :goto_760

    .line 354
    .line 355
    :pswitch_162
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBloodPressure()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;

    .line 356
    .line 357
    .line 358
    move-result-object v0

    .line 359
    check-cast v2, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 360
    .line 361
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->getMeasurementLocation()I

    .line 362
    .line 363
    .line 364
    move-result v1

    .line 365
    invoke-virtual {v2, v1}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->setMeasurementLocation(I)Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 366
    .line 367
    .line 368
    move-result-object v1

    .line 369
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->getSystolic()D

    .line 370
    .line 371
    .line 372
    move-result-wide v2

    .line 373
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->setSystolic(D)Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 374
    .line 375
    .line 376
    move-result-object v1

    .line 377
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->getDiastolic()D

    .line 378
    .line 379
    .line 380
    move-result-wide v2

    .line 381
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->setDiastolic(D)Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 382
    .line 383
    .line 384
    move-result-object v1

    .line 385
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodPressure;->getBodyPosition()I

    .line 386
    .line 387
    .line 388
    move-result v0

    .line 389
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;->setBodyPosition(I)Landroid/health/connect/internal/datatypes/BloodPressureRecordInternal;

    .line 390
    .line 391
    .line 392
    goto/16 :goto_760

    .line 393
    .line 394
    :pswitch_189
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBloodGlucose()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;

    .line 395
    .line 396
    .line 397
    move-result-object v0

    .line 398
    check-cast v2, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 399
    .line 400
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->getSpecimenSource()I

    .line 401
    .line 402
    .line 403
    move-result v1

    .line 404
    invoke-virtual {v2, v1}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->setSpecimenSource(I)Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 405
    .line 406
    .line 407
    move-result-object v1

    .line 408
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->getLevel()D

    .line 409
    .line 410
    .line 411
    move-result-wide v2

    .line 412
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->setLevel(D)Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 413
    .line 414
    .line 415
    move-result-object v1

    .line 416
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->getRelationToMeal()I

    .line 417
    .line 418
    .line 419
    move-result v2

    .line 420
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->setRelationToMeal(I)Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 421
    .line 422
    .line 423
    move-result-object v1

    .line 424
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BloodGlucose;->getMealType()I

    .line 425
    .line 426
    .line 427
    move-result v0

    .line 428
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;->setMealType(I)Landroid/health/connect/internal/datatypes/BloodGlucoseRecordInternal;

    .line 429
    .line 430
    .line 431
    goto/16 :goto_760

    .line 432
    .line 433
    :pswitch_1b0
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBasalMetabolicRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;

    .line 434
    .line 435
    .line 436
    move-result-object v0

    .line 437
    check-cast v2, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 438
    .line 439
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalMetabolicRate;->getBasalMetabolicRate()D

    .line 440
    .line 441
    .line 442
    move-result-wide v0

    .line 443
    invoke-virtual {v2, v0, v1}, Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;->setBasalMetabolicRate(D)Landroid/health/connect/internal/datatypes/BasalMetabolicRateRecordInternal;

    .line 444
    .line 445
    .line 446
    goto/16 :goto_760

    .line 447
    .line 448
    :pswitch_1bf
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$InstantRecord;->getBasalBodyTemperature()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;

    .line 449
    .line 450
    .line 451
    move-result-object v0

    .line 452
    check-cast v2, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;

    .line 453
    .line 454
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;->getTemperature()D

    .line 455
    .line 456
    .line 457
    move-result-wide v3

    .line 458
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;->setTemperature(D)Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;

    .line 459
    .line 460
    .line 461
    move-result-object v1

    .line 462
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$BasalBodyTemperature;->getMeasurementLocation()I

    .line 463
    .line 464
    .line 465
    move-result v0

    .line 466
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;->setMeasurementLocation(I)Landroid/health/connect/internal/datatypes/BasalBodyTemperatureRecordInternal;

    .line 467
    .line 468
    .line 469
    goto/16 :goto_760

    .line 470
    .line 471
    :cond_1d6
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getSubRecordCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record$SubRecordCase;

    .line 472
    .line 473
    .line 474
    move-result-object p0

    .line 475
    invoke-static {p0, v1}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 476
    .line 477
    .line 478
    const/4 p0, 0x0

    .line 479
    return-object p0

    .line 480
    :cond_1df
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getIntervalRecord()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;

    .line 481
    .line 482
    .line 483
    move-result-object p0

    .line 484
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 485
    .line 486
    .line 487
    move-result-object v0

    .line 488
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 489
    .line 490
    .line 491
    move-result v0

    .line 492
    packed-switch v0, :pswitch_data_7f0

    .line 493
    .line 494
    .line 495
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getDataCase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord$DataCase;

    .line 496
    .line 497
    .line 498
    move-result-object p0

    .line 499
    invoke-static {p0, v1}, Lcom/android/server/healthconnect/phr/validations/FhirSpecProvider$$ExternalSyntheticBUOutline0;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 500
    .line 501
    .line 502
    const/4 p0, 0x0

    .line 503
    return-object p0

    .line 504
    :pswitch_1f7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getWheelchairPushes()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;

    .line 505
    .line 506
    .line 507
    move-result-object v0

    .line 508
    new-instance v1, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;

    .line 509
    .line 510
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;-><init>()V

    .line 511
    .line 512
    .line 513
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$WheelchairPushes;->getCount()I

    .line 514
    .line 515
    .line 516
    move-result v0

    .line 517
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;->setCount(I)Landroid/health/connect/internal/datatypes/WheelchairPushesRecordInternal;

    .line 518
    .line 519
    .line 520
    move-result-object v0

    .line 521
    :goto_208
    move-object v1, v0

    .line 522
    goto/16 :goto_740

    .line 523
    .line 524
    :pswitch_20b
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getTotalCaloriesBurned()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;

    .line 525
    .line 526
    .line 527
    move-result-object v0

    .line 528
    new-instance v1, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 529
    .line 530
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;-><init>()V

    .line 531
    .line 532
    .line 533
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$TotalCaloriesBurned;->getEnergy()D

    .line 534
    .line 535
    .line 536
    move-result-wide v2

    .line 537
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;->setEnergy(D)Landroid/health/connect/internal/datatypes/TotalCaloriesBurnedRecordInternal;

    .line 538
    .line 539
    .line 540
    move-result-object v0

    .line 541
    goto :goto_208

    .line 542
    :pswitch_21d
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getSymptoms()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;

    .line 543
    .line 544
    .line 545
    move-result-object v0

    .line 546
    new-instance v1, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 547
    .line 548
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;-><init>()V

    .line 549
    .line 550
    .line 551
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->getSymptomType()I

    .line 552
    .line 553
    .line 554
    move-result v2

    .line 555
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setSymptomType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 556
    .line 557
    .line 558
    move-result-object v1

    .line 559
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->getSeverity()I

    .line 560
    .line 561
    .line 562
    move-result v2

    .line 563
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setSeverity(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 564
    .line 565
    .line 566
    move-result-object v1

    .line 567
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->getCount()I

    .line 568
    .line 569
    .line 570
    move-result v2

    .line 571
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setCount(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 572
    .line 573
    .line 574
    move-result-object v1

    .line 575
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->getTemporalType()I

    .line 576
    .line 577
    .line 578
    move-result v2

    .line 579
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setTemporalType(I)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 580
    .line 581
    .line 582
    move-result-object v1

    .line 583
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->hasNotes()Z

    .line 584
    .line 585
    .line 586
    move-result v2

    .line 587
    if-eqz v2, :cond_740

    .line 588
    .line 589
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Symptoms;->getNotes()Ljava/lang/String;

    .line 590
    .line 591
    .line 592
    move-result-object v0

    .line 593
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/SymptomRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SymptomRecordInternal;

    .line 594
    .line 595
    .line 596
    goto/16 :goto_740

    .line 597
    .line 598
    :pswitch_255
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getStepsCadence()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;

    .line 599
    .line 600
    .line 601
    move-result-object v0

    .line 602
    new-instance v1, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;

    .line 603
    .line 604
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$StepsCadence;->getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 605
    .line 606
    .line 607
    move-result-object v0

    .line 608
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 609
    .line 610
    .line 611
    move-result-object v0

    .line 612
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 613
    .line 614
    const/16 v3, 0xd

    .line 615
    .line 616
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 617
    .line 618
    .line 619
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 620
    .line 621
    .line 622
    move-result-object v0

    .line 623
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 624
    .line 625
    .line 626
    move-result-object v2

    .line 627
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 628
    .line 629
    .line 630
    move-result-object v0

    .line 631
    check-cast v0, Ljava/util/Set;

    .line 632
    .line 633
    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/StepsCadenceRecordInternal;-><init>(Ljava/util/Set;)V

    .line 634
    .line 635
    .line 636
    goto/16 :goto_740

    .line 637
    .line 638
    :pswitch_27d
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getSteps()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;

    .line 639
    .line 640
    .line 641
    move-result-object v0

    .line 642
    new-instance v1, Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 643
    .line 644
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;-><init>()V

    .line 645
    .line 646
    .line 647
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Steps;->getCount()I

    .line 648
    .line 649
    .line 650
    move-result v0

    .line 651
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setCount(I)Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 652
    .line 653
    .line 654
    move-result-object v0

    .line 655
    goto/16 :goto_208

    .line 656
    .line 657
    :pswitch_290
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getSpeed()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;

    .line 658
    .line 659
    .line 660
    move-result-object v0

    .line 661
    new-instance v1, Landroid/health/connect/internal/datatypes/SpeedRecordInternal;

    .line 662
    .line 663
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Speed;->getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 664
    .line 665
    .line 666
    move-result-object v0

    .line 667
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 668
    .line 669
    .line 670
    move-result-object v0

    .line 671
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 672
    .line 673
    const/16 v3, 0x18

    .line 674
    .line 675
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 676
    .line 677
    .line 678
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 679
    .line 680
    .line 681
    move-result-object v0

    .line 682
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 683
    .line 684
    .line 685
    move-result-object v2

    .line 686
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 687
    .line 688
    .line 689
    move-result-object v0

    .line 690
    check-cast v0, Ljava/util/Set;

    .line 691
    .line 692
    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/SpeedRecordInternal;-><init>(Ljava/util/Set;)V

    .line 693
    .line 694
    .line 695
    goto/16 :goto_740

    .line 696
    .line 697
    :pswitch_2b8
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getSleepSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;

    .line 698
    .line 699
    .line 700
    move-result-object v0

    .line 701
    new-instance v1, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 702
    .line 703
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;-><init>()V

    .line 704
    .line 705
    .line 706
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->hasNotes()Z

    .line 707
    .line 708
    .line 709
    move-result v2

    .line 710
    if-eqz v2, :cond_2ce

    .line 711
    .line 712
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->getNotes()Ljava/lang/String;

    .line 713
    .line 714
    .line 715
    move-result-object v2

    .line 716
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 717
    .line 718
    .line 719
    :cond_2ce
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->hasTitle()Z

    .line 720
    .line 721
    .line 722
    move-result v2

    .line 723
    if-eqz v2, :cond_2db

    .line 724
    .line 725
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->getTitle()Ljava/lang/String;

    .line 726
    .line 727
    .line 728
    move-result-object v2

    .line 729
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 730
    .line 731
    .line 732
    :cond_2db
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->getStageCount()I

    .line 733
    .line 734
    .line 735
    move-result v2

    .line 736
    if-lez v2, :cond_740

    .line 737
    .line 738
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SleepSession;->getStageList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 739
    .line 740
    .line 741
    move-result-object v0

    .line 742
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 743
    .line 744
    .line 745
    move-result-object v0

    .line 746
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 747
    .line 748
    const/16 v3, 0x15

    .line 749
    .line 750
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 751
    .line 752
    .line 753
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 754
    .line 755
    .line 756
    move-result-object v0

    .line 757
    invoke-interface {v0}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 758
    .line 759
    .line 760
    move-result-object v0

    .line 761
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;->setSleepStages(Ljava/util/List;)Landroid/health/connect/internal/datatypes/SleepSessionRecordInternal;

    .line 762
    .line 763
    .line 764
    goto/16 :goto_740

    .line 765
    .line 766
    :pswitch_2fd
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getSkinTemperature()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;

    .line 767
    .line 768
    .line 769
    move-result-object v0

    .line 770
    new-instance v1, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 771
    .line 772
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 773
    .line 774
    .line 775
    move-result-object v2

    .line 776
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 777
    .line 778
    .line 779
    move-result-object v2

    .line 780
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 781
    .line 782
    const/16 v4, 0xb

    .line 783
    .line 784
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 785
    .line 786
    .line 787
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 788
    .line 789
    .line 790
    move-result-object v2

    .line 791
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 792
    .line 793
    .line 794
    move-result-object v3

    .line 795
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 796
    .line 797
    .line 798
    move-result-object v2

    .line 799
    check-cast v2, Ljava/util/Set;

    .line 800
    .line 801
    invoke-direct {v1, v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;-><init>(Ljava/util/Set;)V

    .line 802
    .line 803
    .line 804
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->getMeasurementLocation()I

    .line 805
    .line 806
    .line 807
    move-result v2

    .line 808
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->setMeasurementLocation(I)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 809
    .line 810
    .line 811
    move-result-object v1

    .line 812
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$SkinTemperature;->getBaseline()D

    .line 813
    .line 814
    .line 815
    move-result-wide v2

    .line 816
    invoke-static {v2, v3}, Landroid/health/connect/datatypes/units/Temperature;->fromCelsius(D)Landroid/health/connect/datatypes/units/Temperature;

    .line 817
    .line 818
    .line 819
    move-result-object v0

    .line 820
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;->setBaseline(Landroid/health/connect/datatypes/units/Temperature;)Landroid/health/connect/internal/datatypes/SkinTemperatureRecordInternal;

    .line 821
    .line 822
    .line 823
    move-result-object v0

    .line 824
    goto/16 :goto_208

    .line 825
    .line 826
    :pswitch_339
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getPower()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;

    .line 827
    .line 828
    .line 829
    move-result-object v0

    .line 830
    new-instance v1, Landroid/health/connect/internal/datatypes/PowerRecordInternal;

    .line 831
    .line 832
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Power;->getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 833
    .line 834
    .line 835
    move-result-object v0

    .line 836
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 837
    .line 838
    .line 839
    move-result-object v0

    .line 840
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 841
    .line 842
    const/4 v3, 0x0

    .line 843
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 844
    .line 845
    .line 846
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 847
    .line 848
    .line 849
    move-result-object v0

    .line 850
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 851
    .line 852
    .line 853
    move-result-object v2

    .line 854
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 855
    .line 856
    .line 857
    move-result-object v0

    .line 858
    check-cast v0, Ljava/util/Set;

    .line 859
    .line 860
    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/PowerRecordInternal;-><init>(Ljava/util/Set;)V

    .line 861
    .line 862
    .line 863
    goto/16 :goto_740

    .line 864
    .line 865
    :pswitch_360
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getPlannedExerciseSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;

    .line 866
    .line 867
    .line 868
    move-result-object v0

    .line 869
    new-instance v1, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 870
    .line 871
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->getExerciseBlockList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 872
    .line 873
    .line 874
    move-result-object v2

    .line 875
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 876
    .line 877
    .line 878
    move-result-object v2

    .line 879
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 880
    .line 881
    const/16 v4, 0x8

    .line 882
    .line 883
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 884
    .line 885
    .line 886
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 887
    .line 888
    .line 889
    move-result-object v2

    .line 890
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 891
    .line 892
    .line 893
    move-result-object v2

    .line 894
    invoke-direct {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;-><init>(Ljava/util/List;)V

    .line 895
    .line 896
    .line 897
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->hasNotes()Z

    .line 898
    .line 899
    .line 900
    move-result v2

    .line 901
    if-eqz v2, :cond_38d

    .line 902
    .line 903
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->getNotes()Ljava/lang/String;

    .line 904
    .line 905
    .line 906
    move-result-object v2

    .line 907
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 908
    .line 909
    .line 910
    :cond_38d
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->getExerciseType()I

    .line 911
    .line 912
    .line 913
    move-result v2

    .line 914
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setExerciseType(I)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 915
    .line 916
    .line 917
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->hasTitle()Z

    .line 918
    .line 919
    .line 920
    move-result v2

    .line 921
    if-eqz v2, :cond_3a1

    .line 922
    .line 923
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->getTitle()Ljava/lang/String;

    .line 924
    .line 925
    .line 926
    move-result-object v2

    .line 927
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 928
    .line 929
    .line 930
    :cond_3a1
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$PlannedExerciseSession;->getHasExplicitTime()Z

    .line 931
    .line 932
    .line 933
    move-result v0

    .line 934
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;->setHasExplicitTime(Z)Landroid/health/connect/internal/datatypes/PlannedExerciseSessionRecordInternal;

    .line 935
    .line 936
    .line 937
    goto/16 :goto_740

    .line 938
    .line 939
    :pswitch_3aa
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getNutrition()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;

    .line 940
    .line 941
    .line 942
    move-result-object v0

    .line 943
    new-instance v1, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 944
    .line 945
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;-><init>()V

    .line 946
    .line 947
    .line 948
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getUnsaturatedFat()D

    .line 949
    .line 950
    .line 951
    move-result-wide v2

    .line 952
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setUnsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 953
    .line 954
    .line 955
    move-result-object v2

    .line 956
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getPotassium()D

    .line 957
    .line 958
    .line 959
    move-result-wide v3

    .line 960
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPotassium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 961
    .line 962
    .line 963
    move-result-object v2

    .line 964
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getThiamin()D

    .line 965
    .line 966
    .line 967
    move-result-wide v3

    .line 968
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setThiamin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 969
    .line 970
    .line 971
    move-result-object v2

    .line 972
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getMealType()I

    .line 973
    .line 974
    .line 975
    move-result v3

    .line 976
    invoke-virtual {v2, v3}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMealType(I)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 977
    .line 978
    .line 979
    move-result-object v2

    .line 980
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getTransFat()D

    .line 981
    .line 982
    .line 983
    move-result-wide v3

    .line 984
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setTransFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 985
    .line 986
    .line 987
    move-result-object v2

    .line 988
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getManganese()D

    .line 989
    .line 990
    .line 991
    move-result-wide v3

    .line 992
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setManganese(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 993
    .line 994
    .line 995
    move-result-object v2

    .line 996
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getEnergyFromFat()D

    .line 997
    .line 998
    .line 999
    move-result-wide v3

    .line 1000
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setEnergyFromFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v2

    .line 1004
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getCaffeine()D

    .line 1005
    .line 1006
    .line 1007
    move-result-wide v3

    .line 1008
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCaffeine(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1009
    .line 1010
    .line 1011
    move-result-object v2

    .line 1012
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getDietaryFiber()D

    .line 1013
    .line 1014
    .line 1015
    move-result-wide v3

    .line 1016
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setDietaryFiber(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1017
    .line 1018
    .line 1019
    move-result-object v2

    .line 1020
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getSelenium()D

    .line 1021
    .line 1022
    .line 1023
    move-result-wide v3

    .line 1024
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSelenium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v2

    .line 1028
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminB6()D

    .line 1029
    .line 1030
    .line 1031
    move-result-wide v3

    .line 1032
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminB6(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v2

    .line 1036
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getProtein()D

    .line 1037
    .line 1038
    .line 1039
    move-result-wide v3

    .line 1040
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setProtein(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1041
    .line 1042
    .line 1043
    move-result-object v2

    .line 1044
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getChloride()D

    .line 1045
    .line 1046
    .line 1047
    move-result-wide v3

    .line 1048
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setChloride(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v2

    .line 1052
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getCholesterol()D

    .line 1053
    .line 1054
    .line 1055
    move-result-wide v3

    .line 1056
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCholesterol(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v2

    .line 1060
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getCopper()D

    .line 1061
    .line 1062
    .line 1063
    move-result-wide v3

    .line 1064
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCopper(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v2

    .line 1068
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getIodine()D

    .line 1069
    .line 1070
    .line 1071
    move-result-wide v3

    .line 1072
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setIodine(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1073
    .line 1074
    .line 1075
    move-result-object v2

    .line 1076
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminB12()D

    .line 1077
    .line 1078
    .line 1079
    move-result-wide v3

    .line 1080
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminB12(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1081
    .line 1082
    .line 1083
    move-result-object v2

    .line 1084
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getZinc()D

    .line 1085
    .line 1086
    .line 1087
    move-result-wide v3

    .line 1088
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setZinc(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1089
    .line 1090
    .line 1091
    move-result-object v2

    .line 1092
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getRiboflavin()D

    .line 1093
    .line 1094
    .line 1095
    move-result-wide v3

    .line 1096
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setRiboflavin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1097
    .line 1098
    .line 1099
    move-result-object v2

    .line 1100
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getEnergy()D

    .line 1101
    .line 1102
    .line 1103
    move-result-wide v3

    .line 1104
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setEnergy(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v2

    .line 1108
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getMolybdenum()D

    .line 1109
    .line 1110
    .line 1111
    move-result-wide v3

    .line 1112
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMolybdenum(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v2

    .line 1116
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getPhosphorus()D

    .line 1117
    .line 1118
    .line 1119
    move-result-wide v3

    .line 1120
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPhosphorus(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v2

    .line 1124
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getChromium()D

    .line 1125
    .line 1126
    .line 1127
    move-result-wide v3

    .line 1128
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setChromium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v2

    .line 1132
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getTotalFat()D

    .line 1133
    .line 1134
    .line 1135
    move-result-wide v3

    .line 1136
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setTotalFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v2

    .line 1140
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getCalcium()D

    .line 1141
    .line 1142
    .line 1143
    move-result-wide v3

    .line 1144
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setCalcium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v2

    .line 1148
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminC()D

    .line 1149
    .line 1150
    .line 1151
    move-result-wide v3

    .line 1152
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminC(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v2

    .line 1156
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminE()D

    .line 1157
    .line 1158
    .line 1159
    move-result-wide v3

    .line 1160
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminE(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v2

    .line 1164
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getBiotin()D

    .line 1165
    .line 1166
    .line 1167
    move-result-wide v3

    .line 1168
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setBiotin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1169
    .line 1170
    .line 1171
    move-result-object v2

    .line 1172
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminD()D

    .line 1173
    .line 1174
    .line 1175
    move-result-wide v3

    .line 1176
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminD(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1177
    .line 1178
    .line 1179
    move-result-object v2

    .line 1180
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getNiacin()D

    .line 1181
    .line 1182
    .line 1183
    move-result-wide v3

    .line 1184
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setNiacin(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1185
    .line 1186
    .line 1187
    move-result-object v2

    .line 1188
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getMagnesium()D

    .line 1189
    .line 1190
    .line 1191
    move-result-wide v3

    .line 1192
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMagnesium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1193
    .line 1194
    .line 1195
    move-result-object v2

    .line 1196
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getTotalCarbohydrate()D

    .line 1197
    .line 1198
    .line 1199
    move-result-wide v3

    .line 1200
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setTotalCarbohydrate(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1201
    .line 1202
    .line 1203
    move-result-object v2

    .line 1204
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminK()D

    .line 1205
    .line 1206
    .line 1207
    move-result-wide v3

    .line 1208
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminK(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1209
    .line 1210
    .line 1211
    move-result-object v2

    .line 1212
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getPolyunsaturatedFat()D

    .line 1213
    .line 1214
    .line 1215
    move-result-wide v3

    .line 1216
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPolyunsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1217
    .line 1218
    .line 1219
    move-result-object v2

    .line 1220
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getSaturatedFat()D

    .line 1221
    .line 1222
    .line 1223
    move-result-wide v3

    .line 1224
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1225
    .line 1226
    .line 1227
    move-result-object v2

    .line 1228
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getSodium()D

    .line 1229
    .line 1230
    .line 1231
    move-result-wide v3

    .line 1232
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSodium(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1233
    .line 1234
    .line 1235
    move-result-object v2

    .line 1236
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getFolate()D

    .line 1237
    .line 1238
    .line 1239
    move-result-wide v3

    .line 1240
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setFolate(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1241
    .line 1242
    .line 1243
    move-result-object v2

    .line 1244
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getMonounsaturatedFat()D

    .line 1245
    .line 1246
    .line 1247
    move-result-wide v3

    .line 1248
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMonounsaturatedFat(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1249
    .line 1250
    .line 1251
    move-result-object v2

    .line 1252
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getPantothenicAcid()D

    .line 1253
    .line 1254
    .line 1255
    move-result-wide v3

    .line 1256
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setPantothenicAcid(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v2

    .line 1260
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getIron()D

    .line 1261
    .line 1262
    .line 1263
    move-result-wide v3

    .line 1264
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setIron(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v2

    .line 1268
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getVitaminA()D

    .line 1269
    .line 1270
    .line 1271
    move-result-wide v3

    .line 1272
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setVitaminA(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1273
    .line 1274
    .line 1275
    move-result-object v2

    .line 1276
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getFolicAcid()D

    .line 1277
    .line 1278
    .line 1279
    move-result-wide v3

    .line 1280
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setFolicAcid(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v2

    .line 1284
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getSugar()D

    .line 1285
    .line 1286
    .line 1287
    move-result-wide v3

    .line 1288
    invoke-virtual {v2, v3, v4}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setSugar(D)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1289
    .line 1290
    .line 1291
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->hasMealName()Z

    .line 1292
    .line 1293
    .line 1294
    move-result v2

    .line 1295
    if-eqz v2, :cond_740

    .line 1296
    .line 1297
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Nutrition;->getMealName()Ljava/lang/String;

    .line 1298
    .line 1299
    .line 1300
    move-result-object v0

    .line 1301
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMealName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 1302
    .line 1303
    .line 1304
    goto/16 :goto_740

    .line 1305
    .line 1306
    :pswitch_519
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getNicotineIntake()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;

    .line 1307
    .line 1308
    .line 1309
    move-result-object v0

    .line 1310
    new-instance v1, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 1311
    .line 1312
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;-><init>()V

    .line 1313
    .line 1314
    .line 1315
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->getNicotineIntakeType()I

    .line 1316
    .line 1317
    .line 1318
    move-result v2

    .line 1319
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setNicotineIntakeType(I)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 1320
    .line 1321
    .line 1322
    move-result-object v2

    .line 1323
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->getQuantity()I

    .line 1324
    .line 1325
    .line 1326
    move-result v3

    .line 1327
    invoke-virtual {v2, v3}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setQuantity(I)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 1328
    .line 1329
    .line 1330
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->hasNicotineIntake()Z

    .line 1331
    .line 1332
    .line 1333
    move-result v2

    .line 1334
    if-eqz v2, :cond_740

    .line 1335
    .line 1336
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$NicotineIntake;->getNicotineIntake()D

    .line 1337
    .line 1338
    .line 1339
    move-result-wide v2

    .line 1340
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;->setNicotineIntakeGrams(D)Landroid/health/connect/internal/datatypes/NicotineIntakeRecordInternal;

    .line 1341
    .line 1342
    .line 1343
    goto/16 :goto_740

    .line 1344
    .line 1345
    :pswitch_540
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getMindfulnessSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;

    .line 1346
    .line 1347
    .line 1348
    move-result-object v0

    .line 1349
    new-instance v1, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 1350
    .line 1351
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;-><init>()V

    .line 1352
    .line 1353
    .line 1354
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->getMindfulnessSessionType()I

    .line 1355
    .line 1356
    .line 1357
    move-result v2

    .line 1358
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->setMindfulnessSessionType(I)Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 1359
    .line 1360
    .line 1361
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->hasTitle()Z

    .line 1362
    .line 1363
    .line 1364
    move-result v2

    .line 1365
    if-eqz v2, :cond_55d

    .line 1366
    .line 1367
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->getTitle()Ljava/lang/String;

    .line 1368
    .line 1369
    .line 1370
    move-result-object v2

    .line 1371
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 1372
    .line 1373
    .line 1374
    :cond_55d
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->hasNotes()Z

    .line 1375
    .line 1376
    .line 1377
    move-result v2

    .line 1378
    if-eqz v2, :cond_740

    .line 1379
    .line 1380
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MindfulnessSession;->getNotes()Ljava/lang/String;

    .line 1381
    .line 1382
    .line 1383
    move-result-object v0

    .line 1384
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/MindfulnessSessionRecordInternal;

    .line 1385
    .line 1386
    .line 1387
    goto/16 :goto_740

    .line 1388
    .line 1389
    :pswitch_56c
    new-instance v0, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;

    .line 1390
    .line 1391
    invoke-direct {v0}, Landroid/health/connect/internal/datatypes/MenstruationPeriodRecordInternal;-><init>()V

    .line 1392
    .line 1393
    .line 1394
    goto/16 :goto_208

    .line 1395
    .line 1396
    :pswitch_573
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getMenstrualCyclePhase()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;

    .line 1397
    .line 1398
    .line 1399
    move-result-object v0

    .line 1400
    new-instance v1, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 1401
    .line 1402
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;-><init>()V

    .line 1403
    .line 1404
    .line 1405
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->getPhase()I

    .line 1406
    .line 1407
    .line 1408
    move-result v2

    .line 1409
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setPhase(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 1410
    .line 1411
    .line 1412
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->hasDayOfCycle()Z

    .line 1413
    .line 1414
    .line 1415
    move-result v2

    .line 1416
    if-eqz v2, :cond_740

    .line 1417
    .line 1418
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$MenstrualCyclePhase;->getDayOfCycle()I

    .line 1419
    .line 1420
    .line 1421
    move-result v0

    .line 1422
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;->setDayOfCycle(I)Landroid/health/connect/internal/datatypes/MenstrualCyclePhaseRecordInternal;

    .line 1423
    .line 1424
    .line 1425
    goto/16 :goto_740

    .line 1426
    .line 1427
    :pswitch_592
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getHydration()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;

    .line 1428
    .line 1429
    .line 1430
    move-result-object v0

    .line 1431
    new-instance v1, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;

    .line 1432
    .line 1433
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;-><init>()V

    .line 1434
    .line 1435
    .line 1436
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Hydration;->getVolume()D

    .line 1437
    .line 1438
    .line 1439
    move-result-wide v2

    .line 1440
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/HydrationRecordInternal;->setVolume(D)Landroid/health/connect/internal/datatypes/HydrationRecordInternal;

    .line 1441
    .line 1442
    .line 1443
    move-result-object v0

    .line 1444
    goto/16 :goto_208

    .line 1445
    .line 1446
    :pswitch_5a5
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getHeartRate()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;

    .line 1447
    .line 1448
    .line 1449
    move-result-object v0

    .line 1450
    new-instance v1, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;

    .line 1451
    .line 1452
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$HeartRate;->getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 1453
    .line 1454
    .line 1455
    move-result-object v0

    .line 1456
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1457
    .line 1458
    .line 1459
    move-result-object v0

    .line 1460
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1461
    .line 1462
    const/4 v3, 0x1

    .line 1463
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1464
    .line 1465
    .line 1466
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1467
    .line 1468
    .line 1469
    move-result-object v0

    .line 1470
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 1471
    .line 1472
    .line 1473
    move-result-object v2

    .line 1474
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1475
    .line 1476
    .line 1477
    move-result-object v0

    .line 1478
    check-cast v0, Ljava/util/Set;

    .line 1479
    .line 1480
    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/HeartRateRecordInternal;-><init>(Ljava/util/Set;)V

    .line 1481
    .line 1482
    .line 1483
    goto/16 :goto_740

    .line 1484
    .line 1485
    :pswitch_5cc
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getFloorsClimbed()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;

    .line 1486
    .line 1487
    .line 1488
    move-result-object v0

    .line 1489
    new-instance v1, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;

    .line 1490
    .line 1491
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;-><init>()V

    .line 1492
    .line 1493
    .line 1494
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$FloorsClimbed;->getFloors()D

    .line 1495
    .line 1496
    .line 1497
    move-result-wide v2

    .line 1498
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;->setFloors(D)Landroid/health/connect/internal/datatypes/FloorsClimbedRecordInternal;

    .line 1499
    .line 1500
    .line 1501
    move-result-object v0

    .line 1502
    goto/16 :goto_208

    .line 1503
    .line 1504
    :pswitch_5df
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getExerciseSession()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;

    .line 1505
    .line 1506
    .line 1507
    move-result-object v0

    .line 1508
    new-instance v1, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1509
    .line 1510
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;-><init>()V

    .line 1511
    .line 1512
    .line 1513
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->hasNotes()Z

    .line 1514
    .line 1515
    .line 1516
    move-result v2

    .line 1517
    if-eqz v2, :cond_5f5

    .line 1518
    .line 1519
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getNotes()Ljava/lang/String;

    .line 1520
    .line 1521
    .line 1522
    move-result-object v2

    .line 1523
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setNotes(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1524
    .line 1525
    .line 1526
    :cond_5f5
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getExerciseType()I

    .line 1527
    .line 1528
    .line 1529
    move-result v2

    .line 1530
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseType(I)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1531
    .line 1532
    .line 1533
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->hasTitle()Z

    .line 1534
    .line 1535
    .line 1536
    move-result v2

    .line 1537
    if-eqz v2, :cond_609

    .line 1538
    .line 1539
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getTitle()Ljava/lang/String;

    .line 1540
    .line 1541
    .line 1542
    move-result-object v2

    .line 1543
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setTitle(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1544
    .line 1545
    .line 1546
    :cond_609
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getHasRoute()Z

    .line 1547
    .line 1548
    .line 1549
    move-result v2

    .line 1550
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setHasRoute(Z)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1551
    .line 1552
    .line 1553
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->hasRoute()Z

    .line 1554
    .line 1555
    .line 1556
    move-result v2

    .line 1557
    if-eqz v2, :cond_639

    .line 1558
    .line 1559
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getRoute()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;

    .line 1560
    .line 1561
    .line 1562
    move-result-object v2

    .line 1563
    invoke-virtual {v2}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession$ExerciseRoute;->getRouteLocationList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 1564
    .line 1565
    .line 1566
    move-result-object v2

    .line 1567
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1568
    .line 1569
    .line 1570
    move-result-object v2

    .line 1571
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1572
    .line 1573
    const/16 v4, 0x12

    .line 1574
    .line 1575
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1576
    .line 1577
    .line 1578
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1579
    .line 1580
    .line 1581
    move-result-object v2

    .line 1582
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1583
    .line 1584
    .line 1585
    move-result-object v2

    .line 1586
    new-instance v3, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;

    .line 1587
    .line 1588
    invoke-direct {v3, v2}, Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;-><init>(Ljava/util/List;)V

    .line 1589
    .line 1590
    .line 1591
    invoke-virtual {v1, v3}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setRoute(Landroid/health/connect/internal/datatypes/ExerciseRouteInternal;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1592
    .line 1593
    .line 1594
    :cond_639
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getLapList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 1595
    .line 1596
    .line 1597
    move-result-object v2

    .line 1598
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1599
    .line 1600
    .line 1601
    move-result-object v2

    .line 1602
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1603
    .line 1604
    const/16 v4, 0x13

    .line 1605
    .line 1606
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1607
    .line 1608
    .line 1609
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1610
    .line 1611
    .line 1612
    move-result-object v2

    .line 1613
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1614
    .line 1615
    .line 1616
    move-result-object v2

    .line 1617
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseLaps(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1618
    .line 1619
    .line 1620
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getSegmentList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 1621
    .line 1622
    .line 1623
    move-result-object v2

    .line 1624
    invoke-interface {v2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1625
    .line 1626
    .line 1627
    move-result-object v2

    .line 1628
    new-instance v3, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1629
    .line 1630
    const/16 v4, 0x14

    .line 1631
    .line 1632
    invoke-direct {v3, v4}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1633
    .line 1634
    .line 1635
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1636
    .line 1637
    .line 1638
    move-result-object v2

    .line 1639
    invoke-interface {v2}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    .line 1640
    .line 1641
    .line 1642
    move-result-object v2

    .line 1643
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setExerciseSegments(Ljava/util/List;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1644
    .line 1645
    .line 1646
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->hasPlannedExerciseSessionId()Z

    .line 1647
    .line 1648
    .line 1649
    move-result v2

    .line 1650
    if-eqz v2, :cond_67e

    .line 1651
    .line 1652
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getPlannedExerciseSessionId()Ljava/lang/String;

    .line 1653
    .line 1654
    .line 1655
    move-result-object v2

    .line 1656
    invoke-static {v2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 1657
    .line 1658
    .line 1659
    move-result-object v2

    .line 1660
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setPlannedExerciseSessionId(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1661
    .line 1662
    .line 1663
    :cond_67e
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->hasSessionRateOfPerceivedExertion()Z

    .line 1664
    .line 1665
    .line 1666
    move-result v2

    .line 1667
    if-eqz v2, :cond_740

    .line 1668
    .line 1669
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ExerciseSession;->getSessionRateOfPerceivedExertion()F

    .line 1670
    .line 1671
    .line 1672
    move-result v0

    .line 1673
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;->setRateOfPerceivedExertion(F)Landroid/health/connect/internal/datatypes/ExerciseSessionRecordInternal;

    .line 1674
    .line 1675
    .line 1676
    goto/16 :goto_740

    .line 1677
    .line 1678
    :pswitch_68d
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getElevationGained()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;

    .line 1679
    .line 1680
    .line 1681
    move-result-object v0

    .line 1682
    new-instance v1, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 1683
    .line 1684
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;-><init>()V

    .line 1685
    .line 1686
    .line 1687
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ElevationGained;->getElevation()D

    .line 1688
    .line 1689
    .line 1690
    move-result-wide v2

    .line 1691
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;->setElevation(D)Landroid/health/connect/internal/datatypes/ElevationGainedRecordInternal;

    .line 1692
    .line 1693
    .line 1694
    move-result-object v0

    .line 1695
    goto/16 :goto_208

    .line 1696
    .line 1697
    :pswitch_6a0
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getDistance()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;

    .line 1698
    .line 1699
    .line 1700
    move-result-object v0

    .line 1701
    new-instance v1, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;

    .line 1702
    .line 1703
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;-><init>()V

    .line 1704
    .line 1705
    .line 1706
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Distance;->getDistance()D

    .line 1707
    .line 1708
    .line 1709
    move-result-wide v2

    .line 1710
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/DistanceRecordInternal;->setDistance(D)Landroid/health/connect/internal/datatypes/DistanceRecordInternal;

    .line 1711
    .line 1712
    .line 1713
    move-result-object v0

    .line 1714
    goto/16 :goto_208

    .line 1715
    .line 1716
    :pswitch_6b3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getCyclingPedalingCadence()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;

    .line 1717
    .line 1718
    .line 1719
    move-result-object v0

    .line 1720
    new-instance v1, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;

    .line 1721
    .line 1722
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$CyclingPedalingCadence;->getSampleList()Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;

    .line 1723
    .line 1724
    .line 1725
    move-result-object v0

    .line 1726
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    .line 1727
    .line 1728
    .line 1729
    move-result-object v0

    .line 1730
    new-instance v2, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;

    .line 1731
    .line 1732
    const/4 v3, 0x7

    .line 1733
    invoke-direct {v2, v3}, Lcom/android/server/healthconnect/backuprestore/RecordProtoConverter$$ExternalSyntheticLambda0;-><init>(I)V

    .line 1734
    .line 1735
    .line 1736
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    .line 1737
    .line 1738
    .line 1739
    move-result-object v0

    .line 1740
    invoke-static {}, Ljava/util/stream/Collectors;->toSet()Ljava/util/stream/Collector;

    .line 1741
    .line 1742
    .line 1743
    move-result-object v2

    .line 1744
    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    .line 1745
    .line 1746
    .line 1747
    move-result-object v0

    .line 1748
    check-cast v0, Ljava/util/Set;

    .line 1749
    .line 1750
    invoke-direct {v1, v0}, Landroid/health/connect/internal/datatypes/CyclingPedalingCadenceRecordInternal;-><init>(Ljava/util/Set;)V

    .line 1751
    .line 1752
    .line 1753
    goto :goto_740

    .line 1754
    :pswitch_6d9
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getAlcoholConsumption()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;

    .line 1755
    .line 1756
    .line 1757
    move-result-object v0

    .line 1758
    new-instance v1, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 1759
    .line 1760
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;-><init>()V

    .line 1761
    .line 1762
    .line 1763
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->getTemporalType()I

    .line 1764
    .line 1765
    .line 1766
    move-result v2

    .line 1767
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setTemporalType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 1768
    .line 1769
    .line 1770
    move-result-object v1

    .line 1771
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->getBeverageType()I

    .line 1772
    .line 1773
    .line 1774
    move-result v2

    .line 1775
    invoke-virtual {v1, v2}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setBeverageType(I)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 1776
    .line 1777
    .line 1778
    move-result-object v1

    .line 1779
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->hasAlcoholByVolume()Z

    .line 1780
    .line 1781
    .line 1782
    move-result v2

    .line 1783
    if-eqz v2, :cond_6ff

    .line 1784
    .line 1785
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->getAlcoholByVolume()D

    .line 1786
    .line 1787
    .line 1788
    move-result-wide v2

    .line 1789
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setAlcoholByVolume(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 1790
    .line 1791
    .line 1792
    :cond_6ff
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->hasServingVolume()Z

    .line 1793
    .line 1794
    .line 1795
    move-result v2

    .line 1796
    if-eqz v2, :cond_70c

    .line 1797
    .line 1798
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->getServingVolume()D

    .line 1799
    .line 1800
    .line 1801
    move-result-wide v2

    .line 1802
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setServingVolumeLiters(D)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 1803
    .line 1804
    .line 1805
    :cond_70c
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->hasNotes()Z

    .line 1806
    .line 1807
    .line 1808
    move-result v2

    .line 1809
    if-eqz v2, :cond_740

    .line 1810
    .line 1811
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$AlcoholConsumption;->getNotes()Ljava/lang/String;

    .line 1812
    .line 1813
    .line 1814
    move-result-object v0

    .line 1815
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;->setNotes(Ljava/lang/CharSequence;)Landroid/health/connect/internal/datatypes/AlcoholConsumptionRecordInternal;

    .line 1816
    .line 1817
    .line 1818
    goto :goto_740

    .line 1819
    :pswitch_71a
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getActivityIntensity()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;

    .line 1820
    .line 1821
    .line 1822
    move-result-object v0

    .line 1823
    new-instance v1, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;

    .line 1824
    .line 1825
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;-><init>()V

    .line 1826
    .line 1827
    .line 1828
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActivityIntensity;->getActivityIntensityType()I

    .line 1829
    .line 1830
    .line 1831
    move-result v0

    .line 1832
    invoke-virtual {v1, v0}, Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;->setActivityIntensityType(I)Landroid/health/connect/internal/datatypes/ActivityIntensityRecordInternal;

    .line 1833
    .line 1834
    .line 1835
    move-result-object v0

    .line 1836
    goto/16 :goto_208

    .line 1837
    .line 1838
    :pswitch_72d
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getActiveCaloriesBurned()Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;

    .line 1839
    .line 1840
    .line 1841
    move-result-object v0

    .line 1842
    new-instance v1, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 1843
    .line 1844
    invoke-direct {v1}, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;-><init>()V

    .line 1845
    .line 1846
    .line 1847
    invoke-virtual {v0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$ActiveCaloriesBurned;->getEnergy()D

    .line 1848
    .line 1849
    .line 1850
    move-result-wide v2

    .line 1851
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;->setEnergy(D)Landroid/health/connect/internal/datatypes/ActiveCaloriesBurnedRecordInternal;

    .line 1852
    .line 1853
    .line 1854
    move-result-object v0

    .line 1855
    goto/16 :goto_208

    .line 1856
    .line 1857
    :cond_740
    :goto_740
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getStartTime()J

    .line 1858
    .line 1859
    .line 1860
    move-result-wide v2

    .line 1861
    invoke-virtual {v1, v2, v3}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 1862
    .line 1863
    .line 1864
    move-result-object v0

    .line 1865
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getStartZoneOffset()I

    .line 1866
    .line 1867
    .line 1868
    move-result v2

    .line 1869
    invoke-virtual {v0, v2}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setStartZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 1870
    .line 1871
    .line 1872
    move-result-object v0

    .line 1873
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getEndTime()J

    .line 1874
    .line 1875
    .line 1876
    move-result-wide v2

    .line 1877
    invoke-virtual {v0, v2, v3}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 1878
    .line 1879
    .line 1880
    move-result-object v0

    .line 1881
    invoke-virtual {p0}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$IntervalRecord;->getEndZoneOffset()I

    .line 1882
    .line 1883
    .line 1884
    move-result p0

    .line 1885
    invoke-virtual {v0, p0}, Landroid/health/connect/internal/datatypes/IntervalRecordInternal;->setEndZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 1886
    .line 1887
    .line 1888
    move-object p0, v1

    .line 1889
    :goto_760
    :pswitch_760
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getUuid()Ljava/lang/String;

    .line 1890
    .line 1891
    .line 1892
    move-result-object v0

    .line 1893
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 1894
    .line 1895
    .line 1896
    move-result v1

    .line 1897
    if-nez v1, :cond_771

    .line 1898
    .line 1899
    invoke-static {v0}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    .line 1900
    .line 1901
    .line 1902
    move-result-object v0

    .line 1903
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setUuid(Ljava/util/UUID;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1904
    .line 1905
    .line 1906
    :cond_771
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->hasPackageName()Z

    .line 1907
    .line 1908
    .line 1909
    move-result v0

    .line 1910
    if-eqz v0, :cond_77e

    .line 1911
    .line 1912
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getPackageName()Ljava/lang/String;

    .line 1913
    .line 1914
    .line 1915
    move-result-object v0

    .line 1916
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setPackageName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1917
    .line 1918
    .line 1919
    :cond_77e
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getLastModifiedTime()J

    .line 1920
    .line 1921
    .line 1922
    move-result-wide v0

    .line 1923
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setLastModifiedTime(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1924
    .line 1925
    .line 1926
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->hasClientRecordId()Z

    .line 1927
    .line 1928
    .line 1929
    move-result v0

    .line 1930
    if-eqz v0, :cond_792

    .line 1931
    .line 1932
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getClientRecordId()Ljava/lang/String;

    .line 1933
    .line 1934
    .line 1935
    move-result-object v0

    .line 1936
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setClientRecordId(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1937
    .line 1938
    .line 1939
    :cond_792
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getClientRecordVersion()J

    .line 1940
    .line 1941
    .line 1942
    move-result-wide v0

    .line 1943
    invoke-virtual {p0, v0, v1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setClientRecordVersion(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1944
    .line 1945
    .line 1946
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->hasManufacturer()Z

    .line 1947
    .line 1948
    .line 1949
    move-result v0

    .line 1950
    if-eqz v0, :cond_7a6

    .line 1951
    .line 1952
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getManufacturer()Ljava/lang/String;

    .line 1953
    .line 1954
    .line 1955
    move-result-object v0

    .line 1956
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1957
    .line 1958
    .line 1959
    :cond_7a6
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->hasModel()Z

    .line 1960
    .line 1961
    .line 1962
    move-result v0

    .line 1963
    if-eqz v0, :cond_7b3

    .line 1964
    .line 1965
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getModel()Ljava/lang/String;

    .line 1966
    .line 1967
    .line 1968
    move-result-object v0

    .line 1969
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setModel(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1970
    .line 1971
    .line 1972
    :cond_7b3
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getDeviceType()I

    .line 1973
    .line 1974
    .line 1975
    move-result v0

    .line 1976
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceType(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1977
    .line 1978
    .line 1979
    invoke-virtual {p1}, Lcom/android/server/healthconnect/proto/backuprestore/BackupRestoreProto$Record;->getRecordingMethod()I

    .line 1980
    .line 1981
    .line 1982
    move-result p1

    .line 1983
    invoke-virtual {p0, p1}, Landroid/health/connect/internal/datatypes/RecordInternal;->setRecordingMethod(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 1984
    .line 1985
    .line 1986
    return-object p0

    .line 1987
    :pswitch_data_7c2
    .packed-switch 0x0
        :pswitch_1bf
        :pswitch_1b0
        :pswitch_189
        :pswitch_162
        :pswitch_153
        :pswitch_13c
        :pswitch_12d
        :pswitch_11e
        :pswitch_107
        :pswitch_f8
        :pswitch_e9
        :pswitch_760
        :pswitch_da
        :pswitch_cb
        :pswitch_bc
        :pswitch_ad
        :pswitch_9e
        :pswitch_8f
        :pswitch_80
        :pswitch_69
        :pswitch_5a
    .end packed-switch

    .line 1988
    .line 1989
    .line 1990
    .line 1991
    .line 1992
    .line 1993
    .line 1994
    .line 1995
    .line 1996
    .line 1997
    .line 1998
    .line 1999
    .line 2000
    .line 2001
    .line 2002
    .line 2003
    .line 2004
    .line 2005
    .line 2006
    .line 2007
    .line 2008
    .line 2009
    .line 2010
    .line 2011
    .line 2012
    .line 2013
    .line 2014
    .line 2015
    .line 2016
    .line 2017
    .line 2018
    .line 2019
    .line 2020
    .line 2021
    .line 2022
    .line 2023
    .line 2024
    .line 2025
    .line 2026
    .line 2027
    .line 2028
    .line 2029
    .line 2030
    .line 2031
    .line 2032
    .line 2033
    :pswitch_data_7f0
    .packed-switch 0x0
        :pswitch_72d
        :pswitch_71a
        :pswitch_6d9
        :pswitch_6b3
        :pswitch_6a0
        :pswitch_68d
        :pswitch_5df
        :pswitch_5cc
        :pswitch_5a5
        :pswitch_592
        :pswitch_573
        :pswitch_56c
        :pswitch_540
        :pswitch_519
        :pswitch_3aa
        :pswitch_360
        :pswitch_339
        :pswitch_2fd
        :pswitch_2b8
        :pswitch_290
        :pswitch_27d
        :pswitch_255
        :pswitch_21d
        :pswitch_20b
        :pswitch_1f7
    .end packed-switch
.end method
