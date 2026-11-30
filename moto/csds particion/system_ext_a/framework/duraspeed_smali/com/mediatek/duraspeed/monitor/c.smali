.class public Lcom/mediatek/duraspeed/monitor/c;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/monitor/c$a;
    }
.end annotation


# static fields
.field private static final o:Lcom/mediatek/duraspeed/monitor/HealthType;

.field private static final p:Ljava/lang/String; = "DEVPATH=/devices/virtual/misc/mtklmk"

.field public static final q:Ljava/lang/String; = "/proc/mtk-perf/mt_customized_target"

.field private static final r:I = 0x400

.field private static final s:I = 0x57800

.field private static final t:I = 0xaf000

.field private static final u:I = 0x200000

.field private static final v:I = 0x400000

.field private static final w:I = 0xe1000

.field private static final x:I = 0x384000

.field private static final y:D = 0.2

.field private static final z:I = 0x1388


# instance fields
.field private a:Lcom/android/internal/util/MemInfoReader;

.field private b:J

.field private c:J

.field private d:Z

.field private e:J

.field private f:J

.field private g:F

.field private h:Z

.field private i:I

.field private j:J

.field private k:Lcom/mediatek/duraspeed/monitor/IHealthCallback;

.field private l:Landroid/content/Context;

.field private m:Lcom/mediatek/duraspeed/monitor/c$a;

.field private n:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/monitor/HealthType;->b:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 2
    .line 3
    sput-object v0, Lcom/mediatek/duraspeed/monitor/c;->o:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/mediatek/duraspeed/monitor/IHealthCallback;)V
    .registers 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/android/internal/util/MemInfoReader;

    .line 5
    .line 6
    invoke-direct {v0}, Lcom/android/internal/util/MemInfoReader;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 10
    .line 11
    const-wide/16 v0, -0x1

    .line 12
    .line 13
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->b:J

    .line 14
    .line 15
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->c:J

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    iput-boolean v2, p0, Lcom/mediatek/duraspeed/monitor/c;->d:Z

    .line 19
    .line 20
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 21
    .line 22
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->f:J

    .line 23
    .line 24
    const/high16 v3, -0x40800000    # -1.0f

    .line 25
    .line 26
    iput v3, p0, Lcom/mediatek/duraspeed/monitor/c;->g:F

    .line 27
    .line 28
    iput-boolean v2, p0, Lcom/mediatek/duraspeed/monitor/c;->h:Z

    .line 29
    .line 30
    const/4 v2, -0x1

    .line 31
    iput v2, p0, Lcom/mediatek/duraspeed/monitor/c;->i:I

    .line 32
    .line 33
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->j:J

    .line 34
    .line 35
    const-wide/16 v0, 0x0

    .line 36
    .line 37
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->n:J

    .line 38
    .line 39
    iput-object p1, p0, Lcom/mediatek/duraspeed/monitor/c;->l:Landroid/content/Context;

    .line 40
    .line 41
    iput-object p2, p0, Lcom/mediatek/duraspeed/monitor/c;->k:Lcom/mediatek/duraspeed/monitor/IHealthCallback;

    .line 42
    .line 43
    new-instance p1, Lcom/mediatek/duraspeed/monitor/c$a;

    .line 44
    .line 45
    const/4 p2, 0x0

    .line 46
    invoke-direct {p1, p0, p2}, Lcom/mediatek/duraspeed/monitor/c$a;-><init>(Lcom/mediatek/duraspeed/monitor/c;Lcom/mediatek/duraspeed/monitor/b;)V

    .line 47
    .line 48
    .line 49
    iput-object p1, p0, Lcom/mediatek/duraspeed/monitor/c;->m:Lcom/mediatek/duraspeed/monitor/c$a;

    .line 50
    .line 51
    return-void
.end method

