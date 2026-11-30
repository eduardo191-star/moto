.class public Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;,
        Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;
    }
.end annotation


# static fields
.field private static final n:I = 0x0

.field private static final o:I = 0x7530

.field private static final p:I = 0x1


# instance fields
.field private b:Landroid/os/Handler;

.field private c:Landroid/app/ActivityManager;

.field private d:Landroid/telephony/TelephonyManager;

.field private e:Landroid/app/usage/NetworkStatsManager;

.field private f:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;"
        }
    .end annotation
.end field

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;"
        }
    .end annotation
.end field

.field private j:J

.field private k:J

.field private l:Z

.field private m:J


# direct methods
.method public constructor <init>(Landroid/app/ActivityManager;Landroid/app/usage/NetworkStatsManager;Landroid/telephony/TelephonyManager;Landroid/os/Looper;)V
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 6
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    const-wide/16 v0, 0x7530

    .line 7
    iput-wide v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 8
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->c:Landroid/app/ActivityManager;

    .line 9
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->e:Landroid/app/usage/NetworkStatsManager;

    .line 10
    iput-object p3, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->d:Landroid/telephony/TelephonyManager;

    .line 11
    new-instance p1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;

    invoke-direct {p1, p0, p4}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;-><init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    const-wide/16 v0, 0x7530

    .line 2
    iput-wide v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 3
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 4
    new-instance p1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;

    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$a;-><init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 5
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    const-string p2, "activity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->c:Landroid/app/ActivityManager;

    return-void
.end method

.method static bridge synthetic j(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;)J
    .registers 3

    .line 1
    iget-wide v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 2
    .line 3
    return-wide v0
.end method

