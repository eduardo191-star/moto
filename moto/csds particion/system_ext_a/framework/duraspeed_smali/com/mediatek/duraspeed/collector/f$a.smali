.class Lcom/mediatek/duraspeed/collector/f$a;
.super Landroid/media/AudioManager$AudioPlaybackCallback;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/collector/f;


# direct methods
.method private constructor <init>(Lcom/mediatek/duraspeed/collector/f;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    invoke-direct {p0}, Landroid/media/AudioManager$AudioPlaybackCallback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/duraspeed/collector/f;Lcom/mediatek/duraspeed/collector/g;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/collector/f$a;-><init>(Lcom/mediatek/duraspeed/collector/f;)V

    return-void
.end method


# virtual methods
.method public onPlaybackConfigChanged(Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioPlaybackConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 1
    invoke-super {p0, p1}, Landroid/media/AudioManager$AudioPlaybackCallback;->onPlaybackConfigChanged(Ljava/util/List;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 5
    .line 6
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/f;->j(Lcom/mediatek/duraspeed/collector/f;)Landroid/app/ActivityManager;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    new-instance v1, Ljava/util/ArrayList;

    .line 15
    .line 16
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 17
    .line 18
    .line 19
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 20
    .line 21
    invoke-static {v2}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    monitor-enter v2

    .line 26
    :try_start_19
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    :cond_1d
    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    const/4 v4, 0x0

    .line 35
    const/4 v5, 0x1

    .line 36
    if-eqz v3, :cond_91

    .line 37
    .line 38
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v3

    .line 42
    check-cast v3, Landroid/media/AudioPlaybackConfiguration;

    .line 43
    .line 44
    invoke-virtual {v3}, Landroid/media/AudioPlaybackConfiguration;->getPlayerState()I

    .line 45
    .line 46
    .line 47
    move-result v6

    .line 48
    const/4 v7, 0x2

    .line 49
    if-eq v7, v6, :cond_33

    .line 50
    .line 51
    goto :goto_1d

    .line 52
    :cond_33
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v6

    .line 56
    :cond_37
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v7

    .line 60
    if-eqz v7, :cond_1d

    .line 61
    .line 62
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v7

    .line 66
    check-cast v7, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 67
    .line 68
    iget v8, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    .line 69
    .line 70
    invoke-virtual {v3}, Landroid/media/AudioPlaybackConfiguration;->getClientPid()I

    .line 71
    .line 72
    .line 73
    move-result v9

    .line 74
    if-ne v8, v9, :cond_37

    .line 75
    .line 76
    iget-object v6, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    .line 77
    .line 78
    iget-object v7, v7, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    .line 79
    .line 80
    if-eqz v7, :cond_8d

    .line 81
    .line 82
    array-length v8, v7

    .line 83
    if-ne v8, v5, :cond_5a

    .line 84
    .line 85
    aget-object v6, v7, v4

    .line 86
    .line 87
    goto :goto_8d

    .line 88
    :catchall_57
    move-exception p0

    .line 89
    goto/16 :goto_127

    .line 90
    .line 91
    :cond_5a
    :goto_5a
    array-length v8, v7
    :try_end_5b
    .catchall {:try_start_19 .. :try_end_5b} :catchall_57

    .line 92
    if-ge v4, v8, :cond_8d

    .line 93
    .line 94
    :try_start_5d
    iget-object v8, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 95
    .line 96
    iget-object v8, v8, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 97
    .line 98
    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 99
    .line 100
    .line 101
    move-result-object v8

    .line 102
    aget-object v9, v7, v4

    .line 103
    .line 104
    invoke-virtual {v8, v9, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    .line 105
    .line 106
    .line 107
    move-result-object v8

    .line 108
    iget v8, v8, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 109
    .line 110
    invoke-virtual {v3}, Landroid/media/AudioPlaybackConfiguration;->getClientUid()I

    .line 111
    .line 112
    .line 113
    move-result v9

    .line 114
    if-ne v8, v9, :cond_8a

    .line 115
    .line 116
    aget-object v6, v7, v4
    :try_end_75
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5d .. :try_end_75} :catch_76
    .catchall {:try_start_5d .. :try_end_75} :catchall_57

    .line 117
    .line 118
    goto :goto_8d

    .line 119
    :catch_76
    :try_start_76
    new-instance v8, Ljava/lang/StringBuilder;

    .line 120
    .line 121
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 122
    .line 123
    .line 124
    const-string v9, "Can not find package:"

    .line 125
    .line 126
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    .line 131
    .line 132
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 133
    .line 134
    .line 135
    move-result-object v8

    .line 136
    invoke-static {p0, v8}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    :cond_8a
    add-int/lit8 v4, v4, 0x1

    .line 140
    .line 141
    goto :goto_5a

    .line 142
    :cond_8d
    :goto_8d
    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    goto :goto_1d

    .line 146
    :cond_91
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    :cond_95
    :goto_95
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 151
    .line 152
    .line 153
    move-result v0

    .line 154
    if-eqz v0, :cond_e9

    .line 155
    .line 156
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    check-cast v0, Ljava/lang/String;

    .line 161
    .line 162
    iget-object v3, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 163
    .line 164
    invoke-static {v3}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    invoke-virtual {v3}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 169
    .line 170
    .line 171
    move-result-object v3

    .line 172
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v3

    .line 176
    if-eqz v3, :cond_cd

    .line 177
    .line 178
    iget-object v3, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 179
    .line 180
    invoke-static {v3}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 181
    .line 182
    .line 183
    move-result-object v3

    .line 184
    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v0

    .line 188
    check-cast v0, Lcom/mediatek/duraspeed/collector/f$b;

    .line 189
    .line 190
    if-eqz v0, :cond_95

    .line 191
    .line 192
    iget-object v3, v0, Lcom/mediatek/duraspeed/collector/f$b;->b:Landroid/os/CountDownTimer;

    .line 193
    .line 194
    if-eqz v3, :cond_95

    .line 195
    .line 196
    iget-boolean v6, v0, Lcom/mediatek/duraspeed/collector/f$b;->a:Z

    .line 197
    .line 198
    if-eqz v6, :cond_95

    .line 199
    .line 200
    iput-boolean v4, v0, Lcom/mediatek/duraspeed/collector/f$b;->a:Z

    .line 201
    .line 202
    invoke-virtual {v3}, Landroid/os/CountDownTimer;->cancel()V

    .line 203
    .line 204
    .line 205
    goto :goto_95

    .line 206
    :cond_cd
    new-instance v3, Lcom/mediatek/duraspeed/collector/f$a$a;

    .line 207
    .line 208
    sget-wide v10, Lcom/mediatek/duraspeed/utils/c;->v:J

    .line 209
    .line 210
    move-object v6, v3

    .line 211
    move-object v7, p0

    .line 212
    move-wide v8, v10

    .line 213
    move-object v12, v0

    .line 214
    invoke-direct/range {v6 .. v12}, Lcom/mediatek/duraspeed/collector/f$a$a;-><init>(Lcom/mediatek/duraspeed/collector/f$a;JJLjava/lang/String;)V

    .line 215
    .line 216
    .line 217
    iget-object v6, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 218
    .line 219
    invoke-static {v6}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 220
    .line 221
    .line 222
    move-result-object v6

    .line 223
    new-instance v7, Lcom/mediatek/duraspeed/collector/f$b;

    .line 224
    .line 225
    iget-object v8, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 226
    .line 227
    invoke-direct {v7, v8, v3}, Lcom/mediatek/duraspeed/collector/f$b;-><init>(Lcom/mediatek/duraspeed/collector/f;Landroid/os/CountDownTimer;)V

    .line 228
    .line 229
    .line 230
    invoke-virtual {v6, v0, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    goto :goto_95

    .line 234
    :cond_e9
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 235
    .line 236
    invoke-static {p1}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 237
    .line 238
    .line 239
    move-result-object p1

    .line 240
    invoke-virtual {p1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 241
    .line 242
    .line 243
    move-result-object p1

    .line 244
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 245
    .line 246
    .line 247
    move-result-object p1

    .line 248
    :cond_f7
    :goto_f7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 249
    .line 250
    .line 251
    move-result v0

    .line 252
    if-eqz v0, :cond_125

    .line 253
    .line 254
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object v0

    .line 258
    check-cast v0, Ljava/lang/String;

    .line 259
    .line 260
    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result v3

    .line 264
    if-nez v3, :cond_f7

    .line 265
    .line 266
    iget-object v3, p0, Lcom/mediatek/duraspeed/collector/f$a;->a:Lcom/mediatek/duraspeed/collector/f;

    .line 267
    .line 268
    invoke-static {v3}, Lcom/mediatek/duraspeed/collector/f;->k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;

    .line 269
    .line 270
    .line 271
    move-result-object v3

    .line 272
    invoke-virtual {v3, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    .line 274
    .line 275
    move-result-object v0

    .line 276
    check-cast v0, Lcom/mediatek/duraspeed/collector/f$b;

    .line 277
    .line 278
    if-eqz v0, :cond_f7

    .line 279
    .line 280
    iget-object v3, v0, Lcom/mediatek/duraspeed/collector/f$b;->b:Landroid/os/CountDownTimer;

    .line 281
    .line 282
    if-eqz v3, :cond_f7

    .line 283
    .line 284
    iget-boolean v4, v0, Lcom/mediatek/duraspeed/collector/f$b;->a:Z

    .line 285
    .line 286
    if-nez v4, :cond_f7

    .line 287
    .line 288
    iput-boolean v5, v0, Lcom/mediatek/duraspeed/collector/f$b;->a:Z

    .line 289
    .line 290
    invoke-virtual {v3}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 291
    .line 292
    .line 293
    goto :goto_f7

    .line 294
    :cond_125
    monitor-exit v2

    .line 295
    return-void

    .line 296
    :goto_127
    monitor-exit v2
    :try_end_128
    .catchall {:try_start_76 .. :try_end_128} :catchall_57

    .line 297
    throw p0
.end method
