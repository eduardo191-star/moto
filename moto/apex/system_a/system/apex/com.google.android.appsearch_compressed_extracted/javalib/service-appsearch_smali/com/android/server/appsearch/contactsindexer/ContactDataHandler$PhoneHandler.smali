.class public final Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$PhoneHandler;
.super Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$ContactPointDataHandler;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final COLUMNS:[Ljava/lang/String;


# instance fields
.field public mResources:Landroid/content/res/Resources;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 1
    const-string v0, "data1"

    .line 2
    .line 3
    const-string v1, "data4"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$PhoneHandler;->COLUMNS:[Ljava/lang/String;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final addContactPointData(Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;Ljava/lang/String;Ljava/util/Map;)V
    .registers 11

    .line 1
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    check-cast p3, Landroid/util/ArrayMap;

    .line 5
    .line 6
    const-string v0, "data1"

    .line 7
    .line 8
    invoke-virtual {p3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Ljava/lang/String;

    .line 13
    .line 14
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_15

    .line 19
    .line 20
    goto/16 :goto_140

    .line 21
    .line 22
    :cond_15
    invoke-virtual {p1, p2}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->getOrCreateContactPointBuilderHelper(Ljava/lang/String;)Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    iget-object v1, v1, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mBuilder:Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;

    .line 27
    .line 28
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    iget-object v1, v1, Lcom/android/server/appsearch/contactsindexer/appsearchtypes/ContactPoint$Builder;->mTelephones:Ljava/util/List;

    .line 35
    .line 36
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    const-string v1, "data4"

    .line 40
    .line 41
    invoke-virtual {p3, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p3

    .line 45
    check-cast p3, Ljava/lang/String;

    .line 46
    .line 47
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactDataHandler$PhoneHandler;->mResources:Landroid/content/res/Resources;

    .line 48
    .line 49
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    new-instance p0, Landroid/util/ArraySet;

    .line 53
    .line 54
    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    .line 55
    .line 56
    .line 57
    :try_start_38
    invoke-static {v0}, Landroid/telephony/PhoneNumberUtils;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    if-eqz v2, :cond_44

    .line 66
    .line 67
    goto/16 :goto_120

    .line 68
    .line 69
    :cond_44
    invoke-virtual {p0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 73
    .line 74
    .line 75
    move-result v2
    :try_end_4b
    .catchall {:try_start_38 .. :try_end_4b} :catchall_59

    .line 76
    const-string v3, "+"

    .line 77
    .line 78
    if-eqz v2, :cond_5c

    .line 79
    .line 80
    :try_start_4f
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result p3

    .line 84
    if-nez p3, :cond_57

    .line 85
    .line 86
    goto/16 :goto_120

    .line 87
    .line 88
    :cond_57
    move-object p3, v1

    .line 89
    goto :goto_5c

    .line 90
    :catchall_59
    move-exception p3

    .line 91
    goto/16 :goto_119

    .line 92
    .line 93
    :cond_5c
    :goto_5c
    invoke-static {p3}, Landroid/telephony/PhoneNumberUtils;->normalizeNumber(Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p3

    .line 97
    invoke-virtual {p0, p3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    invoke-virtual {p3, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    const/4 v2, 0x0

    .line 108
    const/4 v3, 0x0

    .line 109
    if-nez v1, :cond_70

    .line 110
    .line 111
    :cond_6e
    move-object v1, v3

    .line 112
    goto :goto_95

    .line 113
    :cond_70
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 114
    .line 115
    .line 116
    move-result v1

    .line 117
    const/4 v4, 0x4

    .line 118
    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    const/4 v4, 0x2

    .line 123
    :goto_7a
    if-gt v4, v1, :cond_6e

    .line 124
    .line 125
    invoke-virtual {p3, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v5

    .line 129
    sget-object v6, Lcom/android/server/appsearch/contactsindexer/CountryCodeUtils;->COUNTRY_DIALING_CODE:Ljava/util/Set;

    .line 130
    .line 131
    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v6

    .line 135
    if-eqz v6, :cond_92

    .line 136
    .line 137
    new-instance v1, Landroid/util/Pair;

    .line 138
    .line 139
    invoke-virtual {p3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object p3

    .line 143
    invoke-direct {v1, v5, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    goto :goto_95

    .line 147
    :cond_92
    add-int/lit8 v4, v4, 0x1

    .line 148
    .line 149
    goto :goto_7a

    .line 150
    :goto_95
    if-nez v1, :cond_99

    .line 151
    .line 152
    goto/16 :goto_120

    .line 153
    .line 154
    :cond_99
    iget-object p3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 155
    .line 156
    check-cast p3, Ljava/lang/String;

    .line 157
    .line 158
    sget-object v4, Lcom/android/server/appsearch/contactsindexer/CountryCodeUtils;->COUNTRY_TO_REGIONAL_CODE:Ljava/util/Map;

    .line 159
    .line 160
    invoke-interface {v4, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v4

    .line 164
    check-cast v4, Ljava/lang/String;

    .line 165
    .line 166
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 167
    .line 168
    .line 169
    move-result v5

    .line 170
    if-eqz v5, :cond_ad

    .line 171
    .line 172
    goto/16 :goto_120

    .line 173
    .line 174
    :cond_ad
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 175
    .line 176
    check-cast v1, Ljava/lang/String;

    .line 177
    .line 178
    invoke-virtual {p0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 185
    .line 186
    .line 187
    move-result v5

    .line 188
    if-eqz v5, :cond_be

    .line 189
    .line 190
    goto :goto_c2

    .line 191
    :cond_be
    invoke-static {v1, v4}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    :goto_c2
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 196
    .line 197
    .line 198
    move-result v1

    .line 199
    if-eqz v1, :cond_c9

    .line 200
    .line 201
    goto :goto_120

    .line 202
    :cond_c9
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 203
    .line 204
    .line 205
    move-result v1

    .line 206
    const/4 v4, 0x1

    .line 207
    if-eqz v1, :cond_d1

    .line 208
    .line 209
    goto :goto_fd

    .line 210
    :cond_d1
    invoke-virtual {p0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 214
    .line 215
    .line 216
    move-result v1

    .line 217
    sub-int/2addr v1, v4

    .line 218
    :goto_d9
    if-ltz v1, :cond_eb

    .line 219
    .line 220
    invoke-virtual {v3, v1}, Ljava/lang/String;->charAt(I)C

    .line 221
    .line 222
    .line 223
    move-result v5

    .line 224
    const/16 v6, 0x30

    .line 225
    .line 226
    if-lt v5, v6, :cond_eb

    .line 227
    .line 228
    const/16 v6, 0x39

    .line 229
    .line 230
    if-le v5, v6, :cond_e8

    .line 231
    .line 232
    goto :goto_eb

    .line 233
    :cond_e8
    add-int/lit8 v1, v1, -0x1

    .line 234
    .line 235
    goto :goto_d9

    .line 236
    :cond_eb
    :goto_eb
    if-ltz v1, :cond_fd

    .line 237
    .line 238
    invoke-virtual {v3, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    add-int/2addr v1, v4

    .line 243
    invoke-virtual {v3, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v1

    .line 247
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    invoke-virtual {p0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    :cond_fd
    :goto_fd
    new-instance v1, Ljava/lang/StringBuilder;

    .line 255
    .line 256
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {p3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object p3

    .line 263
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    .line 265
    .line 266
    const-string p3, " "

    .line 267
    .line 268
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object p3

    .line 278
    invoke-virtual {p0, p3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_118
    .catchall {:try_start_4f .. :try_end_118} :catchall_59

    .line 279
    .line 280
    .line 281
    goto :goto_120

    .line 282
    :goto_119
    const-string v1, "ContactsIndexerPhoneNumberUtils"

    .line 283
    .line 284
    const-string v2, "Exception thrown while creating phone variants."

    .line 285
    .line 286
    invoke-static {v1, v2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 287
    .line 288
    .line 289
    :goto_120
    invoke-virtual {p0, v0}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 290
    .line 291
    .line 292
    invoke-virtual {p0}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 293
    .line 294
    .line 295
    move-result-object p0

    .line 296
    :goto_127
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 297
    .line 298
    .line 299
    move-result p3

    .line 300
    if-eqz p3, :cond_140

    .line 301
    .line 302
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object p3

    .line 306
    check-cast p3, Ljava/lang/String;

    .line 307
    .line 308
    invoke-virtual {p1, p2}, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper;->getOrCreateContactPointBuilderHelper(Ljava/lang/String;)Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;

    .line 309
    .line 310
    .line 311
    move-result-object v0

    .line 312
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    .line 314
    .line 315
    iget-object v0, v0, Lcom/android/server/appsearch/contactsindexer/PersonBuilderHelper$ContactPointBuilderHelper;->mPhoneNumberVariants:Ljava/util/List;

    .line 316
    .line 317
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    .line 319
    .line 320
    goto :goto_127

    .line 321
    :cond_140
    :goto_140
    return-void
.end method

.method public final getTypeLabel(Landroid/content/res/Resources;ILjava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1, p2, p3}, Landroid/provider/ContactsContract$CommonDataKinds$Phone;->getTypeLabel(Landroid/content/res/Resources;ILjava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0
.end method
