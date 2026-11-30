.class public Lcom/mediatek/duraspeed/collector/h;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# static fields
.field private static final t:I = 0xc8

.field private static final u:Ljava/lang/String; = "com.mediatek.MemEater"

.field private static final v:Ljava/lang/String; = "cpu.cpueater"


# instance fields
.field private b:Ljava/lang/reflect/Field;

.field private c:Ljava/lang/reflect/Field;

.field private d:Ljava/lang/reflect/Field;

.field private e:Ljava/lang/reflect/Method;

.field private f:Ljava/lang/reflect/Field;

.field private g:Ljava/lang/reflect/Field;

.field private h:Ljava/lang/reflect/Field;

.field private i:Ljava/lang/reflect/Field;

.field private j:Ljava/lang/reflect/Field;

.field private k:Ljava/lang/reflect/Field;

.field private l:Ljava/lang/reflect/Field;

.field private m:Ljava/lang/reflect/Field;

.field private n:Ljava/lang/reflect/Field;

.field private o:Ljava/lang/reflect/Method;

.field private p:Lcom/android/server/am/ActivityManagerService;

.field private q:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private r:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private s:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->w()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/collector/h;->s:Z

    .line 9
    .line 10
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 11
    .line 12
    new-instance p1, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 15
    .line 16
    .line 17
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/h;->q:Ljava/util/ArrayList;

    .line 18
    .line 19
    new-instance p1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/h;->r:Ljava/util/ArrayList;

    .line 25
    .line 26
    return-void
.end method

