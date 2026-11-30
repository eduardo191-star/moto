.class public abstract Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final DELETION_SELECTION:[Ljava/lang/String;

.field public static final UPDATE_SELECTION:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-string v0, "_id"

    .line 2
    .line 3
    const-string v1, "contact_last_updated_timestamp"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;->UPDATE_SELECTION:[Ljava/lang/String;

    .line 10
    .line 11
    const-string v0, "contact_id"

    .line 12
    .line 13
    const-string v1, "contact_deleted_timestamp"

    .line 14
    .line 15
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;->DELETION_SELECTION:[Ljava/lang/String;

    .line 20
    .line 21
    return-void
.end method

.method public static getUpdatedContactIds(Landroid/content/Context;JILjava/util/List;Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;)J
    .registers 23

    .line 1
    move-wide/from16 v1, p1

    .line 2
    .line 3
    move/from16 v0, p3

    .line 4
    .line 5
    move-object/from16 v3, p5

    .line 6
    .line 7
    const-string v4, "ContactsProviderHelper"

    .line 8
    .line 9
    const-string v5, "Failed to get a list of contacts updated since "

    .line 10
    .line 11
    invoke-static/range {p0 .. p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v6

    .line 18
    filled-new-array {v6}, [Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v11

    .line 22
    sget-object v6, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    .line 23
    .line 24
    invoke-virtual {v6}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    .line 25
    .line 26
    .line 27
    move-result-object v6

    .line 28
    const-wide/16 v7, 0x0

    .line 29
    .line 30
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v7

    .line 34
    const-string v8, "directory"

    .line 35
    .line 36
    invoke-virtual {v6, v8, v7}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    if-ltz v0, :cond_36

    .line 41
    .line 42
    const-string v7, "limit"

    .line 43
    .line 44
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v8

    .line 48
    invoke-virtual {v6, v7, v8}, Landroid/net/Uri$Builder;->appendQueryParameter(Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 49
    .line 50
    .line 51
    const-string v7, "contact_last_updated_timestamp DESC"

    .line 52
    .line 53
    :goto_34
    move-object v12, v7

    .line 54
    goto :goto_38

    .line 55
    :cond_36
    const/4 v7, 0x0

    .line 56
    goto :goto_34

    .line 57
    :goto_38
    :try_start_38
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 58
    .line 59
    .line 60
    move-result-object v7

    .line 61
    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    .line 62
    .line 63
    .line 64
    move-result-object v8

    .line 65
    sget-object v9, Lcom/android/server/appsearch/contactsindexer/ContactsProviderUtil;->UPDATE_SELECTION:[Ljava/lang/String;

    .line 66
    .line 67
    const-string v10, "contact_last_updated_timestamp>?"

    .line 68
    .line 69
    invoke-virtual/range {v7 .. v12}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 70
    .line 71
    .line 72
    move-result-object v6
    :try_end_48
    .catch Ljava/lang/SecurityException; {:try_start_38 .. :try_end_48} :catch_6c
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_38 .. :try_end_48} :catch_6c
    .catch Ljava/lang/NullPointerException; {:try_start_38 .. :try_end_48} :catch_6c
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_38 .. :try_end_48} :catch_6c

    .line 73
    if-nez v6, :cond_76

    .line 74
    .line 75
    :try_start_4a
    new-instance v0, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    iget-object v0, v3, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 91
    .line 92
    const/16 v5, 0x2711

    .line 93
    .line 94
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    check-cast v0, Landroid/util/ArraySet;

    .line 99
    .line 100
    invoke-virtual {v0, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_66
    .catchall {:try_start_4a .. :try_end_66} :catchall_74

    .line 101
    .line 102
    .line 103
    if-eqz v6, :cond_6f

    .line 104
    .line 105
    :try_start_68
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_6b
    .catch Ljava/lang/SecurityException; {:try_start_68 .. :try_end_6b} :catch_6c
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_68 .. :try_end_6b} :catch_6c
    .catch Ljava/lang/NullPointerException; {:try_start_68 .. :try_end_6b} :catch_6c
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_68 .. :try_end_6b} :catch_6c

    .line 106
    .line 107
    .line 108
    return-wide v1

    .line 109
    :catch_6c
    move-exception v0

    .line 110
    goto/16 :goto_e6

    .line 111
    .line 112
    :cond_6f
    return-wide v1

    .line 113
    :goto_70
    move-wide v11, v1

    .line 114
    :goto_71
    move-object v1, v0

    .line 115
    goto/16 :goto_db

    .line 116
    .line 117
    :catchall_74
    move-exception v0

    .line 118
    goto :goto_70

    .line 119
    :cond_76
    :try_start_76
    const-string v5, "_id"

    .line 120
    .line 121
    invoke-interface {v6, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 122
    .line 123
    .line 124
    move-result v5

    .line 125
    const-string v7, "contact_last_updated_timestamp"

    .line 126
    .line 127
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    move-result v7

    .line 131
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 132
    .line 133
    .line 134
    move-result-wide v8
    :try_end_86
    .catchall {:try_start_76 .. :try_end_86} :catchall_74

    .line 135
    const/4 v10, 0x0

    .line 136
    move-wide v11, v1

    .line 137
    :goto_88
    :try_start_88
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z

    .line 138
    .line 139
    .line 140
    move-result v13

    .line 141
    if-eqz v13, :cond_b4

    .line 142
    .line 143
    if-ltz v0, :cond_93

    .line 144
    .line 145
    if-lt v10, v0, :cond_93

    .line 146
    .line 147
    goto :goto_b4

    .line 148
    :cond_93
    invoke-interface {v6, v5}, Landroid/database/Cursor;->getLong(I)J

    .line 149
    .line 150
    .line 151
    move-result-wide v13

    .line 152
    invoke-static {v13, v14}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v13

    .line 156
    move-object/from16 v14, p4

    .line 157
    .line 158
    invoke-interface {v14, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    add-int/lit8 v10, v10, 0x1

    .line 162
    .line 163
    move-wide v15, v8

    .line 164
    invoke-interface {v6, v7}, Landroid/database/Cursor;->getLong(I)J

    .line 165
    .line 166
    .line 167
    move-result-wide v8

    .line 168
    cmp-long v13, v8, v15

    .line 169
    .line 170
    if-gtz v13, :cond_b2

    .line 171
    .line 172
    invoke-static {v11, v12, v8, v9}, Ljava/lang/Math;->max(JJ)J

    .line 173
    .line 174
    .line 175
    move-result-wide v11

    .line 176
    goto :goto_b2

    .line 177
    :catchall_b0
    move-exception v0

    .line 178
    goto :goto_71

    .line 179
    :cond_b2
    :goto_b2
    move-wide v8, v15

    .line 180
    goto :goto_88

    .line 181
    :cond_b4
    :goto_b4
    sget-boolean v0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 182
    .line 183
    if-eqz v0, :cond_d4

    .line 184
    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    .line 186
    .line 187
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 188
    .line 189
    .line 190
    const-string v5, "Returning "

    .line 191
    .line 192
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 196
    .line 197
    .line 198
    const-string v5, " updated contacts since "

    .line 199
    .line 200
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    .line 202
    .line 203
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 204
    .line 205
    .line 206
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v0

    .line 210
    invoke-static {v4, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d4
    .catchall {:try_start_88 .. :try_end_d4} :catchall_b0

    .line 211
    .line 212
    .line 213
    :cond_d4
    :try_start_d4
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_d7
    .catch Ljava/lang/SecurityException; {:try_start_d4 .. :try_end_d7} :catch_d8
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_d4 .. :try_end_d7} :catch_d8
    .catch Ljava/lang/NullPointerException; {:try_start_d4 .. :try_end_d7} :catch_d8
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_d4 .. :try_end_d7} :catch_d8

    .line 214
    .line 215
    .line 216
    return-wide v11

    .line 217
    :catch_d8
    move-exception v0

    .line 218
    move-wide v1, v11

    .line 219
    goto :goto_e6

    .line 220
    :goto_db
    if-eqz v6, :cond_e5

    .line 221
    .line 222
    :try_start_dd
    invoke-interface {v6}, Landroid/database/Cursor;->close()V
    :try_end_e0
    .catchall {:try_start_dd .. :try_end_e0} :catchall_e1

    .line 223
    .line 224
    .line 225
    goto :goto_e5

    .line 226
    :catchall_e1
    move-exception v0

    .line 227
    :try_start_e2
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 228
    .line 229
    .line 230
    :cond_e5
    :goto_e5
    throw v1
    :try_end_e6
    .catch Ljava/lang/SecurityException; {:try_start_e2 .. :try_end_e6} :catch_d8
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_e2 .. :try_end_e6} :catch_d8
    .catch Ljava/lang/NullPointerException; {:try_start_e2 .. :try_end_e6} :catch_d8
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_e2 .. :try_end_e6} :catch_d8

    .line 231
    :goto_e6
    const-string v5, "ContentResolver.query failed to get latest updated contacts."

    .line 232
    .line 233
    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 234
    .line 235
    .line 236
    iget-object v0, v3, Lcom/android/server/appsearch/contactsindexer/ContactsUpdateStats;->mUpdateStatuses:Ljava/util/Set;

    .line 237
    .line 238
    const/16 v3, 0x2710

    .line 239
    .line 240
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 241
    .line 242
    .line 243
    move-result-object v3

    .line 244
    check-cast v0, Landroid/util/ArraySet;

    .line 245
    .line 246
    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    return-wide v1
.end method
