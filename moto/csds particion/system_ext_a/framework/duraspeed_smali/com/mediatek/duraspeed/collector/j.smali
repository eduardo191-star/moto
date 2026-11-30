.class public Lcom/mediatek/duraspeed/collector/j;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/collector/j$a;
    }
.end annotation


# instance fields
.field private b:Landroid/os/Handler;

.field private c:Lcom/android/server/audio/AudioService;

.field private d:Ljava/lang/reflect/Field;

.field private e:Ljava/lang/reflect/Method;

.field private f:Lcom/android/server/audio/RecordingActivityMonitor;

.field private g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private h:Landroid/media/IRecordingConfigDispatcher;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/j;->g:Ljava/util/List;

    .line 10
    .line 11
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 12
    .line 13
    new-instance p1, Landroid/os/Handler;

    .line 14
    .line 15
    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/j;->b:Landroid/os/Handler;

    .line 19
    .line 20
    const-class p1, Lcom/android/server/audio/AudioService;

    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    const-string p2, "mRecordMonitor"

    .line 27
    .line 28
    invoke-static {p1, p2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/j;->d:Ljava/lang/reflect/Field;

    .line 33
    .line 34
    const-class p1, Lcom/android/server/audio/RecordingActivityMonitor;

    .line 35
    .line 36
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    const/4 p2, 0x2

    .line 41
    new-array p2, p2, [Ljava/lang/Class;

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    const-class v1, Landroid/media/IRecordingConfigDispatcher;

    .line 45
    .line 46
    aput-object v1, p2, v0

    .line 47
    .line 48
    const/4 v0, 0x1

    .line 49
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 50
    .line 51
    aput-object v1, p2, v0

    .line 52
    .line 53
    const-string v0, "registerRecordingCallback"

    .line 54
    .line 55
    invoke-static {p1, v0, p2}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/j;->e:Ljava/lang/reflect/Method;

    .line 60
    .line 61
    new-instance p1, Lcom/mediatek/duraspeed/collector/j$a;

    .line 62
    .line 63
    const/4 p2, 0x0

    .line 64
    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/collector/j$a;-><init>(Lcom/mediatek/duraspeed/collector/j;Lcom/mediatek/duraspeed/collector/k;)V

    .line 65
    .line 66
    .line 67
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/j;->h:Landroid/media/IRecordingConfigDispatcher;

    .line 68
    .line 69
    return-void
.end method

.method static bridge synthetic j(Lcom/mediatek/duraspeed/collector/j;)Ljava/util/List;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/j;->g:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic k(Lcom/mediatek/duraspeed/collector/j;)Landroid/os/Handler;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/j;->b:Landroid/os/Handler;

    .line 2
    .line 3
    return-object p0
.end method


# virtual methods
.method public getRecordingConfigDispatcher()Landroid/media/IRecordingConfigDispatcher;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/j;->h:Landroid/media/IRecordingConfigDispatcher;

    .line 2
    .line 3
    return-object p0
.end method

.method public h()V
    .registers 4

    .line 1
    const-string v0, "audio"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Landroid/media/IAudioService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/media/IAudioService;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lcom/android/server/audio/AudioService;

    .line 12
    .line 13
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/j;->c:Lcom/android/server/audio/AudioService;

    .line 14
    .line 15
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/j;->d:Ljava/lang/reflect/Field;

    .line 16
    .line 17
    invoke-static {v1, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Lcom/android/server/audio/RecordingActivityMonitor;

    .line 22
    .line 23
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/j;->f:Lcom/android/server/audio/RecordingActivityMonitor;

    .line 24
    .line 25
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/j;->e:Ljava/lang/reflect/Method;

    .line 26
    .line 27
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/j;->h:Landroid/media/IRecordingConfigDispatcher;

    .line 28
    .line 29
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 30
    .line 31
    filled-new-array {p0, v2}, [Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    invoke-static {v1, v0, p0}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    return-void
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
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/j;->g:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    :cond_6
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_21

    .line 12
    .line 13
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    check-cast v0, Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Lcom/mediatek/duraspeed/manager/a;

    .line 24
    .line 25
    if-eqz v0, :cond_6

    .line 26
    .line 27
    iget v1, v0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 28
    .line 29
    or-int/lit16 v1, v1, 0x200

    .line 30
    .line 31
    iput v1, v0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 32
    .line 33
    goto :goto_6

    .line 34
    :cond_21
    return-void
.end method
