.class public Lcom/mediatek/duraspeed/policy/b;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# instance fields
.field private a:Landroid/content/Context;

.field private b:Lcom/mediatek/duraspeed/suppress/a;

.field private c:Ljava/lang/reflect/Field;

.field private d:Ljava/lang/reflect/Field;

.field private e:Ljava/lang/reflect/Field;

.field private f:Ljava/lang/reflect/Method;

.field private g:Ljava/lang/reflect/Field;

.field private h:Ljava/lang/reflect/Method;

.field private i:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 5
    .line 6
    new-instance v0, Lcom/mediatek/duraspeed/suppress/a;

    .line 7
    .line 8
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/suppress/a;-><init>(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->b:Lcom/mediatek/duraspeed/suppress/a;

    .line 12
    .line 13
    const-class p1, Lcom/android/server/SystemServiceManager;

    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v0, "mServices"

    .line 20
    .line 21
    invoke-static {p1, v0}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const-class v0, Lcom/android/server/am/ActivityManagerService;

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    const-string v1, "mProcessList"

    .line 32
    .line 33
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->c:Ljava/lang/reflect/Field;

    .line 38
    .line 39
    const-class v0, Lcom/android/server/am/ProcessList;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    const-string v1, "mLruProcesses"

    .line 46
    .line 47
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->d:Ljava/lang/reflect/Field;

    .line 52
    .line 53
    const-class v0, Lcom/android/server/am/ProcessRecord;

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    const-string v1, "mPid"

    .line 60
    .line 61
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->e:Ljava/lang/reflect/Field;

    .line 66
    .line 67
    const-class v0, Lcom/android/server/am/ProcessRecord;

    .line 68
    .line 69
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v0

    .line 73
    const/4 v1, 0x0

    .line 74
    new-array v2, v1, [Ljava/lang/Class;

    .line 75
    .line 76
    const-string v3, "getPackageList"

    .line 77
    .line 78
    invoke-static {v0, v3, v2}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->f:Ljava/lang/reflect/Method;

    .line 83
    .line 84
    const-class v0, Lcom/android/server/am/ProcessRecord;

    .line 85
    .line 86
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    const-string v2, "mState"

    .line 91
    .line 92
    invoke-static {v0, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->g:Ljava/lang/reflect/Field;

    .line 97
    .line 98
    const-class v0, Lcom/android/server/am/ProcessStateRecord;

    .line 99
    .line 100
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    const-string v2, "getSetAdj"

    .line 105
    .line 106
    new-array v1, v1, [Ljava/lang/Class;

    .line 107
    .line 108
    invoke-static {v0, v2, v1}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    iput-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->h:Ljava/lang/reflect/Method;

    .line 113
    .line 114
    const-class v0, Lcom/android/server/SystemServiceManager;

    .line 115
    .line 116
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    check-cast v0, Lcom/android/server/SystemServiceManager;

    .line 121
    .line 122
    invoke-static {p1, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    check-cast p1, Ljava/util/List;

    .line 127
    .line 128
    if-eqz p1, :cond_9d

    .line 129
    .line 130
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    :cond_85
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    if-eqz v0, :cond_9d

    .line 139
    .line 140
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    check-cast v0, Lcom/android/server/SystemService;

    .line 145
    .line 146
    instance-of v1, v0, Lcom/android/server/am/ActivityManagerService$Lifecycle;

    .line 147
    .line 148
    if-eqz v1, :cond_85

    .line 149
    .line 150
    check-cast v0, Lcom/android/server/am/ActivityManagerService$Lifecycle;

    .line 151
    .line 152
    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService$Lifecycle;->getService()Lcom/android/server/am/ActivityManagerService;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    iput-object p1, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 157
    .line 158
    :cond_9d
    return-void
.end method


# virtual methods
.method public a([[Ljava/lang/String;Landroid/util/ArrayMap;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([[",
            "Ljava/lang/String;",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)V"
        }
    .end annotation

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/mediatek/duraspeed/policy/b;->c:Ljava/lang/reflect/Field;

    .line 7
    .line 8
    iget-object v2, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 9
    .line 10
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Lcom/android/server/am/ProcessList;

    .line 15
    .line 16
    iget-object v2, p0, Lcom/mediatek/duraspeed/policy/b;->d:Ljava/lang/reflect/Field;

    .line 17
    .line 18
    invoke-static {v2, v1}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Ljava/util/ArrayList;

    .line 23
    .line 24
    new-instance v2, Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 27
    .line 28
    .line 29
    iget-object v3, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 30
    .line 31
    monitor-enter v3

    .line 32
    :try_start_1f
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    :cond_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    const/4 v5, 0x0

    .line 41
    if-eqz v4, :cond_7c

    .line 42
    .line 43
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    check-cast v4, Lcom/android/server/am/ProcessRecord;

    .line 48
    .line 49
    iget-object v6, p0, Lcom/mediatek/duraspeed/policy/b;->e:Ljava/lang/reflect/Field;

    .line 50
    .line 51
    invoke-static {v6, v4}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v6

    .line 55
    check-cast v6, Ljava/lang/Integer;

    .line 56
    .line 57
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 58
    .line 59
    .line 60
    iget-object v7, v4, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 61
    .line 62
    invoke-interface {v2, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    iget-object v6, p0, Lcom/mediatek/duraspeed/policy/b;->g:Ljava/lang/reflect/Field;

    .line 66
    .line 67
    invoke-static {v6, v4}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v6

    .line 71
    check-cast v6, Lcom/android/server/am/ProcessStateRecord;

    .line 72
    .line 73
    iget-object v7, p0, Lcom/mediatek/duraspeed/policy/b;->h:Ljava/lang/reflect/Method;

    .line 74
    .line 75
    new-array v8, v5, [Ljava/lang/Object;

    .line 76
    .line 77
    invoke-static {v7, v6, v8}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v6

    .line 81
    check-cast v6, Ljava/lang/Integer;

    .line 82
    .line 83
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    iget-object v7, p0, Lcom/mediatek/duraspeed/policy/b;->f:Ljava/lang/reflect/Method;

    .line 88
    .line 89
    new-array v8, v5, [Ljava/lang/Object;

    .line 90
    .line 91
    invoke-static {v7, v4, v8}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    check-cast v4, [Ljava/lang/String;

    .line 96
    .line 97
    array-length v7, v4

    .line 98
    :goto_61
    if-ge v5, v7, :cond_23

    .line 99
    .line 100
    aget-object v8, v4, v5

    .line 101
    .line 102
    invoke-virtual {p2, v8}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v8

    .line 106
    check-cast v8, Lcom/mediatek/duraspeed/manager/a;

    .line 107
    .line 108
    if-eqz v8, :cond_79

    .line 109
    .line 110
    iget v9, v8, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 111
    .line 112
    invoke-static {v6, v9}, Ljava/lang/Math;->min(II)I

    .line 113
    .line 114
    .line 115
    move-result v9

    .line 116
    iput v9, v8, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 117
    .line 118
    goto :goto_79

    .line 119
    :catchall_76
    move-exception p0

    .line 120
    goto/16 :goto_15e

    .line 121
    .line 122
    :cond_79
    :goto_79
    add-int/lit8 v5, v5, 0x1

    .line 123
    .line 124
    goto :goto_61

    .line 125
    :cond_7c
    monitor-exit v3
    :try_end_7d
    .catchall {:try_start_1f .. :try_end_7d} :catchall_76

    .line 126
    aget-object v1, p1, v5

    .line 127
    .line 128
    array-length v3, v1

    .line 129
    move v4, v5

    .line 130
    :goto_81
    const/4 v6, 0x1

    .line 131
    if-ge v4, v3, :cond_d1

    .line 132
    .line 133
    aget-object v7, v1, v4

    .line 134
    .line 135
    if-eqz v7, :cond_ce

    .line 136
    .line 137
    invoke-virtual {p2, v7}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v8

    .line 141
    check-cast v8, Lcom/mediatek/duraspeed/manager/a;

    .line 142
    .line 143
    if-eqz v8, :cond_97

    .line 144
    .line 145
    iget v8, v8, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 146
    .line 147
    if-lez v8, :cond_97

    .line 148
    .line 149
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    :cond_97
    iget-object v8, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 153
    .line 154
    invoke-static {v8}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 155
    .line 156
    .line 157
    move-result-object v8

    .line 158
    invoke-virtual {v8, v7}, Lb/b;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v8

    .line 162
    if-nez v8, :cond_a5

    .line 163
    .line 164
    const-string v8, "0"

    .line 165
    .line 166
    :cond_a5
    iget-object v9, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 167
    .line 168
    invoke-static {v9}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 169
    .line 170
    .line 171
    move-result-object v9

    .line 172
    invoke-virtual {v9, v7}, Lb/c;->d(Ljava/lang/String;)Z

    .line 173
    .line 174
    .line 175
    move-result v9

    .line 176
    if-nez v9, :cond_bc

    .line 177
    .line 178
    iget-object v8, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 179
    .line 180
    invoke-static {v8}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 181
    .line 182
    .line 183
    move-result-object v8

    .line 184
    invoke-virtual {v8, v7, v6}, Lb/c;->g(Ljava/lang/String;I)V

    .line 185
    .line 186
    .line 187
    const-string v8, "1"

    .line 188
    .line 189
    :cond_bc
    iget-object v6, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 190
    .line 191
    iget-object v9, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 192
    .line 193
    invoke-static {v6, v9, v7}, Lb/c;->f(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Ljava/lang/String;)V

    .line 194
    .line 195
    .line 196
    iget-object v6, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 197
    .line 198
    invoke-static {v6}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 199
    .line 200
    .line 201
    move-result-object v6

    .line 202
    const-string v9, "restricted"

    .line 203
    .line 204
    invoke-virtual {v6, v7, v9, v8}, Lb/b;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    :cond_ce
    add-int/lit8 v4, v4, 0x1

    .line 208
    .line 209
    goto :goto_81

    .line 210
    :cond_d1
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 211
    .line 212
    .line 213
    move-result v1

    .line 214
    if-lez v1, :cond_dc

    .line 215
    .line 216
    iget-object v1, p0, Lcom/mediatek/duraspeed/policy/b;->b:Lcom/mediatek/duraspeed/suppress/a;

    .line 217
    .line 218
    invoke-virtual {v1, v0}, Lcom/mediatek/duraspeed/suppress/a;->b(Ljava/util/List;)V

    .line 219
    .line 220
    .line 221
    :cond_dc
    aget-object p1, p1, v6

    .line 222
    .line 223
    array-length v0, p1

    .line 224
    move v1, v5

    .line 225
    :goto_e0
    if-ge v1, v0, :cond_15d

    .line 226
    .line 227
    aget-object v3, p1, v1

    .line 228
    .line 229
    if-eqz v3, :cond_15a

    .line 230
    .line 231
    invoke-virtual {p2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    move-result-object v4

    .line 235
    check-cast v4, Lcom/mediatek/duraspeed/manager/a;

    .line 236
    .line 237
    iget-object v7, v4, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 238
    .line 239
    monitor-enter v7

    .line 240
    :try_start_ef
    iget-object v8, v4, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 241
    .line 242
    invoke-virtual {v8}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 243
    .line 244
    .line 245
    move-result-object v8

    .line 246
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 247
    .line 248
    .line 249
    move-result-object v8

    .line 250
    :cond_f9
    :goto_f9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 251
    .line 252
    .line 253
    move-result v9

    .line 254
    if-eqz v9, :cond_11f

    .line 255
    .line 256
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    move-result-object v9

    .line 260
    check-cast v9, Ljava/lang/String;

    .line 261
    .line 262
    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 263
    .line 264
    .line 265
    move-result-object v9

    .line 266
    check-cast v9, Ljava/lang/Integer;

    .line 267
    .line 268
    if-nez v9, :cond_10f

    .line 269
    .line 270
    move v9, v5

    .line 271
    goto :goto_113

    .line 272
    :cond_10f
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 273
    .line 274
    .line 275
    move-result v9

    .line 276
    :goto_113
    iget v10, v4, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 277
    .line 278
    if-lez v10, :cond_f9

    .line 279
    .line 280
    if-lez v9, :cond_f9

    .line 281
    .line 282
    invoke-static {v9}, Landroid/os/Process;->killProcessQuiet(I)V

    .line 283
    .line 284
    .line 285
    goto :goto_f9

    .line 286
    :catchall_11d
    move-exception p0

    .line 287
    goto :goto_158

    .line 288
    :cond_11f
    monitor-exit v7
    :try_end_120
    .catchall {:try_start_ef .. :try_end_120} :catchall_11d

    .line 289
    iget-object v4, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 290
    .line 291
    invoke-static {v4}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 292
    .line 293
    .line 294
    move-result-object v4

    .line 295
    invoke-virtual {v4, v3}, Lb/b;->g(Ljava/lang/String;)Ljava/lang/String;

    .line 296
    .line 297
    .line 298
    move-result-object v4

    .line 299
    if-nez v4, :cond_12e

    .line 300
    .line 301
    const-string v4, "0"

    .line 302
    .line 303
    :cond_12e
    iget-object v7, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 304
    .line 305
    invoke-static {v7}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 306
    .line 307
    .line 308
    move-result-object v7

    .line 309
    invoke-virtual {v7, v3}, Lb/c;->d(Ljava/lang/String;)Z

    .line 310
    .line 311
    .line 312
    move-result v7

    .line 313
    if-nez v7, :cond_145

    .line 314
    .line 315
    iget-object v4, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 316
    .line 317
    invoke-static {v4}, Lb/c;->b(Landroid/content/Context;)Lb/c;

    .line 318
    .line 319
    .line 320
    move-result-object v4

    .line 321
    invoke-virtual {v4, v3, v6}, Lb/c;->g(Ljava/lang/String;I)V

    .line 322
    .line 323
    .line 324
    const-string v4, "1"

    .line 325
    .line 326
    :cond_145
    iget-object v7, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 327
    .line 328
    iget-object v8, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 329
    .line 330
    invoke-static {v7, v8, v3}, Lb/c;->f(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Ljava/lang/String;)V

    .line 331
    .line 332
    .line 333
    iget-object v7, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 334
    .line 335
    invoke-static {v7}, Lb/b;->c(Landroid/content/Context;)Lb/b;

    .line 336
    .line 337
    .line 338
    move-result-object v7

    .line 339
    const-string v8, "restricted"

    .line 340
    .line 341
    invoke-virtual {v7, v3, v8, v4}, Lb/b;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 342
    .line 343
    .line 344
    goto :goto_15a

    .line 345
    :goto_158
    :try_start_158
    monitor-exit v7
    :try_end_159
    .catchall {:try_start_158 .. :try_end_159} :catchall_11d

    .line 346
    throw p0

    .line 347
    :cond_15a
    :goto_15a
    add-int/lit8 v1, v1, 0x1

    .line 348
    .line 349
    goto :goto_e0

    .line 350
    :cond_15d
    return-void

    .line 351
    :goto_15e
    :try_start_15e
    monitor-exit v3
    :try_end_15f
    .catchall {:try_start_15e .. :try_end_15f} :catchall_76

    .line 352
    throw p0
.end method

.method public b(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->b:Lcom/mediatek/duraspeed/suppress/a;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lcom/mediatek/duraspeed/suppress/a;->a(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/policy/b;->a:Landroid/content/Context;

    .line 7
    .line 8
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 9
    .line 10
    invoke-static {v0, p0, p1}, Lb/c;->f(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public getAms()Lcom/android/server/am/ActivityManagerService;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 2
    .line 3
    return-object p0
.end method

.method public setAms(Lcom/android/server/am/ActivityManagerService;)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/policy/b;->i:Lcom/android/server/am/ActivityManagerService;

    .line 2
    .line 3
    return-void
.end method
