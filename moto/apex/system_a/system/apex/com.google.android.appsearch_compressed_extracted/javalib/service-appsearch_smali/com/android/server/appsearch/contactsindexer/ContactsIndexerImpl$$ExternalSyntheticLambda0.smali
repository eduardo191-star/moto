.class public final synthetic Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

.field public synthetic f$1:Ljava/lang/Object;

.field public synthetic f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

.field public synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->$r8$classId:I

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
    .registers 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->$r8$classId:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    packed-switch v1, :pswitch_data_150

    .line 7
    .line 8
    .line 9
    iget-object v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 10
    .line 11
    iget-object v3, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v3, Ljava/util/List;

    .line 14
    .line 15
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 16
    .line 17
    iget-boolean v5, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$3:Z

    .line 18
    .line 19
    move-object/from16 v0, p1

    .line 20
    .line 21
    check-cast v0, Ljava/lang/Void;

    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    const-string v6, "ContactsIndexerImpl"

    .line 27
    .line 28
    move-object v0, v3

    .line 29
    check-cast v0, Ljava/util/ArrayList;

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 32
    .line 33
    .line 34
    move-result v7

    .line 35
    const/4 v0, 0x0

    .line 36
    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 37
    .line 38
    .line 39
    move-result-object v8

    .line 40
    iget v9, v4, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mTotalContactsToBeUpdated:I

    .line 41
    .line 42
    add-int/2addr v9, v7

    .line 43
    iput v9, v4, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mTotalContactsToBeUpdated:I

    .line 44
    .line 45
    new-instance v9, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 46
    .line 47
    iget-object v10, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 48
    .line 49
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 50
    .line 51
    .line 52
    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    iput-object v0, v9, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mIndexContactsCompositeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 57
    .line 58
    iput-object v10, v9, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 59
    .line 60
    iput-boolean v5, v9, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mShouldKeepUpdatingOnError:Z

    .line 61
    .line 62
    new-instance v0, Ljava/util/ArrayList;

    .line 63
    .line 64
    const/16 v10, 0x32

    .line 65
    .line 66
    invoke-direct {v0, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object v0, v9, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingDiffContactBuilders:Ljava/util/List;

    .line 70
    .line 71
    new-instance v0, Ljava/util/ArrayList;

    .line 72
    .line 73
    invoke-direct {v0, v10}, Ljava/util/ArrayList;-><init>(I)V

    .line 74
    .line 75
    .line 76
    iput-object v0, v9, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;->mPendingIndexContacts:Ljava/util/List;

    .line 77
    .line 78
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 79
    .line 80
    .line 81
    move v0, v2

    .line 82
    :goto_51
    if-ge v0, v7, :cond_f6

    .line 83
    .line 84
    add-int/lit8 v10, v0, 0x64

    .line 85
    .line 86
    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    .line 87
    .line 88
    .line 89
    move-result v10

    .line 90
    invoke-interface {v3, v0, v10}, Ljava/util/List;->subList(II)Ljava/util/List;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    new-instance v11, Ljava/lang/StringBuilder;

    .line 95
    .line 96
    const-string v12, "contact_id IN ("

    .line 97
    .line 98
    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    const-string v12, ","

    .line 102
    .line 103
    invoke-static {v12, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    const-string v0, ")"

    .line 111
    .line 112
    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v15

    .line 119
    :try_start_76
    iget-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mContext:Landroid/content/Context;

    .line 120
    .line 121
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 122
    .line 123
    .line 124
    move-result-object v12

    .line 125
    sget-object v13, Landroid/provider/ContactsContract$Data;->CONTENT_URI:Landroid/net/Uri;

    .line 126
    .line 127
    iget-object v14, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mProjection:[Ljava/lang/String;

    .line 128
    .line 129
    const-string v17, "contact_id,is_super_primary DESC,is_primary DESC,raw_contact_id"

    .line 130
    .line 131
    const/16 v16, 0x0

    .line 132
    .line 133
    invoke-virtual/range {v12 .. v17}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 134
    .line 135
    .line 136
    move-result-object v0

    .line 137
    if-nez v0, :cond_ab

    .line 138
    .line 139
    iget-object v0, v4, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 140
    .line 141
    const/16 v11, 0x2711

    .line 142
    .line 143
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 144
    .line 145
    .line 146
    move-result-object v11

    .line 147
    check-cast v0, Landroid/util/ArraySet;

    .line 148
    .line 149
    invoke-virtual {v0, v11}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    const-string v0, "Cursor was returned as null while querying CP2."

    .line 153
    .line 154
    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    .line 156
    .line 157
    if-nez v5, :cond_f3

    .line 158
    .line 159
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda1;

    .line 160
    .line 161
    const/4 v11, 0x1

    .line 162
    invoke-direct {v0, v11}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda1;-><init>(I)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v8, v0}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 166
    .line 167
    .line 168
    move-result-object v8

    .line 169
    goto :goto_f6

    .line 170
    :catch_a9
    move-exception v0

    .line 171
    goto :goto_d0

    .line 172
    :cond_ab
    new-instance v11, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;

    .line 173
    .line 174
    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    .line 175
    .line 176
    .line 177
    iput-object v1, v11, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 178
    .line 179
    iput-object v0, v11, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$1:Landroid/database/Cursor;

    .line 180
    .line 181
    iput-object v4, v11, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 182
    .line 183
    iput-object v9, v11, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$3:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$ContactsBatcher;

    .line 184
    .line 185
    iput-boolean v5, v11, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda4;->f$4:Z

    .line 186
    .line 187
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 188
    .line 189
    .line 190
    invoke-virtual {v8, v11}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 191
    .line 192
    .line 193
    move-result-object v11

    .line 194
    new-instance v12, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda5;

    .line 195
    .line 196
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 197
    .line 198
    .line 199
    iput-object v0, v12, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda5;->f$0:Landroid/database/Cursor;

    .line 200
    .line 201
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v11, v12}, Ljava/util/concurrent/CompletableFuture;->whenComplete(Ljava/util/function/BiConsumer;)Ljava/util/concurrent/CompletableFuture;

    .line 205
    .line 206
    .line 207
    move-result-object v8
    :try_end_cf
    .catch Ljava/lang/RuntimeException; {:try_start_76 .. :try_end_cf} :catch_a9

    .line 208
    goto :goto_f3

    .line 209
    :goto_d0
    const-string v11, "ContentResolver.query threw an exception."

    .line 210
    .line 211
    invoke-static {v6, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 212
    .line 213
    .line 214
    iget-object v11, v4, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 215
    .line 216
    const/16 v12, 0x2710

    .line 217
    .line 218
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 219
    .line 220
    .line 221
    move-result-object v12

    .line 222
    check-cast v11, Landroid/util/ArraySet;

    .line 223
    .line 224
    invoke-virtual {v11, v12}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    if-nez v5, :cond_f3

    .line 228
    .line 229
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda6;

    .line 230
    .line 231
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda6;-><init>(I)V

    .line 232
    .line 233
    .line 234
    iput-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda6;->f$0:Ljava/lang/RuntimeException;

    .line 235
    .line 236
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 237
    .line 238
    .line 239
    invoke-virtual {v8, v1}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 240
    .line 241
    .line 242
    move-result-object v8

    .line 243
    goto :goto_f6

    .line 244
    :cond_f3
    :goto_f3
    move v0, v10

    .line 245
    goto/16 :goto_51

    .line 246
    .line 247
    :cond_f6
    :goto_f6
    return-object v8

    .line 248
    :pswitch_f7
    iget-object v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 249
    .line 250
    iget-object v3, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$1:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast v3, Ljava/util/Collection;

    .line 253
    .line 254
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 255
    .line 256
    iget-boolean v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl$$ExternalSyntheticLambda0;->f$3:Z

    .line 257
    .line 258
    move-object/from16 v5, p1

    .line 259
    .line 260
    check-cast v5, Ljava/lang/Void;

    .line 261
    .line 262
    iget-object v1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 263
    .line 264
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    sget-boolean v5, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 268
    .line 269
    if-eqz v5, :cond_12a

    .line 270
    .line 271
    new-instance v5, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    const-string v6, "Removing "

    .line 274
    .line 275
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    .line 279
    .line 280
    .line 281
    move-result v6

    .line 282
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 283
    .line 284
    .line 285
    const-string v6, " contacts from AppSearch"

    .line 286
    .line 287
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 288
    .line 289
    .line 290
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 291
    .line 292
    .line 293
    move-result-object v5

    .line 294
    const-string v6, "ContactsIndexerAppSearc"

    .line 295
    .line 296
    invoke-static {v6, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 297
    .line 298
    .line 299
    :cond_12a
    new-instance v5, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;

    .line 300
    .line 301
    const-string v6, ""

    .line 302
    .line 303
    invoke-direct {v5, v6}, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;-><init>(Ljava/lang/String;)V

    .line 304
    .line 305
    .line 306
    invoke-virtual {v5, v3}, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;->addIds(Ljava/util/Collection;)Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;

    .line 307
    .line 308
    .line 309
    move-result-object v3

    .line 310
    invoke-virtual {v3}, Landroid/app/appsearch/RemoveByDocumentIdRequest$Builder;->build()Landroid/app/appsearch/RemoveByDocumentIdRequest;

    .line 311
    .line 312
    .line 313
    move-result-object v3

    .line 314
    iget-object v5, v1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mAppSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    .line 315
    .line 316
    new-instance v6, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;

    .line 317
    .line 318
    invoke-direct {v6, v2}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;-><init>(I)V

    .line 319
    .line 320
    .line 321
    iput-object v1, v6, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 322
    .line 323
    iput-object v3, v6, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$1:Ljava/lang/Object;

    .line 324
    .line 325
    iput-object v4, v6, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 326
    .line 327
    iput-boolean v0, v6, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda1;->f$3:Z

    .line 328
    .line 329
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 330
    .line 331
    .line 332
    invoke-virtual {v5, v6}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    return-object v0

    .line 337
    :pswitch_data_150
    .packed-switch 0x0
        :pswitch_f7
    .end packed-switch
.end method
