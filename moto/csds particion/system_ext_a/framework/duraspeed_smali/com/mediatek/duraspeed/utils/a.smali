.class public Lcom/mediatek/duraspeed/utils/a;
.super Landroid/os/ShellCommand;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private final a:Ljava/lang/String;

.field private final b:Ljava/lang/String;

.field private final c:Ljava/lang/String;

.field private final d:Ljava/lang/String;

.field private final e:Ljava/lang/String;

.field private final f:Ljava/lang/String;

.field private final g:Ljava/lang/String;

.field private final h:Ljava/lang/String;

.field private final i:Ljava/lang/String;

.field private j:Lcom/mediatek/duraspeed/suppress/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Landroid/os/ShellCommand;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "suppress"

    .line 5
    .line 6
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->a:Ljava/lang/String;

    .line 7
    .line 8
    const-string v0, "addwhitelist"

    .line 9
    .line 10
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->b:Ljava/lang/String;

    .line 11
    .line 12
    const-string v0, "screenoffclean"

    .line 13
    .line 14
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->c:Ljava/lang/String;

    .line 15
    .line 16
    const-string v0, "cleandelaytime"

    .line 17
    .line 18
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->d:Ljava/lang/String;

    .line 19
    .line 20
    const-string v0, "musicdelaytime"

    .line 21
    .line 22
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->e:Ljava/lang/String;

    .line 23
    .line 24
    const-string v0, "cputhreshold"

    .line 25
    .line 26
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->f:Ljava/lang/String;

    .line 27
    .line 28
    const-string v0, "cputarget"

    .line 29
    .line 30
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->g:Ljava/lang/String;

    .line 31
    .line 32
    const-string v0, "freethreshold"

    .line 33
    .line 34
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->h:Ljava/lang/String;

    .line 35
    .line 36
    const-string v0, "policylevel"

    .line 37
    .line 38
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->i:Ljava/lang/String;

    .line 39
    .line 40
    new-instance v0, Lcom/mediatek/duraspeed/suppress/a;

    .line 41
    .line 42
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/suppress/a;-><init>(Landroid/content/Context;)V

    .line 43
    .line 44
    .line 45
    iput-object v0, p0, Lcom/mediatek/duraspeed/utils/a;->j:Lcom/mediatek/duraspeed/suppress/a;

    .line 46
    .line 47
    return-void
.end method

