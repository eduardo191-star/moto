.class public Lcom/mediatek/duraspeed/collector/f;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/collector/f$a;,
        Lcom/mediatek/duraspeed/collector/f$b;
    }
.end annotation


# instance fields
.field private b:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/collector/f$b;",
            ">;"
        }
    .end annotation
.end field

.field private c:Landroid/app/ActivityManager;

.field private d:Landroid/media/AudioManager;

.field private e:Landroid/os/Looper;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 4

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/f;->b:Landroid/util/ArrayMap;

    .line 10
    .line 11
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 12
    .line 13
    const-string v0, "activity"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Landroid/app/ActivityManager;

    .line 20
    .line 21
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/f;->c:Landroid/app/ActivityManager;

    .line 22
    .line 23
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/f;->e:Landroid/os/Looper;

    .line 24
    .line 25
    return-void
.end method

.method static bridge synthetic j(Lcom/mediatek/duraspeed/collector/f;)Landroid/app/ActivityManager;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/f;->c:Landroid/app/ActivityManager;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic k(Lcom/mediatek/duraspeed/collector/f;)Landroid/util/ArrayMap;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/f;->b:Landroid/util/ArrayMap;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public h()V
    .registers 4

    .line 1
    invoke-super {p0}, Lcom/mediatek/duraspeed/collector/b;->h()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 5
    .line 6
    const-string v1, "audio"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    check-cast v0, Landroid/media/AudioManager;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/f;->d:Landroid/media/AudioManager;

    .line 15
    .line 16
    new-instance v1, Lcom/mediatek/duraspeed/collector/f$a;

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-direct {v1, p0, v2}, Lcom/mediatek/duraspeed/collector/f$a;-><init>(Lcom/mediatek/duraspeed/collector/f;Lcom/mediatek/duraspeed/collector/g;)V

    .line 20
    .line 21
    .line 22
    new-instance v2, Landroid/os/Handler;

    .line 23
    .line 24
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/f;->e:Landroid/os/Looper;

    .line 25
    .line 26
    invoke-direct {v2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioPlaybackCallback(Landroid/media/AudioManager$AudioPlaybackCallback;Landroid/os/Handler;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public i(Landroid/util/ArrayMap;)V
    .registers 5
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
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/f;->b:Landroid/util/ArrayMap;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/f;->b:Landroid/util/ArrayMap;

    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :cond_d
    :goto_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_2a

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {p1, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    check-cast v1, Lcom/mediatek/duraspeed/manager/a;

    .line 31
    .line 32
    if-eqz v1, :cond_d

    .line 33
    .line 34
    iget v2, v1, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 35
    .line 36
    or-int/lit16 v2, v2, 0x80

    .line 37
    .line 38
    iput v2, v1, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 39
    .line 40
    goto :goto_d

    .line 41
    :catchall_28
    move-exception p0

    .line 42
    goto :goto_2c

    .line 43
    :cond_2a
    monitor-exit v0

    .line 44
    return-void

    .line 45
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_28

    .line 46
    throw p0
.end method
