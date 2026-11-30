.class public abstract Lcom/android/server/appsearch/contactsindexer/CountryCodeUtils;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# static fields
.field public static final COUNTRY_DIALING_CODE:Ljava/util/Set;

.field public static final COUNTRY_TO_REGIONAL_CODE:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    const/16 v1, 0x11e

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Ljava/util/ArrayList;

    .line 9
    .line 10
    const/16 v2, 0x19

    .line 11
    .line 12
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 13
    .line 14
    .line 15
    const-string v2, "US"

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    const-string v2, "AG"

    .line 21
    .line 22
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    const-string v2, "AI"

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    const-string v2, "AS"

    .line 31
    .line 32
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    const-string v2, "BB"

    .line 36
    .line 37
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    const-string v2, "BM"

    .line 41
    .line 42
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    const-string v2, "BS"

    .line 46
    .line 47
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    const-string v2, "CA"

    .line 51
    .line 52
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    const-string v2, "DM"

    .line 56
    .line 57
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    const-string v2, "DO"

    .line 61
    .line 62
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    const-string v2, "GD"

    .line 66
    .line 67
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    const-string v2, "GU"

    .line 71
    .line 72
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    const-string v2, "JM"

    .line 76
    .line 77
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    const-string v2, "KN"

    .line 81
    .line 82
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    const-string v2, "KY"

    .line 86
    .line 87
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    const-string v2, "LC"

    .line 91
    .line 92
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    const-string v2, "MP"

    .line 96
    .line 97
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    const-string v2, "MS"

    .line 101
    .line 102
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    const-string v2, "PR"

    .line 106
    .line 107
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    const-string v2, "SX"

    .line 111
    .line 112
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    const-string v2, "TC"

    .line 116
    .line 117
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    const-string v2, "TT"

    .line 121
    .line 122
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    const-string v2, "VC"

    .line 126
    .line 127
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    const-string v2, "VG"

    .line 131
    .line 132
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    const-string v2, "VI"

    .line 136
    .line 137
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    const/4 v2, 0x1

    .line 141
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    invoke-virtual {v0, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    new-instance v1, Ljava/util/ArrayList;

    .line 149
    .line 150
    const/4 v3, 0x2

    .line 151
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 152
    .line 153
    .line 154
    const-string v4, "RU"

    .line 155
    .line 156
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    const-string v4, "KZ"

    .line 160
    .line 161
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    const/4 v4, 0x7

    .line 165
    const-string v5, "EG"

    .line 166
    .line 167
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 168
    .line 169
    .line 170
    move-result-object v1

    .line 171
    const/16 v4, 0x14

    .line 172
    .line 173
    const-string v5, "ZA"

    .line 174
    .line 175
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 176
    .line 177
    .line 178
    move-result-object v1

    .line 179
    const/16 v4, 0x1b

    .line 180
    .line 181
    const-string v5, "GR"

    .line 182
    .line 183
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 184
    .line 185
    .line 186
    move-result-object v1

    .line 187
    const/16 v4, 0x1e

    .line 188
    .line 189
    const-string v5, "NL"

    .line 190
    .line 191
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 192
    .line 193
    .line 194
    move-result-object v1

    .line 195
    const/16 v4, 0x1f

    .line 196
    .line 197
    const-string v5, "BE"

    .line 198
    .line 199
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 200
    .line 201
    .line 202
    move-result-object v1

    .line 203
    const/16 v4, 0x20

    .line 204
    .line 205
    const-string v5, "FR"

    .line 206
    .line 207
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    const/16 v4, 0x21

    .line 212
    .line 213
    const-string v5, "ES"

    .line 214
    .line 215
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 216
    .line 217
    .line 218
    move-result-object v1

    .line 219
    const/16 v4, 0x22

    .line 220
    .line 221
    const-string v5, "HU"

    .line 222
    .line 223
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 224
    .line 225
    .line 226
    move-result-object v1

    .line 227
    const/16 v4, 0x24

    .line 228
    .line 229
    const-string v5, "IT"

    .line 230
    .line 231
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 232
    .line 233
    .line 234
    move-result-object v1

    .line 235
    const-string v4, "VA"

    .line 236
    .line 237
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    const/16 v4, 0x27

    .line 241
    .line 242
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 243
    .line 244
    .line 245
    move-result-object v4

    .line 246
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    new-instance v1, Ljava/util/ArrayList;

    .line 250
    .line 251
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 252
    .line 253
    .line 254
    const-string v4, "RO"

    .line 255
    .line 256
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 257
    .line 258
    .line 259
    const/16 v4, 0x28

    .line 260
    .line 261
    const-string v5, "CH"

    .line 262
    .line 263
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 264
    .line 265
    .line 266
    move-result-object v1

    .line 267
    const/16 v4, 0x29

    .line 268
    .line 269
    const-string v5, "AT"

    .line 270
    .line 271
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 272
    .line 273
    .line 274
    move-result-object v1

    .line 275
    const/4 v4, 0x4

    .line 276
    const-string v5, "GB"

    .line 277
    .line 278
    const/16 v6, 0x2b

    .line 279
    .line 280
    invoke-static {v6, v0, v1, v4, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 281
    .line 282
    .line 283
    move-result-object v1

    .line 284
    const-string v4, "GG"

    .line 285
    .line 286
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    const-string v4, "IM"

    .line 290
    .line 291
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 292
    .line 293
    .line 294
    const-string v4, "JE"

    .line 295
    .line 296
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 297
    .line 298
    .line 299
    const/16 v4, 0x2c

    .line 300
    .line 301
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 302
    .line 303
    .line 304
    move-result-object v4

    .line 305
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    new-instance v1, Ljava/util/ArrayList;

    .line 309
    .line 310
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 311
    .line 312
    .line 313
    const-string v4, "DK"

    .line 314
    .line 315
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    const/16 v4, 0x2d

    .line 319
    .line 320
    const-string v5, "SE"

    .line 321
    .line 322
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 323
    .line 324
    .line 325
    move-result-object v1

    .line 326
    const/16 v4, 0x2e

    .line 327
    .line 328
    const-string v5, "NO"

    .line 329
    .line 330
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 331
    .line 332
    .line 333
    move-result-object v1

    .line 334
    const-string v4, "SJ"

    .line 335
    .line 336
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    const/16 v4, 0x2f

    .line 340
    .line 341
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 342
    .line 343
    .line 344
    move-result-object v4

    .line 345
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    .line 347
    .line 348
    new-instance v1, Ljava/util/ArrayList;

    .line 349
    .line 350
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 351
    .line 352
    .line 353
    const-string v4, "PL"

    .line 354
    .line 355
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    const/16 v4, 0x30

    .line 359
    .line 360
    const-string v5, "DE"

    .line 361
    .line 362
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 363
    .line 364
    .line 365
    move-result-object v1

    .line 366
    const/16 v4, 0x31

    .line 367
    .line 368
    const-string v5, "PE"

    .line 369
    .line 370
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 371
    .line 372
    .line 373
    move-result-object v1

    .line 374
    const/16 v4, 0x33

    .line 375
    .line 376
    const-string v5, "MX"

    .line 377
    .line 378
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 379
    .line 380
    .line 381
    move-result-object v1

    .line 382
    const/16 v4, 0x34

    .line 383
    .line 384
    const-string v5, "CU"

    .line 385
    .line 386
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 387
    .line 388
    .line 389
    move-result-object v1

    .line 390
    const/16 v4, 0x35

    .line 391
    .line 392
    const-string v5, "AR"

    .line 393
    .line 394
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 395
    .line 396
    .line 397
    move-result-object v1

    .line 398
    const/16 v4, 0x36

    .line 399
    .line 400
    const-string v5, "BR"

    .line 401
    .line 402
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 403
    .line 404
    .line 405
    move-result-object v1

    .line 406
    const/16 v4, 0x37

    .line 407
    .line 408
    const-string v5, "CL"

    .line 409
    .line 410
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 411
    .line 412
    .line 413
    move-result-object v1

    .line 414
    const/16 v4, 0x38

    .line 415
    .line 416
    const-string v5, "CO"

    .line 417
    .line 418
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 419
    .line 420
    .line 421
    move-result-object v1

    .line 422
    const/16 v4, 0x39

    .line 423
    .line 424
    const-string v5, "VE"

    .line 425
    .line 426
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 427
    .line 428
    .line 429
    move-result-object v1

    .line 430
    const/16 v4, 0x3a

    .line 431
    .line 432
    const-string v5, "MY"

    .line 433
    .line 434
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 435
    .line 436
    .line 437
    move-result-object v1

    .line 438
    const-string v4, "AU"

    .line 439
    .line 440
    const/16 v5, 0x3c

    .line 441
    .line 442
    const/4 v6, 0x3

    .line 443
    invoke-static {v5, v0, v1, v6, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 444
    .line 445
    .line 446
    move-result-object v1

    .line 447
    const-string v4, "CC"

    .line 448
    .line 449
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 450
    .line 451
    .line 452
    const-string v4, "CX"

    .line 453
    .line 454
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 455
    .line 456
    .line 457
    const/16 v4, 0x3d

    .line 458
    .line 459
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 460
    .line 461
    .line 462
    move-result-object v4

    .line 463
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    .line 465
    .line 466
    new-instance v1, Ljava/util/ArrayList;

    .line 467
    .line 468
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 469
    .line 470
    .line 471
    const-string v4, "ID"

    .line 472
    .line 473
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 474
    .line 475
    .line 476
    const/16 v4, 0x3e

    .line 477
    .line 478
    const-string v5, "PH"

    .line 479
    .line 480
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 481
    .line 482
    .line 483
    move-result-object v1

    .line 484
    const/16 v4, 0x3f

    .line 485
    .line 486
    const-string v5, "NZ"

    .line 487
    .line 488
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 489
    .line 490
    .line 491
    move-result-object v1

    .line 492
    const/16 v4, 0x40

    .line 493
    .line 494
    const-string v5, "SG"

    .line 495
    .line 496
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 497
    .line 498
    .line 499
    move-result-object v1

    .line 500
    const/16 v4, 0x41

    .line 501
    .line 502
    const-string v5, "TH"

    .line 503
    .line 504
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 505
    .line 506
    .line 507
    move-result-object v1

    .line 508
    const/16 v4, 0x42

    .line 509
    .line 510
    const-string v5, "JP"

    .line 511
    .line 512
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 513
    .line 514
    .line 515
    move-result-object v1

    .line 516
    const/16 v4, 0x51

    .line 517
    .line 518
    const-string v5, "KR"

    .line 519
    .line 520
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 521
    .line 522
    .line 523
    move-result-object v1

    .line 524
    const/16 v4, 0x52

    .line 525
    .line 526
    const-string v5, "VN"

    .line 527
    .line 528
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 529
    .line 530
    .line 531
    move-result-object v1

    .line 532
    const/16 v4, 0x54

    .line 533
    .line 534
    const-string v5, "CN"

    .line 535
    .line 536
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 537
    .line 538
    .line 539
    move-result-object v1

    .line 540
    const/16 v4, 0x56

    .line 541
    .line 542
    const-string v5, "TR"

    .line 543
    .line 544
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 545
    .line 546
    .line 547
    move-result-object v1

    .line 548
    const/16 v4, 0x5a

    .line 549
    .line 550
    const-string v5, "IN"

    .line 551
    .line 552
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 553
    .line 554
    .line 555
    move-result-object v1

    .line 556
    const/16 v4, 0x5b

    .line 557
    .line 558
    const-string v5, "PK"

    .line 559
    .line 560
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 561
    .line 562
    .line 563
    move-result-object v1

    .line 564
    const/16 v4, 0x5c

    .line 565
    .line 566
    const-string v5, "AF"

    .line 567
    .line 568
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 569
    .line 570
    .line 571
    move-result-object v1

    .line 572
    const/16 v4, 0x5d

    .line 573
    .line 574
    const-string v5, "LK"

    .line 575
    .line 576
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 577
    .line 578
    .line 579
    move-result-object v1

    .line 580
    const/16 v4, 0x5e

    .line 581
    .line 582
    const-string v5, "MM"

    .line 583
    .line 584
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 585
    .line 586
    .line 587
    move-result-object v1

    .line 588
    const/16 v4, 0x5f

    .line 589
    .line 590
    const-string v5, "IR"

    .line 591
    .line 592
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 593
    .line 594
    .line 595
    move-result-object v1

    .line 596
    const/16 v4, 0x62

    .line 597
    .line 598
    const-string v5, "SS"

    .line 599
    .line 600
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 601
    .line 602
    .line 603
    move-result-object v1

    .line 604
    const/16 v4, 0xd3

    .line 605
    .line 606
    const-string v5, "MA"

    .line 607
    .line 608
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 609
    .line 610
    .line 611
    move-result-object v1

    .line 612
    const-string v4, "EH"

    .line 613
    .line 614
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 615
    .line 616
    .line 617
    const/16 v4, 0xd4

    .line 618
    .line 619
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 620
    .line 621
    .line 622
    move-result-object v4

    .line 623
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 624
    .line 625
    .line 626
    new-instance v1, Ljava/util/ArrayList;

    .line 627
    .line 628
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 629
    .line 630
    .line 631
    const-string v4, "DZ"

    .line 632
    .line 633
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 634
    .line 635
    .line 636
    const/16 v4, 0xd5

    .line 637
    .line 638
    const-string v5, "TN"

    .line 639
    .line 640
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 641
    .line 642
    .line 643
    move-result-object v1

    .line 644
    const/16 v4, 0xd8

    .line 645
    .line 646
    const-string v5, "LY"

    .line 647
    .line 648
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 649
    .line 650
    .line 651
    move-result-object v1

    .line 652
    const/16 v4, 0xda

    .line 653
    .line 654
    const-string v5, "GM"

    .line 655
    .line 656
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 657
    .line 658
    .line 659
    move-result-object v1

    .line 660
    const/16 v4, 0xdc

    .line 661
    .line 662
    const-string v5, "SN"

    .line 663
    .line 664
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 665
    .line 666
    .line 667
    move-result-object v1

    .line 668
    const/16 v4, 0xdd

    .line 669
    .line 670
    const-string v5, "MR"

    .line 671
    .line 672
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 673
    .line 674
    .line 675
    move-result-object v1

    .line 676
    const/16 v4, 0xde

    .line 677
    .line 678
    const-string v5, "ML"

    .line 679
    .line 680
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 681
    .line 682
    .line 683
    move-result-object v1

    .line 684
    const/16 v4, 0xdf

    .line 685
    .line 686
    const-string v5, "GN"

    .line 687
    .line 688
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 689
    .line 690
    .line 691
    move-result-object v1

    .line 692
    const/16 v4, 0xe0

    .line 693
    .line 694
    const-string v5, "CI"

    .line 695
    .line 696
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 697
    .line 698
    .line 699
    move-result-object v1

    .line 700
    const/16 v4, 0xe1

    .line 701
    .line 702
    const-string v5, "BF"

    .line 703
    .line 704
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 705
    .line 706
    .line 707
    move-result-object v1

    .line 708
    const/16 v4, 0xe2

    .line 709
    .line 710
    const-string v5, "NE"

    .line 711
    .line 712
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 713
    .line 714
    .line 715
    move-result-object v1

    .line 716
    const/16 v4, 0xe3

    .line 717
    .line 718
    const-string v5, "TG"

    .line 719
    .line 720
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 721
    .line 722
    .line 723
    move-result-object v1

    .line 724
    const/16 v4, 0xe4

    .line 725
    .line 726
    const-string v5, "BJ"

    .line 727
    .line 728
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 729
    .line 730
    .line 731
    move-result-object v1

    .line 732
    const/16 v4, 0xe5

    .line 733
    .line 734
    const-string v5, "MU"

    .line 735
    .line 736
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 737
    .line 738
    .line 739
    move-result-object v1

    .line 740
    const/16 v4, 0xe6

    .line 741
    .line 742
    const-string v5, "LR"

    .line 743
    .line 744
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 745
    .line 746
    .line 747
    move-result-object v1

    .line 748
    const/16 v4, 0xe7

    .line 749
    .line 750
    const-string v5, "SL"

    .line 751
    .line 752
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 753
    .line 754
    .line 755
    move-result-object v1

    .line 756
    const/16 v4, 0xe8

    .line 757
    .line 758
    const-string v5, "GH"

    .line 759
    .line 760
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 761
    .line 762
    .line 763
    move-result-object v1

    .line 764
    const/16 v4, 0xe9

    .line 765
    .line 766
    const-string v5, "NG"

    .line 767
    .line 768
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 769
    .line 770
    .line 771
    move-result-object v1

    .line 772
    const/16 v4, 0xea

    .line 773
    .line 774
    const-string v5, "TD"

    .line 775
    .line 776
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 777
    .line 778
    .line 779
    move-result-object v1

    .line 780
    const/16 v4, 0xeb

    .line 781
    .line 782
    const-string v5, "CF"

    .line 783
    .line 784
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 785
    .line 786
    .line 787
    move-result-object v1

    .line 788
    const/16 v4, 0xec

    .line 789
    .line 790
    const-string v5, "CM"

    .line 791
    .line 792
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 793
    .line 794
    .line 795
    move-result-object v1

    .line 796
    const/16 v4, 0xed

    .line 797
    .line 798
    const-string v5, "CV"

    .line 799
    .line 800
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 801
    .line 802
    .line 803
    move-result-object v1

    .line 804
    const/16 v4, 0xee

    .line 805
    .line 806
    const-string v5, "ST"

    .line 807
    .line 808
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 809
    .line 810
    .line 811
    move-result-object v1

    .line 812
    const/16 v4, 0xef

    .line 813
    .line 814
    const-string v5, "GQ"

    .line 815
    .line 816
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 817
    .line 818
    .line 819
    move-result-object v1

    .line 820
    const/16 v4, 0xf0

    .line 821
    .line 822
    const-string v5, "GA"

    .line 823
    .line 824
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 825
    .line 826
    .line 827
    move-result-object v1

    .line 828
    const/16 v4, 0xf1

    .line 829
    .line 830
    const-string v5, "CG"

    .line 831
    .line 832
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 833
    .line 834
    .line 835
    move-result-object v1

    .line 836
    const/16 v4, 0xf2

    .line 837
    .line 838
    const-string v5, "CD"

    .line 839
    .line 840
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 841
    .line 842
    .line 843
    move-result-object v1

    .line 844
    const/16 v4, 0xf3

    .line 845
    .line 846
    const-string v5, "AO"

    .line 847
    .line 848
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 849
    .line 850
    .line 851
    move-result-object v1

    .line 852
    const/16 v4, 0xf4

    .line 853
    .line 854
    const-string v5, "GW"

    .line 855
    .line 856
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 857
    .line 858
    .line 859
    move-result-object v1

    .line 860
    const/16 v4, 0xf5

    .line 861
    .line 862
    const-string v5, "IO"

    .line 863
    .line 864
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 865
    .line 866
    .line 867
    move-result-object v1

    .line 868
    const/16 v4, 0xf6

    .line 869
    .line 870
    const-string v5, "AC"

    .line 871
    .line 872
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 873
    .line 874
    .line 875
    move-result-object v1

    .line 876
    const/16 v4, 0xf7

    .line 877
    .line 878
    const-string v5, "SC"

    .line 879
    .line 880
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 881
    .line 882
    .line 883
    move-result-object v1

    .line 884
    const/16 v4, 0xf8

    .line 885
    .line 886
    const-string v5, "SD"

    .line 887
    .line 888
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 889
    .line 890
    .line 891
    move-result-object v1

    .line 892
    const/16 v4, 0xf9

    .line 893
    .line 894
    const-string v5, "RW"

    .line 895
    .line 896
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 897
    .line 898
    .line 899
    move-result-object v1

    .line 900
    const/16 v4, 0xfa

    .line 901
    .line 902
    const-string v5, "ET"

    .line 903
    .line 904
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 905
    .line 906
    .line 907
    move-result-object v1

    .line 908
    const/16 v4, 0xfb

    .line 909
    .line 910
    const-string v5, "SO"

    .line 911
    .line 912
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 913
    .line 914
    .line 915
    move-result-object v1

    .line 916
    const/16 v4, 0xfc

    .line 917
    .line 918
    const-string v5, "DJ"

    .line 919
    .line 920
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 921
    .line 922
    .line 923
    move-result-object v1

    .line 924
    const/16 v4, 0xfd

    .line 925
    .line 926
    const-string v5, "KE"

    .line 927
    .line 928
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 929
    .line 930
    .line 931
    move-result-object v1

    .line 932
    const/16 v4, 0xfe

    .line 933
    .line 934
    const-string v5, "TZ"

    .line 935
    .line 936
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 937
    .line 938
    .line 939
    move-result-object v1

    .line 940
    const/16 v4, 0xff

    .line 941
    .line 942
    const-string v5, "UG"

    .line 943
    .line 944
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 945
    .line 946
    .line 947
    move-result-object v1

    .line 948
    const/16 v4, 0x100

    .line 949
    .line 950
    const-string v5, "BI"

    .line 951
    .line 952
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 953
    .line 954
    .line 955
    move-result-object v1

    .line 956
    const/16 v4, 0x101

    .line 957
    .line 958
    const-string v5, "MZ"

    .line 959
    .line 960
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 961
    .line 962
    .line 963
    move-result-object v1

    .line 964
    const/16 v4, 0x102

    .line 965
    .line 966
    const-string v5, "ZM"

    .line 967
    .line 968
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 969
    .line 970
    .line 971
    move-result-object v1

    .line 972
    const/16 v4, 0x104

    .line 973
    .line 974
    const-string v5, "MG"

    .line 975
    .line 976
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 977
    .line 978
    .line 979
    move-result-object v1

    .line 980
    const/16 v4, 0x105

    .line 981
    .line 982
    const-string v5, "RE"

    .line 983
    .line 984
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 985
    .line 986
    .line 987
    move-result-object v1

    .line 988
    const-string v4, "YT"

    .line 989
    .line 990
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 991
    .line 992
    .line 993
    const/16 v4, 0x106

    .line 994
    .line 995
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 996
    .line 997
    .line 998
    move-result-object v4

    .line 999
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1000
    .line 1001
    .line 1002
    new-instance v1, Ljava/util/ArrayList;

    .line 1003
    .line 1004
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1005
    .line 1006
    .line 1007
    const-string v4, "ZW"

    .line 1008
    .line 1009
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1010
    .line 1011
    .line 1012
    const/16 v4, 0x107

    .line 1013
    .line 1014
    const-string v5, "NA"

    .line 1015
    .line 1016
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1017
    .line 1018
    .line 1019
    move-result-object v1

    .line 1020
    const/16 v4, 0x108

    .line 1021
    .line 1022
    const-string v5, "MW"

    .line 1023
    .line 1024
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v1

    .line 1028
    const/16 v4, 0x109

    .line 1029
    .line 1030
    const-string v5, "LS"

    .line 1031
    .line 1032
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v1

    .line 1036
    const/16 v4, 0x10a

    .line 1037
    .line 1038
    const-string v5, "BW"

    .line 1039
    .line 1040
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1041
    .line 1042
    .line 1043
    move-result-object v1

    .line 1044
    const/16 v4, 0x10b

    .line 1045
    .line 1046
    const-string v5, "SZ"

    .line 1047
    .line 1048
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v1

    .line 1052
    const/16 v4, 0x10c

    .line 1053
    .line 1054
    const-string v5, "KM"

    .line 1055
    .line 1056
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v1

    .line 1060
    const/16 v4, 0x10d

    .line 1061
    .line 1062
    const-string v5, "SH"

    .line 1063
    .line 1064
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v1

    .line 1068
    const-string v4, "TA"

    .line 1069
    .line 1070
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1071
    .line 1072
    .line 1073
    const/16 v4, 0x122

    .line 1074
    .line 1075
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1076
    .line 1077
    .line 1078
    move-result-object v4

    .line 1079
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1080
    .line 1081
    .line 1082
    new-instance v1, Ljava/util/ArrayList;

    .line 1083
    .line 1084
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1085
    .line 1086
    .line 1087
    const-string v4, "ER"

    .line 1088
    .line 1089
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1090
    .line 1091
    .line 1092
    const/16 v4, 0x123

    .line 1093
    .line 1094
    const-string v5, "AW"

    .line 1095
    .line 1096
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1097
    .line 1098
    .line 1099
    move-result-object v1

    .line 1100
    const/16 v4, 0x129

    .line 1101
    .line 1102
    const-string v5, "FO"

    .line 1103
    .line 1104
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1105
    .line 1106
    .line 1107
    move-result-object v1

    .line 1108
    const/16 v4, 0x12a

    .line 1109
    .line 1110
    const-string v5, "GL"

    .line 1111
    .line 1112
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v1

    .line 1116
    const/16 v4, 0x12b

    .line 1117
    .line 1118
    const-string v5, "GI"

    .line 1119
    .line 1120
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v1

    .line 1124
    const/16 v4, 0x15e

    .line 1125
    .line 1126
    const-string v5, "PT"

    .line 1127
    .line 1128
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v1

    .line 1132
    const/16 v4, 0x15f

    .line 1133
    .line 1134
    const-string v5, "LU"

    .line 1135
    .line 1136
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v1

    .line 1140
    const/16 v4, 0x160

    .line 1141
    .line 1142
    const-string v5, "IE"

    .line 1143
    .line 1144
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1145
    .line 1146
    .line 1147
    move-result-object v1

    .line 1148
    const/16 v4, 0x161

    .line 1149
    .line 1150
    const-string v5, "IS"

    .line 1151
    .line 1152
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v1

    .line 1156
    const/16 v4, 0x162

    .line 1157
    .line 1158
    const-string v5, "AL"

    .line 1159
    .line 1160
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v1

    .line 1164
    const/16 v4, 0x163

    .line 1165
    .line 1166
    const-string v5, "MT"

    .line 1167
    .line 1168
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1169
    .line 1170
    .line 1171
    move-result-object v1

    .line 1172
    const/16 v4, 0x164

    .line 1173
    .line 1174
    const-string v5, "CY"

    .line 1175
    .line 1176
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1177
    .line 1178
    .line 1179
    move-result-object v1

    .line 1180
    const/16 v4, 0x165

    .line 1181
    .line 1182
    const-string v5, "FI"

    .line 1183
    .line 1184
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1185
    .line 1186
    .line 1187
    move-result-object v1

    .line 1188
    const-string v4, "AX"

    .line 1189
    .line 1190
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1191
    .line 1192
    .line 1193
    const/16 v4, 0x166

    .line 1194
    .line 1195
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1196
    .line 1197
    .line 1198
    move-result-object v4

    .line 1199
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1200
    .line 1201
    .line 1202
    new-instance v1, Ljava/util/ArrayList;

    .line 1203
    .line 1204
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1205
    .line 1206
    .line 1207
    const-string v4, "BG"

    .line 1208
    .line 1209
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1210
    .line 1211
    .line 1212
    const/16 v4, 0x167

    .line 1213
    .line 1214
    const-string v5, "LT"

    .line 1215
    .line 1216
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1217
    .line 1218
    .line 1219
    move-result-object v1

    .line 1220
    const/16 v4, 0x172

    .line 1221
    .line 1222
    const-string v5, "LV"

    .line 1223
    .line 1224
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1225
    .line 1226
    .line 1227
    move-result-object v1

    .line 1228
    const/16 v4, 0x173

    .line 1229
    .line 1230
    const-string v5, "EE"

    .line 1231
    .line 1232
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1233
    .line 1234
    .line 1235
    move-result-object v1

    .line 1236
    const/16 v4, 0x174

    .line 1237
    .line 1238
    const-string v5, "MD"

    .line 1239
    .line 1240
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1241
    .line 1242
    .line 1243
    move-result-object v1

    .line 1244
    const/16 v4, 0x175

    .line 1245
    .line 1246
    const-string v5, "AM"

    .line 1247
    .line 1248
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1249
    .line 1250
    .line 1251
    move-result-object v1

    .line 1252
    const/16 v4, 0x176

    .line 1253
    .line 1254
    const-string v5, "BY"

    .line 1255
    .line 1256
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v1

    .line 1260
    const/16 v4, 0x177

    .line 1261
    .line 1262
    const-string v5, "AD"

    .line 1263
    .line 1264
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v1

    .line 1268
    const/16 v4, 0x178

    .line 1269
    .line 1270
    const-string v5, "MC"

    .line 1271
    .line 1272
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1273
    .line 1274
    .line 1275
    move-result-object v1

    .line 1276
    const/16 v4, 0x179

    .line 1277
    .line 1278
    const-string v5, "SM"

    .line 1279
    .line 1280
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v1

    .line 1284
    const/16 v4, 0x17a

    .line 1285
    .line 1286
    const-string v5, "UA"

    .line 1287
    .line 1288
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1289
    .line 1290
    .line 1291
    move-result-object v1

    .line 1292
    const/16 v4, 0x17c

    .line 1293
    .line 1294
    const-string v5, "RS"

    .line 1295
    .line 1296
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1297
    .line 1298
    .line 1299
    move-result-object v1

    .line 1300
    const/16 v4, 0x17d

    .line 1301
    .line 1302
    const-string v5, "ME"

    .line 1303
    .line 1304
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1305
    .line 1306
    .line 1307
    move-result-object v1

    .line 1308
    const/16 v4, 0x17e

    .line 1309
    .line 1310
    const-string v5, "XK"

    .line 1311
    .line 1312
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1313
    .line 1314
    .line 1315
    move-result-object v1

    .line 1316
    const/16 v4, 0x17f

    .line 1317
    .line 1318
    const-string v5, "HR"

    .line 1319
    .line 1320
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1321
    .line 1322
    .line 1323
    move-result-object v1

    .line 1324
    const/16 v4, 0x181

    .line 1325
    .line 1326
    const-string v5, "SI"

    .line 1327
    .line 1328
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1329
    .line 1330
    .line 1331
    move-result-object v1

    .line 1332
    const/16 v4, 0x182

    .line 1333
    .line 1334
    const-string v5, "BA"

    .line 1335
    .line 1336
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1337
    .line 1338
    .line 1339
    move-result-object v1

    .line 1340
    const/16 v4, 0x183

    .line 1341
    .line 1342
    const-string v5, "MK"

    .line 1343
    .line 1344
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1345
    .line 1346
    .line 1347
    move-result-object v1

    .line 1348
    const/16 v4, 0x185

    .line 1349
    .line 1350
    const-string v5, "CZ"

    .line 1351
    .line 1352
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1353
    .line 1354
    .line 1355
    move-result-object v1

    .line 1356
    const/16 v4, 0x1a4

    .line 1357
    .line 1358
    const-string v5, "SK"

    .line 1359
    .line 1360
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1361
    .line 1362
    .line 1363
    move-result-object v1

    .line 1364
    const/16 v4, 0x1a5

    .line 1365
    .line 1366
    const-string v5, "LI"

    .line 1367
    .line 1368
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1369
    .line 1370
    .line 1371
    move-result-object v1

    .line 1372
    const/16 v4, 0x1a7

    .line 1373
    .line 1374
    const-string v5, "FK"

    .line 1375
    .line 1376
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1377
    .line 1378
    .line 1379
    move-result-object v1

    .line 1380
    const/16 v4, 0x1f4

    .line 1381
    .line 1382
    const-string v5, "BZ"

    .line 1383
    .line 1384
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1385
    .line 1386
    .line 1387
    move-result-object v1

    .line 1388
    const/16 v4, 0x1f5

    .line 1389
    .line 1390
    const-string v5, "GT"

    .line 1391
    .line 1392
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1393
    .line 1394
    .line 1395
    move-result-object v1

    .line 1396
    const/16 v4, 0x1f6

    .line 1397
    .line 1398
    const-string v5, "SV"

    .line 1399
    .line 1400
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1401
    .line 1402
    .line 1403
    move-result-object v1

    .line 1404
    const/16 v4, 0x1f7

    .line 1405
    .line 1406
    const-string v5, "HN"

    .line 1407
    .line 1408
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1409
    .line 1410
    .line 1411
    move-result-object v1

    .line 1412
    const/16 v4, 0x1f8

    .line 1413
    .line 1414
    const-string v5, "NI"

    .line 1415
    .line 1416
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1417
    .line 1418
    .line 1419
    move-result-object v1

    .line 1420
    const/16 v4, 0x1f9

    .line 1421
    .line 1422
    const-string v5, "CR"

    .line 1423
    .line 1424
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1425
    .line 1426
    .line 1427
    move-result-object v1

    .line 1428
    const/16 v4, 0x1fa

    .line 1429
    .line 1430
    const-string v5, "PA"

    .line 1431
    .line 1432
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1433
    .line 1434
    .line 1435
    move-result-object v1

    .line 1436
    const/16 v4, 0x1fb

    .line 1437
    .line 1438
    const-string v5, "PM"

    .line 1439
    .line 1440
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1441
    .line 1442
    .line 1443
    move-result-object v1

    .line 1444
    const/16 v4, 0x1fc

    .line 1445
    .line 1446
    const-string v5, "HT"

    .line 1447
    .line 1448
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1449
    .line 1450
    .line 1451
    move-result-object v1

    .line 1452
    const/16 v4, 0x1fd

    .line 1453
    .line 1454
    const-string v5, "GP"

    .line 1455
    .line 1456
    invoke-static {v4, v0, v1, v6, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1457
    .line 1458
    .line 1459
    move-result-object v1

    .line 1460
    const-string v4, "BL"

    .line 1461
    .line 1462
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1463
    .line 1464
    .line 1465
    const-string v4, "MF"

    .line 1466
    .line 1467
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1468
    .line 1469
    .line 1470
    const/16 v4, 0x24e

    .line 1471
    .line 1472
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1473
    .line 1474
    .line 1475
    move-result-object v4

    .line 1476
    invoke-virtual {v0, v4, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1477
    .line 1478
    .line 1479
    new-instance v1, Ljava/util/ArrayList;

    .line 1480
    .line 1481
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1482
    .line 1483
    .line 1484
    const-string v4, "BO"

    .line 1485
    .line 1486
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1487
    .line 1488
    .line 1489
    const/16 v4, 0x24f

    .line 1490
    .line 1491
    const-string v5, "GY"

    .line 1492
    .line 1493
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1494
    .line 1495
    .line 1496
    move-result-object v1

    .line 1497
    const/16 v4, 0x250

    .line 1498
    .line 1499
    const-string v5, "EC"

    .line 1500
    .line 1501
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1502
    .line 1503
    .line 1504
    move-result-object v1

    .line 1505
    const/16 v4, 0x251

    .line 1506
    .line 1507
    const-string v5, "GF"

    .line 1508
    .line 1509
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1510
    .line 1511
    .line 1512
    move-result-object v1

    .line 1513
    const/16 v4, 0x252

    .line 1514
    .line 1515
    const-string v5, "PY"

    .line 1516
    .line 1517
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1518
    .line 1519
    .line 1520
    move-result-object v1

    .line 1521
    const/16 v4, 0x253

    .line 1522
    .line 1523
    const-string v5, "MQ"

    .line 1524
    .line 1525
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1526
    .line 1527
    .line 1528
    move-result-object v1

    .line 1529
    const/16 v4, 0x254

    .line 1530
    .line 1531
    const-string v5, "SR"

    .line 1532
    .line 1533
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1534
    .line 1535
    .line 1536
    move-result-object v1

    .line 1537
    const/16 v4, 0x255

    .line 1538
    .line 1539
    const-string v5, "UY"

    .line 1540
    .line 1541
    invoke-static {v4, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1542
    .line 1543
    .line 1544
    move-result-object v1

    .line 1545
    const/16 v4, 0x256

    .line 1546
    .line 1547
    const-string v5, "CW"

    .line 1548
    .line 1549
    invoke-static {v4, v0, v1, v3, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1550
    .line 1551
    .line 1552
    move-result-object v1

    .line 1553
    const-string v3, "BQ"

    .line 1554
    .line 1555
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1556
    .line 1557
    .line 1558
    const/16 v3, 0x257

    .line 1559
    .line 1560
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1561
    .line 1562
    .line 1563
    move-result-object v3

    .line 1564
    invoke-virtual {v0, v3, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1565
    .line 1566
    .line 1567
    new-instance v1, Ljava/util/ArrayList;

    .line 1568
    .line 1569
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 1570
    .line 1571
    .line 1572
    const-string v3, "TL"

    .line 1573
    .line 1574
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1575
    .line 1576
    .line 1577
    const/16 v3, 0x29e

    .line 1578
    .line 1579
    const-string v4, "NF"

    .line 1580
    .line 1581
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1582
    .line 1583
    .line 1584
    move-result-object v1

    .line 1585
    const/16 v3, 0x2a0

    .line 1586
    .line 1587
    const-string v4, "BN"

    .line 1588
    .line 1589
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1590
    .line 1591
    .line 1592
    move-result-object v1

    .line 1593
    const/16 v3, 0x2a1

    .line 1594
    .line 1595
    const-string v4, "NR"

    .line 1596
    .line 1597
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1598
    .line 1599
    .line 1600
    move-result-object v1

    .line 1601
    const/16 v3, 0x2a2

    .line 1602
    .line 1603
    const-string v4, "PG"

    .line 1604
    .line 1605
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1606
    .line 1607
    .line 1608
    move-result-object v1

    .line 1609
    const/16 v3, 0x2a3

    .line 1610
    .line 1611
    const-string v4, "TO"

    .line 1612
    .line 1613
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1614
    .line 1615
    .line 1616
    move-result-object v1

    .line 1617
    const/16 v3, 0x2a4

    .line 1618
    .line 1619
    const-string v4, "SB"

    .line 1620
    .line 1621
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1622
    .line 1623
    .line 1624
    move-result-object v1

    .line 1625
    const/16 v3, 0x2a5

    .line 1626
    .line 1627
    const-string v4, "VU"

    .line 1628
    .line 1629
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1630
    .line 1631
    .line 1632
    move-result-object v1

    .line 1633
    const/16 v3, 0x2a6

    .line 1634
    .line 1635
    const-string v4, "FJ"

    .line 1636
    .line 1637
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1638
    .line 1639
    .line 1640
    move-result-object v1

    .line 1641
    const/16 v3, 0x2a7

    .line 1642
    .line 1643
    const-string v4, "PW"

    .line 1644
    .line 1645
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1646
    .line 1647
    .line 1648
    move-result-object v1

    .line 1649
    const/16 v3, 0x2a8

    .line 1650
    .line 1651
    const-string v4, "WF"

    .line 1652
    .line 1653
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1654
    .line 1655
    .line 1656
    move-result-object v1

    .line 1657
    const/16 v3, 0x2a9

    .line 1658
    .line 1659
    const-string v4, "CK"

    .line 1660
    .line 1661
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1662
    .line 1663
    .line 1664
    move-result-object v1

    .line 1665
    const/16 v3, 0x2aa

    .line 1666
    .line 1667
    const-string v4, "NU"

    .line 1668
    .line 1669
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1670
    .line 1671
    .line 1672
    move-result-object v1

    .line 1673
    const/16 v3, 0x2ab

    .line 1674
    .line 1675
    const-string v4, "WS"

    .line 1676
    .line 1677
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1678
    .line 1679
    .line 1680
    move-result-object v1

    .line 1681
    const/16 v3, 0x2ad

    .line 1682
    .line 1683
    const-string v4, "KI"

    .line 1684
    .line 1685
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1686
    .line 1687
    .line 1688
    move-result-object v1

    .line 1689
    const/16 v3, 0x2ae

    .line 1690
    .line 1691
    const-string v4, "NC"

    .line 1692
    .line 1693
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1694
    .line 1695
    .line 1696
    move-result-object v1

    .line 1697
    const/16 v3, 0x2af

    .line 1698
    .line 1699
    const-string v4, "TV"

    .line 1700
    .line 1701
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1702
    .line 1703
    .line 1704
    move-result-object v1

    .line 1705
    const/16 v3, 0x2b0

    .line 1706
    .line 1707
    const-string v4, "PF"

    .line 1708
    .line 1709
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1710
    .line 1711
    .line 1712
    move-result-object v1

    .line 1713
    const/16 v3, 0x2b1

    .line 1714
    .line 1715
    const-string v4, "TK"

    .line 1716
    .line 1717
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1718
    .line 1719
    .line 1720
    move-result-object v1

    .line 1721
    const/16 v3, 0x2b2

    .line 1722
    .line 1723
    const-string v4, "FM"

    .line 1724
    .line 1725
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1726
    .line 1727
    .line 1728
    move-result-object v1

    .line 1729
    const/16 v3, 0x2b3

    .line 1730
    .line 1731
    const-string v4, "MH"

    .line 1732
    .line 1733
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1734
    .line 1735
    .line 1736
    move-result-object v1

    .line 1737
    const/16 v3, 0x2b4

    .line 1738
    .line 1739
    const-string v4, "001"

    .line 1740
    .line 1741
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1742
    .line 1743
    .line 1744
    move-result-object v1

    .line 1745
    const/16 v3, 0x320

    .line 1746
    .line 1747
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1748
    .line 1749
    .line 1750
    move-result-object v1

    .line 1751
    const/16 v3, 0x328

    .line 1752
    .line 1753
    const-string v5, "KP"

    .line 1754
    .line 1755
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1756
    .line 1757
    .line 1758
    move-result-object v1

    .line 1759
    const/16 v3, 0x352

    .line 1760
    .line 1761
    const-string v5, "HK"

    .line 1762
    .line 1763
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1764
    .line 1765
    .line 1766
    move-result-object v1

    .line 1767
    const/16 v3, 0x354

    .line 1768
    .line 1769
    const-string v5, "MO"

    .line 1770
    .line 1771
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1772
    .line 1773
    .line 1774
    move-result-object v1

    .line 1775
    const/16 v3, 0x355

    .line 1776
    .line 1777
    const-string v5, "KH"

    .line 1778
    .line 1779
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1780
    .line 1781
    .line 1782
    move-result-object v1

    .line 1783
    const/16 v3, 0x357

    .line 1784
    .line 1785
    const-string v5, "LA"

    .line 1786
    .line 1787
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1788
    .line 1789
    .line 1790
    move-result-object v1

    .line 1791
    const/16 v3, 0x358

    .line 1792
    .line 1793
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1794
    .line 1795
    .line 1796
    move-result-object v1

    .line 1797
    const/16 v3, 0x366

    .line 1798
    .line 1799
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1800
    .line 1801
    .line 1802
    move-result-object v1

    .line 1803
    const/16 v3, 0x36e

    .line 1804
    .line 1805
    const-string v5, "BD"

    .line 1806
    .line 1807
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1808
    .line 1809
    .line 1810
    move-result-object v1

    .line 1811
    const/16 v3, 0x370

    .line 1812
    .line 1813
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1814
    .line 1815
    .line 1816
    move-result-object v1

    .line 1817
    const/16 v3, 0x371

    .line 1818
    .line 1819
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1820
    .line 1821
    .line 1822
    move-result-object v1

    .line 1823
    const/16 v3, 0x372

    .line 1824
    .line 1825
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1826
    .line 1827
    .line 1828
    move-result-object v1

    .line 1829
    const/16 v3, 0x373

    .line 1830
    .line 1831
    const-string v5, "TW"

    .line 1832
    .line 1833
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1834
    .line 1835
    .line 1836
    move-result-object v1

    .line 1837
    const/16 v3, 0x376

    .line 1838
    .line 1839
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1840
    .line 1841
    .line 1842
    move-result-object v1

    .line 1843
    const/16 v3, 0x378

    .line 1844
    .line 1845
    const-string v5, "MV"

    .line 1846
    .line 1847
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1848
    .line 1849
    .line 1850
    move-result-object v1

    .line 1851
    const/16 v3, 0x3c0

    .line 1852
    .line 1853
    const-string v5, "LB"

    .line 1854
    .line 1855
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1856
    .line 1857
    .line 1858
    move-result-object v1

    .line 1859
    const/16 v3, 0x3c1

    .line 1860
    .line 1861
    const-string v5, "JO"

    .line 1862
    .line 1863
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1864
    .line 1865
    .line 1866
    move-result-object v1

    .line 1867
    const/16 v3, 0x3c2

    .line 1868
    .line 1869
    const-string v5, "SY"

    .line 1870
    .line 1871
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1872
    .line 1873
    .line 1874
    move-result-object v1

    .line 1875
    const/16 v3, 0x3c3

    .line 1876
    .line 1877
    const-string v5, "IQ"

    .line 1878
    .line 1879
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1880
    .line 1881
    .line 1882
    move-result-object v1

    .line 1883
    const/16 v3, 0x3c4

    .line 1884
    .line 1885
    const-string v5, "KW"

    .line 1886
    .line 1887
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1888
    .line 1889
    .line 1890
    move-result-object v1

    .line 1891
    const/16 v3, 0x3c5

    .line 1892
    .line 1893
    const-string v5, "SA"

    .line 1894
    .line 1895
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1896
    .line 1897
    .line 1898
    move-result-object v1

    .line 1899
    const/16 v3, 0x3c6

    .line 1900
    .line 1901
    const-string v5, "YE"

    .line 1902
    .line 1903
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1904
    .line 1905
    .line 1906
    move-result-object v1

    .line 1907
    const/16 v3, 0x3c7

    .line 1908
    .line 1909
    const-string v5, "OM"

    .line 1910
    .line 1911
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1912
    .line 1913
    .line 1914
    move-result-object v1

    .line 1915
    const/16 v3, 0x3c8

    .line 1916
    .line 1917
    const-string v5, "PS"

    .line 1918
    .line 1919
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1920
    .line 1921
    .line 1922
    move-result-object v1

    .line 1923
    const/16 v3, 0x3ca

    .line 1924
    .line 1925
    const-string v5, "AE"

    .line 1926
    .line 1927
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1928
    .line 1929
    .line 1930
    move-result-object v1

    .line 1931
    const/16 v3, 0x3cb

    .line 1932
    .line 1933
    const-string v5, "IL"

    .line 1934
    .line 1935
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1936
    .line 1937
    .line 1938
    move-result-object v1

    .line 1939
    const/16 v3, 0x3cc

    .line 1940
    .line 1941
    const-string v5, "BH"

    .line 1942
    .line 1943
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1944
    .line 1945
    .line 1946
    move-result-object v1

    .line 1947
    const/16 v3, 0x3cd

    .line 1948
    .line 1949
    const-string v5, "QA"

    .line 1950
    .line 1951
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1952
    .line 1953
    .line 1954
    move-result-object v1

    .line 1955
    const/16 v3, 0x3ce

    .line 1956
    .line 1957
    const-string v5, "BT"

    .line 1958
    .line 1959
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1960
    .line 1961
    .line 1962
    move-result-object v1

    .line 1963
    const/16 v3, 0x3cf

    .line 1964
    .line 1965
    const-string v5, "MN"

    .line 1966
    .line 1967
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1968
    .line 1969
    .line 1970
    move-result-object v1

    .line 1971
    const/16 v3, 0x3d0

    .line 1972
    .line 1973
    const-string v5, "NP"

    .line 1974
    .line 1975
    invoke-static {v3, v0, v1, v2, v5}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1976
    .line 1977
    .line 1978
    move-result-object v1

    .line 1979
    const/16 v3, 0x3d1

    .line 1980
    .line 1981
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1982
    .line 1983
    .line 1984
    move-result-object v1

    .line 1985
    const/16 v3, 0x3d3

    .line 1986
    .line 1987
    const-string v4, "TJ"

    .line 1988
    .line 1989
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1990
    .line 1991
    .line 1992
    move-result-object v1

    .line 1993
    const/16 v3, 0x3e0

    .line 1994
    .line 1995
    const-string v4, "TM"

    .line 1996
    .line 1997
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 1998
    .line 1999
    .line 2000
    move-result-object v1

    .line 2001
    const/16 v3, 0x3e1

    .line 2002
    .line 2003
    const-string v4, "AZ"

    .line 2004
    .line 2005
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 2006
    .line 2007
    .line 2008
    move-result-object v1

    .line 2009
    const/16 v3, 0x3e2

    .line 2010
    .line 2011
    const-string v4, "GE"

    .line 2012
    .line 2013
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 2014
    .line 2015
    .line 2016
    move-result-object v1

    .line 2017
    const/16 v3, 0x3e3

    .line 2018
    .line 2019
    const-string v4, "KG"

    .line 2020
    .line 2021
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 2022
    .line 2023
    .line 2024
    move-result-object v1

    .line 2025
    const/16 v3, 0x3e4

    .line 2026
    .line 2027
    const-string v4, "UZ"

    .line 2028
    .line 2029
    invoke-static {v3, v0, v1, v2, v4}, Lcom/android/server/appsearch/contactsindexer/CountryCodeToRegionCodeMap$$ExternalSyntheticOutline0;->m(ILandroid/util/ArrayMap;Ljava/util/ArrayList;ILjava/lang/String;)Ljava/util/ArrayList;

    .line 2030
    .line 2031
    .line 2032
    move-result-object v1

    .line 2033
    const/16 v2, 0x3e6

    .line 2034
    .line 2035
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2036
    .line 2037
    .line 2038
    move-result-object v2

    .line 2039
    invoke-virtual {v0, v2, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2040
    .line 2041
    .line 2042
    new-instance v1, Landroid/util/ArrayMap;

    .line 2043
    .line 2044
    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    .line 2045
    .line 2046
    .line 2047
    invoke-virtual {v0}, Landroid/util/ArrayMap;->entrySet()Ljava/util/Set;

    .line 2048
    .line 2049
    .line 2050
    move-result-object v0

    .line 2051
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 2052
    .line 2053
    .line 2054
    move-result-object v0

    .line 2055
    :cond_806
    :goto_806
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 2056
    .line 2057
    .line 2058
    move-result v2

    .line 2059
    if-eqz v2, :cond_83d

    .line 2060
    .line 2061
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2062
    .line 2063
    .line 2064
    move-result-object v2

    .line 2065
    check-cast v2, Ljava/util/Map$Entry;

    .line 2066
    .line 2067
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 2068
    .line 2069
    .line 2070
    move-result-object v3

    .line 2071
    check-cast v3, Ljava/lang/Integer;

    .line 2072
    .line 2073
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 2074
    .line 2075
    .line 2076
    move-result-object v2

    .line 2077
    check-cast v2, Ljava/util/List;

    .line 2078
    .line 2079
    new-instance v4, Ljava/lang/StringBuilder;

    .line 2080
    .line 2081
    const-string v5, "+"

    .line 2082
    .line 2083
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2084
    .line 2085
    .line 2086
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2087
    .line 2088
    .line 2089
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2090
    .line 2091
    .line 2092
    move-result-object v3

    .line 2093
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 2094
    .line 2095
    .line 2096
    move-result v4

    .line 2097
    if-nez v4, :cond_806

    .line 2098
    .line 2099
    const/4 v4, 0x0

    .line 2100
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 2101
    .line 2102
    .line 2103
    move-result-object v2

    .line 2104
    check-cast v2, Ljava/lang/String;

    .line 2105
    .line 2106
    invoke-virtual {v1, v3, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2107
    .line 2108
    .line 2109
    goto :goto_806

    .line 2110
    :cond_83d
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 2111
    .line 2112
    .line 2113
    move-result-object v0

    .line 2114
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/CountryCodeUtils;->COUNTRY_TO_REGIONAL_CODE:Ljava/util/Map;

    .line 2115
    .line 2116
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 2117
    .line 2118
    .line 2119
    move-result-object v0

    .line 2120
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 2121
    .line 2122
    .line 2123
    move-result-object v0

    .line 2124
    sput-object v0, Lcom/android/server/appsearch/contactsindexer/CountryCodeUtils;->COUNTRY_DIALING_CODE:Ljava/util/Set;

    .line 2125
    .line 2126
    return-void
.end method