.method private j(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/h;->r:Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_d

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/h;->r:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    :cond_d
    return-void
.end method

.method private k(Lcom/mediatek/duraspeed/manager/a;Ljava/util/ArrayList;Landroid/util/ArraySet;Ljava/util/ArrayList;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mediatek/duraspeed/manager/a;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/am/ConnectionRecord;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/ContentProviderConnection;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_37

    const/4 v1, 0x1

    .line 1
    :try_start_4
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/ActivityRecord;

    if-eqz v2, :cond_8

    .line 2
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->inMultiWindowMode()Z

    move-result v2
    :try_end_1a
    .catch Ljava/util/ConcurrentModificationException; {:try_start_4 .. :try_end_1a} :catch_1e

    if-eqz v2, :cond_8

    move v0, v1

    goto :goto_37

    :catch_1e
    move-exception p2

    .line 3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "updateProcessConnections ConcurrentModificationException: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    invoke-virtual {p2}, Ljava/util/ConcurrentModificationException;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 5
    invoke-static {p0, v1, p2}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 6
    :cond_37
    :goto_37
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    iget v2, p1, Lcom/mediatek/duraspeed/manager/a;->d:I

    if-eqz v2, :cond_4d

    if-lez v2, :cond_d6

    const/16 v3, 0xc8

    if-ge v2, v3, :cond_d6

    if-eqz v0, :cond_d6

    .line 9
    :cond_4d
    iget-object v0, p1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mediatek/duraspeed/collector/h;->j(Ljava/lang/String;)V

    .line 10
    invoke-virtual {p2}, Ljava/util/ArrayList;->clear()V

    .line 11
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    if-eqz p3, :cond_9b

    .line 12
    invoke-virtual {p3}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_5e
    :goto_5e
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9b

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ConnectionRecord;

    .line 13
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->j:Ljava/lang/reflect/Field;

    invoke-static {v2, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/AppBindRecord;

    if-eqz v0, :cond_5e

    .line 14
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->k:Ljava/lang/reflect/Field;

    invoke-static {v2, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ServiceRecord;

    if-eqz v0, :cond_5e

    .line 15
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->l:Ljava/lang/reflect/Field;

    invoke-static {v2, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 16
    iget-object v2, p1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e

    .line 17
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5e

    .line 18
    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 19
    invoke-direct {p0, v0}, Lcom/mediatek/duraspeed/collector/h;->j(Ljava/lang/String;)V

    goto :goto_5e

    :cond_9b
    if-eqz p4, :cond_d6

    .line 20
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_a1
    :goto_a1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_d6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/android/server/am/ContentProviderConnection;

    .line 21
    iget-object p4, p3, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    if-eqz p4, :cond_a1

    invoke-virtual {p4}, Lcom/android/server/am/ContentProviderRecord;->getComponentName()Landroid/content/ComponentName;

    move-result-object p4

    if-eqz p4, :cond_a1

    .line 22
    iget-object p3, p3, Lcom/android/server/am/ContentProviderConnection;->provider:Lcom/android/server/am/ContentProviderRecord;

    invoke-virtual {p3}, Lcom/android/server/am/ContentProviderRecord;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p3

    .line 23
    iget-object p4, p1, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    invoke-virtual {p4, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_a1

    .line 24
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_a1

    .line 25
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 26
    invoke-direct {p0, p3}, Lcom/mediatek/duraspeed/collector/h;->j(Ljava/lang/String;)V

    goto :goto_a1

    :cond_d6
    return-void
.end method


# virtual methods
.method public h()V
    .registers 7

    .line 1
    const-class v0, Lcom/android/server/SystemServiceManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "mServices"

    .line 8
    .line 9
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-class v2, Lcom/android/server/am/ActivityManagerService;

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const-string v3, "mProcessList"

    .line 20
    .line 21
    invoke-static {v2, v3}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    iput-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->b:Ljava/lang/reflect/Field;

    .line 26
    .line 27
    const-class v2, Lcom/android/server/am/ProcessList;

    .line 28
    .line 29
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    const-string v3, "mLruProcesses"

    .line 34
    .line 35
    invoke-static {v2, v3}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    iput-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->c:Ljava/lang/reflect/Field;

    .line 40
    .line 41
    const-class v2, Lcom/android/server/am/ProcessRecord;

    .line 42
    .line 43
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    const-string v3, "mState"

    .line 48
    .line 49
    invoke-static {v2, v3}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    iput-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->d:Ljava/lang/reflect/Field;

    .line 54
    .line 55
    const-class v2, Lcom/android/server/am/ProcessStateRecord;

    .line 56
    .line 57
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    const/4 v3, 0x0

    .line 62
    new-array v4, v3, [Ljava/lang/Class;

    .line 63
    .line 64
    const-string v5, "getSetAdj"

    .line 65
    .line 66
    invoke-static {v2, v5, v4}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    iput-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->e:Ljava/lang/reflect/Method;

    .line 71
    .line 72
    const-class v2, Lcom/android/server/am/ProcessRecord;

    .line 73
    .line 74
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v2

    .line 78
    const-string v4, "mWindowProcessController"

    .line 79
    .line 80
    invoke-static {v2, v4}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    iput-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->f:Ljava/lang/reflect/Field;

    .line 85
    .line 86
    const-class v2, Lcom/android/server/wm/WindowProcessController;

    .line 87
    .line 88
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v2

    .line 92
    const-string v4, "mActivities"

    .line 93
    .line 94
    invoke-static {v2, v4}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    iput-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->g:Ljava/lang/reflect/Field;

    .line 99
    .line 100
    const-class v2, Lcom/android/server/am/ProcessRecord;

    .line 101
    .line 102
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    invoke-static {v2, v1}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->h:Ljava/lang/reflect/Field;

    .line 111
    .line 112
    const-class v1, Lcom/android/server/am/ProcessServiceRecord;

    .line 113
    .line 114
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    const-string v2, "mConnections"

    .line 119
    .line 120
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 121
    .line 122
    .line 123
    move-result-object v1

    .line 124
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->i:Ljava/lang/reflect/Field;

    .line 125
    .line 126
    const-class v1, Lcom/android/server/am/ConnectionRecord;

    .line 127
    .line 128
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    const-string v2, "binding"

    .line 133
    .line 134
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 135
    .line 136
    .line 137
    move-result-object v1

    .line 138
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->j:Ljava/lang/reflect/Field;

    .line 139
    .line 140
    const-class v1, Lcom/android/server/am/AppBindRecord;

    .line 141
    .line 142
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    const-string v2, "service"

    .line 147
    .line 148
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 149
    .line 150
    .line 151
    move-result-object v1

    .line 152
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->k:Ljava/lang/reflect/Field;

    .line 153
    .line 154
    const-class v1, Lcom/android/server/am/ServiceRecord;

    .line 155
    .line 156
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    const-string v2, "packageName"

    .line 161
    .line 162
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 163
    .line 164
    .line 165
    move-result-object v1

    .line 166
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->l:Ljava/lang/reflect/Field;

    .line 167
    .line 168
    const-class v1, Lcom/android/server/am/ProcessRecord;

    .line 169
    .line 170
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    const-string v2, "mProviders"

    .line 175
    .line 176
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 177
    .line 178
    .line 179
    move-result-object v1

    .line 180
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->m:Ljava/lang/reflect/Field;

    .line 181
    .line 182
    const-class v1, Lcom/android/server/am/ProcessProviderRecord;

    .line 183
    .line 184
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    const-string v2, "mConProviders"

    .line 189
    .line 190
    invoke-static {v1, v2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->n:Ljava/lang/reflect/Field;

    .line 195
    .line 196
    const-class v1, Lcom/android/server/am/ProcessRecord;

    .line 197
    .line 198
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 199
    .line 200
    .line 201
    move-result-object v1

    .line 202
    const-string v2, "getPackageList"

    .line 203
    .line 204
    new-array v3, v3, [Ljava/lang/Class;

    .line 205
    .line 206
    invoke-static {v1, v2, v3}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->o:Ljava/lang/reflect/Method;

    .line 211
    .line 212
    const-class v1, Lcom/android/server/SystemServiceManager;

    .line 213
    .line 214
    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v1

    .line 218
    check-cast v1, Lcom/android/server/SystemServiceManager;

    .line 219
    .line 220
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    check-cast v0, Ljava/util/List;

    .line 225
    .line 226
    if-eqz v0, :cond_ff

    .line 227
    .line 228
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 229
    .line 230
    .line 231
    move-result-object v0

    .line 232
    :cond_e7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 233
    .line 234
    .line 235
    move-result v1

    .line 236
    if-eqz v1, :cond_ff

    .line 237
    .line 238
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    check-cast v1, Lcom/android/server/SystemService;

    .line 243
    .line 244
    instance-of v2, v1, Lcom/android/server/am/ActivityManagerService$Lifecycle;

    .line 245
    .line 246
    if-eqz v2, :cond_e7

    .line 247
    .line 248
    check-cast v1, Lcom/android/server/am/ActivityManagerService$Lifecycle;

    .line 249
    .line 250
    invoke-virtual {v1}, Lcom/android/server/am/ActivityManagerService$Lifecycle;->getService()Lcom/android/server/am/ActivityManagerService;

    .line 251
    .line 252
    .line 253
    move-result-object v0

    .line 254
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/h;->p:Lcom/android/server/am/ActivityManagerService;

    .line 255
    .line 256
    :cond_ff
    return-void
.end method

.method public i(Landroid/util/ArrayMap;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/h;->b:Ljava/lang/reflect/Field;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->p:Lcom/android/server/am/ActivityManagerService;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lcom/android/server/am/ProcessList;

    .line 10
    .line 11
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->c:Ljava/lang/reflect/Field;

    .line 12
    .line 13
    invoke-static {v1, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-eqz v2, :cond_2b

    .line 32
    .line 33
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    check-cast v2, Lcom/mediatek/duraspeed/manager/a;

    .line 38
    .line 39
    const/16 v3, 0x2710

    .line 40
    .line 41
    iput v3, v2, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 42
    .line 43
    goto :goto_1a

    .line 44
    :cond_2b
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->p:Lcom/android/server/am/ActivityManagerService;

    .line 45
    .line 46
    monitor-enter v1

    .line 47
    :try_start_2e
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/h;->r:Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    :cond_37
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_c3

    .line 61
    .line 62
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    check-cast v2, Lcom/android/server/am/ProcessRecord;

    .line 67
    .line 68
    iget-object v3, p0, Lcom/mediatek/duraspeed/collector/h;->d:Ljava/lang/reflect/Field;

    .line 69
    .line 70
    invoke-static {v3, v2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    check-cast v3, Lcom/android/server/am/ProcessStateRecord;

    .line 75
    .line 76
    iget-object v4, p0, Lcom/mediatek/duraspeed/collector/h;->e:Ljava/lang/reflect/Method;

    .line 77
    .line 78
    const/4 v5, 0x0

    .line 79
    new-array v6, v5, [Ljava/lang/Object;

    .line 80
    .line 81
    invoke-static {v4, v3, v6}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    check-cast v3, Ljava/lang/Integer;

    .line 86
    .line 87
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 88
    .line 89
    .line 90
    move-result v3

    .line 91
    iget-object v4, p0, Lcom/mediatek/duraspeed/collector/h;->f:Ljava/lang/reflect/Field;

    .line 92
    .line 93
    invoke-static {v4, v2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v4

    .line 97
    check-cast v4, Lcom/android/server/wm/WindowProcessController;

    .line 98
    .line 99
    iget-object v6, p0, Lcom/mediatek/duraspeed/collector/h;->g:Ljava/lang/reflect/Field;

    .line 100
    .line 101
    invoke-static {v6, v4}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v4

    .line 105
    check-cast v4, Ljava/util/ArrayList;

    .line 106
    .line 107
    iget-object v6, p0, Lcom/mediatek/duraspeed/collector/h;->h:Ljava/lang/reflect/Field;

    .line 108
    .line 109
    invoke-static {v6, v2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object v6

    .line 113
    check-cast v6, Lcom/android/server/am/ProcessServiceRecord;

    .line 114
    .line 115
    iget-object v7, p0, Lcom/mediatek/duraspeed/collector/h;->i:Ljava/lang/reflect/Field;

    .line 116
    .line 117
    invoke-static {v7, v6}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v6

    .line 121
    check-cast v6, Landroid/util/ArraySet;

    .line 122
    .line 123
    iget-object v7, p0, Lcom/mediatek/duraspeed/collector/h;->m:Ljava/lang/reflect/Field;

    .line 124
    .line 125
    invoke-static {v7, v2}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v7

    .line 129
    check-cast v7, Lcom/android/server/am/ProcessProviderRecord;

    .line 130
    .line 131
    iget-object v8, p0, Lcom/mediatek/duraspeed/collector/h;->n:Ljava/lang/reflect/Field;

    .line 132
    .line 133
    invoke-static {v8, v7}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    check-cast v7, Ljava/util/ArrayList;

    .line 138
    .line 139
    iget-object v8, p0, Lcom/mediatek/duraspeed/collector/h;->o:Ljava/lang/reflect/Method;

    .line 140
    .line 141
    new-array v9, v5, [Ljava/lang/Object;

    .line 142
    .line 143
    invoke-static {v8, v2, v9}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object v8

    .line 147
    check-cast v8, [Ljava/lang/String;

    .line 148
    .line 149
    array-length v9, v8

    .line 150
    :goto_95
    if-ge v5, v9, :cond_37

    .line 151
    .line 152
    aget-object v10, v8, v5

    .line 153
    .line 154
    invoke-virtual {p1, v10}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v11

    .line 158
    check-cast v11, Lcom/mediatek/duraspeed/manager/a;

    .line 159
    .line 160
    if-eqz v11, :cond_c0

    .line 161
    .line 162
    if-eqz v10, :cond_b1

    .line 163
    .line 164
    iget-object v12, v2, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 165
    .line 166
    invoke-virtual {v10, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result v10

    .line 170
    if-eqz v10, :cond_b1

    .line 171
    .line 172
    iput v3, v11, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 173
    .line 174
    goto :goto_bd

    .line 175
    :catchall_ae
    move-exception p0

    .line 176
    goto/16 :goto_137

    .line 177
    .line 178
    :cond_b1
    sget-boolean v10, Lcom/mediatek/duraspeed/utils/c;->B:Z

    .line 179
    .line 180
    if-nez v10, :cond_bd

    .line 181
    .line 182
    if-gtz v3, :cond_bd

    .line 183
    .line 184
    iget v10, v11, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 185
    .line 186
    if-ge v3, v10, :cond_bd

    .line 187
    .line 188
    iput v3, v11, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 189
    .line 190
    :cond_bd
    :goto_bd
    invoke-direct {p0, v11, v4, v6, v7}, Lcom/mediatek/duraspeed/collector/h;->k(Lcom/mediatek/duraspeed/manager/a;Ljava/util/ArrayList;Landroid/util/ArraySet;Ljava/util/ArrayList;)V

    .line 191
    .line 192
    .line 193
    :cond_c0
    add-int/lit8 v5, v5, 0x1

    .line 194
    .line 195
    goto :goto_95

    .line 196
    :cond_c3
    monitor-exit v1
    :try_end_c4
    .catchall {:try_start_2e .. :try_end_c4} :catchall_ae

    .line 197
    invoke-virtual {p1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    :cond_cc
    :goto_cc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 206
    .line 207
    .line 208
    move-result v1

    .line 209
    if-eqz v1, :cond_136

    .line 210
    .line 211
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    check-cast v1, Ljava/lang/String;

    .line 216
    .line 217
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    move-result-object v2

    .line 221
    check-cast v2, Lcom/mediatek/duraspeed/manager/a;

    .line 222
    .line 223
    if-eqz v1, :cond_f1

    .line 224
    .line 225
    const-string v3, "com.mediatek.MemEater"

    .line 226
    .line 227
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 228
    .line 229
    .line 230
    move-result v3

    .line 231
    if-nez v3, :cond_cc

    .line 232
    .line 233
    const-string v3, "cpu.cpueater"

    .line 234
    .line 235
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 236
    .line 237
    .line 238
    move-result v3

    .line 239
    if-eqz v3, :cond_f1

    .line 240
    .line 241
    goto :goto_cc

    .line 242
    :cond_f1
    if-eqz v2, :cond_cc

    .line 243
    .line 244
    iget-boolean v3, p0, Lcom/mediatek/duraspeed/collector/h;->s:Z

    .line 245
    .line 246
    const/16 v4, 0xc8

    .line 247
    .line 248
    if-eqz v3, :cond_121

    .line 249
    .line 250
    iget v3, v2, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 251
    .line 252
    if-gt v3, v4, :cond_10c

    .line 253
    .line 254
    sget-object v3, Lcom/mediatek/duraspeed/utils/c;->p:Ljava/util/List;

    .line 255
    .line 256
    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 257
    .line 258
    .line 259
    move-result v1

    .line 260
    if-eqz v1, :cond_10c

    .line 261
    .line 262
    iget v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 263
    .line 264
    or-int/lit16 v1, v1, 0x2000

    .line 265
    .line 266
    iput v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 267
    .line 268
    goto :goto_cc

    .line 269
    :cond_10c
    iget v1, v2, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 270
    .line 271
    if-lez v1, :cond_11a

    .line 272
    .line 273
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->r:Ljava/util/ArrayList;

    .line 274
    .line 275
    iget-object v3, v2, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    .line 276
    .line 277
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 278
    .line 279
    .line 280
    move-result v1

    .line 281
    if-eqz v1, :cond_cc

    .line 282
    .line 283
    :cond_11a
    iget v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 284
    .line 285
    or-int/lit16 v1, v1, 0x2000

    .line 286
    .line 287
    iput v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 288
    .line 289
    goto :goto_cc

    .line 290
    :cond_121
    iget v1, v2, Lcom/mediatek/duraspeed/manager/a;->d:I

    .line 291
    .line 292
    if-le v1, v4, :cond_12f

    .line 293
    .line 294
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/h;->r:Ljava/util/ArrayList;

    .line 295
    .line 296
    iget-object v3, v2, Lcom/mediatek/duraspeed/manager/a;->a:Ljava/lang/String;

    .line 297
    .line 298
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 299
    .line 300
    .line 301
    move-result v1

    .line 302
    if-eqz v1, :cond_cc

    .line 303
    .line 304
    :cond_12f
    iget v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 305
    .line 306
    or-int/lit16 v1, v1, 0x2000

    .line 307
    .line 308
    iput v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 309
    .line 310
    goto :goto_cc

    .line 311
    :cond_136
    return-void

    .line 312
    :goto_137
    :try_start_137
    monitor-exit v1
    :try_end_138
    .catchall {:try_start_137 .. :try_end_138} :catchall_ae

    .line 313
    throw p0
.end method
