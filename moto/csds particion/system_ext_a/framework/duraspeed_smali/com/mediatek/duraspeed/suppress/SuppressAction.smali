.class public Lcom/mediatek/duraspeed/suppress/SuppressAction;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Lcom/mediatek/duraspeed/suppress/ISuppressAction;


# static fields
.field public static final SUPPRESS_ACTION_STOP:I = 0x1

.field public static final SUPPRESS_ACTION_UNSTOP:I = 0x0

.field static final d:I = 0x270f

.field private static final e:Ljava/lang/String; = "service"

.field private static final f:Ljava/lang/String; = "broadcast"

.field private static final g:Ljava/lang/String; = "broadcast_p"

.field private static final h:Ljava/lang/String; = "content provider"

.field private static final i:[Ljava/lang/String;

.field private static final j:[Ljava/lang/String;

.field private static k:Lcom/mediatek/duraspeed/suppress/SuppressAction;

.field private static l:Lcom/mediatek/duraspeed/suppress/b;

.field private static m:Ljava/lang/String;


# instance fields
.field private a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 1
    const-string v0, "cn.jpush.android.service.DownloadProvider"

    .line 2
    .line 3
    const-string v1, "com.tencent.android.tpush.XGPushProvider"

    .line 4
    .line 5
    const-string v2, "com.tencent.mid.api.MidProvider"

    .line 6
    .line 7
    const-string v3, "cn.jpush.android.service.DataProvider"

    .line 8
    .line 9
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->i:[Ljava/lang/String;

    .line 14
    .line 15
    const-string v7, "com.android.media.tv.remoteprovider.TvRemoteProvider"

    .line 16
    .line 17
    const-string v8, "android.media.MediaRoute2ProviderService"

    .line 18
    .line 19
    const-string v1, "android.view.InputMethod"

    .line 20
    .line 21
    const-string v2, "android.service.resolver.ResolverRankerService"

    .line 22
    .line 23
    const-string v3, "android.service.voice.VoiceInteractionService"

    .line 24
    .line 25
    const-string v4, "android.inputmethodservice.MultiClientInputMethodService"

    .line 26
    .line 27
    const-string v5, "com.android.media.remotedisplay.RemoteDisplayProvider"

    .line 28
    .line 29
    const-string v6, "android.service.dreams.DreamService"

    .line 30
    .line 31
    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->j:[Ljava/lang/String;

    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->k:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 39
    .line 40
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 41
    .line 42
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->m:Ljava/lang/String;

    .line 43
    .line 44
    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 6
    .line 7
    iput-object v0, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->b:Ljava/util/List;

    .line 8
    .line 9
    const-string v0, "user"

    .line 10
    .line 11
    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->c:Z

    .line 18
    .line 19
    sget-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 20
    .line 21
    if-nez v0, :cond_1c

    .line 22
    .line 23
    invoke-static {}, Lcom/mediatek/duraspeed/suppress/b;->c()Lcom/mediatek/duraspeed/suppress/b;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 28
    .line 29
    :cond_1c
    new-instance v0, Ljava/util/HashMap;

    .line 30
    .line 31
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object v0, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 35
    .line 36
    return-void
.end method

.method private a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7

    .line 1
    const-string p0, "service"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-eqz p0, :cond_22

    and-int/lit8 p0, p1, 0x20

    if-eqz p0, :cond_22

    .line 2
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->j:[Ljava/lang/String;

    array-length p1, p0

    move p3, p2

    :goto_12
    if-ge p3, p1, :cond_20

    aget-object v1, p0, p3

    .line 3
    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_21

    :cond_1d
    add-int/lit8 p3, p3, 0x1

    goto :goto_12

    :cond_20
    move p2, v0

    :goto_21
    return p2

    .line 4
    :cond_22
    const-string p0, "broadcast"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    and-int/lit16 p0, p1, 0x200

    if-eqz p0, :cond_2f

    return v0

    .line 5
    :cond_2f
    const-string p0, "broadcast_p"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3c

    and-int/lit16 p0, p1, 0x400

    if-eqz p0, :cond_3c

    return v0

    .line 6
    :cond_3c
    const-string p0, "content provider"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6a

    and-int/lit16 p0, p1, 0x2000

    if-eqz p0, :cond_6a

    .line 7
    sget-boolean p0, Lcom/mediatek/duraspeed/utils/c;->B:Z

    if-eqz p0, :cond_57

    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    move-result p0

    if-eqz p0, :cond_57

    sget-boolean p0, Lcom/mediatek/duraspeed/utils/c;->G:Z

    if-eqz p0, :cond_57

    return v0

    .line 8
    :cond_57
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->i:[Ljava/lang/String;

    array-length p1, p0

    move p3, p2

    :goto_5b
    if-ge p3, p1, :cond_6a

    aget-object v1, p0, p3

    .line 9
    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_67

    move p2, v0

    goto :goto_6a

    :cond_67
    add-int/lit8 p3, p3, 0x1

    goto :goto_5b

    :cond_6a
    :goto_6a
    return p2
.end method

.method public static getInstance()Lcom/mediatek/duraspeed/suppress/SuppressAction;
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->k:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 6
    .line 7
    invoke-direct {v0}, Lcom/mediatek/duraspeed/suppress/SuppressAction;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->k:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 11
    .line 12
    :cond_b
    sget-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->k:Lcom/mediatek/duraspeed/suppress/SuppressAction;

    .line 13
    .line 14
    return-object v0
.end method


# virtual methods
.method public addToSuppressRestartList(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 1
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/duraspeed/suppress/b;->b(Landroid/content/Context;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public getPkgWillUnstopped()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    .line 3
    .line 4
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 5
    .line 6
    .line 7
    iget-object v1, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-eqz v2, :cond_50

    .line 22
    .line 23
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    check-cast v2, Ljava/lang/String;

    .line 28
    .line 29
    iget-object v3, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 30
    .line 31
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    check-cast v3, Ljava/lang/Integer;

    .line 36
    .line 37
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    const/4 v4, 0x1

    .line 42
    if-le v3, v4, :cond_42

    .line 43
    .line 44
    iget-object v3, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 45
    .line 46
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    check-cast v5, Ljava/lang/Integer;

    .line 51
    .line 52
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 53
    .line 54
    .line 55
    move-result v5

    .line 56
    sub-int/2addr v5, v4

    .line 57
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    goto :goto_10

    .line 65
    :catchall_40
    move-exception v0

    .line 66
    goto :goto_52

    .line 67
    :cond_42
    iget-object v3, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 68
    .line 69
    const/4 v4, 0x0

    .line 70
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 71
    .line 72
    .line 73
    move-result-object v4

    .line 74
    invoke-virtual {v3, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    goto :goto_10

    .line 81
    :cond_50
    monitor-exit p0

    .line 82
    return-object v0

    .line 83
    :goto_52
    monitor-exit p0
    :try_end_53
    .catchall {:try_start_1 .. :try_end_53} :catchall_40

    .line 84
    throw v0
.end method

.method public getStoppedPkgCount()Ljava/util/HashMap;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1
    monitor-enter p0

    .line 2
    :try_start_1
    new-instance v0, Ljava/util/HashMap;

    .line 3
    .line 4
    iget-object v1, p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a:Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 7
    .line 8
    .line 9
    monitor-exit p0

    .line 10
    return-object v0

    .line 11
    :catchall_a
    move-exception v0

    .line 12
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_a

    .line 13
    throw v0
.end method

.method public notRemoveAlarm(Ljava/lang/String;)Z
    .registers 2

    .line 1
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/suppress/b;->g(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public onBeforeStartProcessForStaticReceiver(Ljava/lang/String;)Z
    .registers 7

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/suppress/b;->d()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_a

    .line 9
    .line 10
    return v1

    .line 11
    :cond_a
    and-int/lit16 v2, v0, 0x800

    .line 12
    .line 13
    if-eqz v2, :cond_20

    .line 14
    .line 15
    sget-object v2, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 16
    .line 17
    monitor-enter v2

    .line 18
    :try_start_11
    sget-object v1, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 19
    .line 20
    invoke-virtual {v1}, Lcom/mediatek/duraspeed/suppress/b;->e()Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    monitor-exit v2

    .line 29
    goto :goto_20

    .line 30
    :catchall_1d
    move-exception p0

    .line 31
    monitor-exit v2
    :try_end_1f
    .catchall {:try_start_11 .. :try_end_1f} :catchall_1d

    .line 32
    throw p0

    .line 33
    :cond_20
    :goto_20
    sget-object v2, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 34
    .line 35
    monitor-enter v2

    .line 36
    :try_start_23
    new-instance v3, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 39
    .line 40
    .line 41
    const-string v4, "onBeforeStartProcessForStaticReceiver, packageName = "

    .line 42
    .line 43
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    const-string p1, ", suppressPolicy = "

    .line 50
    .line 51
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string p1, ", suppressPkgList = "

    .line 62
    .line 63
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    sget-object p1, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 67
    .line 68
    invoke-virtual {p1}, Lcom/mediatek/duraspeed/suppress/b;->e()Ljava/util/List;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    const-string p1, ", isSkip = "

    .line 76
    .line 77
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-static {p0, v1, p1}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 88
    .line 89
    .line 90
    monitor-exit v2

    .line 91
    return v1

    .line 92
    :catchall_5b
    move-exception p0

    .line 93
    monitor-exit v2
    :try_end_5d
    .catchall {:try_start_23 .. :try_end_5d} :catchall_5b

    .line 94
    throw p0
.end method

.method public onReadyToStartComponent(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    .line 1
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->B:Z

    .line 2
    .line 3
    if-eqz v0, :cond_20

    .line 4
    .line 5
    invoke-static {}, Lcom/mediatek/duraspeed/utils/c;->t()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_20

    .line 10
    .line 11
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->G:Z

    .line 12
    .line 13
    if-eqz v0, :cond_20

    .line 14
    .line 15
    const-string v0, "com.google.android.gms"

    .line 16
    .line 17
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-nez v0, :cond_1e

    .line 22
    .line 23
    const-string v0, "com.google.android.gsf"

    .line 24
    .line 25
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_20

    .line 30
    .line 31
    :cond_1e
    sget-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->m:Ljava/lang/String;

    .line 32
    .line 33
    :cond_20
    sget-object v0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/mediatek/duraspeed/suppress/b;->d()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    invoke-static {p1}, Lcom/mediatek/duraspeed/utils/c;->f(Landroid/content/Context;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    invoke-direct {p0, v0, p2, p4, p5}, Lcom/mediatek/duraspeed/suppress/SuppressAction;->a(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    const-string p1, "allowed"

    .line 51
    .line 52
    if-eqz p0, :cond_40

    .line 53
    .line 54
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 55
    .line 56
    invoke-virtual {p0, p2, p3}, Lcom/mediatek/duraspeed/suppress/b;->f(Ljava/lang/String;I)Z

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    if-eqz p0, :cond_40

    .line 61
    .line 62
    const-string p0, "skipped"

    .line 63
    .line 64
    goto :goto_41

    .line 65
    :cond_40
    move-object p0, p1

    .line 66
    :goto_41
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result p1

    .line 70
    if-eqz p1, :cond_4c

    .line 71
    .line 72
    sget-object p1, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 73
    .line 74
    invoke-virtual {p1, p2}, Lcom/mediatek/duraspeed/suppress/b;->h(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    :cond_4c
    return-object p0
.end method

.method public removeFromSuppressRestartList(Ljava/lang/String;)V
    .registers 2

    .line 1
    sput-object p1, Lcom/mediatek/duraspeed/suppress/SuppressAction;->m:Ljava/lang/String;

    .line 2
    .line 3
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/suppress/b;->h(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public updateNotRemoveAlarmList(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1
    sget-object p0, Lcom/mediatek/duraspeed/suppress/SuppressAction;->l:Lcom/mediatek/duraspeed/suppress/b;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/suppress/b;->j(Ljava/util/List;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
