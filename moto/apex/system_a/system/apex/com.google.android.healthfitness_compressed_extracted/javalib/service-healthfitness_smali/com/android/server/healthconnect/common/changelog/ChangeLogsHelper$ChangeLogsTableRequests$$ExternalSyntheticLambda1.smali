.class public final synthetic Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/util/function/BiConsumer;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

.field public synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;->$r8$classId:I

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
    .registers 9

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_102

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 9
    .line 10
    check-cast p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;

    .line 11
    .line 12
    check-cast p2, Ljava/util/List;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    :goto_e
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-ge v1, v2, :cond_73

    .line 20
    .line 21
    new-instance v2, Landroid/content/ContentValues;

    .line 22
    .line 23
    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 24
    .line 25
    .line 26
    iget v3, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->resourceType:I

    .line 27
    .line 28
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    const-string v4, "medical_resource_type"

    .line 33
    .line 34
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 35
    .line 36
    .line 37
    const-string v3, "medical_data_source_id"

    .line 38
    .line 39
    iget-object v4, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->medicalDataSourceId:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    iget-wide v3, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$MedicalResourceGrouping;->appId:J

    .line 45
    .line 46
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    const-string v4, "app_id"

    .line 51
    .line 52
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 53
    .line 54
    .line 55
    iget v3, v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->mOperationType:I

    .line 56
    .line 57
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    const-string v4, "operation_type"

    .line 62
    .line 63
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 64
    .line 65
    .line 66
    iget-object v3, v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->mChangeLogTimeStamp:Ljava/time/Instant;

    .line 67
    .line 68
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 69
    .line 70
    .line 71
    move-result-wide v3

    .line 72
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 73
    .line 74
    .line 75
    move-result-object v3

    .line 76
    const-string v4, "time"

    .line 77
    .line 78
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 79
    .line 80
    .line 81
    add-int/lit16 v3, v1, 0x3e8

    .line 82
    .line 83
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 84
    .line 85
    .line 86
    move-result v4

    .line 87
    invoke-static {v3, v4}, Ljava/lang/Integer;->min(II)I

    .line 88
    .line 89
    .line 90
    move-result v4

    .line 91
    invoke-interface {p2, v1, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-static {v1}, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper;->toByteArray(Ljava/util/List;)[B

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    const-string v4, "uuids"

    .line 100
    .line 101
    invoke-virtual {v2, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 102
    .line 103
    .line 104
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 105
    .line 106
    const-string v4, "change_logs_table"

    .line 107
    .line 108
    invoke-direct {v1, v4, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 109
    .line 110
    .line 111
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move v1, v3

    .line 115
    goto :goto_e

    .line 116
    :cond_73
    return-void

    .line 117
    :pswitch_74
    iget-object v0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;

    .line 118
    .line 119
    iget-object p0, p0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 120
    .line 121
    check-cast p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$RecordGrouping;

    .line 122
    .line 123
    check-cast p2, Ljava/util/List;

    .line 124
    .line 125
    const/4 v1, 0x0

    .line 126
    :goto_7d
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 127
    .line 128
    .line 129
    move-result v2

    .line 130
    if-ge v1, v2, :cond_100

    .line 131
    .line 132
    new-instance v2, Landroid/content/ContentValues;

    .line 133
    .line 134
    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 135
    .line 136
    .line 137
    iget v3, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$RecordGrouping;->recordType:I

    .line 138
    .line 139
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 140
    .line 141
    .line 142
    move-result-object v3

    .line 143
    const-string v4, "record_type"

    .line 144
    .line 145
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 146
    .line 147
    .line 148
    iget-wide v3, p1, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests$RecordGrouping;->appId:J

    .line 149
    .line 150
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 151
    .line 152
    .line 153
    move-result-object v3

    .line 154
    const-string v4, "app_id"

    .line 155
    .line 156
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 157
    .line 158
    .line 159
    iget v3, v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->mOperationType:I

    .line 160
    .line 161
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 162
    .line 163
    .line 164
    move-result-object v3

    .line 165
    const-string v4, "operation_type"

    .line 166
    .line 167
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 168
    .line 169
    .line 170
    iget-object v3, v0, Lcom/android/server/healthconnect/common/changelog/ChangeLogsHelper$ChangeLogsTableRequests;->mChangeLogTimeStamp:Ljava/time/Instant;

    .line 171
    .line 172
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    .line 173
    .line 174
    .line 175
    move-result-wide v3

    .line 176
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 177
    .line 178
    .line 179
    move-result-object v3

    .line 180
    const-string v4, "time"

    .line 181
    .line 182
    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 183
    .line 184
    .line 185
    add-int/lit16 v3, v1, 0x3e8

    .line 186
    .line 187
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 188
    .line 189
    .line 190
    move-result v4

    .line 191
    invoke-static {v3, v4}, Ljava/lang/Integer;->min(II)I

    .line 192
    .line 193
    .line 194
    move-result v4

    .line 195
    invoke-interface {p2, v1, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 196
    .line 197
    .line 198
    move-result-object v1

    .line 199
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 200
    .line 201
    .line 202
    move-result v4

    .line 203
    mul-int/lit8 v4, v4, 0x10

    .line 204
    .line 205
    new-array v4, v4, [B

    .line 206
    .line 207
    invoke-static {v4}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 208
    .line 209
    .line 210
    move-result-object v4

    .line 211
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    :goto_d6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 216
    .line 217
    .line 218
    move-result v5

    .line 219
    if-eqz v5, :cond_ea

    .line 220
    .line 221
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object v5

    .line 225
    check-cast v5, Ljava/util/UUID;

    .line 226
    .line 227
    invoke-static {v5}, Lcom/android/server/healthconnect/storage/utils/StorageUtils;->convertUUIDToBytes(Ljava/util/UUID;)[B

    .line 228
    .line 229
    .line 230
    move-result-object v5

    .line 231
    invoke-virtual {v4, v5}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 232
    .line 233
    .line 234
    goto :goto_d6

    .line 235
    :cond_ea
    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->array()[B

    .line 236
    .line 237
    .line 238
    move-result-object v1

    .line 239
    const-string v4, "uuids"

    .line 240
    .line 241
    invoke-virtual {v2, v4, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    .line 242
    .line 243
    .line 244
    new-instance v1, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;

    .line 245
    .line 246
    const-string v4, "change_logs_table"

    .line 247
    .line 248
    invoke-direct {v1, v4, v2}, Lcom/android/server/healthconnect/storage/request/UpsertTableRequest;-><init>(Ljava/lang/String;Landroid/content/ContentValues;)V

    .line 249
    .line 250
    .line 251
    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    move v1, v3

    .line 255
    goto/16 :goto_7d

    .line 256
    .line 257
    :cond_100
    return-void

    .line 258
    nop

    .line 259
    :pswitch_data_102
    .packed-switch 0x0
        :pswitch_74
    .end packed-switch
.end method
