.class public final Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"

# interfaces
.implements Landroid/app/appsearch/BatchResultCallback;


# instance fields
.field public final synthetic $r8$classId:I

.field public synthetic val$future:Ljava/util/concurrent/CompletableFuture;

.field public synthetic val$shouldKeepUpdatingOnError:Z

.field public synthetic val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 1
    iput p1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->$r8$classId:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method private final onSystemError$com$android$server$appsearch$contactsindexer$AppSearchHelper$1(Ljava/lang/Throwable;)V
    .registers 4

    .line 1
    const-string v0, "ContactsIndexerAppSearc"

    .line 2
    .line 3
    const-string v1, "Failed to add contacts"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 11
    .line 12
    invoke-static {p1}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    add-int/lit16 v1, v1, 0x2774

    .line 21
    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v0, Landroid/util/ArraySet;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    iget-boolean v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 32
    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 34
    .line 35
    if-eqz v0, :cond_29

    .line 36
    .line 37
    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_29
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method private final onSystemError$com$android$server$appsearch$contactsindexer$AppSearchHelper$2(Ljava/lang/Throwable;)V
    .registers 4

    .line 1
    const-string v0, "ContactsIndexerAppSearc"

    .line 2
    .line 3
    const-string v1, "Failed to delete contacts"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 11
    .line 12
    invoke-static {p1}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    add-int/lit16 v1, v1, 0x2774

    .line 21
    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v0, Landroid/util/ArraySet;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    iget-boolean v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 32
    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 34
    .line 35
    if-eqz v0, :cond_29

    .line 36
    .line 37
    const/4 p1, 0x0

    .line 38
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_29
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method private final onSystemError$com$android$server$appsearch$contactsindexer$AppSearchHelper$3(Ljava/lang/Throwable;)V
    .registers 4

    .line 1
    const-string v0, "ContactsIndexerAppSearc"

    .line 2
    .line 3
    const-string v1, "Failed to get contacts"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 9
    .line 10
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 11
    .line 12
    invoke-static {p1}, Landroid/app/appsearch/AppSearchResult;->throwableToFailedResult(Ljava/lang/Throwable;)Landroid/app/appsearch/AppSearchResult;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    add-int/lit16 v1, v1, 0x2774

    .line 21
    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    check-cast v0, Landroid/util/ArraySet;

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    iget-boolean v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 32
    .line 33
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 34
    .line 35
    if-eqz v0, :cond_31

    .line 36
    .line 37
    new-instance p1, Landroid/app/appsearch/AppSearchBatchResult$Builder;

    .line 38
    .line 39
    invoke-direct {p1}, Landroid/app/appsearch/AppSearchBatchResult$Builder;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult$Builder;->build()Landroid/app/appsearch/AppSearchBatchResult;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_31
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 51
    .line 52
    .line 53
    return-void
.end method


