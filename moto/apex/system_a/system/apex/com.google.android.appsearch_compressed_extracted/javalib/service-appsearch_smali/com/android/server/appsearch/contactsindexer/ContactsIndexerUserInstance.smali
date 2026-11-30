.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

.field public mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

.field public mContactsIndexerImpl:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

.field public mContactsObserver:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;

.field public mContext:Landroid/content/Context;

.field public mCp2ChangePending:Z

.field public mDataDir:Ljava/io/File;

.field public mDeltaUpdateLock:Ljava/lang/Object;

.field public mDeltaUpdateScheduled:Z

.field public mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

.field public mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

.field public mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;


# direct methods
.method public static createInstance(Landroid/content/Context;Ljava/io/File;Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;Lcom/android/server/appsearch/indexer/IndexerForceUpdateConfig;Ljava/util/concurrent/ExecutorService;)Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;
    .registers 10

    .line 1
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    invoke-static {p4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    new-instance p3, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 17
    .line 18
    invoke-direct {p3, p0, p4}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;-><init>(Landroid/content/Context;Ljava/util/concurrent/Executor;)V

    .line 19
    .line 20
    .line 21
    iget-object v0, p3, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mContext:Landroid/content/Context;

    .line 22
    .line 23
    const-class v1, Landroid/app/appsearch/AppSearchManager;

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    check-cast v0, Landroid/app/appsearch/AppSearchManager;

    .line 30
    .line 31
    if-eqz v0, :cond_16c

    .line 32
    .line 33
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    .line 34
    .line 35
    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 36
    .line 37
    .line 38
    new-instance v2, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;

    .line 39
    .line 40
    const-string v3, "contacts"

    .line 41
    .line 42
    invoke-direct {v2, v3}, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v2}, Landroid/app/appsearch/AppSearchManager$SearchContext$Builder;->build()Landroid/app/appsearch/AppSearchManager$SearchContext;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    iget-object v3, p3, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mExecutor:Ljava/util/concurrent/Executor;

    .line 50
    .line 51
    new-instance v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda5;

    .line 52
    .line 53
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object v1, v4, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda5;->f$0:Ljava/util/concurrent/CompletableFuture;

    .line 57
    .line 58
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0, v2, v3, v4}, Landroid/app/appsearch/AppSearchManager;->createSearchSession(Landroid/app/appsearch/AppSearchManager$SearchContext;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    .line 62
    .line 63
    .line 64
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;

    .line 65
    .line 66
    const/4 v2, 0x0

    .line 67
    invoke-direct {v0, v2}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 68
    .line 69
    .line 70
    iput-object p3, v0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 71
    .line 72
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1, v0}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    iput-object v0, p3, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mAppSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    .line 80
    .line 81
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 82
    .line 83
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 84
    .line 85
    .line 86
    new-instance v1, Ljava/lang/Object;

    .line 87
    .line 88
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 89
    .line 90
    .line 91
    iput-object v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateLock:Ljava/lang/Object;

    .line 92
    .line 93
    iput-boolean v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateScheduled:Z

    .line 94
    .line 95
    iput-boolean v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mCp2ChangePending:Z

    .line 96
    .line 97
    iput-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 98
    .line 99
    iput-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDataDir:Ljava/io/File;

    .line 100
    .line 101
    iput-object p2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 102
    .line 103
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 104
    .line 105
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 106
    .line 107
    .line 108
    iput-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 109
    .line 110
    iput-object p3, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 111
    .line 112
    iput-object p4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 113
    .line 114
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;

    .line 115
    .line 116
    invoke-direct {p1, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;-><init>(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;)V

    .line 117
    .line 118
    .line 119
    iput-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsObserver:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;

    .line 120
    .line 121
    new-instance p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 122
    .line 123
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 124
    .line 125
    .line 126
    iput-object p0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mContext:Landroid/content/Context;

    .line 127
    .line 128
    iput-object p3, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 129
    .line 130
    new-instance p2, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler;

    .line 131
    .line 132
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 137
    .line 138
    .line 139
    new-instance p3, Landroid/util/ArrayMap;

    .line 140
    .line 141
    invoke-direct {p3}, Landroid/util/ArrayMap;-><init>()V

    .line 142
    .line 143
    .line 144
    iput-object p3, p2, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler;->mHandlers:Ljava/util/Map;

    .line 145
    .line 146
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;

    .line 147
    .line 148
    sget-object v1, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->COLUMNS:[Ljava/lang/String;

    .line 149
    .line 150
    invoke-direct {p4, p0, v1, v2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;-><init>(Landroid/content/res/Resources;[Ljava/lang/String;I)V

    .line 151
    .line 152
    .line 153
    const-string v1, "vnd.android.cursor.item/email_v2"

    .line 154
    .line 155
    invoke-virtual {p3, v1, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;

    .line 159
    .line 160
    const/4 v1, 0x1

    .line 161
    invoke-direct {p4, v1}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;-><init>(I)V

    .line 162
    .line 163
    .line 164
    const-string v3, "data1"

    .line 165
    .line 166
    iput-object v3, p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;->mColumn:Ljava/lang/String;

    .line 167
    .line 168
    const-string v4, "vnd.android.cursor.item/nickname"

    .line 169
    .line 170
    invoke-virtual {p3, v4, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$PhoneHandler;

    .line 174
    .line 175
    sget-object v4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$PhoneHandler;->COLUMNS:[Ljava/lang/String;

    .line 176
    .line 177
    invoke-direct {p4, p0, v4}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;-><init>(Landroid/content/res/Resources;[Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    iput-object p0, p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$PhoneHandler;->mResources:Landroid/content/res/Resources;

    .line 181
    .line 182
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 183
    .line 184
    .line 185
    const-string v4, "vnd.android.cursor.item/phone_v2"

    .line 186
    .line 187
    invoke-virtual {p3, v4, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;

    .line 191
    .line 192
    sget-object v4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;->COLUMNS$1:[Ljava/lang/String;

    .line 193
    .line 194
    invoke-direct {p4, p0, v4, v1}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$EmailDataHandler;-><init>(Landroid/content/res/Resources;[Ljava/lang/String;I)V

    .line 195
    .line 196
    .line 197
    const-string v4, "vnd.android.cursor.item/postal-address_v2"

    .line 198
    .line 199
    invoke-virtual {p3, v4, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$StructuredNameHandler;

    .line 203
    .line 204
    invoke-direct {p4}, Ljava/lang/Object;-><init>()V

    .line 205
    .line 206
    .line 207
    const-string v4, "vnd.android.cursor.item/name"

    .line 208
    .line 209
    invoke-virtual {p3, v4, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;

    .line 213
    .line 214
    invoke-direct {p4, v1}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;-><init>(I)V

    .line 215
    .line 216
    .line 217
    new-instance v4, Ljava/lang/StringBuilder;

    .line 218
    .line 219
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 220
    .line 221
    .line 222
    iput-object v4, p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->mResources:Ljava/lang/Object;

    .line 223
    .line 224
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 225
    .line 226
    .line 227
    const-string v4, "vnd.android.cursor.item/organization"

    .line 228
    .line 229
    invoke-virtual {p3, v4, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    .line 231
    .line 232
    new-instance p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;

    .line 233
    .line 234
    invoke-direct {p4, v2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;-><init>(I)V

    .line 235
    .line 236
    .line 237
    iput-object p0, p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$RelationDataHandler;->mResources:Ljava/lang/Object;

    .line 238
    .line 239
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 240
    .line 241
    .line 242
    const-string p0, "vnd.android.cursor.item/relation"

    .line 243
    .line 244
    invoke-virtual {p3, p0, p4}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    new-instance p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;

    .line 248
    .line 249
    invoke-direct {p0, v2}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;-><init>(I)V

    .line 250
    .line 251
    .line 252
    iput-object v3, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$NoteDataHandler;->mColumn:Ljava/lang/String;

    .line 253
    .line 254
    const-string p4, "vnd.android.cursor.item/note"

    .line 255
    .line 256
    invoke-virtual {p3, p4, p0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    new-instance p0, Landroid/util/ArraySet;

    .line 260
    .line 261
    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 262
    .line 263
    .line 264
    const-string p4, "mimetype"

    .line 265
    .line 266
    invoke-virtual {p0, p4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 267
    .line 268
    .line 269
    invoke-virtual {p3}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 270
    .line 271
    .line 272
    move-result-object p3

    .line 273
    invoke-interface {p3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 274
    .line 275
    .line 276
    move-result-object p3

    .line 277
    :goto_114
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 278
    .line 279
    .line 280
    move-result p4

    .line 281
    if-eqz p4, :cond_124

    .line 282
    .line 283
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object p4

    .line 287
    check-cast p4, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;

    .line 288
    .line 289
    invoke-virtual {p4, p0}, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$DataHandler;->addNeededColumns(Ljava/util/Collection;)V

    .line 290
    .line 291
    .line 292
    goto :goto_114

    .line 293
    :cond_124
    invoke-static {p0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 294
    .line 295
    .line 296
    move-result-object p0

    .line 297
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 298
    .line 299
    .line 300
    iput-object p2, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mContactDataHandler:Lcom/android/server/appsearch/contactsindexer/ContactDataHandler;

    .line 301
    .line 302
    new-instance p2, Landroid/util/ArraySet;

    .line 303
    .line 304
    sget-object p3, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->COMMON_NEEDED_COLUMNS:[Ljava/lang/String;

    .line 305
    .line 306
    invoke-static {p3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 307
    .line 308
    .line 309
    move-result-object p3

    .line 310
    invoke-direct {p2, p3}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 311
    .line 312
    .line 313
    invoke-virtual {p2, p0}, Landroid/util/ArraySet;->addAll(Ljava/util/Collection;)Z

    .line 314
    .line 315
    .line 316
    new-array p0, v2, [Ljava/lang/String;

    .line 317
    .line 318
    invoke-virtual {p2, p0}, Landroid/util/ArraySet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 319
    .line 320
    .line 321
    move-result-object p0

    .line 322
    check-cast p0, [Ljava/lang/String;

    .line 323
    .line 324
    iput-object p0, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->mProjection:[Ljava/lang/String;

    .line 325
    .line 326
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 327
    .line 328
    .line 329
    iput-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerImpl:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 330
    .line 331
    new-instance p0, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 332
    .line 333
    iget-object p1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDataDir:Ljava/io/File;

    .line 334
    .line 335
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 336
    .line 337
    .line 338
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-object p2, p1

    .line 342
    check-cast p2, Ljava/io/File;

    .line 343
    .line 344
    iput-object p1, p0, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->mBaseDir:Ljava/io/File;

    .line 345
    .line 346
    iput-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 347
    .line 348
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 349
    .line 350
    .line 351
    new-instance p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;

    .line 352
    .line 353
    invoke-direct {p0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;-><init>(I)V

    .line 354
    .line 355
    .line 356
    iput-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 357
    .line 358
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 359
    .line 360
    .line 361
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 362
    .line 363
    .line 364
    return-object v0

    .line 365
    :cond_16c
    new-instance p0, Landroid/util/AndroidRuntimeException;

    .line 366
    .line 367
    const-string p1, "Can\'t get AppSearchManager to initialize AppSearchHelper."

    .line 368
    .line 369
    invoke-direct {p0, p1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    throw p0
.end method


# virtual methods
.method public doCp2SyncFirstRun()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 2
    .line 3
    iget-wide v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 4
    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    cmp-long v0, v0, v2

    .line 8
    .line 9
    if-eqz v0, :cond_1b

    .line 10
    .line 11
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 15
    .line 16
    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const/4 v2, 0x1

    .line 21
    invoke-static {v0, v1, v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->isUpdateJobScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_1b

    .line 26
    .line 27
    return-void

    .line 28
    :cond_1b
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 29
    .line 30
    invoke-direct {v0}, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;-><init>()V

    .line 31
    .line 32
    .line 33
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 34
    .line 35
    .line 36
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 37
    .line 38
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    const/4 v4, 0x0

    .line 43
    const-wide/16 v5, -0x1

    .line 44
    .line 45
    const/4 v3, 0x1

    .line 46
    invoke-static/range {v1 .. v6}, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;->scheduleUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;IZJ)V

    .line 47
    .line 48
    .line 49
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 50
    .line 51
    check-cast v1, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    const-string v1, "contacts_instant_indexing_limit"

    .line 57
    .line 58
    const/16 v2, 0x3e8

    .line 59
    .line 60
    const-string v3, "appsearch"

    .line 61
    .line 62
    invoke-static {v3, v1, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    invoke-virtual {p0, v1, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->doDeltaUpdateAsync(ILcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda7;

    .line 71
    .line 72
    const/4 v1, 0x0

    .line 73
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda7;-><init>(I)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 77
    .line 78
    .line 79
    return-void
.end method

.method public doDeltaUpdateAsync(ILcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;",
            ")",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v7, p2

    .line 4
    .line 5
    iget-object v2, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateLock:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v2

    .line 8
    const/4 v0, 0x0

    .line 9
    :try_start_8
    iput-boolean v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mCp2ChangePending:Z

    .line 10
    .line 11
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_187

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 13
    .line 14
    .line 15
    move-result-wide v2

    .line 16
    iget-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 17
    .line 18
    iget-wide v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 19
    .line 20
    iget-wide v8, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 21
    .line 22
    cmp-long v6, v2, v4

    .line 23
    .line 24
    const-wide/16 v10, 0x0

    .line 25
    .line 26
    if-ltz v6, :cond_1f

    .line 27
    .line 28
    cmp-long v6, v2, v8

    .line 29
    .line 30
    if-gez v6, :cond_47

    .line 31
    .line 32
    :cond_1f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 33
    .line 34
    .line 35
    move-result-wide v12

    .line 36
    sub-long/2addr v2, v12

    .line 37
    invoke-static {v2, v3, v10, v11}, Ljava/lang/Math;->max(JJ)J

    .line 38
    .line 39
    .line 40
    move-result-wide v2

    .line 41
    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 42
    .line 43
    .line 44
    move-result-wide v4

    .line 45
    iput-wide v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 46
    .line 47
    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 48
    .line 49
    .line 50
    move-result-wide v2

    .line 51
    iput-wide v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 52
    .line 53
    invoke-virtual {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->persistSettings()V

    .line 54
    .line 55
    .line 56
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 57
    .line 58
    .line 59
    iget-object v12, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 60
    .line 61
    invoke-virtual {v12}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 62
    .line 63
    .line 64
    move-result-object v13

    .line 65
    const/4 v15, 0x0

    .line 66
    const-wide/16 v16, -0x1

    .line 67
    .line 68
    const/4 v14, 0x1

    .line 69
    invoke-static/range {v12 .. v17}, Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;->scheduleUpdateJob(Landroid/content/Context;Landroid/os/UserHandle;IZJ)V

    .line 70
    .line 71
    .line 72
    :cond_47
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 73
    .line 74
    .line 75
    move-result-wide v8

    .line 76
    const/4 v12, 0x1

    .line 77
    iput v12, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateType:I

    .line 78
    .line 79
    iput-wide v8, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateAndDeleteStartTimeMillis:J

    .line 80
    .line 81
    iget-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 82
    .line 83
    iget-wide v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 84
    .line 85
    iput-wide v2, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastFullUpdateStartTimeMillis:J

    .line 86
    .line 87
    iget-wide v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 88
    .line 89
    iput-wide v2, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastDeltaUpdateStartTimeMillis:J

    .line 90
    .line 91
    iget-wide v3, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 92
    .line 93
    iget-wide v13, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 94
    .line 95
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 96
    .line 97
    if-eqz v0, :cond_7d

    .line 98
    .line 99
    const-string v0, "ContactsIndexerUserInst"

    .line 100
    .line 101
    new-instance v2, Ljava/lang/StringBuilder;

    .line 102
    .line 103
    const-string v5, "previous timestamps -- lastContactUpdateTimestampMillis: "

    .line 104
    .line 105
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 109
    .line 110
    .line 111
    const-string v5, " lastContactDeleteTimestampMillis: "

    .line 112
    .line 113
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    invoke-virtual {v2, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v2

    .line 123
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    :cond_7d
    new-instance v6, Ljava/util/ArrayList;

    .line 127
    .line 128
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 129
    .line 130
    .line 131
    new-instance v15, Ljava/util/ArrayList;

    .line 132
    .line 133
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 134
    .line 135
    .line 136
    iget-object v2, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 137
    .line 138
    move/from16 v5, p1

    .line 139
    .line 140
    invoke-static/range {v2 .. v7}, Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;->getUpdatedContactIds(Landroid/content/Context;JILjava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)J

    .line 141
    .line 142
    .line 143
    move-result-wide v2

    .line 144
    iget-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 145
    .line 146
    const-string v4, "ContactsProviderHelper"

    .line 147
    .line 148
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v5

    .line 155
    filled-new-array {v5}, [Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v20

    .line 159
    :try_start_9e
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 160
    .line 161
    .line 162
    move-result-object v16

    .line 163
    sget-object v17, Landroid/provider/ContactsContract$DeletedContacts;->CONTENT_URI:Landroid/net/Uri;

    .line 164
    .line 165
    sget-object v18, Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;->DELETION_SELECTION:[Ljava/lang/String;

    .line 166
    .line 167
    const-string v19, "contact_deleted_timestamp>?"

    .line 168
    .line 169
    const/16 v21, 0x0

    .line 170
    .line 171
    invoke-virtual/range {v16 .. v21}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 172
    .line 173
    .line 174
    move-result-object v5
    :try_end_ae
    .catch Ljava/lang/SecurityException; {:try_start_9e .. :try_end_ae} :catch_c9
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_9e .. :try_end_ae} :catch_c9
    .catch Ljava/lang/NullPointerException; {:try_start_9e .. :try_end_ae} :catch_c9
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_9e .. :try_end_ae} :catch_c9

    .line 175
    if-nez v5, :cond_d1

    .line 176
    .line 177
    :try_start_b0
    const-string v0, "Could not fetch deleted contacts - no contacts provider present?"

    .line 178
    .line 179
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    .line 181
    .line 182
    iget-object v0, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 183
    .line 184
    const/16 v10, 0x2711

    .line 185
    .line 186
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 187
    .line 188
    .line 189
    move-result-object v10

    .line 190
    check-cast v0, Landroid/util/ArraySet;

    .line 191
    .line 192
    invoke-virtual {v0, v10}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_c2
    .catchall {:try_start_b0 .. :try_end_c2} :catchall_cf

    .line 193
    .line 194
    .line 195
    if-eqz v5, :cond_156

    .line 196
    .line 197
    :try_start_c4
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_c7
    .catch Ljava/lang/SecurityException; {:try_start_c4 .. :try_end_c7} :catch_c9
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_c4 .. :try_end_c7} :catch_c9
    .catch Ljava/lang/NullPointerException; {:try_start_c4 .. :try_end_c7} :catch_c9
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_c4 .. :try_end_c7} :catch_c9

    .line 198
    .line 199
    .line 200
    goto/16 :goto_156

    .line 201
    .line 202
    :catch_c9
    move-exception v0

    .line 203
    goto/16 :goto_144

    .line 204
    .line 205
    :goto_cc
    move-object v10, v0

    .line 206
    goto/16 :goto_139

    .line 207
    .line 208
    :catchall_cf
    move-exception v0

    .line 209
    goto :goto_cc

    .line 210
    :cond_d1
    :try_start_d1
    const-string v0, "contact_id"

    .line 211
    .line 212
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 213
    .line 214
    .line 215
    move-result v0

    .line 216
    const-string v10, "contact_deleted_timestamp"

    .line 217
    .line 218
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 219
    .line 220
    .line 221
    move-result v10

    .line 222
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 223
    .line 224
    .line 225
    move-result-wide v18
    :try_end_e1
    .catchall {:try_start_d1 .. :try_end_e1} :catchall_cf

    .line 226
    move-wide v11, v13

    .line 227
    move-wide/from16 v20, v11

    .line 228
    .line 229
    const-wide/16 v16, 0x0

    .line 230
    .line 231
    :goto_e6
    :try_start_e6
    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    .line 232
    .line 233
    .line 234
    move-result v13

    .line 235
    if-eqz v13, :cond_10d

    .line 236
    .line 237
    invoke-interface {v5, v0}, Landroid/database/Cursor;->getLong(I)J

    .line 238
    .line 239
    .line 240
    move-result-wide v13

    .line 241
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v13

    .line 245
    invoke-interface {v15, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    invoke-interface {v5, v10}, Landroid/database/Cursor;->getLong(I)J

    .line 249
    .line 250
    .line 251
    move-result-wide v13

    .line 252
    cmp-long v22, v13, v18

    .line 253
    .line 254
    if-gtz v22, :cond_108

    .line 255
    .line 256
    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(JJ)J

    .line 257
    .line 258
    .line 259
    move-result-wide v11

    .line 260
    goto :goto_108

    .line 261
    :catchall_104
    move-exception v0

    .line 262
    move-object v10, v0

    .line 263
    move-wide v13, v11

    .line 264
    goto :goto_139

    .line 265
    :cond_108
    :goto_108
    const-wide/16 v13, 0x1

    .line 266
    .line 267
    add-long v16, v16, v13

    .line 268
    .line 269
    goto :goto_e6

    .line 270
    :cond_10d
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 271
    .line 272
    if-eqz v0, :cond_131

    .line 273
    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    .line 275
    .line 276
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 277
    .line 278
    .line 279
    const-string v10, "Got "

    .line 280
    .line 281
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 282
    .line 283
    .line 284
    move-wide/from16 v13, v16

    .line 285
    .line 286
    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 287
    .line 288
    .line 289
    const-string v10, " deleted contacts since "

    .line 290
    .line 291
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    .line 293
    .line 294
    move-wide/from16 v13, v20

    .line 295
    .line 296
    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 297
    .line 298
    .line 299
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_131
    .catchall {:try_start_e6 .. :try_end_131} :catchall_104

    .line 304
    .line 305
    .line 306
    :cond_131
    :try_start_131
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_134
    .catch Ljava/lang/SecurityException; {:try_start_131 .. :try_end_134} :catch_136
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_131 .. :try_end_134} :catch_136
    .catch Ljava/lang/NullPointerException; {:try_start_131 .. :try_end_134} :catch_136
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_131 .. :try_end_134} :catch_136

    .line 307
    .line 308
    .line 309
    move-wide v13, v11

    .line 310
    goto :goto_156

    .line 311
    :catch_136
    move-exception v0

    .line 312
    move-wide v13, v11

    .line 313
    goto :goto_144

    .line 314
    :goto_139
    if-eqz v5, :cond_143

    .line 315
    .line 316
    :try_start_13b
    invoke-interface {v5}, Landroid/database/Cursor;->close()V
    :try_end_13e
    .catchall {:try_start_13b .. :try_end_13e} :catchall_13f

    .line 317
    .line 318
    .line 319
    goto :goto_143

    .line 320
    :catchall_13f
    move-exception v0

    .line 321
    :try_start_140
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 322
    .line 323
    .line 324
    :cond_143
    :goto_143
    throw v10
    :try_end_144
    .catch Ljava/lang/SecurityException; {:try_start_140 .. :try_end_144} :catch_c9
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_140 .. :try_end_144} :catch_c9
    .catch Ljava/lang/NullPointerException; {:try_start_140 .. :try_end_144} :catch_c9
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_140 .. :try_end_144} :catch_c9

    .line 325
    :goto_144
    const-string v5, "ContentResolver.query failed to get latest deleted contacts."

    .line 326
    .line 327
    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 328
    .line 329
    .line 330
    iget-object v0, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 331
    .line 332
    const/16 v4, 0x2710

    .line 333
    .line 334
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 335
    .line 336
    .line 337
    move-result-object v4

    .line 338
    check-cast v0, Landroid/util/ArraySet;

    .line 339
    .line 340
    invoke-virtual {v0, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 341
    .line 342
    .line 343
    :cond_156
    :goto_156
    iput-wide v2, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastContactUpdatedTimeMillis:J

    .line 344
    .line 345
    iput-wide v13, v7, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastContactDeletedTimeMillis:J

    .line 346
    .line 347
    iget-object v0, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerImpl:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;

    .line 348
    .line 349
    iget-object v4, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 350
    .line 351
    check-cast v4, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 352
    .line 353
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 354
    .line 355
    .line 356
    const-string v4, "appsearch"

    .line 357
    .line 358
    const-string v5, "contacts_keep_updating_on_error"

    .line 359
    .line 360
    const/4 v10, 0x1

    .line 361
    invoke-static {v4, v5, v10}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 362
    .line 363
    .line 364
    move-result v4

    .line 365
    invoke-virtual {v0, v6, v15, v7, v4}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerImpl;->updatePersonCorpusAsync(Ljava/util/List;Ljava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;Z)Ljava/util/concurrent/CompletableFuture;

    .line 366
    .line 367
    .line 368
    move-result-object v0

    .line 369
    new-instance v4, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;

    .line 370
    .line 371
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 372
    .line 373
    .line 374
    iput-object v1, v4, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 375
    .line 376
    iput-object v7, v4, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 377
    .line 378
    iput-wide v2, v4, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$2:J

    .line 379
    .line 380
    iput-wide v13, v4, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$3:J

    .line 381
    .line 382
    iput-wide v8, v4, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda3;->f$4:J

    .line 383
    .line 384
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v0, v4}, Ljava/util/concurrent/CompletableFuture;->handle(Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletableFuture;

    .line 388
    .line 389
    .line 390
    move-result-object v0

    .line 391
    return-object v0

    .line 392
    :catchall_187
    move-exception v0

    .line 393
    :try_start_188
    monitor-exit v2
    :try_end_189
    .catchall {:try_start_188 .. :try_end_189} :catchall_187

    .line 394
    throw v0
.end method

.method public doFullUpdateInternalAsync(Landroid/os/CancellationSignal;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)Ljava/util/concurrent/CompletableFuture;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/CancellationSignal;",
            "Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;",
            ")",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const/4 p1, 0x2

    .line 6
    iput p1, p2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateType:I

    .line 7
    .line 8
    iput-wide v0, p2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateAndDeleteStartTimeMillis:J

    .line 9
    .line 10
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 11
    .line 12
    iget-wide v2, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 13
    .line 14
    iput-wide v2, p2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastFullUpdateStartTimeMillis:J

    .line 15
    .line 16
    iget-wide v2, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 17
    .line 18
    iput-wide v2, p2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastDeltaUpdateStartTimeMillis:J

    .line 19
    .line 20
    new-instance v8, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    iget-object v4, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 26
    .line 27
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsIndexerConfig:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerConfig;

    .line 28
    .line 29
    check-cast p1, Lcom/android/server/appsearch/contactsindexer/FrameworkContactsIndexerConfig;

    .line 30
    .line 31
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    const-string p1, "contacts_indexer_full_update_limit"

    .line 35
    .line 36
    const/16 v2, 0x2710

    .line 37
    .line 38
    const-string v3, "appsearch"

    .line 39
    .line 40
    invoke-static {v3, p1, v2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    .line 41
    .line 42
    .line 43
    move-result v7

    .line 44
    const-wide/16 v5, 0x0

    .line 45
    .line 46
    move-object v9, p2

    .line 47
    invoke-static/range {v4 .. v9}, Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;->getUpdatedContactIds(Landroid/content/Context;JILjava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)J

    .line 48
    .line 49
    .line 50
    move-result-wide p1

    .line 51
    iput-wide p1, v9, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastContactUpdatedTimeMillis:J

    .line 52
    .line 53
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 54
    .line 55
    iget-wide p1, p1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 56
    .line 57
    iput-wide p1, v9, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mPreviousLastContactUpdatedTimeMillis:J

    .line 58
    .line 59
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mAppSearchHelper:Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;

    .line 60
    .line 61
    iget-object p2, p1, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper;->mAppSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    .line 62
    .line 63
    new-instance v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;

    .line 64
    .line 65
    const/4 v3, 0x1

    .line 66
    invoke-direct {v2, v3}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 67
    .line 68
    .line 69
    iput-object p1, v2, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    .line 70
    .line 71
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p2, v2}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    new-instance p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;

    .line 79
    .line 80
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    iput-object p0, p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 84
    .line 85
    iput-object v8, p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;->f$1:Ljava/util/List;

    .line 86
    .line 87
    iput-object v9, p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda1;->f$2:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 88
    .line 89
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 90
    .line 91
    .line 92
    invoke-virtual {p1, p2}, Ljava/util/concurrent/CompletableFuture;->thenCompose(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    new-instance p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;

    .line 97
    .line 98
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 99
    .line 100
    .line 101
    iput-object p0, p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;

    .line 102
    .line 103
    iput-object v9, p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;->f$1:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 104
    .line 105
    iput-wide v0, p2, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda2;->f$2:J

    .line 106
    .line 107
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p1, p2}, Ljava/util/concurrent/CompletableFuture;->handle(Ljava/util/function/BiFunction;)Ljava/util/concurrent/CompletableFuture;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    return-object p0
.end method

.method public final dump(Ljava/io/PrintWriter;)V
    .registers 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "last_full_update_timestamp_millis: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 9
    .line 10
    iget-wide v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastFullUpdateTimestampMillis:J

    .line 11
    .line 12
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v1, "last_delta_update_timestamp_millis: "

    .line 25
    .line 26
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    iget-wide v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastDeltaUpdateTimestampMillis:J

    .line 30
    .line 31
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    const-string v1, "last_contact_update_timestamp_millis: "

    .line 44
    .line 45
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    iget-wide v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactUpdateTimestampMillis:J

    .line 49
    .line 50
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    new-instance v0, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v1, "last_contact_delete_timestamp_millis: "

    .line 63
    .line 64
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    iget-wide v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;->mLastContactDeleteTimestampMillis:J

    .line 68
    .line 69
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    return-void
.end method

.method public final executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 5
    .line 6
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_16

    .line 11
    .line 12
    const-string p0, "ContactsIndexerUserInst"

    .line 13
    .line 14
    const-string p1, "Executor is shutdown, not executing task"

    .line 15
    .line 16
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    monitor-exit v0

    .line 20
    return-void

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    goto :goto_28

    .line 23
    :cond_16
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 24
    .line 25
    new-instance v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;

    .line 26
    .line 27
    const/4 v2, 0x4

    .line 28
    invoke-direct {v1, v2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;-><init>(I)V

    .line 29
    .line 30
    .line 31
    iput-object p1, v1, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 34
    .line 35
    .line 36
    invoke-interface {p0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 37
    .line 38
    .line 39
    monitor-exit v0

    .line 40
    return-void

    .line 41
    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_3 .. :try_end_29} :catchall_14

    .line 42
    throw p0
.end method

.method public getSettings()Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 2
    .line 3
    return-object p0
.end method

.method public handleDeltaUpdate()V
    .registers 3

    .line 1
    invoke-static {}, Landroid/content/ContentResolver;->getCurrentSyncs()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_16

    .line 10
    .line 11
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 12
    .line 13
    if-eqz p0, :cond_15

    .line 14
    .line 15
    const-string p0, "ContactsIndexerUserInst"

    .line 16
    .line 17
    const-string v0, "Deferring delta updates until the current sync is complete"

    .line 18
    .line 19
    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 20
    .line 21
    .line 22
    :cond_15
    return-void

    .line 23
    :cond_16
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateLock:Ljava/lang/Object;

    .line 24
    .line 25
    monitor-enter v0

    .line 26
    const/4 v1, 0x1

    .line 27
    :try_start_1a
    iput-boolean v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mCp2ChangePending:Z

    .line 28
    .line 29
    invoke-virtual {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->scheduleDeltaUpdateLocked()V

    .line 30
    .line 31
    .line 32
    monitor-exit v0

    .line 33
    return-void

    .line 34
    :catchall_21
    move-exception p0

    .line 35
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_1a .. :try_end_23} :catchall_21

    .line 36
    throw p0
.end method

.method public logStats(Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)V
    .registers 27

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 9
    .line 10
    .line 11
    move-result-wide v3

    .line 12
    iget-wide v5, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateAndDeleteStartTimeMillis:J

    .line 13
    .line 14
    sub-long/2addr v3, v5

    .line 15
    long-to-int v3, v3

    .line 16
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 17
    .line 18
    check-cast v4, Landroid/util/ArraySet;

    .line 19
    .line 20
    invoke-virtual {v4}, Landroid/util/ArraySet;->isEmpty()Z

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    if-eqz v4, :cond_20

    .line 25
    .line 26
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 27
    .line 28
    check-cast v4, Landroid/util/ArraySet;

    .line 29
    .line 30
    invoke-virtual {v4, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    :cond_20
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 34
    .line 35
    check-cast v4, Landroid/util/ArraySet;

    .line 36
    .line 37
    invoke-virtual {v4}, Landroid/util/ArraySet;->isEmpty()Z

    .line 38
    .line 39
    .line 40
    move-result v4

    .line 41
    if-eqz v4, :cond_31

    .line 42
    .line 43
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 44
    .line 45
    check-cast v4, Landroid/util/ArraySet;

    .line 46
    .line 47
    invoke-virtual {v4, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    :cond_31
    iget v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mTotalContactsToBeUpdated:I

    .line 51
    .line 52
    iget v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSucceededCount:I

    .line 53
    .line 54
    sub-int/2addr v2, v4

    .line 55
    iget v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSkippedCount:I

    .line 56
    .line 57
    sub-int/2addr v2, v4

    .line 58
    iput v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateFailedCount:I

    .line 59
    .line 60
    iget v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mTotalContactsToBeDeleted:I

    .line 61
    .line 62
    iget v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteSucceededCount:I

    .line 63
    .line 64
    sub-int/2addr v2, v4

    .line 65
    iput v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteFailedCount:I

    .line 66
    .line 67
    iget-object v2, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 68
    .line 69
    check-cast v2, Landroid/util/ArraySet;

    .line 70
    .line 71
    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    new-array v2, v2, [I

    .line 76
    .line 77
    iget-object v4, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 78
    .line 79
    check-cast v4, Landroid/util/ArraySet;

    .line 80
    .line 81
    invoke-virtual {v4}, Landroid/util/ArraySet;->size()I

    .line 82
    .line 83
    .line 84
    move-result v4

    .line 85
    new-array v4, v4, [I

    .line 86
    .line 87
    iget-object v5, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 88
    .line 89
    check-cast v5, Landroid/util/ArraySet;

    .line 90
    .line 91
    invoke-virtual {v5}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 92
    .line 93
    .line 94
    move-result-object v5

    .line 95
    move v6, v1

    .line 96
    :goto_5f
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 97
    .line 98
    .line 99
    move-result v7

    .line 100
    if-eqz v7, :cond_74

    .line 101
    .line 102
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v7

    .line 106
    check-cast v7, Ljava/lang/Integer;

    .line 107
    .line 108
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 109
    .line 110
    .line 111
    move-result v7

    .line 112
    aput v7, v2, v6

    .line 113
    .line 114
    add-int/lit8 v6, v6, 0x1

    .line 115
    .line 116
    goto :goto_5f

    .line 117
    :cond_74
    iget-object v5, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 118
    .line 119
    check-cast v5, Landroid/util/ArraySet;

    .line 120
    .line 121
    invoke-virtual {v5}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 122
    .line 123
    .line 124
    move-result-object v5

    .line 125
    move v6, v1

    .line 126
    :goto_7d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 127
    .line 128
    .line 129
    move-result v7

    .line 130
    if-eqz v7, :cond_92

    .line 131
    .line 132
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v7

    .line 136
    check-cast v7, Ljava/lang/Integer;

    .line 137
    .line 138
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 139
    .line 140
    .line 141
    move-result v7

    .line 142
    aput v7, v4, v6

    .line 143
    .line 144
    add-int/lit8 v6, v6, 0x1

    .line 145
    .line 146
    goto :goto_7d

    .line 147
    :cond_92
    iget v5, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateType:I

    .line 148
    .line 149
    iget v6, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mNewContactsToBeUpdated:I

    .line 150
    .line 151
    iget v7, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSucceededCount:I

    .line 152
    .line 153
    iget v8, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteSucceededCount:I

    .line 154
    .line 155
    iget v9, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSkippedCount:I

    .line 156
    .line 157
    iget v10, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateFailedCount:I

    .line 158
    .line 159
    iget v11, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteFailedCount:I

    .line 160
    .line 161
    iget v12, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteNotFoundCount:I

    .line 162
    .line 163
    iget-wide v13, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateAndDeleteStartTimeMillis:J

    .line 164
    .line 165
    move-object v15, v2

    .line 166
    iget-wide v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastFullUpdateStartTimeMillis:J

    .line 167
    .line 168
    move-wide/from16 v16, v1

    .line 169
    .line 170
    iget-wide v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastDeltaUpdateStartTimeMillis:J

    .line 171
    .line 172
    move-wide/from16 v18, v1

    .line 173
    .line 174
    iget-wide v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastContactUpdatedTimeMillis:J

    .line 175
    .line 176
    move-wide/from16 v20, v1

    .line 177
    .line 178
    iget-wide v1, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mLastContactDeletedTimeMillis:J

    .line 179
    .line 180
    move-wide/from16 v22, v1

    .line 181
    .line 182
    iget-wide v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mPreviousLastContactUpdatedTimeMillis:J

    .line 183
    .line 184
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    .line 185
    .line 186
    .line 187
    move-result-object v2

    .line 188
    move-object/from16 v24, v15

    .line 189
    .line 190
    const/16 v15, 0x1b8

    .line 191
    .line 192
    invoke-virtual {v2, v15}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v2, v5}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 196
    .line 197
    .line 198
    invoke-virtual {v2, v3}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 199
    .line 200
    .line 201
    move-object/from16 v15, v24

    .line 202
    .line 203
    invoke-virtual {v2, v15}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 204
    .line 205
    .line 206
    invoke-virtual {v2, v4}, Landroid/util/StatsEvent$Builder;->writeIntArray([I)Landroid/util/StatsEvent$Builder;

    .line 207
    .line 208
    .line 209
    invoke-static {v2, v6, v7, v8, v9}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(Landroid/util/StatsEvent$Builder;IIII)V

    .line 210
    .line 211
    .line 212
    invoke-virtual {v2, v10}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 213
    .line 214
    .line 215
    invoke-virtual {v2, v11}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 216
    .line 217
    .line 218
    invoke-virtual {v2, v12}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 219
    .line 220
    .line 221
    invoke-virtual {v2, v13, v14}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 222
    .line 223
    .line 224
    move-wide/from16 v3, v16

    .line 225
    .line 226
    invoke-virtual {v2, v3, v4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 227
    .line 228
    .line 229
    move-wide/from16 v3, v18

    .line 230
    .line 231
    invoke-virtual {v2, v3, v4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 232
    .line 233
    .line 234
    move-wide/from16 v3, v20

    .line 235
    .line 236
    invoke-virtual {v2, v3, v4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 237
    .line 238
    .line 239
    move-wide/from16 v3, v22

    .line 240
    .line 241
    invoke-virtual {v2, v3, v4}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 242
    .line 243
    .line 244
    invoke-virtual {v2, v0, v1}, Landroid/util/StatsEvent$Builder;->writeLong(J)Landroid/util/StatsEvent$Builder;

    .line 245
    .line 246
    .line 247
    const/4 v0, 0x0

    .line 248
    invoke-virtual {v2, v0}, Landroid/util/StatsEvent$Builder;->writeBoolean(Z)Landroid/util/StatsEvent$Builder;

    .line 249
    .line 250
    .line 251
    invoke-virtual {v2}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 252
    .line 253
    .line 254
    invoke-virtual {v2}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    invoke-static {v0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    .line 259
    .line 260
    .line 261
    return-void
.end method

.method public final persistSettings()V
    .registers 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettingsStore:Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSettings:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerSettings;

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Lcom/android/server/appsearch/indexer/PersistableBundleSettingsStore;->persist(Lcom/android/server/appsearch/indexer/BaseSettings;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_7} :catch_8

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :catch_8
    move-exception p0

    .line 10
    const-string v0, "ContactsIndexerUserInst"

    .line 11
    .line 12
    const-string v1, "Failed to save settings to disk"

    .line 13
    .line 14
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final scheduleDeltaUpdateLocked()V
    .registers 3

    .line 1
    iget-boolean v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateScheduled:Z

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mDeltaUpdateScheduled:Z

    .line 8
    .line 9
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;-><init>(I)V

    .line 13
    .line 14
    .line 15
    iput-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final shutdown()V
    .registers 4

    .line 1
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1d

    .line 4
    .line 5
    const-string v0, "ContactsIndexerUserInst"

    .line 6
    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v2, "Unregistering ContactsObserver for "

    .line 10
    .line 11
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 15
    .line 16
    invoke-virtual {v2}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    :cond_1d
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 31
    .line 32
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsObserver:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;

    .line 37
    .line 38
    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 39
    .line 40
    .line 41
    invoke-static {}, Lcom/android/server/appsearch/AppSearchComponentFactory;->getIndexerJobHandlerInstance()Lcom/android/server/appsearch/indexer/FrameworkIndexerJobHandler;

    .line 42
    .line 43
    .line 44
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 45
    .line 46
    invoke-virtual {v0}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 47
    .line 48
    .line 49
    move-result-object v1

    .line 50
    const/4 v2, 0x1

    .line 51
    invoke-static {v0, v1, v2}, Lcom/android/server/appsearch/indexer/FrameworkIndexerMaintenanceService;->cancelUpdateJobIfScheduled(Landroid/content/Context;Landroid/os/UserHandle;I)V

    .line 52
    .line 53
    .line 54
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 55
    .line 56
    monitor-enter v0

    .line 57
    :try_start_38
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 58
    .line 59
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 60
    .line 61
    .line 62
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_38 .. :try_end_3e} :catchall_48

    .line 63
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mSingleThreadedExecutor:Ljava/util/concurrent/ExecutorService;

    .line 64
    .line 65
    const-wide/16 v0, 0x1e

    .line 66
    .line 67
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 68
    .line 69
    invoke-interface {p0, v0, v1, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 70
    .line 71
    .line 72
    return-void

    .line 73
    :catchall_48
    move-exception p0

    .line 74
    :try_start_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_48

    .line 75
    throw p0
.end method

.method public final startAsync()V
    .registers 5

    .line 1
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1d

    .line 4
    .line 5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    const-string v1, "Registering ContactsObserver for "

    .line 8
    .line 9
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 13
    .line 14
    invoke-virtual {v1}, Landroid/content/Context;->getUser()Landroid/os/UserHandle;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const-string v1, "ContactsIndexerUserInst"

    .line 26
    .line 27
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    :cond_1d
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContext:Landroid/content/Context;

    .line 31
    .line 32
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    sget-object v1, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    .line 37
    .line 38
    const/4 v2, 0x1

    .line 39
    iget-object v3, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->mContactsObserver:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$ContactsObserver;

    .line 40
    .line 41
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 42
    .line 43
    .line 44
    new-instance v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;

    .line 45
    .line 46
    const/4 v1, 0x2

    .line 47
    invoke-direct {v0, v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iput-object p0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    .line 51
    .line 52
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerUserInstance;->executeOnSingleThreadedExecutor(Ljava/lang/Runnable;)V

    .line 56
    .line 57
    .line 58
    return-void
.end method