.method private k()Ljava/util/List;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-wide v2, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->j:J

    .line 6
    .line 7
    sub-long v4, v0, v2

    .line 8
    .line 9
    iget-wide v6, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->k:J

    .line 10
    .line 11
    sub-long/2addr v0, v6

    .line 12
    const-wide/16 v6, 0x0

    .line 13
    .line 14
    cmp-long v2, v2, v6

    .line 15
    .line 16
    if-nez v2, :cond_17

    .line 17
    .line 18
    new-instance p0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 21
    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_17
    const/4 v2, 0x1

    .line 25
    invoke-virtual {p0, v2}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->statsTraffic(I)Ljava/util/List;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    const/4 v3, 0x0

    .line 30
    invoke-virtual {p0, v3}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->statsTraffic(I)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    iget-wide v7, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 35
    .line 36
    cmp-long v9, v0, v7

    .line 37
    .line 38
    const-wide/16 v10, 0x2

    .line 39
    .line 40
    if-ltz v9, :cond_3b

    .line 41
    .line 42
    mul-long/2addr v7, v10

    .line 43
    cmp-long v7, v0, v7

    .line 44
    .line 45
    if-gez v7, :cond_3b

    .line 46
    .line 47
    iget-object v4, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->h:Ljava/util/List;

    .line 48
    .line 49
    invoke-direct {p0, v2, v4}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    iget-object v4, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->i:Ljava/util/List;

    .line 54
    .line 55
    invoke-direct {p0, v6, v4}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    goto :goto_54

    .line 60
    :cond_3b
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->f:Ljava/util/List;

    .line 61
    .line 62
    invoke-direct {p0, v2, v0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->g:Ljava/util/List;

    .line 67
    .line 68
    invoke-direct {p0, v6, v0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    iget-wide v6, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 73
    .line 74
    mul-long v8, v6, v10

    .line 75
    .line 76
    cmp-long v1, v4, v8

    .line 77
    .line 78
    if-lez v1, :cond_51

    .line 79
    .line 80
    mul-long v4, v6, v10

    .line 81
    .line 82
    :cond_51
    move-wide v13, v4

    .line 83
    move-object v4, v0

    .line 84
    move-wide v0, v13

    .line 85
    :goto_54
    new-instance v5, Ljava/util/ArrayList;

    .line 86
    .line 87
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 88
    .line 89
    .line 90
    invoke-interface {v5, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 91
    .line 92
    .line 93
    move v2, v3

    .line 94
    :goto_5d
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 95
    .line 96
    .line 97
    move-result v6

    .line 98
    if-ge v2, v6, :cond_9a

    .line 99
    .line 100
    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v6

    .line 104
    check-cast v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 105
    .line 106
    move v7, v3

    .line 107
    :goto_6a
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 108
    .line 109
    .line 110
    move-result v8

    .line 111
    if-ge v7, v8, :cond_8e

    .line 112
    .line 113
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v8

    .line 117
    check-cast v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 118
    .line 119
    iget v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 120
    .line 121
    iget v10, v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 122
    .line 123
    if-ne v9, v10, :cond_8b

    .line 124
    .line 125
    iget-wide v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 126
    .line 127
    iget-wide v11, v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 128
    .line 129
    add-long/2addr v9, v11

    .line 130
    iput-wide v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 131
    .line 132
    iget-wide v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 133
    .line 134
    iget-wide v11, v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 135
    .line 136
    add-long/2addr v9, v11

    .line 137
    iput-wide v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 138
    .line 139
    goto :goto_8e

    .line 140
    :cond_8b
    add-int/lit8 v7, v7, 0x1

    .line 141
    .line 142
    goto :goto_6a

    .line 143
    :cond_8e
    :goto_8e
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 144
    .line 145
    .line 146
    move-result v8

    .line 147
    if-ne v7, v8, :cond_97

    .line 148
    .line 149
    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    :cond_97
    add-int/lit8 v2, v2, 0x1

    .line 153
    .line 154
    goto :goto_5d

    .line 155
    :cond_9a
    new-instance v2, Ljava/util/ArrayList;

    .line 156
    .line 157
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 158
    .line 159
    .line 160
    :goto_9f
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 161
    .line 162
    .line 163
    move-result v4

    .line 164
    if-ge v3, v4, :cond_c5

    .line 165
    .line 166
    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v4

    .line 170
    check-cast v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 171
    .line 172
    iget-wide v6, v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 173
    .line 174
    cmp-long v6, v6, v0

    .line 175
    .line 176
    if-gtz v6, :cond_b7

    .line 177
    .line 178
    iget-wide v6, v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 179
    .line 180
    cmp-long v6, v6, v0

    .line 181
    .line 182
    if-lez v6, :cond_c2

    .line 183
    .line 184
    :cond_b7
    iget v4, v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 185
    .line 186
    invoke-direct {p0, v4}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->l(I)Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v4

    .line 190
    if-eqz v4, :cond_c2

    .line 191
    .line 192
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    :cond_c2
    add-int/lit8 v3, v3, 0x1

    .line 196
    .line 197
    goto :goto_9f

    .line 198
    :cond_c5
    return-object v2
.end method

.method private l(I)Ljava/lang/String;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->c:Landroid/app/ActivityManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    const/4 v2, 0x0

    .line 16
    if-eqz v1, :cond_54

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 23
    .line 24
    iget v3, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    .line 25
    .line 26
    if-ne v3, p1, :cond_a

    .line 27
    .line 28
    iget-object v0, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pkgList:[Ljava/lang/String;

    .line 29
    .line 30
    if-eqz v0, :cond_54

    .line 31
    .line 32
    array-length v1, v0

    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x1

    .line 35
    if-ne v1, v4, :cond_27

    .line 36
    .line 37
    aget-object v2, v0, v3

    .line 38
    .line 39
    goto :goto_54

    .line 40
    :cond_27
    :goto_27
    array-length v1, v0

    .line 41
    if-ge v3, v1, :cond_54

    .line 42
    .line 43
    :try_start_2a
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 44
    .line 45
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    aget-object v5, v0, v3

    .line 50
    .line 51
    invoke-virtual {v1, v5, v4}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 56
    .line 57
    if-ne v1, p1, :cond_51

    .line 58
    .line 59
    aget-object v2, v0, v3
    :try_end_3c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2a .. :try_end_3c} :catch_3d

    .line 60
    .line 61
    goto :goto_54

    .line 62
    :catch_3d
    new-instance v1, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    .line 66
    .line 67
    const-string v5, "Can not find package:"

    .line 68
    .line 69
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-static {p0, v1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    :cond_51
    add-int/lit8 v3, v3, 0x1

    .line 83
    .line 84
    goto :goto_27

    .line 85
    :cond_54
    :goto_54
    return-object v2
.end method

.method private m(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;",
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;"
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
    if-nez p1, :cond_8

    .line 7
    .line 8
    return-object v0

    .line 9
    :cond_8
    if-nez p2, :cond_e

    .line 10
    .line 11
    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 12
    .line 13
    .line 14
    return-object v0

    .line 15
    :cond_e
    const/4 v1, 0x0

    .line 16
    move v2, v1

    .line 17
    :goto_10
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-ge v2, v3, :cond_7a

    .line 22
    .line 23
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    check-cast v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 28
    .line 29
    move v4, v1

    .line 30
    :goto_1d
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    if-ge v4, v5, :cond_5d

    .line 35
    .line 36
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v5

    .line 40
    check-cast v5, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 41
    .line 42
    iget v6, v5, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 43
    .line 44
    iget v7, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 45
    .line 46
    if-ne v6, v7, :cond_5a

    .line 47
    .line 48
    iget-wide v6, v5, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 49
    .line 50
    iget-wide v8, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 51
    .line 52
    cmp-long v6, v6, v8

    .line 53
    .line 54
    if-nez v6, :cond_3f

    .line 55
    .line 56
    iget-wide v6, v5, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 57
    .line 58
    iget-wide v8, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 59
    .line 60
    cmp-long v6, v6, v8

    .line 61
    .line 62
    if-eqz v6, :cond_5d

    .line 63
    .line 64
    :cond_3f
    new-instance v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 65
    .line 66
    invoke-direct {v6, p0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;-><init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;)V

    .line 67
    .line 68
    .line 69
    iget v7, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 70
    .line 71
    iput v7, v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 72
    .line 73
    iget-wide v7, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 74
    .line 75
    iget-wide v9, v5, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 76
    .line 77
    sub-long/2addr v7, v9

    .line 78
    iput-wide v7, v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 79
    .line 80
    iget-wide v7, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 81
    .line 82
    iget-wide v9, v5, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 83
    .line 84
    sub-long/2addr v7, v9

    .line 85
    iput-wide v7, v6, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 86
    .line 87
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    goto :goto_5d

    .line 91
    :cond_5a
    add-int/lit8 v4, v4, 0x1

    .line 92
    .line 93
    goto :goto_1d

    .line 94
    :cond_5d
    :goto_5d
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    if-ne v4, v5, :cond_77

    .line 99
    .line 100
    new-instance v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 101
    .line 102
    invoke-direct {v4, p0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;-><init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;)V

    .line 103
    .line 104
    .line 105
    iget v5, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 106
    .line 107
    iput v5, v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 108
    .line 109
    iget-wide v5, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 110
    .line 111
    iput-wide v5, v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 112
    .line 113
    iget-wide v5, v3, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 114
    .line 115
    iput-wide v5, v4, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    .line 116
    .line 117
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    :cond_77
    add-int/lit8 v2, v2, 0x1

    .line 121
    .line 122
    goto :goto_10

    .line 123
    :cond_7a
    return-object v0
.end method


# virtual methods
.method public c()V
    .registers 2

    .line 1
    invoke-super {p0}, Lcom/mediatek/duraspeed/collector/b;->c()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->l:Z

    .line 5
    .line 6
    if-eqz v0, :cond_11

    .line 7
    .line 8
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    .line 16
    .line 17
    .line 18
    :cond_11
    return-void
.end method

.method public d(Z)V
    .registers 3

    .line 1
    invoke-super {p0, p1}, Lcom/mediatek/duraspeed/collector/b;->d(Z)V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->l:Z

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    if-eqz p1, :cond_17

    .line 8
    .line 9
    iget-object p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 10
    .line 11
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    .line 21
    .line 22
    .line 23
    goto :goto_1c

    .line 24
    :cond_17
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 25
    .line 26
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 27
    .line 28
    .line 29
    :goto_1c
    return-void
.end method

.method public e()V
    .registers 2

    .line 1
    invoke-super {p0}, Lcom/mediatek/duraspeed/collector/b;->e()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public f()V
    .registers 5

    .line 1
    invoke-super {p0}, Lcom/mediatek/duraspeed/collector/b;->f()V

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->l:Z

    .line 5
    .line 6
    if-eqz v0, :cond_18

    .line 7
    .line 8
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    iget-wide v2, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 21
    .line 22
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 23
    .line 24
    .line 25
    :cond_18
    return-void
.end method

.method public getHandler()Landroid/os/Handler;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->b:Landroid/os/Handler;

    .line 2
    .line 3
    return-object p0
.end method

.method public i(Landroid/util/ArrayMap;)V
    .registers 4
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
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->k()Ljava/util/List;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :cond_8
    :goto_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_23

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    check-cast v0, Lcom/mediatek/duraspeed/manager/a;

    .line 26
    .line 27
    if-eqz v0, :cond_8

    .line 28
    .line 29
    iget v1, v0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 30
    .line 31
    or-int/lit8 v1, v1, 0x20

    .line 32
    .line 33
    iput v1, v0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 34
    .line 35
    goto :goto_8

    .line 36
    :cond_23
    return-void
.end method

.method public setStatsInterval(J)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-wide p1, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->m:J

    .line 2
    .line 3
    return-void
.end method

.method public statsTraffic(I)Ljava/util/List;
    .registers 13
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;",
            ">;"
        }
    .end annotation

    .line 7
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->d:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_10

    .line 8
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    const-string v1, "phone"

    .line 9
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->d:Landroid/telephony/TelephonyManager;

    .line 10
    :cond_10
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->e:Landroid/app/usage/NetworkStatsManager;

    if-nez v0, :cond_20

    .line 11
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    const-string v1, "netstats"

    .line 12
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/NetworkStatsManager;

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->e:Landroid/app/usage/NetworkStatsManager;

    .line 13
    :cond_20
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x1

    sub-long v7, v0, v2

    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    if-nez p1, :cond_36

    .line 15
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->d:Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;

    move-result-object v0

    :goto_34
    move-object v6, v0

    goto :goto_39

    .line 16
    :cond_36
    const-string v0, ""

    goto :goto_34

    .line 17
    :goto_39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 18
    :try_start_3f
    iget-object v4, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->e:Landroid/app/usage/NetworkStatsManager;

    move v5, p1

    invoke-virtual/range {v4 .. v10}, Landroid/app/usage/NetworkStatsManager;->querySummary(ILjava/lang/String;JJ)Landroid/app/usage/NetworkStats;

    move-result-object v1

    .line 19
    :goto_46
    invoke-virtual {v1}, Landroid/app/usage/NetworkStats;->hasNextBucket()Z

    move-result p1

    if-eqz p1, :cond_96

    .line 20
    new-instance p1, Landroid/app/usage/NetworkStats$Bucket;

    invoke-direct {p1}, Landroid/app/usage/NetworkStats$Bucket;-><init>()V

    .line 21
    invoke-virtual {v1, p1}, Landroid/app/usage/NetworkStats;->getNextBucket(Landroid/app/usage/NetworkStats$Bucket;)Z

    .line 22
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats$Bucket;->getUid()I

    move-result v2

    .line 23
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats$Bucket;->getRxBytes()J

    move-result-wide v3

    .line 24
    invoke-virtual {p1}, Landroid/app/usage/NetworkStats$Bucket;->getTxBytes()J

    move-result-wide v5

    .line 25
    new-instance p1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    invoke-direct {p1, p0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;-><init>(Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;)V

    .line 26
    iput v2, p1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    .line 27
    iput-wide v3, p1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 28
    iput-wide v5, p1, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    const/4 v7, 0x0

    .line 29
    :goto_6c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_92

    .line 30
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;

    .line 31
    iget v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->a:I

    if-ne v9, v2, :cond_8f

    .line 32
    iget-wide v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    add-long/2addr v9, v3

    iput-wide v9, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->b:J

    .line 33
    iget-wide v2, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    add-long/2addr v2, v5

    iput-wide v2, v8, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector$StatsInfo;->c:J

    goto :goto_46

    :catchall_87
    move-exception p0

    goto :goto_ec

    :catch_89
    move-exception p1

    goto :goto_9a

    :catch_8b
    move-exception p1

    goto :goto_b5

    :catch_8d
    move-exception p1

    goto :goto_d0

    :cond_8f
    add-int/lit8 v7, v7, 0x1

    goto :goto_6c

    .line 34
    :cond_92
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_95
    .catch Landroid/os/RemoteException; {:try_start_3f .. :try_end_95} :catch_8d
    .catch Ljava/lang/IllegalStateException; {:try_start_3f .. :try_end_95} :catch_8b
    .catch Ljava/lang/NullPointerException; {:try_start_3f .. :try_end_95} :catch_89
    .catchall {:try_start_3f .. :try_end_95} :catchall_87

    goto :goto_46

    .line 35
    :cond_96
    :goto_96
    invoke-virtual {v1}, Landroid/app/usage/NetworkStats;->close()V

    goto :goto_eb

    .line 36
    :goto_9a
    :try_start_9a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NullPointerException:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v1, :cond_eb

    goto :goto_96

    .line 37
    :goto_b5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "IllegalStateException:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v1, :cond_eb

    goto :goto_96

    .line 38
    :goto_d0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "RemoteException:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_e8
    .catchall {:try_start_9a .. :try_end_e8} :catchall_87

    if-eqz v1, :cond_eb

    goto :goto_96

    :cond_eb
    :goto_eb
    return-object v0

    :goto_ec
    if-eqz v1, :cond_f1

    .line 39
    invoke-virtual {v1}, Landroid/app/usage/NetworkStats;->close()V

    .line 40
    :cond_f1
    throw p0
.end method

.method public statsTraffic()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->h:Ljava/util/List;

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->f:Ljava/util/List;

    .line 2
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->i:Ljava/util/List;

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->g:Ljava/util/List;

    .line 3
    iget-wide v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->k:J

    iput-wide v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->j:J

    .line 4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->k:J

    const/4 v0, 0x1

    .line 5
    invoke-virtual {p0, v0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->statsTraffic(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->h:Ljava/util/List;

    const/4 v0, 0x0

    .line 6
    invoke-virtual {p0, v0}, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->statsTraffic(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/DownloadingAppCollector;->i:Ljava/util/List;

    return-void
.end method