# virtual methods
.method public final onResult(Landroid/app/appsearch/AppSearchBatchResult;)V
    .registers 10

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_15e

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_b
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getSuccesses()Ljava/util/Map;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-interface {v0}, Ljava/util/Map;->size()I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-interface {v1}, Ljava/util/Map;->size()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 29
    .line 30
    iget v3, v2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteSucceededCount:I

    .line 31
    .line 32
    add-int/2addr v3, v0

    .line 33
    iput v3, v2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteSucceededCount:I

    .line 34
    .line 35
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->isSuccess()Z

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    const-string v3, "ContactsIndexerAppSearc"

    .line 40
    .line 41
    const/4 v4, 0x0

    .line 42
    if-eqz v2, :cond_4a

    .line 43
    .line 44
    sget-boolean p1, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 45
    .line 46
    if-eqz p1, :cond_43

    .line 47
    .line 48
    new-instance p1, Ljava/lang/StringBuilder;

    .line 49
    .line 50
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string v0, " documents successfully deleted from AppSearch."

    .line 57
    .line 58
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    :cond_43
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 69
    .line 70
    invoke-virtual {p0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    goto/16 :goto_ba

    .line 74
    .line 75
    :cond_4a
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    const/4 v0, 0x0

    .line 88
    move-object v2, v4

    .line 89
    :goto_58
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 90
    .line 91
    .line 92
    move-result v5

    .line 93
    if-eqz v5, :cond_83

    .line 94
    .line 95
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v5

    .line 99
    check-cast v5, Landroid/app/appsearch/AppSearchResult;

    .line 100
    .line 101
    invoke-virtual {v5}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    const/4 v7, 0x6

    .line 106
    if-ne v6, v7, :cond_6e

    .line 107
    .line 108
    add-int/lit8 v0, v0, 0x1

    .line 109
    .line 110
    goto :goto_75

    .line 111
    :cond_6e
    if-nez v2, :cond_75

    .line 112
    .line 113
    iget-boolean v7, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 114
    .line 115
    if-nez v7, :cond_75

    .line 116
    .line 117
    move-object v2, v5

    .line 118
    :cond_75
    :goto_75
    iget-object v5, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 119
    .line 120
    iget-object v5, v5, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mDeleteStatuses:Ljava/util/Set;

    .line 121
    .line 122
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v6

    .line 126
    check-cast v5, Landroid/util/ArraySet;

    .line 127
    .line 128
    invoke-virtual {v5, v6}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    goto :goto_58

    .line 132
    :cond_83
    iget-object p1, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 133
    .line 134
    iget v5, p1, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteNotFoundCount:I

    .line 135
    .line 136
    add-int/2addr v5, v0

    .line 137
    iput v5, p1, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsDeleteNotFoundCount:I

    .line 138
    .line 139
    if-nez v2, :cond_92

    .line 140
    .line 141
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 142
    .line 143
    invoke-virtual {p0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    goto :goto_ba

    .line 147
    :cond_92
    new-instance p1, Ljava/lang/StringBuilder;

    .line 148
    .line 149
    const-string v0, "Failed to delete "

    .line 150
    .line 151
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    const-string v0, " contacts from AppSearch"

    .line 158
    .line 159
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 160
    .line 161
    .line 162
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 167
    .line 168
    .line 169
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 170
    .line 171
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 172
    .line 173
    invoke-virtual {v2}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 174
    .line 175
    .line 176
    move-result v0

    .line 177
    invoke-virtual {v2}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v1

    .line 181
    invoke-direct {p1, v0, v1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 185
    .line 186
    .line 187
    :goto_ba
    return-void

    .line 188
    :pswitch_bb
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getSuccesses()Ljava/util/Map;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    invoke-interface {v0}, Ljava/util/Map;->size()I

    .line 193
    .line 194
    .line 195
    move-result v0

    .line 196
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 197
    .line 198
    .line 199
    move-result-object v1

    .line 200
    invoke-interface {v1}, Ljava/util/Map;->size()I

    .line 201
    .line 202
    .line 203
    move-result v1

    .line 204
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 205
    .line 206
    iget v3, v2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSucceededCount:I

    .line 207
    .line 208
    add-int/2addr v3, v0

    .line 209
    iput v3, v2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mContactsUpdateSucceededCount:I

    .line 210
    .line 211
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->isSuccess()Z

    .line 212
    .line 213
    .line 214
    move-result v2

    .line 215
    const-string v3, "ContactsIndexerAppSearc"

    .line 216
    .line 217
    const/4 v4, 0x0

    .line 218
    if-eqz v2, :cond_f9

    .line 219
    .line 220
    sget-boolean p1, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 221
    .line 222
    if-eqz p1, :cond_f3

    .line 223
    .line 224
    new-instance p1, Ljava/lang/StringBuilder;

    .line 225
    .line 226
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 227
    .line 228
    .line 229
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    const-string v0, " documents successfully added in AppSearch."

    .line 233
    .line 234
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object p1

    .line 241
    invoke-static {v3, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 242
    .line 243
    .line 244
    :cond_f3
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 245
    .line 246
    invoke-virtual {p0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    goto :goto_15c

    .line 250
    :cond_f9
    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchBatchResult;->getFailures()Ljava/util/Map;

    .line 251
    .line 252
    .line 253
    move-result-object p1

    .line 254
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 255
    .line 256
    .line 257
    move-result-object p1

    .line 258
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 259
    .line 260
    .line 261
    move-result-object p1

    .line 262
    move-object v0, v4

    .line 263
    :goto_106
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 264
    .line 265
    .line 266
    move-result v2

    .line 267
    if-eqz v2, :cond_12e

    .line 268
    .line 269
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v2

    .line 273
    check-cast v2, Landroid/app/appsearch/AppSearchResult;

    .line 274
    .line 275
    invoke-virtual {v2}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 276
    .line 277
    .line 278
    move-result v5

    .line 279
    if-nez v0, :cond_120

    .line 280
    .line 281
    iget-boolean v6, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$shouldKeepUpdatingOnError:Z

    .line 282
    .line 283
    if-eqz v6, :cond_11f

    .line 284
    .line 285
    const/4 v6, 0x5

    .line 286
    if-ne v5, v6, :cond_120

    .line 287
    .line 288
    :cond_11f
    move-object v0, v2

    .line 289
    :cond_120
    iget-object v2, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$updateStats:Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;

    .line 290
    .line 291
    iget-object v2, v2, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 292
    .line 293
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 294
    .line 295
    .line 296
    move-result-object v5

    .line 297
    check-cast v2, Landroid/util/ArraySet;

    .line 298
    .line 299
    invoke-virtual {v2, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    goto :goto_106

    .line 303
    :cond_12e
    if-nez v0, :cond_136

    .line 304
    .line 305
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 306
    .line 307
    invoke-virtual {p0, v4}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    goto :goto_15c

    .line 311
    :cond_136
    new-instance p1, Ljava/lang/StringBuilder;

    .line 312
    .line 313
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 314
    .line 315
    .line 316
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 317
    .line 318
    .line 319
    const-string v1, " documents failed to be added in AppSearch."

    .line 320
    .line 321
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    .line 323
    .line 324
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 325
    .line 326
    .line 327
    move-result-object p1

    .line 328
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    .line 330
    .line 331
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->val$future:Ljava/util/concurrent/CompletableFuture;

    .line 332
    .line 333
    new-instance p1, Landroid/app/appsearch/exceptions/AppSearchException;

    .line 334
    .line 335
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    .line 336
    .line 337
    .line 338
    move-result v1

    .line 339
    invoke-virtual {v0}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v0

    .line 343
    invoke-direct {p1, v1, v0}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    .line 344
    .line 345
    .line 346
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    .line 347
    .line 348
    .line 349
    :goto_15c
    return-void

    .line 350
    nop

    .line 351
    :pswitch_data_15e
    .packed-switch 0x0
        :pswitch_bb
        :pswitch_b
    .end packed-switch
.end method

.method public final onSystemError(Ljava/lang/Throwable;)V
    .registers 3

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->$r8$classId:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_12

    .line 4
    .line 5
    .line 6
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->onSystemError$com$android$server$appsearch$contactsindexer$AppSearchHelper$3(Ljava/lang/Throwable;)V

    .line 7
    .line 8
    .line 9
    return-void

    .line 10
    :pswitch_9
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->onSystemError$com$android$server$appsearch$contactsindexer$AppSearchHelper$2(Ljava/lang/Throwable;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_d
    invoke-direct {p0, p1}, Lcom/android/server/appsearch/contactsindexer/AppSearchHelper$1;->onSystemError$com$android$server$appsearch$contactsindexer$AppSearchHelper$1(Ljava/lang/Throwable;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    nop

    .line 19
    :pswitch_data_12
    .packed-switch 0x0
        :pswitch_d
        :pswitch_9
    .end packed-switch
.end method
