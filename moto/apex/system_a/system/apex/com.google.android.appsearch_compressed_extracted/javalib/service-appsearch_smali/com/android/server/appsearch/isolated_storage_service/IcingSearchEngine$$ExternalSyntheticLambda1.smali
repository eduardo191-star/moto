.class public final synthetic Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->$r8$classId:I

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
    .registers 4

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->$r8$classId:I

    .line 2
    .line 3
    iget p0, p0, Lcom/android/server/appsearch/isolated_storage_service/IcingSearchEngine$$ExternalSyntheticLambda1;->f$0:I

    .line 4
    .line 5
    check-cast p1, Lcom/android/server/appsearch/icing/proto/StatusProto;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_2da

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 18
    .line 19
    .line 20
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 21
    .line 22
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 23
    .line 24
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SearchResultProto;I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 32
    .line 33
    return-object p0

    .line 34
    :pswitch_21
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetResultProto$Builder;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 39
    .line 40
    .line 41
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 42
    .line 43
    check-cast v1, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 44
    .line 45
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 49
    .line 50
    .line 51
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 52
    .line 53
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 54
    .line 55
    invoke-static {p0, p1}, Lcom/android/server/appsearch/icing/proto/GetResultProto;->-$$Nest$msetGetVmLatencyMs(ILcom/android/server/appsearch/icing/proto/GetResultProto;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetResultProto;

    .line 63
    .line 64
    return-object p0

    .line 65
    :pswitch_40
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto$Builder;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 70
    .line 71
    .line 72
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 73
    .line 74
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 75
    .line 76
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 80
    .line 81
    .line 82
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 83
    .line 84
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 85
    .line 86
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PersistToDiskResultProto;

    .line 94
    .line 95
    return-object p0

    .line 96
    :pswitch_5f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->newBuilder()Lcom/android/server/appsearch/icing/proto/SuggestionResponse$Builder;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 101
    .line 102
    .line 103
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 104
    .line 105
    check-cast v1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 106
    .line 107
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/SuggestionResponse;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 111
    .line 112
    .line 113
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 114
    .line 115
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 116
    .line 117
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SuggestionResponse;I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SuggestionResponse;

    .line 125
    .line 126
    return-object p0

    .line 127
    :pswitch_7e
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 132
    .line 133
    .line 134
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 142
    .line 143
    return-object p0

    .line 144
    :pswitch_8f
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 152
    .line 153
    .line 154
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 155
    .line 156
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 157
    .line 158
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;I)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 166
    .line 167
    return-object p0

    .line 168
    :pswitch_a7
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 173
    .line 174
    .line 175
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 183
    .line 184
    return-object p0

    .line 185
    :pswitch_b8
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/PutResultProto$Builder;

    .line 186
    .line 187
    .line 188
    move-result-object v0

    .line 189
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 190
    .line 191
    .line 192
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 193
    .line 194
    check-cast v1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 195
    .line 196
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/PutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 200
    .line 201
    .line 202
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 203
    .line 204
    check-cast p1, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 205
    .line 206
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/PutResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/PutResultProto;I)V

    .line 207
    .line 208
    .line 209
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 210
    .line 211
    .line 212
    move-result-object p0

    .line 213
    check-cast p0, Lcom/android/server/appsearch/icing/proto/PutResultProto;

    .line 214
    .line 215
    return-object p0

    .line 216
    :pswitch_d7
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 221
    .line 222
    .line 223
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 224
    .line 225
    .line 226
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 227
    .line 228
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 229
    .line 230
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SearchResultProto;I)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 234
    .line 235
    .line 236
    move-result-object p0

    .line 237
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 238
    .line 239
    return-object p0

    .line 240
    :pswitch_ef
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 241
    .line 242
    .line 243
    move-result-object v0

    .line 244
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 248
    .line 249
    .line 250
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 251
    .line 252
    .line 253
    move-result-object p0

    .line 254
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 255
    .line 256
    return-object p0

    .line 257
    :pswitch_100
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 258
    .line 259
    .line 260
    move-result-object v0

    .line 261
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 262
    .line 263
    .line 264
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 268
    .line 269
    .line 270
    move-result-object p0

    .line 271
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 272
    .line 273
    return-object p0

    .line 274
    :pswitch_111
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/InitializeResultProto$Builder;

    .line 275
    .line 276
    .line 277
    move-result-object v0

    .line 278
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 279
    .line 280
    .line 281
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 282
    .line 283
    check-cast v1, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 284
    .line 285
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 289
    .line 290
    .line 291
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 292
    .line 293
    check-cast p1, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 294
    .line 295
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/InitializeResultProto;I)V

    .line 296
    .line 297
    .line 298
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 299
    .line 300
    .line 301
    move-result-object p0

    .line 302
    check-cast p0, Lcom/android/server/appsearch/icing/proto/InitializeResultProto;

    .line 303
    .line 304
    return-object p0

    .line 305
    :pswitch_130
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 306
    .line 307
    .line 308
    move-result-object v0

    .line 309
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 310
    .line 311
    .line 312
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 313
    .line 314
    .line 315
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 316
    .line 317
    .line 318
    move-result-object p0

    .line 319
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 320
    .line 321
    return-object p0

    .line 322
    :pswitch_141
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto$Builder;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 327
    .line 328
    .line 329
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 330
    .line 331
    check-cast v1, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 332
    .line 333
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 334
    .line 335
    .line 336
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 337
    .line 338
    .line 339
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 340
    .line 341
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 342
    .line 343
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;I)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 347
    .line 348
    .line 349
    move-result-object p0

    .line 350
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetOptimizeInfoResultProto;

    .line 351
    .line 352
    return-object p0

    .line 353
    :pswitch_160
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 354
    .line 355
    .line 356
    move-result-object v0

    .line 357
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;->setStatus$16(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 358
    .line 359
    .line 360
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 361
    .line 362
    .line 363
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 364
    .line 365
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 366
    .line 367
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/ResetResultProto;I)V

    .line 368
    .line 369
    .line 370
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 371
    .line 372
    .line 373
    move-result-object p0

    .line 374
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 375
    .line 376
    return-object p0

    .line 377
    :pswitch_178
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto$Builder;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 382
    .line 383
    .line 384
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 385
    .line 386
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 387
    .line 388
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 392
    .line 393
    .line 394
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 395
    .line 396
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 397
    .line 398
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;I)V

    .line 399
    .line 400
    .line 401
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 402
    .line 403
    .line 404
    move-result-object p0

    .line 405
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteByQueryResultProto;

    .line 406
    .line 407
    return-object p0

    .line 408
    :pswitch_197
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BatchPutResultProto$Builder;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 413
    .line 414
    .line 415
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 416
    .line 417
    check-cast v1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 418
    .line 419
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 420
    .line 421
    .line 422
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 423
    .line 424
    .line 425
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 426
    .line 427
    check-cast p1, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 428
    .line 429
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;I)V

    .line 430
    .line 431
    .line 432
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 433
    .line 434
    .line 435
    move-result-object p0

    .line 436
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BatchPutResultProto;

    .line 437
    .line 438
    return-object p0

    .line 439
    :pswitch_1b6
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 440
    .line 441
    .line 442
    move-result-object v0

    .line 443
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;->setStatus$10(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 444
    .line 445
    .line 446
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 447
    .line 448
    .line 449
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 450
    .line 451
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 452
    .line 453
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;I)V

    .line 454
    .line 455
    .line 456
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 457
    .line 458
    .line 459
    move-result-object p0

    .line 460
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 461
    .line 462
    return-object p0

    .line 463
    :pswitch_1ce
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;

    .line 464
    .line 465
    .line 466
    move-result-object v0

    .line 467
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto$Builder;->setStatus$10(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 468
    .line 469
    .line 470
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 471
    .line 472
    .line 473
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 474
    .line 475
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 476
    .line 477
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;I)V

    .line 478
    .line 479
    .line 480
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 481
    .line 482
    .line 483
    move-result-object p0

    .line 484
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetSchemaResultProto;

    .line 485
    .line 486
    return-object p0

    .line 487
    :pswitch_1e6
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;

    .line 488
    .line 489
    .line 490
    move-result-object v0

    .line 491
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/ResetResultProto$Builder;->setStatus$16(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 492
    .line 493
    .line 494
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 495
    .line 496
    .line 497
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 498
    .line 499
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 500
    .line 501
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/ResetResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/ResetResultProto;I)V

    .line 502
    .line 503
    .line 504
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 505
    .line 506
    .line 507
    move-result-object p0

    .line 508
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ResetResultProto;

    .line 509
    .line 510
    return-object p0

    .line 511
    :pswitch_1fe
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;

    .line 512
    .line 513
    .line 514
    move-result-object v0

    .line 515
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto$Builder;->setStatus$18(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 516
    .line 517
    .line 518
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 519
    .line 520
    .line 521
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 522
    .line 523
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 524
    .line 525
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;I)V

    .line 526
    .line 527
    .line 528
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 529
    .line 530
    .line 531
    move-result-object p0

    .line 532
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SetSchemaResultProto;

    .line 533
    .line 534
    return-object p0

    .line 535
    :pswitch_216
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto$Builder;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 540
    .line 541
    .line 542
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 543
    .line 544
    check-cast v1, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 545
    .line 546
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 547
    .line 548
    .line 549
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 550
    .line 551
    .line 552
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 553
    .line 554
    check-cast p1, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 555
    .line 556
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;I)V

    .line 557
    .line 558
    .line 559
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 560
    .line 561
    .line 562
    move-result-object p0

    .line 563
    check-cast p0, Lcom/android/server/appsearch/icing/proto/StorageInfoResultProto;

    .line 564
    .line 565
    return-object p0

    .line 566
    :pswitch_235
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/BlobProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;

    .line 567
    .line 568
    .line 569
    move-result-object v0

    .line 570
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setStatus$3(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 571
    .line 572
    .line 573
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/icing/proto/BlobProto$Builder;->setGetVmLatencyMs$1(I)V

    .line 574
    .line 575
    .line 576
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 577
    .line 578
    .line 579
    move-result-object p0

    .line 580
    check-cast p0, Lcom/android/server/appsearch/icing/proto/BlobProto;

    .line 581
    .line 582
    return-object p0

    .line 583
    :pswitch_246
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto$Builder;

    .line 584
    .line 585
    .line 586
    move-result-object v0

    .line 587
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 588
    .line 589
    .line 590
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 591
    .line 592
    check-cast v1, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 593
    .line 594
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 595
    .line 596
    .line 597
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 598
    .line 599
    .line 600
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 601
    .line 602
    check-cast p1, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 603
    .line 604
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;I)V

    .line 605
    .line 606
    .line 607
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 608
    .line 609
    .line 610
    move-result-object p0

    .line 611
    check-cast p0, Lcom/android/server/appsearch/icing/proto/GetAllNamespacesResultProto;

    .line 612
    .line 613
    return-object p0

    .line 614
    :pswitch_265
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto$Builder;

    .line 615
    .line 616
    .line 617
    move-result-object v0

    .line 618
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 619
    .line 620
    .line 621
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 622
    .line 623
    check-cast v1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 624
    .line 625
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 626
    .line 627
    .line 628
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 629
    .line 630
    .line 631
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 632
    .line 633
    check-cast p1, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 634
    .line 635
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;I)V

    .line 636
    .line 637
    .line 638
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 639
    .line 640
    .line 641
    move-result-object p0

    .line 642
    check-cast p0, Lcom/android/server/appsearch/icing/proto/ReportUsageResultProto;

    .line 643
    .line 644
    return-object p0

    .line 645
    :pswitch_284
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/OptimizeResultProto$Builder;

    .line 646
    .line 647
    .line 648
    move-result-object v0

    .line 649
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 650
    .line 651
    .line 652
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 653
    .line 654
    check-cast v1, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 655
    .line 656
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 657
    .line 658
    .line 659
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 660
    .line 661
    .line 662
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 663
    .line 664
    check-cast p1, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 665
    .line 666
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;I)V

    .line 667
    .line 668
    .line 669
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 670
    .line 671
    .line 672
    move-result-object p0

    .line 673
    check-cast p0, Lcom/android/server/appsearch/icing/proto/OptimizeResultProto;

    .line 674
    .line 675
    return-object p0

    .line 676
    :pswitch_2a3
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;

    .line 677
    .line 678
    .line 679
    move-result-object v0

    .line 680
    invoke-virtual {v0, p1}, Lcom/android/server/appsearch/icing/proto/SearchResultProto$Builder;->setStatus$17(Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 681
    .line 682
    .line 683
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 684
    .line 685
    .line 686
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 687
    .line 688
    check-cast p1, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 689
    .line 690
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/SearchResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/SearchResultProto;I)V

    .line 691
    .line 692
    .line 693
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 694
    .line 695
    .line 696
    move-result-object p0

    .line 697
    check-cast p0, Lcom/android/server/appsearch/icing/proto/SearchResultProto;

    .line 698
    .line 699
    return-object p0

    .line 700
    :pswitch_2bb
    invoke-static {}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->newBuilder()Lcom/android/server/appsearch/icing/proto/DeleteResultProto$Builder;

    .line 701
    .line 702
    .line 703
    move-result-object v0

    .line 704
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 705
    .line 706
    .line 707
    iget-object v1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 708
    .line 709
    check-cast v1, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 710
    .line 711
    invoke-static {v1, p1}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->-$$Nest$msetStatus(Lcom/android/server/appsearch/icing/proto/DeleteResultProto;Lcom/android/server/appsearch/icing/proto/StatusProto;)V

    .line 712
    .line 713
    .line 714
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->copyOnWrite()V

    .line 715
    .line 716
    .line 717
    iget-object p1, v0, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->instance:Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 718
    .line 719
    check-cast p1, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 720
    .line 721
    invoke-static {p1, p0}, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;->-$$Nest$msetGetVmLatencyMs(Lcom/android/server/appsearch/icing/proto/DeleteResultProto;I)V

    .line 722
    .line 723
    .line 724
    invoke-virtual {v0}, Lcom/android/server/appsearch/protobuf/GeneratedMessageLite$Builder;->build()Lcom/android/server/appsearch/protobuf/GeneratedMessageLite;

    .line 725
    .line 726
    .line 727
    move-result-object p0

    .line 728
    check-cast p0, Lcom/android/server/appsearch/icing/proto/DeleteResultProto;

    .line 729
    .line 730
    return-object p0

    .line 731
    :pswitch_data_2da
    .packed-switch 0x0
        :pswitch_2bb
        :pswitch_2a3
        :pswitch_284
        :pswitch_265
        :pswitch_246
        :pswitch_235
        :pswitch_216
        :pswitch_1fe
        :pswitch_1e6
        :pswitch_1ce
        :pswitch_1b6
        :pswitch_197
        :pswitch_178
        :pswitch_160
        :pswitch_141
        :pswitch_130
        :pswitch_111
        :pswitch_100
        :pswitch_ef
        :pswitch_d7
        :pswitch_b8
        :pswitch_a7
        :pswitch_8f
        :pswitch_7e
        :pswitch_5f
        :pswitch_40
        :pswitch_21
    .end packed-switch
.end method
