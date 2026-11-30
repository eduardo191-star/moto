.class public Lcom/mediatek/duraspeed/collector/m;
.super Lcom/mediatek/duraspeed/collector/b;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/collector/m$a;,
        Lcom/mediatek/duraspeed/collector/m$b;
    }
.end annotation


# instance fields
.field private b:Landroid/os/Handler;

.field private c:Landroid/hardware/display/DisplayManager;

.field private d:Ljava/lang/reflect/Field;

.field private e:Lcom/android/server/media/projection/MediaProjectionManagerService;

.field private f:Ljava/lang/reflect/Method;

.field private g:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private i:Ljava/lang/String;

.field private j:Landroid/hardware/display/DisplayManager$DisplayListener;

.field private k:Landroid/media/projection/IMediaProjectionWatcherCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 2
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/m;->g:Ljava/util/Map;

    .line 3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/m;->h:Ljava/util/List;

    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 5
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->b:Landroid/os/Handler;

    .line 6
    const-class p1, Lcom/android/server/SystemServiceManager;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const-string p2, "mServices"

    invoke-static {p1, p2}, Lcom/mediatek/duraspeed/utils/c;->A(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->d:Ljava/lang/reflect/Field;

    .line 7
    const-class p1, Lcom/android/server/media/projection/MediaProjectionManagerService;

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Class;

    const/4 v0, 0x0

    const-class v1, Landroid/media/projection/IMediaProjectionWatcherCallback;

    aput-object v1, p2, v0

    const-string v0, "addCallback"

    invoke-static {p1, v0, p2}, Lcom/mediatek/duraspeed/utils/c;->B(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->f:Ljava/lang/reflect/Method;

    .line 8
    new-instance p1, Lcom/mediatek/duraspeed/collector/m$a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/collector/m$a;-><init>(Lcom/mediatek/duraspeed/collector/m;Lcom/mediatek/duraspeed/collector/l;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->j:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 9
    new-instance p1, Lcom/mediatek/duraspeed/collector/m$b;

    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/collector/m$b;-><init>(Lcom/mediatek/duraspeed/collector/m;Lcom/mediatek/duraspeed/collector/n;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->k:Landroid/media/projection/IMediaProjectionWatcherCallback;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;Landroid/hardware/display/DisplayManager;)V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 10
    invoke-direct {p0}, Lcom/mediatek/duraspeed/collector/b;-><init>()V

    .line 11
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/m;->g:Ljava/util/Map;

    .line 12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/m;->h:Ljava/util/List;

    .line 13
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 14
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->b:Landroid/os/Handler;

    .line 15
    iput-object p3, p0, Lcom/mediatek/duraspeed/collector/m;->c:Landroid/hardware/display/DisplayManager;

    .line 16
    new-instance p1, Lcom/mediatek/duraspeed/collector/m$a;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/collector/m$a;-><init>(Lcom/mediatek/duraspeed/collector/m;Lcom/mediatek/duraspeed/collector/l;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->j:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 17
    new-instance p1, Lcom/mediatek/duraspeed/collector/m$b;

    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/collector/m$b;-><init>(Lcom/mediatek/duraspeed/collector/m;Lcom/mediatek/duraspeed/collector/n;)V

    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->k:Landroid/media/projection/IMediaProjectionWatcherCallback;

    return-void
.end method

.method static bridge synthetic j(Lcom/mediatek/duraspeed/collector/m;)Ljava/lang/String;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->i:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic k(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/List;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->h:Ljava/util/List;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic l(Lcom/mediatek/duraspeed/collector/m;)Ljava/util/Map;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->g:Ljava/util/Map;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic m(Lcom/mediatek/duraspeed/collector/m;)Landroid/os/Handler;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->b:Landroid/os/Handler;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic n(Lcom/mediatek/duraspeed/collector/m;Ljava/lang/String;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/m;->i:Ljava/lang/String;

    .line 2
    .line 3
    return-void
.end method

.method static bridge synthetic o(Lcom/mediatek/duraspeed/collector/m;I)Ljava/lang/String;
    .registers 2

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/collector/m;->p(I)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private p(I)Ljava/lang/String;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->c:Landroid/hardware/display/DisplayManager;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_a

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_a
    invoke-virtual {p0}, Landroid/view/Display;->getOwnerPackageName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method


# virtual methods
.method public getDisplayListener()Landroid/hardware/display/DisplayManager$DisplayListener;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->j:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 2
    .line 3
    return-object p0
.end method

.method public getMediaProjectionWatcherCallback()Landroid/media/projection/IMediaProjectionWatcherCallback;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->k:Landroid/media/projection/IMediaProjectionWatcherCallback;

    .line 2
    .line 3
    return-object p0
.end method

.method public h()V
    .registers 4

    .line 1
    const-class v0, Lcom/android/server/SystemServiceManager;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lcom/android/server/SystemServiceManager;

    .line 8
    .line 9
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/m;->d:Ljava/lang/reflect/Field;

    .line 10
    .line 11
    invoke-static {v1, v0}, Lcom/mediatek/duraspeed/utils/c;->g(Ljava/lang/reflect/Field;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    check-cast v0, Ljava/util/List;

    .line 16
    .line 17
    if-eqz v0, :cond_2a

    .line 18
    .line 19
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-eqz v1, :cond_2a

    .line 28
    .line 29
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    check-cast v1, Lcom/android/server/SystemService;

    .line 34
    .line 35
    instance-of v2, v1, Lcom/android/server/media/projection/MediaProjectionManagerService;

    .line 36
    .line 37
    if-eqz v2, :cond_16

    .line 38
    .line 39
    check-cast v1, Lcom/android/server/media/projection/MediaProjectionManagerService;

    .line 40
    .line 41
    iput-object v1, p0, Lcom/mediatek/duraspeed/collector/m;->e:Lcom/android/server/media/projection/MediaProjectionManagerService;

    .line 42
    .line 43
    :cond_2a
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/m;->f:Ljava/lang/reflect/Method;

    .line 44
    .line 45
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/m;->e:Lcom/android/server/media/projection/MediaProjectionManagerService;

    .line 46
    .line 47
    iget-object v2, p0, Lcom/mediatek/duraspeed/collector/m;->k:Landroid/media/projection/IMediaProjectionWatcherCallback;

    .line 48
    .line 49
    filled-new-array {v2}, [Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-static {v0, v1, v2}, Lcom/mediatek/duraspeed/utils/c;->q(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/b;->a:Landroid/content/Context;

    .line 57
    .line 58
    const-string v1, "display"

    .line 59
    .line 60
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 65
    .line 66
    iput-object v0, p0, Lcom/mediatek/duraspeed/collector/m;->c:Landroid/hardware/display/DisplayManager;

    .line 67
    .line 68
    iget-object v1, p0, Lcom/mediatek/duraspeed/collector/m;->j:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 69
    .line 70
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->b:Landroid/os/Handler;

    .line 71
    .line 72
    invoke-virtual {v0, v1, p0}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 73
    .line 74
    .line 75
    return-void
.end method

.method public i(Landroid/util/ArrayMap;)V
    .registers 2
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
    iget-object p0, p0, Lcom/mediatek/duraspeed/collector/m;->i:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz p0, :cond_12

    .line 4
    .line 5
    invoke-virtual {p1, p0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lcom/mediatek/duraspeed/manager/a;

    .line 10
    .line 11
    if-eqz p0, :cond_12

    .line 12
    .line 13
    iget p1, p0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 14
    .line 15
    or-int/lit16 p1, p1, 0x400

    .line 16
    .line 17
    iput p1, p0, Lcom/mediatek/duraspeed/manager/a;->c:I

    .line 18
    .line 19
    :cond_12
    return-void
.end method