.method private a()V
    .registers 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "mMemMaxFree:"

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    iget-wide v1, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 12
    .line 13
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    const-string v1, ", mMemAvailable:"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    iget-wide v1, p0, Lcom/mediatek/duraspeed/monitor/c;->f:J

    .line 22
    .line 23
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const/4 v1, 0x1

    .line 31
    invoke-static {p0, v1, v0}, Lcom/mediatek/duraspeed/utils/b;->a(Ljava/lang/Object;ZLjava/lang/String;)V

    .line 32
    .line 33
    .line 34
    iget-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 35
    .line 36
    iget-wide v2, p0, Lcom/mediatek/duraspeed/monitor/c;->f:J

    .line 37
    .line 38
    cmp-long v4, v0, v2

    .line 39
    .line 40
    if-lez v4, :cond_32

    .line 41
    .line 42
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/c;->k:Lcom/mediatek/duraspeed/monitor/IHealthCallback;

    .line 43
    .line 44
    sget-object v4, Lcom/mediatek/duraspeed/monitor/c;->o:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 45
    .line 46
    sub-long/2addr v0, v2

    .line 47
    long-to-float v0, v0

    .line 48
    invoke-interface {p0, v4, v0}, Lcom/mediatek/duraspeed/monitor/IHealthCallback;->onPoorHealth(Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 49
    .line 50
    .line 51
    :cond_32
    return-void
.end method

.method private b()V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->l:Landroid/content/Context;

    .line 2
    .line 3
    const-string v1, "window"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Landroid/view/WindowManager;

    .line 10
    .line 11
    if-nez v0, :cond_12

    .line 12
    .line 13
    const-string v0, "get windowmanager is null, return"

    .line 14
    .line 15
    invoke-static {p0, v0}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_12
    new-instance v1, Landroid/util/DisplayMetrics;

    .line 20
    .line 21
    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    if-nez v0, :cond_23

    .line 29
    .line 30
    const-string v0, "get getDefaultDisplay is null, return"

    .line 31
    .line 32
    invoke-static {p0, v0}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    return-void

    .line 36
    :cond_23
    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 37
    .line 38
    .line 39
    iget v0, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 40
    .line 41
    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 42
    .line 43
    mul-int/2addr v0, v1

    .line 44
    int-to-float v0, v0

    .line 45
    const/high16 v1, 0x49610000    # 921600.0f

    .line 46
    .line 47
    sub-float/2addr v0, v1

    .line 48
    const v1, 0x4a28c000    # 2764800.0f

    .line 49
    .line 50
    .line 51
    div-float/2addr v0, v1

    .line 52
    iget-wide v1, p0, Lcom/mediatek/duraspeed/monitor/c;->b:J

    .line 53
    .line 54
    const-wide/32 v3, 0x200000

    .line 55
    .line 56
    .line 57
    sub-long/2addr v1, v3

    .line 58
    long-to-float v1, v1

    .line 59
    const/high16 v2, 0x4a000000    # 2097152.0f

    .line 60
    .line 61
    div-float/2addr v1, v2

    .line 62
    cmpl-float v2, v1, v0

    .line 63
    .line 64
    if-lez v2, :cond_42

    .line 65
    .line 66
    move v0, v1

    .line 67
    :cond_42
    const/4 v1, 0x0

    .line 68
    cmpg-float v2, v0, v1

    .line 69
    .line 70
    if-gez v2, :cond_49

    .line 71
    .line 72
    :goto_47
    move v0, v1

    .line 73
    goto :goto_50

    .line 74
    :cond_49
    const/high16 v1, 0x3f800000    # 1.0f

    .line 75
    .line 76
    cmpl-float v2, v0, v1

    .line 77
    .line 78
    if-lez v2, :cond_50

    .line 79
    .line 80
    goto :goto_47

    .line 81
    :cond_50
    :goto_50
    const/high16 v1, 0x48af0000    # 358400.0f

    .line 82
    .line 83
    mul-float/2addr v0, v1

    .line 84
    add-float/2addr v0, v1

    .line 85
    float-to-int v0, v0

    .line 86
    int-to-long v0, v0

    .line 87
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 88
    .line 89
    return-void
.end method

.method private c()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/internal/util/MemInfoReader;->readMemInfo()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/android/internal/util/MemInfoReader;->getRawInfo()[J

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const/4 v1, 0x0

    .line 13
    aget-wide v1, v0, v1

    .line 14
    .line 15
    iput-wide v1, p0, Lcom/mediatek/duraspeed/monitor/c;->b:J

    .line 16
    .line 17
    const/16 v1, 0x8

    .line 18
    .line 19
    aget-wide v0, v0, v1

    .line 20
    .line 21
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->c:J

    .line 22
    .line 23
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 24
    .line 25
    invoke-virtual {v0}, Lcom/android/internal/util/MemInfoReader;->getFreeSizeKb()J

    .line 26
    .line 27
    .line 28
    move-result-wide v0

    .line 29
    iget-object v2, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 30
    .line 31
    invoke-virtual {v2}, Lcom/android/internal/util/MemInfoReader;->getCachedSizeKb()J

    .line 32
    .line 33
    .line 34
    move-result-wide v2

    .line 35
    add-long/2addr v0, v2

    .line 36
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->f:J

    .line 37
    .line 38
    invoke-direct {p0}, Lcom/mediatek/duraspeed/monitor/c;->e()Ljava/lang/Boolean;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/monitor/c;->d:Z

    .line 47
    .line 48
    new-instance v0, Landroid/app/ActivityManager$MemoryInfo;

    .line 49
    .line 50
    invoke-direct {v0}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 51
    .line 52
    .line 53
    iget-object v1, p0, Lcom/mediatek/duraspeed/monitor/c;->l:Landroid/content/Context;

    .line 54
    .line 55
    invoke-static {v1}, Lcom/mediatek/duraspeed/utils/c;->c(Landroid/content/Context;)Landroid/app/ActivityManager;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    invoke-virtual {v1, v0}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 60
    .line 61
    .line 62
    iget-wide v0, v0, Landroid/app/ActivityManager$MemoryInfo;->threshold:J

    .line 63
    .line 64
    long-to-double v0, v0

    .line 65
    const-wide v2, 0x3ff3333333333333L    # 1.2

    .line 66
    .line 67
    .line 68
    .line 69
    .line 70
    mul-double/2addr v0, v2

    .line 71
    const-wide/high16 v2, 0x4090000000000000L    # 1024.0

    .line 72
    .line 73
    div-double/2addr v0, v2

    .line 74
    double-to-long v0, v0

    .line 75
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->n:J

    .line 76
    .line 77
    return-void
.end method

.method private d(ZII)V
    .registers 4

    .line 1
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/monitor/c;->h:Z

    .line 2
    .line 3
    int-to-float p1, p2

    .line 4
    iput p1, p0, Lcom/mediatek/duraspeed/monitor/c;->g:F

    .line 5
    .line 6
    iput p3, p0, Lcom/mediatek/duraspeed/monitor/c;->i:I

    .line 7
    .line 8
    return-void
.end method

.method private e()Ljava/lang/Boolean;
    .registers 7

    .line 1
    const-string v0, "ro.config.low_ram"

    .line 2
    .line 3
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "true"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_11

    .line 14
    .line 15
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_11
    iget-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->b:J

    .line 19
    .line 20
    const-wide/16 v2, 0x400

    .line 21
    .line 22
    div-long v4, v0, v2

    .line 23
    .line 24
    cmp-long v2, v4, v2

    .line 25
    .line 26
    if-gtz v2, :cond_27

    .line 27
    .line 28
    iget-wide v2, p0, Lcom/mediatek/duraspeed/monitor/c;->c:J

    .line 29
    .line 30
    const-wide/16 v4, 0x2

    .line 31
    .line 32
    div-long/2addr v0, v4

    .line 33
    cmp-long p0, v2, v0

    .line 34
    .line 35
    if-ltz p0, :cond_27

    .line 36
    .line 37
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 38
    .line 39
    return-object p0

    .line 40
    :cond_27
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 41
    .line 42
    return-object p0
.end method

.method private i()V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/internal/util/MemInfoReader;->readMemInfo()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/android/internal/util/MemInfoReader;->getFreeSizeKb()J

    .line 9
    .line 10
    .line 11
    move-result-wide v0

    .line 12
    iget-object v2, p0, Lcom/mediatek/duraspeed/monitor/c;->a:Lcom/android/internal/util/MemInfoReader;

    .line 13
    .line 14
    invoke-virtual {v2}, Lcom/android/internal/util/MemInfoReader;->getCachedSizeKb()J

    .line 15
    .line 16
    .line 17
    move-result-wide v2

    .line 18
    add-long/2addr v0, v2

    .line 19
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->f:J

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public f()V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/c;->m:Lcom/mediatek/duraspeed/monitor/c$a;

    .line 2
    .line 3
    const-string v0, "DEVPATH=/devices/virtual/misc/mtklmk"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Landroid/os/UEventObserver;->startObserving(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public g()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/c;->m:Lcom/mediatek/duraspeed/monitor/c$a;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/os/UEventObserver;->stopObserving()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public getAutoTrigger()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-boolean p0, p0, Lcom/mediatek/duraspeed/monitor/c;->h:Z

    .line 2
    .line 3
    return p0
.end method

.method public getMaxFree()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public getMemPressure()F
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget p0, p0, Lcom/mediatek/duraspeed/monitor/c;->g:F

    .line 2
    .line 3
    return p0
.end method

.method public getMinfree()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iget p0, p0, Lcom/mediatek/duraspeed/monitor/c;->i:I

    .line 2
    .line 3
    int-to-long v0, p0

    .line 4
    return-wide v0
.end method

.method public h(ZII)V
    .registers 10

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-wide v2, p0, Lcom/mediatek/duraspeed/monitor/c;->j:J

    .line 6
    .line 7
    sub-long v2, v0, v2

    .line 8
    .line 9
    const-wide/16 v4, 0x1388

    .line 10
    .line 11
    cmp-long v2, v2, v4

    .line 12
    .line 13
    if-ltz v2, :cond_57

    .line 14
    .line 15
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->j:J

    .line 16
    .line 17
    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/duraspeed/monitor/c;->d(ZII)V

    .line 18
    .line 19
    .line 20
    iget-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->b:J

    .line 21
    .line 22
    const-wide/16 v0, -0x1

    .line 23
    .line 24
    cmp-long p1, p1, v0

    .line 25
    .line 26
    if-eqz p1, :cond_26

    .line 27
    .line 28
    iget-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->c:J

    .line 29
    .line 30
    cmp-long p1, p1, v0

    .line 31
    .line 32
    if-nez p1, :cond_22

    .line 33
    .line 34
    goto :goto_26

    .line 35
    :cond_22
    invoke-direct {p0}, Lcom/mediatek/duraspeed/monitor/c;->i()V

    .line 36
    .line 37
    .line 38
    goto :goto_2c

    .line 39
    :cond_26
    :goto_26
    invoke-direct {p0}, Lcom/mediatek/duraspeed/monitor/c;->c()V

    .line 40
    .line 41
    .line 42
    invoke-direct {p0}, Lcom/mediatek/duraspeed/monitor/c;->b()V

    .line 43
    .line 44
    .line 45
    :goto_2c
    iget-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 46
    .line 47
    iget-boolean p3, p0, Lcom/mediatek/duraspeed/monitor/c;->h:Z

    .line 48
    .line 49
    if-nez p3, :cond_4e

    .line 50
    .line 51
    sget-object p3, Lcom/mediatek/duraspeed/utils/c;->M:Ljava/lang/String;

    .line 52
    .line 53
    if-eqz p3, :cond_4e

    .line 54
    .line 55
    sget-object v0, Lcom/mediatek/duraspeed/utils/c;->L:Landroid/util/ArrayMap;

    .line 56
    .line 57
    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-interface {v1, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-eqz v1, :cond_4e

    .line 66
    .line 67
    invoke-virtual {v0, p3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p3

    .line 71
    check-cast p3, Ljava/lang/Long;

    .line 72
    .line 73
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 74
    .line 75
    .line 76
    move-result-wide v0

    .line 77
    iput-wide v0, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 78
    .line 79
    :cond_4e
    invoke-direct {p0}, Lcom/mediatek/duraspeed/monitor/c;->a()V

    .line 80
    .line 81
    .line 82
    iget-boolean p3, p0, Lcom/mediatek/duraspeed/monitor/c;->h:Z

    .line 83
    .line 84
    if-nez p3, :cond_57

    .line 85
    .line 86
    iput-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 87
    .line 88
    :cond_57
    return-void
.end method

.method public setIsLowRamDevice(Z)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/monitor/c;->d:Z

    .line 2
    .line 3
    return-void
.end method

.method public setMaxFree(J)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->e:J

    .line 2
    .line 3
    return-void
.end method

.method public setTotalRam(J)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->b:J

    .line 2
    .line 3
    return-void
.end method

.method public setTotalSwap(J)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1
    iput-wide p1, p0, Lcom/mediatek/duraspeed/monitor/c;->c:J

    .line 2
    .line 3
    return-void
.end method
