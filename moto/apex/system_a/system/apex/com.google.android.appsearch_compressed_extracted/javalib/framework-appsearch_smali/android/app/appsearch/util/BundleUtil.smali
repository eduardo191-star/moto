.class public final Landroid/app/appsearch/util/BundleUtil;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static blacklist bundleValueEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7

    .line 1
    const/4 v0, 0x1

    .line 2
    if-nez p0, :cond_6

    .line 3
    .line 4
    if-nez p1, :cond_6

    .line 5
    .line 6
    return v0

    .line 7
    :cond_6
    const/4 v1, 0x0

    .line 8
    if-eqz p0, :cond_145

    .line 9
    .line 10
    if-nez p1, :cond_d

    .line 11
    .line 12
    goto/16 :goto_145

    .line 13
    .line 14
    :cond_d
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_14

    .line 19
    .line 20
    return v0

    .line 21
    :cond_14
    instance-of v2, p0, Landroid/os/Bundle;

    .line 22
    .line 23
    if-eqz v2, :cond_25

    .line 24
    .line 25
    instance-of v2, p1, Landroid/os/Bundle;

    .line 26
    .line 27
    if-eqz v2, :cond_25

    .line 28
    .line 29
    check-cast p0, Landroid/os/Bundle;

    .line 30
    .line 31
    check-cast p1, Landroid/os/Bundle;

    .line 32
    .line 33
    invoke-static {p0, p1}, Landroid/app/appsearch/util/BundleUtil;->deepEquals(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    return p0

    .line 38
    :cond_25
    instance-of v2, p0, [I

    .line 39
    .line 40
    if-eqz v2, :cond_36

    .line 41
    .line 42
    instance-of v2, p1, [I

    .line 43
    .line 44
    if-eqz v2, :cond_36

    .line 45
    .line 46
    check-cast p0, [I

    .line 47
    .line 48
    check-cast p1, [I

    .line 49
    .line 50
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([I[I)Z

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    return p0

    .line 55
    :cond_36
    instance-of v2, p0, [B

    .line 56
    .line 57
    if-eqz v2, :cond_47

    .line 58
    .line 59
    instance-of v2, p1, [B

    .line 60
    .line 61
    if-eqz v2, :cond_47

    .line 62
    .line 63
    check-cast p0, [B

    .line 64
    .line 65
    check-cast p1, [B

    .line 66
    .line 67
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    return p0

    .line 72
    :cond_47
    instance-of v2, p0, [C

    .line 73
    .line 74
    if-eqz v2, :cond_58

    .line 75
    .line 76
    instance-of v2, p1, [C

    .line 77
    .line 78
    if-eqz v2, :cond_58

    .line 79
    .line 80
    check-cast p0, [C

    .line 81
    .line 82
    check-cast p1, [C

    .line 83
    .line 84
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([C[C)Z

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    return p0

    .line 89
    :cond_58
    instance-of v2, p0, [J

    .line 90
    .line 91
    if-eqz v2, :cond_69

    .line 92
    .line 93
    instance-of v2, p1, [J

    .line 94
    .line 95
    if-eqz v2, :cond_69

    .line 96
    .line 97
    check-cast p0, [J

    .line 98
    .line 99
    check-cast p1, [J

    .line 100
    .line 101
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([J[J)Z

    .line 102
    .line 103
    .line 104
    move-result p0

    .line 105
    return p0

    .line 106
    :cond_69
    instance-of v2, p0, [F

    .line 107
    .line 108
    if-eqz v2, :cond_7a

    .line 109
    .line 110
    instance-of v2, p1, [F

    .line 111
    .line 112
    if-eqz v2, :cond_7a

    .line 113
    .line 114
    check-cast p0, [F

    .line 115
    .line 116
    check-cast p1, [F

    .line 117
    .line 118
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([F[F)Z

    .line 119
    .line 120
    .line 121
    move-result p0

    .line 122
    return p0

    .line 123
    :cond_7a
    instance-of v2, p0, [S

    .line 124
    .line 125
    if-eqz v2, :cond_8b

    .line 126
    .line 127
    instance-of v2, p1, [S

    .line 128
    .line 129
    if-eqz v2, :cond_8b

    .line 130
    .line 131
    check-cast p0, [S

    .line 132
    .line 133
    check-cast p1, [S

    .line 134
    .line 135
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([S[S)Z

    .line 136
    .line 137
    .line 138
    move-result p0

    .line 139
    return p0

    .line 140
    :cond_8b
    instance-of v2, p0, [D

    .line 141
    .line 142
    if-eqz v2, :cond_9c

    .line 143
    .line 144
    instance-of v2, p1, [D

    .line 145
    .line 146
    if-eqz v2, :cond_9c

    .line 147
    .line 148
    check-cast p0, [D

    .line 149
    .line 150
    check-cast p1, [D

    .line 151
    .line 152
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([D[D)Z

    .line 153
    .line 154
    .line 155
    move-result p0

    .line 156
    return p0

    .line 157
    :cond_9c
    instance-of v2, p0, [Z

    .line 158
    .line 159
    if-eqz v2, :cond_ad

    .line 160
    .line 161
    instance-of v2, p1, [Z

    .line 162
    .line 163
    if-eqz v2, :cond_ad

    .line 164
    .line 165
    check-cast p0, [Z

    .line 166
    .line 167
    check-cast p1, [Z

    .line 168
    .line 169
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Z[Z)Z

    .line 170
    .line 171
    .line 172
    move-result p0

    .line 173
    return p0

    .line 174
    :cond_ad
    instance-of v2, p0, [Ljava/lang/Object;

    .line 175
    .line 176
    if-eqz v2, :cond_d8

    .line 177
    .line 178
    instance-of v2, p1, [Ljava/lang/Object;

    .line 179
    .line 180
    if-eqz v2, :cond_d8

    .line 181
    .line 182
    check-cast p0, [Ljava/lang/Object;

    .line 183
    .line 184
    check-cast p1, [Ljava/lang/Object;

    .line 185
    .line 186
    array-length v2, p0

    .line 187
    array-length v3, p1

    .line 188
    if-eq v2, v3, :cond_be

    .line 189
    .line 190
    return v1

    .line 191
    :cond_be
    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([Ljava/lang/Object;[Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    move-result v2

    .line 195
    if-eqz v2, :cond_c5

    .line 196
    .line 197
    return v0

    .line 198
    :cond_c5
    move v2, v1

    .line 199
    :goto_c6
    array-length v3, p0

    .line 200
    if-ge v2, v3, :cond_d7

    .line 201
    .line 202
    aget-object v3, p0, v2

    .line 203
    .line 204
    aget-object v4, p1, v2

    .line 205
    .line 206
    invoke-static {v3, v4}, Landroid/app/appsearch/util/BundleUtil;->bundleValueEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 207
    .line 208
    .line 209
    move-result v3

    .line 210
    if-nez v3, :cond_d4

    .line 211
    .line 212
    return v1

    .line 213
    :cond_d4
    add-int/lit8 v2, v2, 0x1

    .line 214
    .line 215
    goto :goto_c6

    .line 216
    :cond_d7
    return v0

    .line 217
    :cond_d8
    instance-of v2, p0, Ljava/util/ArrayList;

    .line 218
    .line 219
    if-eqz v2, :cond_109

    .line 220
    .line 221
    instance-of v2, p1, Ljava/util/ArrayList;

    .line 222
    .line 223
    if-eqz v2, :cond_109

    .line 224
    .line 225
    check-cast p0, Ljava/util/ArrayList;

    .line 226
    .line 227
    check-cast p1, Ljava/util/ArrayList;

    .line 228
    .line 229
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 230
    .line 231
    .line 232
    move-result v2

    .line 233
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 234
    .line 235
    .line 236
    move-result v3

    .line 237
    if-eq v2, v3, :cond_ef

    .line 238
    .line 239
    return v1

    .line 240
    :cond_ef
    move v2, v1

    .line 241
    :goto_f0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 242
    .line 243
    .line 244
    move-result v3

    .line 245
    if-ge v2, v3, :cond_108

    .line 246
    .line 247
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    move-result-object v3

    .line 251
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 252
    .line 253
    .line 254
    move-result-object v4

    .line 255
    invoke-static {v3, v4}, Landroid/app/appsearch/util/BundleUtil;->bundleValueEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    move-result v3

    .line 259
    if-nez v3, :cond_105

    .line 260
    .line 261
    return v1

    .line 262
    :cond_105
    add-int/lit8 v2, v2, 0x1

    .line 263
    .line 264
    goto :goto_f0

    .line 265
    :cond_108
    return v0

    .line 266
    :cond_109
    instance-of v2, p0, Landroid/util/SparseArray;

    .line 267
    .line 268
    if-eqz v2, :cond_145

    .line 269
    .line 270
    instance-of v2, p1, Landroid/util/SparseArray;

    .line 271
    .line 272
    if-eqz v2, :cond_145

    .line 273
    .line 274
    check-cast p0, Landroid/util/SparseArray;

    .line 275
    .line 276
    check-cast p1, Landroid/util/SparseArray;

    .line 277
    .line 278
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    .line 279
    .line 280
    .line 281
    move-result v2

    .line 282
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 283
    .line 284
    .line 285
    move-result v3

    .line 286
    if-eq v2, v3, :cond_120

    .line 287
    .line 288
    return v1

    .line 289
    :cond_120
    move v2, v1

    .line 290
    :goto_121
    invoke-virtual {p0}, Landroid/util/SparseArray;->size()I

    .line 291
    .line 292
    .line 293
    move-result v3

    .line 294
    if-ge v2, v3, :cond_144

    .line 295
    .line 296
    invoke-virtual {p0, v2}, Landroid/util/SparseArray;->keyAt(I)I

    .line 297
    .line 298
    .line 299
    move-result v3

    .line 300
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    .line 301
    .line 302
    .line 303
    move-result v4

    .line 304
    if-ne v3, v4, :cond_143

    .line 305
    .line 306
    invoke-virtual {p0, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    move-result-object v3

    .line 310
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 311
    .line 312
    .line 313
    move-result-object v4

    .line 314
    invoke-static {v3, v4}, Landroid/app/appsearch/util/BundleUtil;->bundleValueEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 315
    .line 316
    .line 317
    move-result v3

    .line 318
    if-nez v3, :cond_140

    .line 319
    .line 320
    goto :goto_143

    .line 321
    :cond_140
    add-int/lit8 v2, v2, 0x1

    .line 322
    .line 323
    goto :goto_121

    .line 324
    :cond_143
    :goto_143
    return v1

    .line 325
    :cond_144
    return v0

    .line 326
    :cond_145
    :goto_145
    return v1
.end method

.method public static blacklist deepCopy(Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 4

    .line 1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    :try_start_4
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/os/Parcel;->marshall()[B

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    array-length v1, p0

    .line 13
    const/4 v2, 0x0

    .line 14
    invoke-virtual {v0, p0, v2, v1}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 18
    .line 19
    .line 20
    const-class p0, Landroid/app/appsearch/util/BundleUtil;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v0, p0}, Landroid/os/Parcel;->readBundle(Ljava/lang/ClassLoader;)Landroid/os/Bundle;

    .line 27
    .line 28
    .line 29
    move-result-object p0
    :try_end_1d
    .catchall {:try_start_4 .. :try_end_1d} :catchall_21

    .line 30
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 31
    .line 32
    .line 33
    return-object p0

    .line 34
    :catchall_21
    move-exception p0

    .line 35
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 36
    .line 37
    .line 38
    throw p0
.end method

.method public static blacklist deepEquals(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .registers 7

    .line 1
    const/4 v0, 0x1

    .line 2
    if-nez p0, :cond_6

    .line 3
    .line 4
    if-nez p1, :cond_6

    .line 5
    .line 6
    return v0

    .line 7
    :cond_6
    const/4 v1, 0x0

    .line 8
    if-eqz p0, :cond_4a

    .line 9
    .line 10
    if-nez p1, :cond_c

    .line 11
    .line 12
    goto :goto_4a

    .line 13
    :cond_c
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eq v2, v3, :cond_17

    .line 22
    .line 23
    return v1

    .line 24
    :cond_17
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-nez v2, :cond_26

    .line 37
    .line 38
    return v1

    .line 39
    :cond_26
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    :cond_2e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    if-eqz v3, :cond_49

    .line 52
    .line 53
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    check-cast v3, Ljava/lang/String;

    .line 58
    .line 59
    invoke-virtual {p0, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    invoke-virtual {p1, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v3

    .line 67
    invoke-static {v4, v3}, Landroid/app/appsearch/util/BundleUtil;->bundleValueEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    if-nez v3, :cond_2e

    .line 72
    .line 73
    return v1

    .line 74
    :cond_49
    return v0

    .line 75
    :cond_4a
    :goto_4a
    return v1
.end method

.method public static blacklist deepHashCode(Landroid/os/Bundle;)I
    .registers 12

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 1
    :cond_4
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    new-array v1, v1, [I

    .line 2
    invoke-virtual {p0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    new-array v4, v0, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    .line 3
    invoke-static {v3}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 4
    invoke-static {v3}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v4

    aput v4, v1, v0

    move v4, v0

    .line 5
    :goto_22
    array-length v5, v3

    if-ge v4, v5, :cond_186

    .line 6
    aget-object v5, v3, v4

    invoke-virtual {p0, v5}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 7
    instance-of v6, v5, Landroid/os/Bundle;

    if-eqz v6, :cond_3c

    add-int/lit8 v6, v2, 0x1

    .line 8
    check-cast v5, Landroid/os/Bundle;

    invoke-static {v5}, Landroid/app/appsearch/util/BundleUtil;->deepHashCode(Landroid/os/Bundle;)I

    move-result v5

    aput v5, v1, v2

    :goto_39
    move v2, v6

    goto/16 :goto_182

    .line 9
    :cond_3c
    instance-of v6, v5, [I

    if-eqz v6, :cond_4b

    add-int/lit8 v6, v2, 0x1

    .line 10
    check-cast v5, [I

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([I)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 11
    :cond_4b
    instance-of v6, v5, [B

    if-eqz v6, :cond_5a

    add-int/lit8 v6, v2, 0x1

    .line 12
    check-cast v5, [B

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 13
    :cond_5a
    instance-of v6, v5, [C

    if-eqz v6, :cond_69

    add-int/lit8 v6, v2, 0x1

    .line 14
    check-cast v5, [C

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([C)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 15
    :cond_69
    instance-of v6, v5, [J

    if-eqz v6, :cond_78

    add-int/lit8 v6, v2, 0x1

    .line 16
    check-cast v5, [J

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([J)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 17
    :cond_78
    instance-of v6, v5, [F

    if-eqz v6, :cond_87

    add-int/lit8 v6, v2, 0x1

    .line 18
    check-cast v5, [F

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([F)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 19
    :cond_87
    instance-of v6, v5, [S

    if-eqz v6, :cond_96

    add-int/lit8 v6, v2, 0x1

    .line 20
    check-cast v5, [S

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([S)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 21
    :cond_96
    instance-of v6, v5, [D

    if-eqz v6, :cond_a5

    add-int/lit8 v6, v2, 0x1

    .line 22
    check-cast v5, [D

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([D)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 23
    :cond_a5
    instance-of v6, v5, [Z

    if-eqz v6, :cond_b4

    add-int/lit8 v6, v2, 0x1

    .line 24
    check-cast v5, [Z

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([Z)I

    move-result v5

    aput v5, v1, v2

    goto :goto_39

    .line 25
    :cond_b4
    instance-of v6, v5, [Ljava/lang/String;

    if-eqz v6, :cond_c4

    add-int/lit8 v6, v2, 0x1

    .line 26
    check-cast v5, [Ljava/lang/String;

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v5

    aput v5, v1, v2

    goto/16 :goto_39

    .line 27
    :cond_c4
    instance-of v6, v5, [Ljava/lang/Object;

    if-eqz v6, :cond_f6

    .line 28
    check-cast v5, [Ljava/lang/Object;

    .line 29
    array-length v6, v5

    new-array v6, v6, [I

    move v7, v0

    .line 30
    :goto_ce
    array-length v8, v5

    if-ge v7, v8, :cond_eb

    .line 31
    aget-object v8, v5, v7

    instance-of v9, v8, Landroid/os/Bundle;

    if-eqz v9, :cond_e0

    .line 32
    check-cast v8, Landroid/os/Bundle;

    invoke-static {v8}, Landroid/app/appsearch/util/BundleUtil;->deepHashCode(Landroid/os/Bundle;)I

    move-result v8

    aput v8, v6, v7

    goto :goto_e8

    :cond_e0
    if-eqz v8, :cond_e8

    .line 33
    invoke-virtual {v8}, Ljava/lang/Object;->hashCode()I

    move-result v8

    aput v8, v6, v7

    :cond_e8
    :goto_e8
    add-int/lit8 v7, v7, 0x1

    goto :goto_ce

    :cond_eb
    add-int/lit8 v5, v2, 0x1

    .line 34
    invoke-static {v6}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    aput v6, v1, v2

    :goto_f3
    move v2, v5

    goto/16 :goto_182

    .line 35
    :cond_f6
    instance-of v6, v5, Ljava/util/ArrayList;

    if-eqz v6, :cond_12a

    .line 36
    check-cast v5, Ljava/util/ArrayList;

    .line 37
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v7, v6, [I

    move v8, v0

    :goto_103
    if-ge v8, v6, :cond_121

    .line 38
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    .line 39
    instance-of v10, v9, Landroid/os/Bundle;

    if-eqz v10, :cond_116

    .line 40
    check-cast v9, Landroid/os/Bundle;

    invoke-static {v9}, Landroid/app/appsearch/util/BundleUtil;->deepHashCode(Landroid/os/Bundle;)I

    move-result v9

    aput v9, v7, v8

    goto :goto_11e

    :cond_116
    if-eqz v9, :cond_11e

    .line 41
    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v9

    aput v9, v7, v8

    :cond_11e
    :goto_11e
    add-int/lit8 v8, v8, 0x1

    goto :goto_103

    :cond_121
    add-int/lit8 v5, v2, 0x1

    .line 42
    invoke-static {v7}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    aput v6, v1, v2

    goto :goto_f3

    .line 43
    :cond_12a
    instance-of v6, v5, Landroid/util/SparseArray;

    if-eqz v6, :cond_170

    .line 44
    check-cast v5, Landroid/util/SparseArray;

    .line 45
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v6

    mul-int/lit8 v6, v6, 0x2

    new-array v6, v6, [I

    move v7, v0

    .line 46
    :goto_139
    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_167

    mul-int/lit8 v8, v7, 0x2

    .line 47
    invoke-virtual {v5, v7}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    aput v9, v6, v8

    .line 48
    invoke-virtual {v5, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    .line 49
    instance-of v10, v9, Landroid/os/Bundle;

    if-eqz v10, :cond_15a

    add-int/lit8 v8, v8, 0x1

    .line 50
    check-cast v9, Landroid/os/Bundle;

    invoke-static {v9}, Landroid/app/appsearch/util/BundleUtil;->deepHashCode(Landroid/os/Bundle;)I

    move-result v9

    aput v9, v6, v8

    goto :goto_164

    :cond_15a
    if-eqz v9, :cond_164

    add-int/lit8 v8, v8, 0x1

    .line 51
    invoke-virtual {v9}, Ljava/lang/Object;->hashCode()I

    move-result v9

    aput v9, v6, v8

    :cond_164
    :goto_164
    add-int/lit8 v7, v7, 0x1

    goto :goto_139

    :cond_167
    add-int/lit8 v5, v2, 0x1

    .line 52
    invoke-static {v6}, Ljava/util/Arrays;->hashCode([I)I

    move-result v6

    aput v6, v1, v2

    goto :goto_f3

    :cond_170
    if-eqz v5, :cond_17c

    add-int/lit8 v6, v2, 0x1

    .line 53
    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    aput v5, v1, v2

    goto/16 :goto_39

    :cond_17c
    add-int/lit8 v5, v2, 0x1

    .line 54
    aput v0, v1, v2

    goto/16 :goto_f3

    :goto_182
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_22

    .line 55
    :cond_186
    invoke-static {v1}, Ljava/util/Arrays;->hashCode([I)I

    move-result p0

    return p0
.end method
