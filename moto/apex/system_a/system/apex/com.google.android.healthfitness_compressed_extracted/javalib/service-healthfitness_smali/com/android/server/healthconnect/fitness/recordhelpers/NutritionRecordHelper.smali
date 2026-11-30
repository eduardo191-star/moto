.class public final Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;
.super Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field static final BIOTIN_COLUMN_NAME:Ljava/lang/String; = "biotin"

.field static final CAFFEINE_COLUMN_NAME:Ljava/lang/String; = "caffeine"

.field static final CALCIUM_COLUMN_NAME:Ljava/lang/String; = "calcium"

.field static final CHLORIDE_COLUMN_NAME:Ljava/lang/String; = "chloride"

.field static final CHOLESTEROL_COLUMN_NAME:Ljava/lang/String; = "cholesterol"

.field static final CHROMIUM_COLUMN_NAME:Ljava/lang/String; = "chromium"

.field static final COPPER_COLUMN_NAME:Ljava/lang/String; = "copper"

.field static final DIETARY_FIBER_COLUMN_NAME:Ljava/lang/String; = "dietary_fiber"

.field static final ENERGY_COLUMN_NAME:Ljava/lang/String; = "energy"

.field static final ENERGY_FROM_FAT_COLUMN_NAME:Ljava/lang/String; = "energy_from_fat"

.field static final FOLATE_COLUMN_NAME:Ljava/lang/String; = "folate"

.field static final FOLIC_ACID_COLUMN_NAME:Ljava/lang/String; = "folic_acid"

.field static final IODINE_COLUMN_NAME:Ljava/lang/String; = "iodine"

.field static final IRON_COLUMN_NAME:Ljava/lang/String; = "iron"

.field static final MAGNESIUM_COLUMN_NAME:Ljava/lang/String; = "magnesium"

.field static final MANGANESE_COLUMN_NAME:Ljava/lang/String; = "manganese"

.field static final MEAL_TYPE_COLUMN_NAME:Ljava/lang/String; = "meal_type"

.field static final MOLYBDENUM_COLUMN_NAME:Ljava/lang/String; = "molybdenum"

.field static final MONOUNSATURATED_FAT_COLUMN_NAME:Ljava/lang/String; = "monounsaturated_fat"

.field static final NIACIN_COLUMN_NAME:Ljava/lang/String; = "niacin"

.field static final NUTRITION_RECORD_TABLE_NAME:Ljava/lang/String; = "nutrition_record_table"

.field static final PANTOTHENIC_ACID_COLUMN_NAME:Ljava/lang/String; = "pantothenic_acid"

.field static final PHOSPHORUS_COLUMN_NAME:Ljava/lang/String; = "phosphorus"

.field static final POLYUNSATURATED_FAT_COLUMN_NAME:Ljava/lang/String; = "polyunsaturated_fat"

.field static final POTASSIUM_COLUMN_NAME:Ljava/lang/String; = "potassium"

.field static final PROTEIN_COLUMN_NAME:Ljava/lang/String; = "protein"

.field static final RIBOFLAVIN_COLUMN_NAME:Ljava/lang/String; = "riboflavin"

.field static final SATURATED_FAT_COLUMN_NAME:Ljava/lang/String; = "saturated_fat"

.field static final SELENIUM_COLUMN_NAME:Ljava/lang/String; = "selenium"

.field static final SODIUM_COLUMN_NAME:Ljava/lang/String; = "sodium"

.field static final SUGAR_COLUMN_NAME:Ljava/lang/String; = "sugar"

.field static final THIAMIN_COLUMN_NAME:Ljava/lang/String; = "thiamin"

.field static final TOTAL_CARBOHYDRATE_COLUMN_NAME:Ljava/lang/String; = "total_carbohydrate"

.field static final TOTAL_FAT_COLUMN_NAME:Ljava/lang/String; = "total_fat"

.field static final TRANS_FAT_COLUMN_NAME:Ljava/lang/String; = "trans_fat"

.field static final UNSATURATED_FAT_COLUMN_NAME:Ljava/lang/String; = "unsaturated_fat"

.field static final VITAMIN_A_COLUMN_NAME:Ljava/lang/String; = "vitamin_a"

.field static final VITAMIN_B12_COLUMN_NAME:Ljava/lang/String; = "vitamin_b12"

.field static final VITAMIN_B6_COLUMN_NAME:Ljava/lang/String; = "vitamin_b6"

.field static final VITAMIN_C_COLUMN_NAME:Ljava/lang/String; = "vitamin_c"

.field static final VITAMIN_D_COLUMN_NAME:Ljava/lang/String; = "vitamin_d"

.field static final VITAMIN_E_COLUMN_NAME:Ljava/lang/String; = "vitamin_e"

.field static final VITAMIN_K_COLUMN_NAME:Ljava/lang/String; = "vitamin_k"

.field static final ZINC_COLUMN_NAME:Ljava/lang/String; = "zinc"


# direct methods
.method public static setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V
    .registers 5

    .line 1
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    invoke-interface {p1, p2}, Landroid/database/Cursor;->isNull(I)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_15

    .line 10
    .line 11
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 12
    .line 13
    .line 14
    move-result-wide p1

    .line 15
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-interface {p3, p0, p1}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    :cond_15
    return-void
.end method


