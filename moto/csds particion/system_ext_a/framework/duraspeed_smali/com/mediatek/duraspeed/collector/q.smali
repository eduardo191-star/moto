.class public Lcom/mediatek/duraspeed/collector/q;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# static fields
.field private static final b:Ljava/lang/String; = "sanity"

.field private static final c:Ljava/lang/String; = "case"

.field private static final d:[Ljava/lang/String;

.field private static final e:[Ljava/lang/String;

.field private static f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 41

    .line 1
    const-string v39, "com.android.localtransport"

    .line 2
    .line 3
    const-string v40, "com.amazon.dee.app"

    .line 4
    .line 5
    const-string v0, "com.android.carrierconfig"

    .line 6
    .line 7
    const-string v1, "com.android.dialer"

    .line 8
    .line 9
    const-string v2, "com.android.externalstorage"

    .line 10
    .line 11
    const-string v3, "com.android.keychain"

    .line 12
    .line 13
    const-string v4, "com.android.managedprovisioning"

    .line 14
    .line 15
    const-string v5, "com.android.mms"

    .line 16
    .line 17
    const-string v6, "com.android.packageinstaller"

    .line 18
    .line 19
    const-string v7, "com.android.providers.telephony"

    .line 20
    .line 21
    const-string v8, "com.android.settings"

    .line 22
    .line 23
    const-string v9, "com.cttl.testService"

    .line 24
    .line 25
    const-string v10, "com.debug.loggerui"

    .line 26
    .line 27
    const-string v11, "com.google.android.apps.mapslite"

    .line 28
    .line 29
    const-string v12, "com.google.android.gms"

    .line 30
    .line 31
    const-string v13, "com.google.android.gsf"

    .line 32
    .line 33
    const-string v14, "com.google.android.packageinstaller"

    .line 34
    .line 35
    const-string v15, "com.google.android.setupwizard"

    .line 36
    .line 37
    const-string v16, "com.mediatek.atci.service"

    .line 38
    .line 39
    const-string v17, "com.mediatek.callrecorder"

    .line 40
    .line 41
    const-string v18, "com.mediatek.camera.tests.helper"

    .line 42
    .line 43
    const-string v19, "com.mediatek.duraspeed"

    .line 44
    .line 45
    const-string v20, "com.mediatek.duraspeedml"

    .line 46
    .line 47
    const-string v21, "com.mediatek.ims"

    .line 48
    .line 49
    const-string v22, "com.mediatek.permission"

    .line 50
    .line 51
    const-string v23, "com.mediatek.phone.op02.plugin"

    .line 52
    .line 53
    const-string v24, "com.mediatek.ppl"

    .line 54
    .line 55
    const-string v25, "com.mediatek.simprocessor"

    .line 56
    .line 57
    const-string v26, "com.mediatek.sqa8.aging"

    .line 58
    .line 59
    const-string v27, "com.mediatek.swift"

    .line 60
    .line 61
    const-string v28, "com.mediatek.swiftsystem"

    .line 62
    .line 63
    const-string v29, "com.mtk.fts"

    .line 64
    .line 65
    const-string v30, "com.tencent.mobileqq"

    .line 66
    .line 67
    const-string v31, "com.tencent.mm"

    .line 68
    .line 69
    const-string v32, "com.facebook.katana"

    .line 70
    .line 71
    const-string v33, "jp.naver.line.android"

    .line 72
    .line 73
    const-string v34, "com.mediatek.issuesubmitter"

    .line 74
    .line 75
    const-string v35, "foo.bar.baz"

    .line 76
    .line 77
    const-string v36, "libcore.java.util.collectiontests"

    .line 78
    .line 79
    const-string v37, "com.google.android.webview"

    .line 80
    .line 81
    const-string v38, "com.android.webview"

    .line 82
    .line 83
    filled-new-array/range {v0 .. v40}, [Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    sput-object v0, Lcom/mediatek/duraspeed/collector/q;->d:[Ljava/lang/String;

    .line 88
    .line 89
    const-string v0, "com.android.documentsui"

    .line 90
    .line 91
    const-string v1, "com.google.android.apps.wellbeing"

    .line 92
    .line 93
    const-string v2, "com.android.vending"

    .line 94
    .line 95
    const-string v3, "com.android.chrome"

    .line 96
    .line 97
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    sput-object v0, Lcom/mediatek/duraspeed/collector/q;->e:[Ljava/lang/String;

    .line 102
    .line 103
    new-instance v0, Ljava/util/ArrayList;

    .line 104
    .line 105
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .line 107
    .line 108
    sput-object v0, Lcom/mediatek/duraspeed/collector/q;->f:Ljava/util/ArrayList;

    .line 109
    .line 110
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 5
    .line 6
    return-void
.end method

.method private static j(Landroid/content/Context;Ljava/lang/String;Lcom/mediatek/duraspeed/manager/a;)Z
    .registers 9

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/utils/c;->p:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    if-nez v0, :cond_21

    .line 9
    .line 10
    const-string v0, "android"

    .line 11
    .line 12
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-nez v0, :cond_b2

    .line 17
    .line 18
    const-string v0, "com.android"

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-nez v0, :cond_b2

    .line 25
    .line 26
    const-string v0, "com.google.android"

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-nez v0, :cond_b2

    .line 33
    .line 34
    :cond_21
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    const-string v2, "sanity"

    .line 39
    .line 40
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_b2

    .line 45
    .line 46
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v2, "case"

    .line 51
    .line 52
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_3b

    .line 57
    .line 58
    goto/16 :goto_b2

    .line 59
    .line 60
    :cond_3b
    sget-object v0, Lcom/mediatek/duraspeed/collector/q;->f:Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-eqz v0, :cond_44

    .line 67
    .line 68
    return v1

    .line 69
    :cond_44
    sget-object v0, Lcom/mediatek/duraspeed/collector/q;->d:[Ljava/lang/String;

    .line 70
    .line 71
    array-length v2, v0

    .line 72
    const/4 v3, 0x0

    .line 73
    move v4, v3

    .line 74
    :goto_49
    if-ge v4, v2, :cond_57

    .line 75
    .line 76
    aget-object v5, v0, v4

    .line 77
    .line 78
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    move-result v5

    .line 82
    if-eqz v5, :cond_54

    .line 83
    .line 84
    return v1

    .line 85
    :cond_54
    add-int/lit8 v4, v4, 0x1

    .line 86
    .line 87
    goto :goto_49

    .line 88
    :cond_57
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->B:Z

    .line 89
    .line 90
    if-eqz v0, :cond_6d

    .line 91
    .line 92
    sget-object v0, Lcom/mediatek/duraspeed/collector/q;->e:[Ljava/lang/String;

    .line 93
    .line 94
    array-length v2, v0

    .line 95
    move v4, v3

    .line 96
    :goto_5f
    if-ge v4, v2, :cond_6d

    .line 97
    .line 98
    aget-object v5, v0, v4

    .line 99
    .line 100
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v5

    .line 104
    if-eqz v5, :cond_6a

    .line 105
    .line 106
    return v1

    .line 107
    :cond_6a
    add-int/lit8 v4, v4, 0x1

    .line 108
    .line 109
    goto :goto_5f

    .line 110
    :cond_6d
    iget-object v0, p2, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 111
    .line 112
    monitor-enter v0

    .line 113
    :try_start_70
    iget-object v2, p2, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 114
    .line 115
    invoke-virtual {v2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    const-string v4, "android.process.media"

    .line 120
    .line 121
    invoke-interface {v2, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    move-result v2

    .line 125
    if-nez v2, :cond_ae

    .line 126
    .line 127
    iget-object p2, p2, Lcom/mediatek/duraspeed/manager/a;->h:Landroid/util/ArrayMap;

    .line 128
    .line 129
    invoke-virtual {p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 130
    .line 131
    .line 132
    move-result-object p2

    .line 133
    const-string v2, "android.process.acore"

    .line 134
    .line 135
    invoke-interface {p2, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result p2

    .line 139
    if-eqz p2, :cond_8d

    .line 140
    .line 141
    goto :goto_ae

    .line 142
    :cond_8d
    monitor-exit v0
    :try_end_8e
    .catchall {:try_start_70 .. :try_end_8e} :catchall_ac

    .line 143
    invoke-static {p0}, Lcom/mediatek/duraspeed/utils/c;->i(Landroid/content/Context;)Ljava/util/List;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    if-eqz p0, :cond_ab

    .line 148
    .line 149
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 150
    .line 151
    .line 152
    move-result-object p0

    .line 153
    :cond_98
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 154
    .line 155
    .line 156
    move-result p2

    .line 157
    if-eqz p2, :cond_ab

    .line 158
    .line 159
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object p2

    .line 163
    check-cast p2, Ljava/lang/String;

    .line 164
    .line 165
    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 166
    .line 167
    .line 168
    move-result p2

    .line 169
    if-eqz p2, :cond_98

    .line 170
    .line 171
    return v1

    .line 172
    :cond_ab
    return v3

    .line 173
    :catchall_ac
    move-exception p0

    .line 174
    goto :goto_b0

    .line 175
    :cond_ae
    :goto_ae
    :try_start_ae
    monitor-exit v0

    .line 176
    return v1

    .line 177
    :goto_b0
    monitor-exit v0
    :try_end_b1
    .catchall {:try_start_ae .. :try_end_b1} :catchall_ac

    .line 178
    throw p0

    .line 179
    :cond_b2
    :goto_b2
    return v1
.end method

.method public static k(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 1
    new-instance v0, Lcom/mediatek/duraspeed/manager/a;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Lcom/mediatek/duraspeed/manager/a;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-static {p0, p1, v0}, Lcom/mediatek/duraspeed/collector/q;->j(Landroid/content/Context;Ljava/lang/String;Lcom/mediatek/duraspeed/manager/a;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    if-nez p0, :cond_26

    .line 11
    .line 12
    sget-object p0, Lcom/mediatek/duraspeed/utils/c;->n:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result p0

    .line 18
    if-nez p0, :cond_26

    .line 19
    .line 20
    sget-object p0, Lcom/mediatek/duraspeed/utils/c;->o:Ljava/util/List;

    .line 21
    .line 22
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-nez p0, :cond_26

    .line 27
    .line 28
    sget-object p0, Lcom/mediatek/duraspeed/utils/c;->q:Ljava/util/List;

    .line 29
    .line 30
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    if-eqz p0, :cond_24

    .line 35
    .line 36
    goto :goto_26

    .line 37
    :cond_24
    const/4 p0, 0x0

    .line 38
    goto :goto_27

    .line 39
    :cond_26
    :goto_26
    const/4 p0, 0x1

    .line 40
    :goto_27
    return p0
.end method


# virtual methods
.method public h()V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const/16 v0, 0x2200

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    :cond_10
    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_2a

    .line 22
    .line 23
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 28
    .line 29
    iget-object v1, v0, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 30
    .line 31
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 32
    .line 33
    and-int/lit8 v0, v0, 0x8

    .line 34
    .line 35
    if-eqz v0, :cond_10

    .line 36
    .line 37
    sget-object v0, Lcom/mediatek/duraspeed/collector/q;->f:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    goto :goto_10

    .line 43
    :cond_2a
    return-void
.end method

.method public i(Landroid/util/ArrayMap;)V
    .registers 6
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
    invoke-virtual {p1}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_39

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    check-cast v2, Lcom/mediatek/duraspeed/manager/a;

    .line 26
    .line 27
    iget-object v3, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 28
    .line 29
    invoke-static {v3, v1, v2}, Lcom/mediatek/duraspeed/collector/q;->j(Landroid/content/Context;Ljava/lang/String;Lcom/mediatek/duraspeed/manager/a;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-nez v3, :cond_32

    .line 34
    .line 35
    sget-object v3, Lcom/mediatek/duraspeed/utils/c;->n:Ljava/util/List;

    .line 36
    .line 37
    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    if-nez v3, :cond_32

    .line 42
    .line 43
    sget-object v3, Lcom/mediatek/duraspeed/utils/c;->o:Ljava/util/List;

    .line 44
    .line 45
    invoke-interface {v3, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-eqz v1, :cond_8

    .line 50
    .line 51
    :cond_32
    iget v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 52
    .line 53
    or-int/lit16 v1, v1, 0x1000

    .line 54
    .line 55
    iput v1, v2, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 56
    .line 57
    goto :goto_8

    .line 58
    :cond_39
    return-void
.end method
