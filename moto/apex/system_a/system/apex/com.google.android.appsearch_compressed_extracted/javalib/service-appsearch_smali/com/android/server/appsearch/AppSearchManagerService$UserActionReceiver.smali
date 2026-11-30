.class public final Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic $r8$classId:I

.field public final synthetic this$0:Lcom/android/server/appsearch/AppSearchManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/appsearch/AppSearchManagerService;I)V
    .registers 3

    .line 1
    iput p2, p0, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;->$r8$classId:I

    .line 2
    .line 3
    iput-object p1, p0, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    .line 1
    iget v0, p0, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;->$r8$classId:I

    .line 2
    .line 3
    const-string v1, "Received unknown intent: "

    .line 4
    .line 5
    const-string v2, "AppSearchManagerService"

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_136

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    if-nez p1, :cond_17

    .line 21
    .line 22
    goto/16 :goto_f1

    .line 23
    .line 24
    :cond_17
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 25
    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    const/4 v3, 0x0

    .line 32
    const/4 v4, -0x1

    .line 33
    sparse-switch v0, :sswitch_data_13c

    .line 34
    .line 35
    .line 36
    :goto_23
    move v0, v4

    .line 37
    goto :goto_45

    .line 38
    :sswitch_25
    const-string v0, "android.intent.action.PACKAGE_FULLY_REMOVED"

    .line 39
    .line 40
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_2e

    .line 45
    .line 46
    goto :goto_23

    .line 47
    :cond_2e
    const/4 v0, 0x2

    .line 48
    goto :goto_45

    .line 49
    :sswitch_30
    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    .line 50
    .line 51
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-nez v0, :cond_39

    .line 56
    .line 57
    goto :goto_23

    .line 58
    :cond_39
    const/4 v0, 0x1

    .line 59
    goto :goto_45

    .line 60
    :sswitch_3b
    const-string v0, "android.intent.action.PACKAGE_DATA_CLEARED"

    .line 61
    .line 62
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-nez v0, :cond_44

    .line 67
    .line 68
    goto :goto_23

    .line 69
    :cond_44
    move v0, v3

    .line 70
    :goto_45
    packed-switch v0, :pswitch_data_14a

    .line 71
    .line 72
    .line 73
    new-instance p0, Ljava/lang/StringBuilder;

    .line 74
    .line 75
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    .line 87
    .line 88
    goto/16 :goto_f1

    .line 89
    .line 90
    :pswitch_59
    const-string v0, "android.intent.extra.REPLACING"

    .line 91
    .line 92
    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 93
    .line 94
    .line 95
    move-result v0

    .line 96
    if-nez v0, :cond_6c

    .line 97
    .line 98
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 99
    .line 100
    if-eqz p0, :cond_f1

    .line 101
    .line 102
    const-string p0, "Received ACTION_PACKAGE_REMOVED without REPLACING"

    .line 103
    .line 104
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    .line 106
    .line 107
    goto/16 :goto_f1

    .line 108
    .line 109
    :cond_6c
    const-string v0, "android.intent.extra.DATA_REMOVED"

    .line 110
    .line 111
    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    if-nez v0, :cond_7f

    .line 116
    .line 117
    sget-boolean p0, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 118
    .line 119
    if-eqz p0, :cond_f1

    .line 120
    .line 121
    const-string p0, "Received ACTION_PACKAGE_REMOVED with REPLACING but without EXTRA_DATA_REMOVED -- app being upgraded"

    .line 122
    .line 123
    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    .line 125
    .line 126
    goto/16 :goto_f1

    .line 127
    .line 128
    :cond_7f
    :pswitch_7f
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    if-nez v0, :cond_97

    .line 133
    .line 134
    new-instance p0, Ljava/lang/StringBuilder;

    .line 135
    .line 136
    const-string p1, "Data is missing in the intent: "

    .line 137
    .line 138
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 142
    .line 143
    .line 144
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 149
    .line 150
    .line 151
    goto :goto_f1

    .line 152
    :cond_97
    invoke-virtual {v0}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    if-nez v0, :cond_af

    .line 157
    .line 158
    new-instance p0, Ljava/lang/StringBuilder;

    .line 159
    .line 160
    const-string p1, "Package name is missing in the intent: "

    .line 161
    .line 162
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object p0

    .line 172
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    .line 174
    .line 175
    goto :goto_f1

    .line 176
    :cond_af
    const-string v1, "android.intent.extra.UID"

    .line 177
    .line 178
    invoke-virtual {p2, v1, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 179
    .line 180
    .line 181
    move-result v1

    .line 182
    if-ne v1, v4, :cond_c9

    .line 183
    .line 184
    new-instance p0, Ljava/lang/StringBuilder;

    .line 185
    .line 186
    const-string p1, "uid is missing in the intent: "

    .line 187
    .line 188
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object p0

    .line 198
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 199
    .line 200
    .line 201
    goto :goto_f1

    .line 202
    :cond_c9
    sget-boolean p2, Landroid/app/appsearch/util/LogUtil;->INFO:Z

    .line 203
    .line 204
    if-eqz p2, :cond_e6

    .line 205
    .line 206
    new-instance p2, Ljava/lang/StringBuilder;

    .line 207
    .line 208
    const-string v3, "Handling "

    .line 209
    .line 210
    invoke-direct {p2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    const-string p1, " broadcast on package: "

    .line 217
    .line 218
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 219
    .line 220
    .line 221
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    .line 223
    .line 224
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 229
    .line 230
    .line 231
    :cond_e6
    :try_start_e6
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 232
    .line 233
    invoke-static {p0, v0, v1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$mhandlePackageRemoved(Lcom/android/server/appsearch/AppSearchManagerService;Ljava/lang/String;I)V
    :try_end_eb
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_e6 .. :try_end_eb} :catch_ec

    .line 234
    .line 235
    .line 236
    goto :goto_f1

    .line 237
    :catch_ec
    const-string p0, "Failed to remove package. It is likely that the user stops before removing the package."

    .line 238
    .line 239
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 240
    .line 241
    .line 242
    :cond_f1
    :goto_f1
    return-void

    .line 243
    :pswitch_f2
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    .line 245
    .line 246
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    .line 248
    .line 249
    const-string p1, "android.intent.action.USER_REMOVED"

    .line 250
    .line 251
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 256
    .line 257
    .line 258
    move-result p1

    .line 259
    if-eqz p1, :cond_126

    .line 260
    .line 261
    const-string p1, "android.intent.extra.USER"

    .line 262
    .line 263
    invoke-virtual {p2, p1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 264
    .line 265
    .line 266
    move-result-object p1

    .line 267
    check-cast p1, Landroid/os/UserHandle;

    .line 268
    .line 269
    if-nez p1, :cond_120

    .line 270
    .line 271
    new-instance p0, Ljava/lang/StringBuilder;

    .line 272
    .line 273
    const-string p1, "Extra android.intent.extra.USER is missing in the intent: "

    .line 274
    .line 275
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object p0

    .line 285
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    goto :goto_135

    .line 289
    :cond_120
    iget-object p0, p0, Lcom/android/server/appsearch/AppSearchManagerService$UserActionReceiver;->this$0:Lcom/android/server/appsearch/AppSearchManagerService;

    .line 290
    .line 291
    invoke-static {p0, p1}, Lcom/android/server/appsearch/AppSearchManagerService;->-$$Nest$monUserRemoved(Lcom/android/server/appsearch/AppSearchManagerService;Landroid/os/UserHandle;)V

    .line 292
    .line 293
    .line 294
    goto :goto_135

    .line 295
    :cond_126
    new-instance p0, Ljava/lang/StringBuilder;

    .line 296
    .line 297
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 301
    .line 302
    .line 303
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 304
    .line 305
    .line 306
    move-result-object p0

    .line 307
    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    .line 309
    .line 310
    :goto_135
    return-void

    .line 311
    :pswitch_data_136
    .packed-switch 0x0
        :pswitch_f2
    .end packed-switch

    .line 312
    .line 313
    .line 314
    .line 315
    .line 316
    .line 317
    :sswitch_data_13c
    .sparse-switch
        0xff13fb5 -> :sswitch_3b
        0x1f50b9c2 -> :sswitch_30
        0x5e33a4ad -> :sswitch_25
    .end sparse-switch

    .line 318
    .line 319
    .line 320
    .line 321
    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    :pswitch_data_14a
    .packed-switch 0x0
        :pswitch_7f
        :pswitch_59
        :pswitch_7f
    .end packed-switch
.end method