.method public static a(Ljava/io/PrintWriter;)V
    .registers 2

    .line 1
    const-string v0, "DuraSpeed (duraspeed) commands:"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "  help|-h: print this help text."

    .line 7
    .line 8
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    const-string v0, "  status: dump the current duraspeed status."

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v0, "  config: dump configuration.xml"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const-string v0, "  launchcount: dump the launch count."

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const-string v0, "  trigger: trigger duraspeed work."

    .line 27
    .line 28
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const-string v0, "  suppress [package]: suppress package."

    .line 32
    .line 33
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    const-string v0, "  suppress_list: dump current suppress packages."

    .line 37
    .line 38
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    const-string v0, "  addwhitelist [package1] [package2]...: add to whitelist."

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const-string v0, "  screenoffclean [true|false]: screen off clean."

    .line 47
    .line 48
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const-string v0, "  cleandelaytime [n]: set screen off clean delay time."

    .line 52
    .line 53
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    const-string v0, "  musicdelaytime [n]: set the music delay time."

    .line 57
    .line 58
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    const-string v0, "  notificationdelaytime [n]: set the notification delay time."

    .line 62
    .line 63
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const-string v0, "  cputhreshold [20...100]: set CPU threshold."

    .line 67
    .line 68
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    const-string v0, "  cputarget [0...100]: set CPU target."

    .line 72
    .line 73
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    const-string v0, "  freethreshold [n]: set free threshold."

    .line 77
    .line 78
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    const-string v0, "  policylevel [0...6]: set policy level."

    .line 82
    .line 83
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    const-string v0, "  enable_blacklist: enable blacklist for 512m device during booting."

    .line 87
    .line 88
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    const-string v0, "  enable_app_switch_debug: enable app switch debug log"

    .line 92
    .line 93
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    const-string v0, "  dump_app_switch_debug_log: dump app switch debug log"

    .line 97
    .line 98
    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 11

    .line 1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    :try_start_c
    const-string v4, "suppress"

    .line 14
    .line 15
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v4
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_12} :catch_2e
    .catchall {:try_start_c .. :try_end_12} :catchall_2b

    .line 19
    const-string v5, "Argument required!"

    .line 20
    .line 21
    if-eqz v4, :cond_36

    .line 22
    .line 23
    if-eqz v3, :cond_31

    .line 24
    .line 25
    :try_start_18
    new-instance p1, Ljava/util/ArrayList;

    .line 26
    .line 27
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    iget-object p0, p0, Lcom/mediatek/duraspeed/utils/a;->j:Lcom/mediatek/duraspeed/suppress/a;

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/suppress/a;->b(Ljava/util/List;)V

    .line 40
    .line 41
    .line 42
    goto/16 :goto_10b

    .line 43
    .line 44
    :catchall_2b
    move-exception p0

    .line 45
    goto/16 :goto_126

    .line 46
    .line 47
    :catch_2e
    move-exception p0

    .line 48
    goto/16 :goto_10f

    .line 49
    .line 50
    :cond_31
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    goto/16 :goto_10b

    .line 54
    .line 55
    :cond_36
    const-string v4, "addwhitelist"

    .line 56
    .line 57
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    if-eqz v4, :cond_52

    .line 62
    .line 63
    :goto_3e
    if-eqz v3, :cond_10b

    .line 64
    .line 65
    sget-object p1, Lcom/mediatek/duraspeed/utils/c;->n:Ljava/util/List;

    .line 66
    .line 67
    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result p1

    .line 71
    if-nez p1, :cond_4d

    .line 72
    .line 73
    sget-object p1, Lcom/mediatek/duraspeed/utils/c;->n:Ljava/util/List;

    .line 74
    .line 75
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    :cond_4d
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    goto :goto_3e

    .line 83
    :cond_52
    const-string v4, "screenoffclean"

    .line 84
    .line 85
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v4

    .line 89
    if-eqz v4, :cond_69

    .line 90
    .line 91
    if-eqz v3, :cond_64

    .line 92
    .line 93
    invoke-static {v3}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    .line 94
    .line 95
    .line 96
    move-result p0

    .line 97
    sput-boolean p0, Lcom/mediatek/duraspeed/utils/c;->t:Z

    .line 98
    .line 99
    goto/16 :goto_10b

    .line 100
    .line 101
    :cond_64
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    goto/16 :goto_10b

    .line 105
    .line 106
    :cond_69
    const-string v4, "cleandelaytime"

    .line 107
    .line 108
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v4
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_6f} :catch_2e
    .catchall {:try_start_18 .. :try_end_6f} :catchall_2b

    .line 112
    const-string v6, "Argument must be equal or greater than 0!"

    .line 113
    .line 114
    const-wide/16 v7, 0x0

    .line 115
    .line 116
    if-eqz v4, :cond_8d

    .line 117
    .line 118
    if-eqz v3, :cond_88

    .line 119
    .line 120
    :try_start_77
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 121
    .line 122
    .line 123
    move-result-wide p0

    .line 124
    cmp-long v3, p0, v7

    .line 125
    .line 126
    if-ltz v3, :cond_83

    .line 127
    .line 128
    sput-wide p0, Lcom/mediatek/duraspeed/utils/c;->u:J

    .line 129
    .line 130
    goto/16 :goto_10b

    .line 131
    .line 132
    :cond_83
    invoke-virtual {v2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    goto/16 :goto_10b

    .line 136
    .line 137
    :cond_88
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    goto/16 :goto_10b

    .line 141
    .line 142
    :cond_8d
    const-string v4, "musicdelaytime"

    .line 143
    .line 144
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    move-result v4

    .line 148
    if-eqz v4, :cond_ac

    .line 149
    .line 150
    if-eqz v3, :cond_a8

    .line 151
    .line 152
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 153
    .line 154
    .line 155
    move-result-wide p0

    .line 156
    cmp-long v3, p0, v7

    .line 157
    .line 158
    if-ltz v3, :cond_a3

    .line 159
    .line 160
    sput-wide p0, Lcom/mediatek/duraspeed/utils/c;->v:J

    .line 161
    .line 162
    goto/16 :goto_10b

    .line 163
    .line 164
    :cond_a3
    invoke-virtual {v2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    goto/16 :goto_10b

    .line 168
    .line 169
    :cond_a8
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    goto :goto_10b

    .line 173
    :cond_ac
    const-string v4, "cputarget"

    .line 174
    .line 175
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    move-result v4

    .line 179
    if-eqz v4, :cond_cd

    .line 180
    .line 181
    if-eqz v3, :cond_c9

    .line 182
    .line 183
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 184
    .line 185
    .line 186
    move-result p0

    .line 187
    if-ltz p0, :cond_c3

    .line 188
    .line 189
    const/16 p1, 0x64

    .line 190
    .line 191
    if-gt p0, p1, :cond_c3

    .line 192
    .line 193
    sput p0, Lcom/mediatek/duraspeed/utils/c;->z:I

    .line 194
    .line 195
    goto :goto_10b

    .line 196
    :cond_c3
    const-string p0, "Argument must between 0 and 100!"

    .line 197
    .line 198
    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    .line 200
    .line 201
    goto :goto_10b

    .line 202
    :cond_c9
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    goto :goto_10b

    .line 206
    :cond_cd
    const-string v4, "freethreshold"

    .line 207
    .line 208
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 209
    .line 210
    .line 211
    move-result v4

    .line 212
    if-eqz v4, :cond_e7

    .line 213
    .line 214
    if-eqz v3, :cond_e3

    .line 215
    .line 216
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 217
    .line 218
    .line 219
    move-result p0

    .line 220
    sput p0, Lcom/mediatek/duraspeed/utils/c;->C:I

    .line 221
    .line 222
    const-string p0, "/proc/mtk-perf/mt_customized_target"

    .line 223
    .line 224
    invoke-static {p0, v3}, Lcom/mediatek/duraspeed/utils/c;->E(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    goto :goto_10b

    .line 228
    :cond_e3
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 229
    .line 230
    .line 231
    goto :goto_10b

    .line 232
    :cond_e7
    const-string v4, "policylevel"

    .line 233
    .line 234
    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    move-result v4

    .line 238
    if-eqz v4, :cond_108

    .line 239
    .line 240
    if-eqz v3, :cond_104

    .line 241
    .line 242
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 243
    .line 244
    .line 245
    move-result p0

    .line 246
    const/4 p1, 0x1

    .line 247
    if-lt p0, p1, :cond_fe

    .line 248
    .line 249
    const/4 p1, 0x6

    .line 250
    if-gt p0, p1, :cond_fe

    .line 251
    .line 252
    sput p0, Lcom/mediatek/duraspeed/utils/c;->D:I

    .line 253
    .line 254
    goto :goto_10b

    .line 255
    :cond_fe
    const-string p0, "Argument must between 1 and 6!"

    .line 256
    .line 257
    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    goto :goto_10b

    .line 261
    :cond_104
    invoke-virtual {v2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    goto :goto_10b

    .line 265
    :cond_108
    invoke-virtual {p0, p1}, Landroid/os/ShellCommand;->handleDefaultCommands(Ljava/lang/String;)I
    :try_end_10b
    .catch Ljava/lang/Exception; {:try_start_77 .. :try_end_10b} :catch_2e
    .catchall {:try_start_77 .. :try_end_10b} :catchall_2b

    .line 266
    .line 267
    .line 268
    :cond_10b
    :goto_10b
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 269
    .line 270
    .line 271
    goto :goto_124

    .line 272
    :goto_10f
    :try_start_10f
    new-instance p1, Ljava/lang/StringBuilder;

    .line 273
    .line 274
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 275
    .line 276
    .line 277
    const-string v3, "Invalid argument! "

    .line 278
    .line 279
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 280
    .line 281
    .line 282
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 283
    .line 284
    .line 285
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 286
    .line 287
    .line 288
    move-result-object p0

    .line 289
    invoke-virtual {v2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_123
    .catchall {:try_start_10f .. :try_end_123} :catchall_2b

    .line 290
    .line 291
    .line 292
    goto :goto_10b

    .line 293
    :goto_124
    const/4 p0, 0x0

    .line 294
    return p0

    .line 295
    :goto_126
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 296
    .line 297
    .line 298
    throw p0
.end method

.method public onHelp()V
    .registers 1

    .line 1
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {p0}, Lcom/mediatek/duraspeed/utils/a;->a(Ljava/io/PrintWriter;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