# virtual methods
.method public final getAggregateParams(Landroid/health/connect/datatypes/AggregationType;)Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;
    .registers 4

    .line 1
    invoke-virtual {p1}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    const/16 p1, 0x4a

    .line 6
    .line 7
    if-eq p0, p1, :cond_147

    .line 8
    .line 9
    packed-switch p0, :pswitch_data_156

    .line 10
    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return-object p0

    .line 14
    :pswitch_d
    const-string p0, "zinc"

    .line 15
    .line 16
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    goto/16 :goto_14d

    .line 21
    .line 22
    :pswitch_15
    const-string p0, "vitamin_k"

    .line 23
    .line 24
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    goto/16 :goto_14d

    .line 29
    .line 30
    :pswitch_1d
    const-string p0, "vitamin_e"

    .line 31
    .line 32
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    goto/16 :goto_14d

    .line 37
    .line 38
    :pswitch_25
    const-string p0, "vitamin_d"

    .line 39
    .line 40
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    goto/16 :goto_14d

    .line 45
    .line 46
    :pswitch_2d
    const-string p0, "vitamin_c"

    .line 47
    .line 48
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    goto/16 :goto_14d

    .line 53
    .line 54
    :pswitch_35
    const-string p0, "vitamin_b6"

    .line 55
    .line 56
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    goto/16 :goto_14d

    .line 61
    .line 62
    :pswitch_3d
    const-string p0, "vitamin_b12"

    .line 63
    .line 64
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    goto/16 :goto_14d

    .line 69
    .line 70
    :pswitch_45
    const-string p0, "vitamin_a"

    .line 71
    .line 72
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    goto/16 :goto_14d

    .line 77
    .line 78
    :pswitch_4d
    const-string p0, "unsaturated_fat"

    .line 79
    .line 80
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    goto/16 :goto_14d

    .line 85
    .line 86
    :pswitch_55
    const-string p0, "total_fat"

    .line 87
    .line 88
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    goto/16 :goto_14d

    .line 93
    .line 94
    :pswitch_5d
    const-string p0, "total_carbohydrate"

    .line 95
    .line 96
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    goto/16 :goto_14d

    .line 101
    .line 102
    :pswitch_65
    const-string p0, "thiamin"

    .line 103
    .line 104
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    goto/16 :goto_14d

    .line 109
    .line 110
    :pswitch_6d
    const-string p0, "sugar"

    .line 111
    .line 112
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    goto/16 :goto_14d

    .line 117
    .line 118
    :pswitch_75
    const-string p0, "sodium"

    .line 119
    .line 120
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    goto/16 :goto_14d

    .line 125
    .line 126
    :pswitch_7d
    const-string p0, "selenium"

    .line 127
    .line 128
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    goto/16 :goto_14d

    .line 133
    .line 134
    :pswitch_85
    const-string p0, "saturated_fat"

    .line 135
    .line 136
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    goto/16 :goto_14d

    .line 141
    .line 142
    :pswitch_8d
    const-string p0, "riboflavin"

    .line 143
    .line 144
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    goto/16 :goto_14d

    .line 149
    .line 150
    :pswitch_95
    const-string p0, "protein"

    .line 151
    .line 152
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    goto/16 :goto_14d

    .line 157
    .line 158
    :pswitch_9d
    const-string p0, "potassium"

    .line 159
    .line 160
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    goto/16 :goto_14d

    .line 165
    .line 166
    :pswitch_a5
    const-string p0, "polyunsaturated_fat"

    .line 167
    .line 168
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 169
    .line 170
    .line 171
    move-result-object p0

    .line 172
    goto/16 :goto_14d

    .line 173
    .line 174
    :pswitch_ad
    const-string p0, "phosphorus"

    .line 175
    .line 176
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    goto/16 :goto_14d

    .line 181
    .line 182
    :pswitch_b5
    const-string p0, "pantothenic_acid"

    .line 183
    .line 184
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 185
    .line 186
    .line 187
    move-result-object p0

    .line 188
    goto/16 :goto_14d

    .line 189
    .line 190
    :pswitch_bd
    const-string p0, "niacin"

    .line 191
    .line 192
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    goto/16 :goto_14d

    .line 197
    .line 198
    :pswitch_c5
    const-string p0, "monounsaturated_fat"

    .line 199
    .line 200
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    goto/16 :goto_14d

    .line 205
    .line 206
    :pswitch_cd
    const-string p0, "molybdenum"

    .line 207
    .line 208
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    goto/16 :goto_14d

    .line 213
    .line 214
    :pswitch_d5
    const-string p0, "manganese"

    .line 215
    .line 216
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 217
    .line 218
    .line 219
    move-result-object p0

    .line 220
    goto/16 :goto_14d

    .line 221
    .line 222
    :pswitch_dd
    const-string p0, "magnesium"

    .line 223
    .line 224
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 225
    .line 226
    .line 227
    move-result-object p0

    .line 228
    goto/16 :goto_14d

    .line 229
    .line 230
    :pswitch_e5
    const-string p0, "iron"

    .line 231
    .line 232
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 233
    .line 234
    .line 235
    move-result-object p0

    .line 236
    goto :goto_14d

    .line 237
    :pswitch_ec
    const-string p0, "iodine"

    .line 238
    .line 239
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 240
    .line 241
    .line 242
    move-result-object p0

    .line 243
    goto :goto_14d

    .line 244
    :pswitch_f3
    const-string p0, "folic_acid"

    .line 245
    .line 246
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 247
    .line 248
    .line 249
    move-result-object p0

    .line 250
    goto :goto_14d

    .line 251
    :pswitch_fa
    const-string p0, "folate"

    .line 252
    .line 253
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 254
    .line 255
    .line 256
    move-result-object p0

    .line 257
    goto :goto_14d

    .line 258
    :pswitch_101
    const-string p0, "energy_from_fat"

    .line 259
    .line 260
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 261
    .line 262
    .line 263
    move-result-object p0

    .line 264
    goto :goto_14d

    .line 265
    :pswitch_108
    const-string p0, "energy"

    .line 266
    .line 267
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 268
    .line 269
    .line 270
    move-result-object p0

    .line 271
    goto :goto_14d

    .line 272
    :pswitch_10f
    const-string p0, "dietary_fiber"

    .line 273
    .line 274
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    goto :goto_14d

    .line 279
    :pswitch_116
    const-string p0, "copper"

    .line 280
    .line 281
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 282
    .line 283
    .line 284
    move-result-object p0

    .line 285
    goto :goto_14d

    .line 286
    :pswitch_11d
    const-string p0, "chromium"

    .line 287
    .line 288
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 289
    .line 290
    .line 291
    move-result-object p0

    .line 292
    goto :goto_14d

    .line 293
    :pswitch_124
    const-string p0, "cholesterol"

    .line 294
    .line 295
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 296
    .line 297
    .line 298
    move-result-object p0

    .line 299
    goto :goto_14d

    .line 300
    :pswitch_12b
    const-string p0, "chloride"

    .line 301
    .line 302
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 303
    .line 304
    .line 305
    move-result-object p0

    .line 306
    goto :goto_14d

    .line 307
    :pswitch_132
    const-string p0, "calcium"

    .line 308
    .line 309
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 310
    .line 311
    .line 312
    move-result-object p0

    .line 313
    goto :goto_14d

    .line 314
    :pswitch_139
    const-string p0, "caffeine"

    .line 315
    .line 316
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 317
    .line 318
    .line 319
    move-result-object p0

    .line 320
    goto :goto_14d

    .line 321
    :pswitch_140
    const-string p0, "biotin"

    .line 322
    .line 323
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 324
    .line 325
    .line 326
    move-result-object p0

    .line 327
    goto :goto_14d

    .line 328
    :cond_147
    const-string p0, "trans_fat"

    .line 329
    .line 330
    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 331
    .line 332
    .line 333
    move-result-object p0

    .line 334
    :goto_14d
    new-instance p1, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;

    .line 335
    .line 336
    const-string v0, "nutrition_record_table"

    .line 337
    .line 338
    const/4 v1, 0x1

    .line 339
    invoke-direct {p1, v0, p0, v1}, Lcom/android/server/healthconnect/fitness/aggregation/AggregateParams;-><init>(Ljava/lang/String;Ljava/util/List;I)V

    .line 340
    .line 341
    .line 342
    return-object p1

    .line 343
    :pswitch_data_156
    .packed-switch 0xd
        :pswitch_140
        :pswitch_139
        :pswitch_132
        :pswitch_12b
        :pswitch_124
        :pswitch_11d
        :pswitch_116
        :pswitch_10f
        :pswitch_108
        :pswitch_101
        :pswitch_fa
        :pswitch_f3
        :pswitch_ec
        :pswitch_e5
        :pswitch_dd
        :pswitch_d5
        :pswitch_cd
        :pswitch_c5
        :pswitch_bd
        :pswitch_b5
        :pswitch_ad
        :pswitch_a5
        :pswitch_9d
        :pswitch_95
        :pswitch_8d
        :pswitch_85
        :pswitch_7d
        :pswitch_75
        :pswitch_6d
        :pswitch_65
        :pswitch_5d
        :pswitch_55
        :pswitch_4d
        :pswitch_45
        :pswitch_3d
        :pswitch_35
        :pswitch_2d
        :pswitch_25
        :pswitch_1d
        :pswitch_15
        :pswitch_d
    .end packed-switch
.end method

.method public final getIntervalRecordColumnInfo()Ljava/util/List;
    .registers 5

    .line 1
    const/16 p0, 0x2c

    .line 2
    .line 3
    new-array p0, p0, [Landroid/util/Pair;

    .line 4
    .line 5
    new-instance v0, Landroid/util/Pair;

    .line 6
    .line 7
    const-string v1, "unsaturated_fat"

    .line 8
    .line 9
    const-string v2, "REAL"

    .line 10
    .line 11
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    aput-object v0, p0, v1

    .line 16
    .line 17
    new-instance v0, Landroid/util/Pair;

    .line 18
    .line 19
    const-string v1, "potassium"

    .line 20
    .line 21
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    const/4 v1, 0x1

    .line 25
    aput-object v0, p0, v1

    .line 26
    .line 27
    new-instance v0, Landroid/util/Pair;

    .line 28
    .line 29
    const-string v1, "thiamin"

    .line 30
    .line 31
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    const/4 v1, 0x2

    .line 35
    aput-object v0, p0, v1

    .line 36
    .line 37
    new-instance v0, Landroid/util/Pair;

    .line 38
    .line 39
    const-string v1, "meal_type"

    .line 40
    .line 41
    const-string v3, "INTEGER"

    .line 42
    .line 43
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    const/4 v1, 0x3

    .line 47
    aput-object v0, p0, v1

    .line 48
    .line 49
    new-instance v0, Landroid/util/Pair;

    .line 50
    .line 51
    const-string v1, "trans_fat"

    .line 52
    .line 53
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    const/4 v1, 0x4

    .line 57
    aput-object v0, p0, v1

    .line 58
    .line 59
    new-instance v0, Landroid/util/Pair;

    .line 60
    .line 61
    const-string v1, "manganese"

    .line 62
    .line 63
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    const/4 v1, 0x5

    .line 67
    aput-object v0, p0, v1

    .line 68
    .line 69
    new-instance v0, Landroid/util/Pair;

    .line 70
    .line 71
    const-string v1, "energy_from_fat"

    .line 72
    .line 73
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    const/4 v1, 0x6

    .line 77
    aput-object v0, p0, v1

    .line 78
    .line 79
    new-instance v0, Landroid/util/Pair;

    .line 80
    .line 81
    const-string v1, "caffeine"

    .line 82
    .line 83
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    const/4 v1, 0x7

    .line 87
    aput-object v0, p0, v1

    .line 88
    .line 89
    new-instance v0, Landroid/util/Pair;

    .line 90
    .line 91
    const-string v1, "dietary_fiber"

    .line 92
    .line 93
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    const/16 v1, 0x8

    .line 97
    .line 98
    aput-object v0, p0, v1

    .line 99
    .line 100
    new-instance v0, Landroid/util/Pair;

    .line 101
    .line 102
    const-string v1, "selenium"

    .line 103
    .line 104
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    const/16 v1, 0x9

    .line 108
    .line 109
    aput-object v0, p0, v1

    .line 110
    .line 111
    new-instance v0, Landroid/util/Pair;

    .line 112
    .line 113
    const-string v1, "vitamin_b6"

    .line 114
    .line 115
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    const/16 v1, 0xa

    .line 119
    .line 120
    aput-object v0, p0, v1

    .line 121
    .line 122
    new-instance v0, Landroid/util/Pair;

    .line 123
    .line 124
    const-string v1, "protein"

    .line 125
    .line 126
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    const/16 v1, 0xb

    .line 130
    .line 131
    aput-object v0, p0, v1

    .line 132
    .line 133
    new-instance v0, Landroid/util/Pair;

    .line 134
    .line 135
    const-string v1, "chloride"

    .line 136
    .line 137
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 138
    .line 139
    .line 140
    const/16 v1, 0xc

    .line 141
    .line 142
    aput-object v0, p0, v1

    .line 143
    .line 144
    new-instance v0, Landroid/util/Pair;

    .line 145
    .line 146
    const-string v1, "cholesterol"

    .line 147
    .line 148
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 149
    .line 150
    .line 151
    const/16 v1, 0xd

    .line 152
    .line 153
    aput-object v0, p0, v1

    .line 154
    .line 155
    new-instance v0, Landroid/util/Pair;

    .line 156
    .line 157
    const-string v1, "copper"

    .line 158
    .line 159
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 160
    .line 161
    .line 162
    const/16 v1, 0xe

    .line 163
    .line 164
    aput-object v0, p0, v1

    .line 165
    .line 166
    new-instance v0, Landroid/util/Pair;

    .line 167
    .line 168
    const-string v1, "iodine"

    .line 169
    .line 170
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 171
    .line 172
    .line 173
    const/16 v1, 0xf

    .line 174
    .line 175
    aput-object v0, p0, v1

    .line 176
    .line 177
    new-instance v0, Landroid/util/Pair;

    .line 178
    .line 179
    const-string v1, "vitamin_b12"

    .line 180
    .line 181
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 182
    .line 183
    .line 184
    const/16 v1, 0x10

    .line 185
    .line 186
    aput-object v0, p0, v1

    .line 187
    .line 188
    new-instance v0, Landroid/util/Pair;

    .line 189
    .line 190
    const-string v1, "zinc"

    .line 191
    .line 192
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 193
    .line 194
    .line 195
    const/16 v1, 0x11

    .line 196
    .line 197
    aput-object v0, p0, v1

    .line 198
    .line 199
    new-instance v0, Landroid/util/Pair;

    .line 200
    .line 201
    const-string v1, "riboflavin"

    .line 202
    .line 203
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    const/16 v1, 0x12

    .line 207
    .line 208
    aput-object v0, p0, v1

    .line 209
    .line 210
    new-instance v0, Landroid/util/Pair;

    .line 211
    .line 212
    const-string v1, "energy"

    .line 213
    .line 214
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 215
    .line 216
    .line 217
    const/16 v1, 0x13

    .line 218
    .line 219
    aput-object v0, p0, v1

    .line 220
    .line 221
    new-instance v0, Landroid/util/Pair;

    .line 222
    .line 223
    const-string v1, "molybdenum"

    .line 224
    .line 225
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 226
    .line 227
    .line 228
    const/16 v1, 0x14

    .line 229
    .line 230
    aput-object v0, p0, v1

    .line 231
    .line 232
    new-instance v0, Landroid/util/Pair;

    .line 233
    .line 234
    const-string v1, "phosphorus"

    .line 235
    .line 236
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 237
    .line 238
    .line 239
    const/16 v1, 0x15

    .line 240
    .line 241
    aput-object v0, p0, v1

    .line 242
    .line 243
    new-instance v0, Landroid/util/Pair;

    .line 244
    .line 245
    const-string v1, "chromium"

    .line 246
    .line 247
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 248
    .line 249
    .line 250
    const/16 v1, 0x16

    .line 251
    .line 252
    aput-object v0, p0, v1

    .line 253
    .line 254
    new-instance v0, Landroid/util/Pair;

    .line 255
    .line 256
    const-string v1, "total_fat"

    .line 257
    .line 258
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 259
    .line 260
    .line 261
    const/16 v1, 0x17

    .line 262
    .line 263
    aput-object v0, p0, v1

    .line 264
    .line 265
    new-instance v0, Landroid/util/Pair;

    .line 266
    .line 267
    const-string v1, "calcium"

    .line 268
    .line 269
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 270
    .line 271
    .line 272
    const/16 v1, 0x18

    .line 273
    .line 274
    aput-object v0, p0, v1

    .line 275
    .line 276
    new-instance v0, Landroid/util/Pair;

    .line 277
    .line 278
    const-string v1, "vitamin_c"

    .line 279
    .line 280
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 281
    .line 282
    .line 283
    const/16 v1, 0x19

    .line 284
    .line 285
    aput-object v0, p0, v1

    .line 286
    .line 287
    new-instance v0, Landroid/util/Pair;

    .line 288
    .line 289
    const-string v1, "vitamin_e"

    .line 290
    .line 291
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 292
    .line 293
    .line 294
    const/16 v1, 0x1a

    .line 295
    .line 296
    aput-object v0, p0, v1

    .line 297
    .line 298
    new-instance v0, Landroid/util/Pair;

    .line 299
    .line 300
    const-string v1, "biotin"

    .line 301
    .line 302
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 303
    .line 304
    .line 305
    const/16 v1, 0x1b

    .line 306
    .line 307
    aput-object v0, p0, v1

    .line 308
    .line 309
    new-instance v0, Landroid/util/Pair;

    .line 310
    .line 311
    const-string v1, "vitamin_d"

    .line 312
    .line 313
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 314
    .line 315
    .line 316
    const/16 v1, 0x1c

    .line 317
    .line 318
    aput-object v0, p0, v1

    .line 319
    .line 320
    new-instance v0, Landroid/util/Pair;

    .line 321
    .line 322
    const-string v1, "niacin"

    .line 323
    .line 324
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    const/16 v1, 0x1d

    .line 328
    .line 329
    aput-object v0, p0, v1

    .line 330
    .line 331
    new-instance v0, Landroid/util/Pair;

    .line 332
    .line 333
    const-string v1, "magnesium"

    .line 334
    .line 335
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 336
    .line 337
    .line 338
    const/16 v1, 0x1e

    .line 339
    .line 340
    aput-object v0, p0, v1

    .line 341
    .line 342
    new-instance v0, Landroid/util/Pair;

    .line 343
    .line 344
    const-string v1, "total_carbohydrate"

    .line 345
    .line 346
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 347
    .line 348
    .line 349
    const/16 v1, 0x1f

    .line 350
    .line 351
    aput-object v0, p0, v1

    .line 352
    .line 353
    new-instance v0, Landroid/util/Pair;

    .line 354
    .line 355
    const-string v1, "vitamin_k"

    .line 356
    .line 357
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 358
    .line 359
    .line 360
    const/16 v1, 0x20

    .line 361
    .line 362
    aput-object v0, p0, v1

    .line 363
    .line 364
    new-instance v0, Landroid/util/Pair;

    .line 365
    .line 366
    const-string v1, "polyunsaturated_fat"

    .line 367
    .line 368
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 369
    .line 370
    .line 371
    const/16 v1, 0x21

    .line 372
    .line 373
    aput-object v0, p0, v1

    .line 374
    .line 375
    new-instance v0, Landroid/util/Pair;

    .line 376
    .line 377
    const-string v1, "saturated_fat"

    .line 378
    .line 379
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 380
    .line 381
    .line 382
    const/16 v1, 0x22

    .line 383
    .line 384
    aput-object v0, p0, v1

    .line 385
    .line 386
    new-instance v0, Landroid/util/Pair;

    .line 387
    .line 388
    const-string v1, "sodium"

    .line 389
    .line 390
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 391
    .line 392
    .line 393
    const/16 v1, 0x23

    .line 394
    .line 395
    aput-object v0, p0, v1

    .line 396
    .line 397
    new-instance v0, Landroid/util/Pair;

    .line 398
    .line 399
    const-string v1, "folate"

    .line 400
    .line 401
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 402
    .line 403
    .line 404
    const/16 v1, 0x24

    .line 405
    .line 406
    aput-object v0, p0, v1

    .line 407
    .line 408
    new-instance v0, Landroid/util/Pair;

    .line 409
    .line 410
    const-string v1, "monounsaturated_fat"

    .line 411
    .line 412
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 413
    .line 414
    .line 415
    const/16 v1, 0x25

    .line 416
    .line 417
    aput-object v0, p0, v1

    .line 418
    .line 419
    new-instance v0, Landroid/util/Pair;

    .line 420
    .line 421
    const-string v1, "pantothenic_acid"

    .line 422
    .line 423
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 424
    .line 425
    .line 426
    const/16 v1, 0x26

    .line 427
    .line 428
    aput-object v0, p0, v1

    .line 429
    .line 430
    new-instance v0, Landroid/util/Pair;

    .line 431
    .line 432
    const-string v1, "meal_name"

    .line 433
    .line 434
    const-string v3, "TEXT"

    .line 435
    .line 436
    invoke-direct {v0, v1, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 437
    .line 438
    .line 439
    const/16 v1, 0x27

    .line 440
    .line 441
    aput-object v0, p0, v1

    .line 442
    .line 443
    new-instance v0, Landroid/util/Pair;

    .line 444
    .line 445
    const-string v1, "iron"

    .line 446
    .line 447
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 448
    .line 449
    .line 450
    const/16 v1, 0x28

    .line 451
    .line 452
    aput-object v0, p0, v1

    .line 453
    .line 454
    new-instance v0, Landroid/util/Pair;

    .line 455
    .line 456
    const-string v1, "vitamin_a"

    .line 457
    .line 458
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 459
    .line 460
    .line 461
    const/16 v1, 0x29

    .line 462
    .line 463
    aput-object v0, p0, v1

    .line 464
    .line 465
    new-instance v0, Landroid/util/Pair;

    .line 466
    .line 467
    const-string v1, "folic_acid"

    .line 468
    .line 469
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 470
    .line 471
    .line 472
    const/16 v1, 0x2a

    .line 473
    .line 474
    aput-object v0, p0, v1

    .line 475
    .line 476
    new-instance v0, Landroid/util/Pair;

    .line 477
    .line 478
    const-string v1, "sugar"

    .line 479
    .line 480
    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 481
    .line 482
    .line 483
    const/16 v1, 0x2b

    .line 484
    .line 485
    aput-object v0, p0, v1

    .line 486
    .line 487
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 488
    .line 489
    .line 490
    move-result-object p0

    .line 491
    return-object p0
.end method

.method public final getMainTableName()Ljava/lang/String;
    .registers 1

    .line 1
    const-string p0, "nutrition_record_table"

    .line 2
    .line 3
    return-object p0
.end method

.method public final getNoPriorityAggregateResult(Landroid/database/Cursor;Landroid/health/connect/datatypes/AggregationType;Ljava/util/Set;)Landroid/health/connect/AggregateResult;
    .registers 6

    .line 1
    invoke-virtual {p2}, Landroid/health/connect/datatypes/AggregationType;->getAggregationTypeIdentifier()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    const/16 v0, 0x4a

    .line 6
    .line 7
    if-eq p2, v0, :cond_1f0

    .line 8
    .line 9
    packed-switch p2, :pswitch_data_208

    .line 10
    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return-object p0

    .line 14
    :pswitch_d
    const-string p2, "zinc"

    .line 15
    .line 16
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 21
    .line 22
    .line 23
    move-result-wide v0

    .line 24
    goto/16 :goto_1fa

    .line 25
    .line 26
    :pswitch_19
    const-string p2, "vitamin_k"

    .line 27
    .line 28
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    move-result p2

    .line 32
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 33
    .line 34
    .line 35
    move-result-wide v0

    .line 36
    goto/16 :goto_1fa

    .line 37
    .line 38
    :pswitch_25
    const-string p2, "vitamin_e"

    .line 39
    .line 40
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result p2

    .line 44
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 45
    .line 46
    .line 47
    move-result-wide v0

    .line 48
    goto/16 :goto_1fa

    .line 49
    .line 50
    :pswitch_31
    const-string p2, "vitamin_d"

    .line 51
    .line 52
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 53
    .line 54
    .line 55
    move-result p2

    .line 56
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 57
    .line 58
    .line 59
    move-result-wide v0

    .line 60
    goto/16 :goto_1fa

    .line 61
    .line 62
    :pswitch_3d
    const-string p2, "vitamin_c"

    .line 63
    .line 64
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    move-result p2

    .line 68
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 69
    .line 70
    .line 71
    move-result-wide v0

    .line 72
    goto/16 :goto_1fa

    .line 73
    .line 74
    :pswitch_49
    const-string p2, "vitamin_b6"

    .line 75
    .line 76
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    move-result p2

    .line 80
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 81
    .line 82
    .line 83
    move-result-wide v0

    .line 84
    goto/16 :goto_1fa

    .line 85
    .line 86
    :pswitch_55
    const-string p2, "vitamin_b12"

    .line 87
    .line 88
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    move-result p2

    .line 92
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 93
    .line 94
    .line 95
    move-result-wide v0

    .line 96
    goto/16 :goto_1fa

    .line 97
    .line 98
    :pswitch_61
    const-string p2, "vitamin_a"

    .line 99
    .line 100
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    move-result p2

    .line 104
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 105
    .line 106
    .line 107
    move-result-wide v0

    .line 108
    goto/16 :goto_1fa

    .line 109
    .line 110
    :pswitch_6d
    const-string p2, "unsaturated_fat"

    .line 111
    .line 112
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    move-result p2

    .line 116
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 117
    .line 118
    .line 119
    move-result-wide v0

    .line 120
    goto/16 :goto_1fa

    .line 121
    .line 122
    :pswitch_79
    const-string p2, "total_fat"

    .line 123
    .line 124
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 125
    .line 126
    .line 127
    move-result p2

    .line 128
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 129
    .line 130
    .line 131
    move-result-wide v0

    .line 132
    goto/16 :goto_1fa

    .line 133
    .line 134
    :pswitch_85
    const-string p2, "total_carbohydrate"

    .line 135
    .line 136
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 137
    .line 138
    .line 139
    move-result p2

    .line 140
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 141
    .line 142
    .line 143
    move-result-wide v0

    .line 144
    goto/16 :goto_1fa

    .line 145
    .line 146
    :pswitch_91
    const-string p2, "thiamin"

    .line 147
    .line 148
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 149
    .line 150
    .line 151
    move-result p2

    .line 152
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 153
    .line 154
    .line 155
    move-result-wide v0

    .line 156
    goto/16 :goto_1fa

    .line 157
    .line 158
    :pswitch_9d
    const-string p2, "sugar"

    .line 159
    .line 160
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 161
    .line 162
    .line 163
    move-result p2

    .line 164
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 165
    .line 166
    .line 167
    move-result-wide v0

    .line 168
    goto/16 :goto_1fa

    .line 169
    .line 170
    :pswitch_a9
    const-string p2, "sodium"

    .line 171
    .line 172
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 173
    .line 174
    .line 175
    move-result p2

    .line 176
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 177
    .line 178
    .line 179
    move-result-wide v0

    .line 180
    goto/16 :goto_1fa

    .line 181
    .line 182
    :pswitch_b5
    const-string p2, "selenium"

    .line 183
    .line 184
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 185
    .line 186
    .line 187
    move-result p2

    .line 188
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 189
    .line 190
    .line 191
    move-result-wide v0

    .line 192
    goto/16 :goto_1fa

    .line 193
    .line 194
    :pswitch_c1
    const-string p2, "saturated_fat"

    .line 195
    .line 196
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 197
    .line 198
    .line 199
    move-result p2

    .line 200
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 201
    .line 202
    .line 203
    move-result-wide v0

    .line 204
    goto/16 :goto_1fa

    .line 205
    .line 206
    :pswitch_cd
    const-string p2, "riboflavin"

    .line 207
    .line 208
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 209
    .line 210
    .line 211
    move-result p2

    .line 212
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 213
    .line 214
    .line 215
    move-result-wide v0

    .line 216
    goto/16 :goto_1fa

    .line 217
    .line 218
    :pswitch_d9
    const-string p2, "protein"

    .line 219
    .line 220
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 221
    .line 222
    .line 223
    move-result p2

    .line 224
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 225
    .line 226
    .line 227
    move-result-wide v0

    .line 228
    goto/16 :goto_1fa

    .line 229
    .line 230
    :pswitch_e5
    const-string p2, "potassium"

    .line 231
    .line 232
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 233
    .line 234
    .line 235
    move-result p2

    .line 236
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 237
    .line 238
    .line 239
    move-result-wide v0

    .line 240
    goto/16 :goto_1fa

    .line 241
    .line 242
    :pswitch_f1
    const-string p2, "polyunsaturated_fat"

    .line 243
    .line 244
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 245
    .line 246
    .line 247
    move-result p2

    .line 248
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 249
    .line 250
    .line 251
    move-result-wide v0

    .line 252
    goto/16 :goto_1fa

    .line 253
    .line 254
    :pswitch_fd
    const-string p2, "phosphorus"

    .line 255
    .line 256
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 257
    .line 258
    .line 259
    move-result p2

    .line 260
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 261
    .line 262
    .line 263
    move-result-wide v0

    .line 264
    goto/16 :goto_1fa

    .line 265
    .line 266
    :pswitch_109
    const-string p2, "pantothenic_acid"

    .line 267
    .line 268
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 269
    .line 270
    .line 271
    move-result p2

    .line 272
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 273
    .line 274
    .line 275
    move-result-wide v0

    .line 276
    goto/16 :goto_1fa

    .line 277
    .line 278
    :pswitch_115
    const-string p2, "niacin"

    .line 279
    .line 280
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 281
    .line 282
    .line 283
    move-result p2

    .line 284
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 285
    .line 286
    .line 287
    move-result-wide v0

    .line 288
    goto/16 :goto_1fa

    .line 289
    .line 290
    :pswitch_121
    const-string p2, "monounsaturated_fat"

    .line 291
    .line 292
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 293
    .line 294
    .line 295
    move-result p2

    .line 296
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 297
    .line 298
    .line 299
    move-result-wide v0

    .line 300
    goto/16 :goto_1fa

    .line 301
    .line 302
    :pswitch_12d
    const-string p2, "molybdenum"

    .line 303
    .line 304
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 305
    .line 306
    .line 307
    move-result p2

    .line 308
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 309
    .line 310
    .line 311
    move-result-wide v0

    .line 312
    goto/16 :goto_1fa

    .line 313
    .line 314
    :pswitch_139
    const-string p2, "manganese"

    .line 315
    .line 316
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 317
    .line 318
    .line 319
    move-result p2

    .line 320
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 321
    .line 322
    .line 323
    move-result-wide v0

    .line 324
    goto/16 :goto_1fa

    .line 325
    .line 326
    :pswitch_145
    const-string p2, "magnesium"

    .line 327
    .line 328
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 329
    .line 330
    .line 331
    move-result p2

    .line 332
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 333
    .line 334
    .line 335
    move-result-wide v0

    .line 336
    goto/16 :goto_1fa

    .line 337
    .line 338
    :pswitch_151
    const-string p2, "iron"

    .line 339
    .line 340
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 341
    .line 342
    .line 343
    move-result p2

    .line 344
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 345
    .line 346
    .line 347
    move-result-wide v0

    .line 348
    goto/16 :goto_1fa

    .line 349
    .line 350
    :pswitch_15d
    const-string p2, "iodine"

    .line 351
    .line 352
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 353
    .line 354
    .line 355
    move-result p2

    .line 356
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 357
    .line 358
    .line 359
    move-result-wide v0

    .line 360
    goto/16 :goto_1fa

    .line 361
    .line 362
    :pswitch_169
    const-string p2, "folic_acid"

    .line 363
    .line 364
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 365
    .line 366
    .line 367
    move-result p2

    .line 368
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 369
    .line 370
    .line 371
    move-result-wide v0

    .line 372
    goto/16 :goto_1fa

    .line 373
    .line 374
    :pswitch_175
    const-string p2, "folate"

    .line 375
    .line 376
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 377
    .line 378
    .line 379
    move-result p2

    .line 380
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 381
    .line 382
    .line 383
    move-result-wide v0

    .line 384
    goto/16 :goto_1fa

    .line 385
    .line 386
    :pswitch_181
    const-string p2, "energy_from_fat"

    .line 387
    .line 388
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 389
    .line 390
    .line 391
    move-result p2

    .line 392
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 393
    .line 394
    .line 395
    move-result-wide v0

    .line 396
    goto/16 :goto_1fa

    .line 397
    .line 398
    :pswitch_18d
    const-string p2, "energy"

    .line 399
    .line 400
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 401
    .line 402
    .line 403
    move-result p2

    .line 404
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 405
    .line 406
    .line 407
    move-result-wide v0

    .line 408
    goto :goto_1fa

    .line 409
    :pswitch_198
    const-string p2, "dietary_fiber"

    .line 410
    .line 411
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 412
    .line 413
    .line 414
    move-result p2

    .line 415
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 416
    .line 417
    .line 418
    move-result-wide v0

    .line 419
    goto :goto_1fa

    .line 420
    :pswitch_1a3
    const-string p2, "copper"

    .line 421
    .line 422
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 423
    .line 424
    .line 425
    move-result p2

    .line 426
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 427
    .line 428
    .line 429
    move-result-wide v0

    .line 430
    goto :goto_1fa

    .line 431
    :pswitch_1ae
    const-string p2, "chromium"

    .line 432
    .line 433
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 434
    .line 435
    .line 436
    move-result p2

    .line 437
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 438
    .line 439
    .line 440
    move-result-wide v0

    .line 441
    goto :goto_1fa

    .line 442
    :pswitch_1b9
    const-string p2, "cholesterol"

    .line 443
    .line 444
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 445
    .line 446
    .line 447
    move-result p2

    .line 448
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 449
    .line 450
    .line 451
    move-result-wide v0

    .line 452
    goto :goto_1fa

    .line 453
    :pswitch_1c4
    const-string p2, "chloride"

    .line 454
    .line 455
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 456
    .line 457
    .line 458
    move-result p2

    .line 459
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 460
    .line 461
    .line 462
    move-result-wide v0

    .line 463
    goto :goto_1fa

    .line 464
    :pswitch_1cf
    const-string p2, "calcium"

    .line 465
    .line 466
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 467
    .line 468
    .line 469
    move-result p2

    .line 470
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 471
    .line 472
    .line 473
    move-result-wide v0

    .line 474
    goto :goto_1fa

    .line 475
    :pswitch_1da
    const-string p2, "caffeine"

    .line 476
    .line 477
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 478
    .line 479
    .line 480
    move-result p2

    .line 481
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 482
    .line 483
    .line 484
    move-result-wide v0

    .line 485
    goto :goto_1fa

    .line 486
    :pswitch_1e5
    const-string p2, "biotin"

    .line 487
    .line 488
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 489
    .line 490
    .line 491
    move-result p2

    .line 492
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 493
    .line 494
    .line 495
    move-result-wide v0

    .line 496
    goto :goto_1fa

    .line 497
    :cond_1f0
    const-string p2, "trans_fat"

    .line 498
    .line 499
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    .line 500
    .line 501
    .line 502
    move-result p2

    .line 503
    invoke-interface {p1, p2}, Landroid/database/Cursor;->getDouble(I)D

    .line 504
    .line 505
    .line 506
    move-result-wide v0

    .line 507
    :goto_1fa
    new-instance p2, Landroid/health/connect/AggregateResult;

    .line 508
    .line 509
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 510
    .line 511
    .line 512
    move-result-object v0

    .line 513
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/fitness/recordhelpers/IntervalRecordHelper;->getZoneOffset(Landroid/database/Cursor;)Ljava/time/ZoneOffset;

    .line 514
    .line 515
    .line 516
    move-result-object p0

    .line 517
    invoke-direct {p2, v0, p0, p3}, Landroid/health/connect/AggregateResult;-><init>(Ljava/lang/Object;Ljava/time/ZoneOffset;Ljava/util/Set;)V

    .line 518
    .line 519
    .line 520
    return-object p2

    .line 521
    :pswitch_data_208
    .packed-switch 0xd
        :pswitch_1e5
        :pswitch_1da
        :pswitch_1cf
        :pswitch_1c4
        :pswitch_1b9
        :pswitch_1ae
        :pswitch_1a3
        :pswitch_198
        :pswitch_18d
        :pswitch_181
        :pswitch_175
        :pswitch_169
        :pswitch_15d
        :pswitch_151
        :pswitch_145
        :pswitch_139
        :pswitch_12d
        :pswitch_121
        :pswitch_115
        :pswitch_109
        :pswitch_fd
        :pswitch_f1
        :pswitch_e5
        :pswitch_d9
        :pswitch_cd
        :pswitch_c1
        :pswitch_b5
        :pswitch_a9
        :pswitch_9d
        :pswitch_91
        :pswitch_85
        :pswitch_79
        :pswitch_6d
        :pswitch_61
        :pswitch_55
        :pswitch_49
        :pswitch_3d
        :pswitch_31
        :pswitch_25
        :pswitch_19
        :pswitch_d
    .end packed-switch
.end method

.method public final populateSpecificContentValues(Landroid/content/ContentValues;Landroid/health/connect/internal/datatypes/IntervalRecordInternal;)V
    .registers 4

    .line 1
    check-cast p2, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 2
    .line 3
    const-string p0, "unsaturated_fat"

    .line 4
    .line 5
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getUnsaturatedFat()Ljava/lang/Double;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 10
    .line 11
    .line 12
    const-string p0, "potassium"

    .line 13
    .line 14
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPotassium()Ljava/lang/Double;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 19
    .line 20
    .line 21
    const-string p0, "thiamin"

    .line 22
    .line 23
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getThiamin()Ljava/lang/Double;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealType()I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    const-string v0, "meal_type"

    .line 39
    .line 40
    invoke-virtual {p1, v0, p0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 41
    .line 42
    .line 43
    const-string p0, "trans_fat"

    .line 44
    .line 45
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTransFat()Ljava/lang/Double;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 50
    .line 51
    .line 52
    const-string p0, "manganese"

    .line 53
    .line 54
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getManganese()Ljava/lang/Double;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 59
    .line 60
    .line 61
    const-string p0, "energy_from_fat"

    .line 62
    .line 63
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergyFromFat()Ljava/lang/Double;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 68
    .line 69
    .line 70
    const-string p0, "caffeine"

    .line 71
    .line 72
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCaffeine()Ljava/lang/Double;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 77
    .line 78
    .line 79
    const-string p0, "dietary_fiber"

    .line 80
    .line 81
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getDietaryFiber()Ljava/lang/Double;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 86
    .line 87
    .line 88
    const-string p0, "selenium"

    .line 89
    .line 90
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSelenium()Ljava/lang/Double;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 95
    .line 96
    .line 97
    const-string p0, "vitamin_b6"

    .line 98
    .line 99
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB6()Ljava/lang/Double;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 104
    .line 105
    .line 106
    const-string p0, "protein"

    .line 107
    .line 108
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getProtein()Ljava/lang/Double;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 113
    .line 114
    .line 115
    const-string p0, "chloride"

    .line 116
    .line 117
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChloride()Ljava/lang/Double;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 122
    .line 123
    .line 124
    const-string p0, "cholesterol"

    .line 125
    .line 126
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCholesterol()Ljava/lang/Double;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 131
    .line 132
    .line 133
    const-string p0, "copper"

    .line 134
    .line 135
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCopper()Ljava/lang/Double;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 140
    .line 141
    .line 142
    const-string p0, "iodine"

    .line 143
    .line 144
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIodine()Ljava/lang/Double;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 149
    .line 150
    .line 151
    const-string p0, "vitamin_b12"

    .line 152
    .line 153
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminB12()Ljava/lang/Double;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 158
    .line 159
    .line 160
    const-string p0, "zinc"

    .line 161
    .line 162
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getZinc()Ljava/lang/Double;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 167
    .line 168
    .line 169
    const-string p0, "riboflavin"

    .line 170
    .line 171
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getRiboflavin()Ljava/lang/Double;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 176
    .line 177
    .line 178
    const-string p0, "energy"

    .line 179
    .line 180
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getEnergy()Ljava/lang/Double;

    .line 181
    .line 182
    .line 183
    move-result-object v0

    .line 184
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 185
    .line 186
    .line 187
    const-string p0, "molybdenum"

    .line 188
    .line 189
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMolybdenum()Ljava/lang/Double;

    .line 190
    .line 191
    .line 192
    move-result-object v0

    .line 193
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 194
    .line 195
    .line 196
    const-string p0, "phosphorus"

    .line 197
    .line 198
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPhosphorus()Ljava/lang/Double;

    .line 199
    .line 200
    .line 201
    move-result-object v0

    .line 202
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 203
    .line 204
    .line 205
    const-string p0, "chromium"

    .line 206
    .line 207
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getChromium()Ljava/lang/Double;

    .line 208
    .line 209
    .line 210
    move-result-object v0

    .line 211
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 212
    .line 213
    .line 214
    const-string p0, "total_fat"

    .line 215
    .line 216
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalFat()Ljava/lang/Double;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 221
    .line 222
    .line 223
    const-string p0, "calcium"

    .line 224
    .line 225
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getCalcium()Ljava/lang/Double;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 230
    .line 231
    .line 232
    const-string p0, "vitamin_c"

    .line 233
    .line 234
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminC()Ljava/lang/Double;

    .line 235
    .line 236
    .line 237
    move-result-object v0

    .line 238
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 239
    .line 240
    .line 241
    const-string p0, "vitamin_e"

    .line 242
    .line 243
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminE()Ljava/lang/Double;

    .line 244
    .line 245
    .line 246
    move-result-object v0

    .line 247
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 248
    .line 249
    .line 250
    const-string p0, "biotin"

    .line 251
    .line 252
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getBiotin()Ljava/lang/Double;

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 257
    .line 258
    .line 259
    const-string p0, "vitamin_d"

    .line 260
    .line 261
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminD()Ljava/lang/Double;

    .line 262
    .line 263
    .line 264
    move-result-object v0

    .line 265
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 266
    .line 267
    .line 268
    const-string p0, "niacin"

    .line 269
    .line 270
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getNiacin()Ljava/lang/Double;

    .line 271
    .line 272
    .line 273
    move-result-object v0

    .line 274
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 275
    .line 276
    .line 277
    const-string p0, "magnesium"

    .line 278
    .line 279
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMagnesium()Ljava/lang/Double;

    .line 280
    .line 281
    .line 282
    move-result-object v0

    .line 283
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 284
    .line 285
    .line 286
    const-string p0, "total_carbohydrate"

    .line 287
    .line 288
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getTotalCarbohydrate()Ljava/lang/Double;

    .line 289
    .line 290
    .line 291
    move-result-object v0

    .line 292
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 293
    .line 294
    .line 295
    const-string p0, "vitamin_k"

    .line 296
    .line 297
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminK()Ljava/lang/Double;

    .line 298
    .line 299
    .line 300
    move-result-object v0

    .line 301
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 302
    .line 303
    .line 304
    const-string p0, "polyunsaturated_fat"

    .line 305
    .line 306
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPolyunsaturatedFat()Ljava/lang/Double;

    .line 307
    .line 308
    .line 309
    move-result-object v0

    .line 310
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 311
    .line 312
    .line 313
    const-string p0, "saturated_fat"

    .line 314
    .line 315
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSaturatedFat()Ljava/lang/Double;

    .line 316
    .line 317
    .line 318
    move-result-object v0

    .line 319
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 320
    .line 321
    .line 322
    const-string p0, "sodium"

    .line 323
    .line 324
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSodium()Ljava/lang/Double;

    .line 325
    .line 326
    .line 327
    move-result-object v0

    .line 328
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 329
    .line 330
    .line 331
    const-string p0, "folate"

    .line 332
    .line 333
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolate()Ljava/lang/Double;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 338
    .line 339
    .line 340
    const-string p0, "monounsaturated_fat"

    .line 341
    .line 342
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMonounsaturatedFat()Ljava/lang/Double;

    .line 343
    .line 344
    .line 345
    move-result-object v0

    .line 346
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 347
    .line 348
    .line 349
    const-string p0, "pantothenic_acid"

    .line 350
    .line 351
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getPantothenicAcid()Ljava/lang/Double;

    .line 352
    .line 353
    .line 354
    move-result-object v0

    .line 355
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 356
    .line 357
    .line 358
    const-string p0, "meal_name"

    .line 359
    .line 360
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getMealName()Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v0

    .line 364
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    .line 366
    .line 367
    const-string p0, "iron"

    .line 368
    .line 369
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getIron()Ljava/lang/Double;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 374
    .line 375
    .line 376
    const-string p0, "vitamin_a"

    .line 377
    .line 378
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getVitaminA()Ljava/lang/Double;

    .line 379
    .line 380
    .line 381
    move-result-object v0

    .line 382
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 383
    .line 384
    .line 385
    const-string p0, "folic_acid"

    .line 386
    .line 387
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getFolicAcid()Ljava/lang/Double;

    .line 388
    .line 389
    .line 390
    move-result-object v0

    .line 391
    invoke-virtual {p1, p0, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 392
    .line 393
    .line 394
    const-string p0, "sugar"

    .line 395
    .line 396
    invoke-virtual {p2}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->getSugar()Ljava/lang/Double;

    .line 397
    .line 398
    .line 399
    move-result-object p2

    .line 400
    invoke-virtual {p1, p0, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 401
    .line 402
    .line 403
    return-void
.end method

.method public final populateSpecificRecordValue(Landroid/database/Cursor;)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;
    .registers 4

    .line 1
    new-instance p0, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const-string v1, "unsaturated_fat"

    .line 13
    .line 14
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 15
    .line 16
    .line 17
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 18
    .line 19
    const/4 v1, 0x2

    .line 20
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    const-string v1, "potassium"

    .line 24
    .line 25
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 26
    .line 27
    .line 28
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 29
    .line 30
    const/16 v1, 0xe

    .line 31
    .line 32
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 33
    .line 34
    .line 35
    const-string v1, "thiamin"

    .line 36
    .line 37
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 38
    .line 39
    .line 40
    const-string v0, "meal_type"

    .line 41
    .line 42
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getInt(I)I

    .line 47
    .line 48
    .line 49
    move-result v0

    .line 50
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMealType(I)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 51
    .line 52
    .line 53
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 54
    .line 55
    const/16 v1, 0x1a

    .line 56
    .line 57
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 58
    .line 59
    .line 60
    const-string v1, "trans_fat"

    .line 61
    .line 62
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 63
    .line 64
    .line 65
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 66
    .line 67
    const/16 v1, 0x1d

    .line 68
    .line 69
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 70
    .line 71
    .line 72
    const-string v1, "manganese"

    .line 73
    .line 74
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 75
    .line 76
    .line 77
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 78
    .line 79
    const/4 v1, 0x1

    .line 80
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 81
    .line 82
    .line 83
    const-string v1, "energy_from_fat"

    .line 84
    .line 85
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 86
    .line 87
    .line 88
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 89
    .line 90
    const/4 v1, 0x2

    .line 91
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 92
    .line 93
    .line 94
    const-string v1, "caffeine"

    .line 95
    .line 96
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 97
    .line 98
    .line 99
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 100
    .line 101
    const/4 v1, 0x3

    .line 102
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 103
    .line 104
    .line 105
    const-string v1, "dietary_fiber"

    .line 106
    .line 107
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 108
    .line 109
    .line 110
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 111
    .line 112
    const/4 v1, 0x4

    .line 113
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 114
    .line 115
    .line 116
    const-string v1, "selenium"

    .line 117
    .line 118
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 119
    .line 120
    .line 121
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 122
    .line 123
    const/4 v1, 0x5

    .line 124
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 125
    .line 126
    .line 127
    const-string v1, "vitamin_b6"

    .line 128
    .line 129
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 130
    .line 131
    .line 132
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 133
    .line 134
    const/16 v1, 0xb

    .line 135
    .line 136
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 137
    .line 138
    .line 139
    const-string v1, "protein"

    .line 140
    .line 141
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 142
    .line 143
    .line 144
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 145
    .line 146
    const/16 v1, 0x16

    .line 147
    .line 148
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 149
    .line 150
    .line 151
    const-string v1, "chloride"

    .line 152
    .line 153
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 154
    .line 155
    .line 156
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 157
    .line 158
    const/4 v1, 0x0

    .line 159
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 160
    .line 161
    .line 162
    const-string v1, "cholesterol"

    .line 163
    .line 164
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 165
    .line 166
    .line 167
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 168
    .line 169
    const/4 v1, 0x6

    .line 170
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 171
    .line 172
    .line 173
    const-string v1, "copper"

    .line 174
    .line 175
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 176
    .line 177
    .line 178
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 179
    .line 180
    const/4 v1, 0x7

    .line 181
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 182
    .line 183
    .line 184
    const-string v1, "iodine"

    .line 185
    .line 186
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 187
    .line 188
    .line 189
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 190
    .line 191
    const/16 v1, 0x8

    .line 192
    .line 193
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 194
    .line 195
    .line 196
    const-string v1, "vitamin_b12"

    .line 197
    .line 198
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 199
    .line 200
    .line 201
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 202
    .line 203
    const/16 v1, 0x9

    .line 204
    .line 205
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 206
    .line 207
    .line 208
    const-string v1, "zinc"

    .line 209
    .line 210
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 211
    .line 212
    .line 213
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 214
    .line 215
    const/16 v1, 0xa

    .line 216
    .line 217
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 218
    .line 219
    .line 220
    const-string v1, "riboflavin"

    .line 221
    .line 222
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 223
    .line 224
    .line 225
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;

    .line 226
    .line 227
    const/16 v1, 0xb

    .line 228
    .line 229
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda3;-><init>(I)V

    .line 230
    .line 231
    .line 232
    const-string v1, "energy"

    .line 233
    .line 234
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 235
    .line 236
    .line 237
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 238
    .line 239
    const/4 v1, 0x1

    .line 240
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 241
    .line 242
    .line 243
    const-string v1, "molybdenum"

    .line 244
    .line 245
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 246
    .line 247
    .line 248
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 249
    .line 250
    const/4 v1, 0x3

    .line 251
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 252
    .line 253
    .line 254
    const-string v1, "phosphorus"

    .line 255
    .line 256
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 257
    .line 258
    .line 259
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 260
    .line 261
    const/4 v1, 0x4

    .line 262
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 263
    .line 264
    .line 265
    const-string v1, "chromium"

    .line 266
    .line 267
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 268
    .line 269
    .line 270
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 271
    .line 272
    const/4 v1, 0x5

    .line 273
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 274
    .line 275
    .line 276
    const-string v1, "total_fat"

    .line 277
    .line 278
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 279
    .line 280
    .line 281
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 282
    .line 283
    const/4 v1, 0x6

    .line 284
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 285
    .line 286
    .line 287
    const-string v1, "calcium"

    .line 288
    .line 289
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 290
    .line 291
    .line 292
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 293
    .line 294
    const/4 v1, 0x7

    .line 295
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 296
    .line 297
    .line 298
    const-string v1, "vitamin_c"

    .line 299
    .line 300
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 301
    .line 302
    .line 303
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 304
    .line 305
    const/16 v1, 0x8

    .line 306
    .line 307
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 308
    .line 309
    .line 310
    const-string v1, "vitamin_e"

    .line 311
    .line 312
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 313
    .line 314
    .line 315
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 316
    .line 317
    const/16 v1, 0x9

    .line 318
    .line 319
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 320
    .line 321
    .line 322
    const-string v1, "biotin"

    .line 323
    .line 324
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 325
    .line 326
    .line 327
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 328
    .line 329
    const/16 v1, 0xa

    .line 330
    .line 331
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 332
    .line 333
    .line 334
    const-string v1, "vitamin_d"

    .line 335
    .line 336
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 337
    .line 338
    .line 339
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 340
    .line 341
    const/16 v1, 0xc

    .line 342
    .line 343
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 344
    .line 345
    .line 346
    const-string v1, "niacin"

    .line 347
    .line 348
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 349
    .line 350
    .line 351
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 352
    .line 353
    const/16 v1, 0xd

    .line 354
    .line 355
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 356
    .line 357
    .line 358
    const-string v1, "magnesium"

    .line 359
    .line 360
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 361
    .line 362
    .line 363
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 364
    .line 365
    const/16 v1, 0xf

    .line 366
    .line 367
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 368
    .line 369
    .line 370
    const-string v1, "total_carbohydrate"

    .line 371
    .line 372
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 373
    .line 374
    .line 375
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 376
    .line 377
    const/16 v1, 0x10

    .line 378
    .line 379
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 380
    .line 381
    .line 382
    const-string v1, "vitamin_k"

    .line 383
    .line 384
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 385
    .line 386
    .line 387
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 388
    .line 389
    const/16 v1, 0x11

    .line 390
    .line 391
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 392
    .line 393
    .line 394
    const-string v1, "polyunsaturated_fat"

    .line 395
    .line 396
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 397
    .line 398
    .line 399
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 400
    .line 401
    const/16 v1, 0x12

    .line 402
    .line 403
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 404
    .line 405
    .line 406
    const-string v1, "saturated_fat"

    .line 407
    .line 408
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 409
    .line 410
    .line 411
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 412
    .line 413
    const/16 v1, 0x13

    .line 414
    .line 415
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 416
    .line 417
    .line 418
    const-string v1, "sodium"

    .line 419
    .line 420
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 421
    .line 422
    .line 423
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 424
    .line 425
    const/16 v1, 0x14

    .line 426
    .line 427
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 428
    .line 429
    .line 430
    const-string v1, "folate"

    .line 431
    .line 432
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 433
    .line 434
    .line 435
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 436
    .line 437
    const/16 v1, 0x15

    .line 438
    .line 439
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 440
    .line 441
    .line 442
    const-string v1, "monounsaturated_fat"

    .line 443
    .line 444
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 445
    .line 446
    .line 447
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 448
    .line 449
    const/16 v1, 0x17

    .line 450
    .line 451
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 452
    .line 453
    .line 454
    const-string v1, "pantothenic_acid"

    .line 455
    .line 456
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 457
    .line 458
    .line 459
    const-string v0, "meal_name"

    .line 460
    .line 461
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    .line 462
    .line 463
    .line 464
    move-result v0

    .line 465
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 466
    .line 467
    .line 468
    move-result-object v0

    .line 469
    invoke-virtual {p0, v0}, Landroid/health/connect/internal/datatypes/NutritionRecordInternal;->setMealName(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/NutritionRecordInternal;

    .line 470
    .line 471
    .line 472
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 473
    .line 474
    const/16 v1, 0x18

    .line 475
    .line 476
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 477
    .line 478
    .line 479
    const-string v1, "iron"

    .line 480
    .line 481
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 482
    .line 483
    .line 484
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 485
    .line 486
    const/16 v1, 0x19

    .line 487
    .line 488
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 489
    .line 490
    .line 491
    const-string v1, "vitamin_a"

    .line 492
    .line 493
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 494
    .line 495
    .line 496
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 497
    .line 498
    const/16 v1, 0x1b

    .line 499
    .line 500
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 501
    .line 502
    .line 503
    const-string v1, "folic_acid"

    .line 504
    .line 505
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 506
    .line 507
    .line 508
    new-instance v0, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;

    .line 509
    .line 510
    const/16 v1, 0x1c

    .line 511
    .line 512
    invoke-direct {v0, v1}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper$$ExternalSyntheticLambda0;-><init>(I)V

    .line 513
    .line 514
    .line 515
    const-string v1, "sugar"

    .line 516
    .line 517
    invoke-static {p0, p1, v1, v0}, Lcom/android/server/healthconnect/fitness/recordhelpers/NutritionRecordHelper;->setIfNonNull(Landroid/health/connect/internal/datatypes/NutritionRecordInternal;Landroid/database/Cursor;Ljava/lang/String;Ljava/util/function/BiConsumer;)V

    .line 518
    .line 519
    .line 520
    return-object p0
.end method
