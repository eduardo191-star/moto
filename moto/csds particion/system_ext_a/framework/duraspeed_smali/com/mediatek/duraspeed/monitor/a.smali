.class public Lcom/mediatek/duraspeed/monitor/a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# static fields
.field private static final d:Lcom/mediatek/duraspeed/monitor/HealthType;


# instance fields
.field private a:Lcom/mediatek/duraspeed/monitor/IHealthCallback;

.field private b:Lcom/mediatek/cpuloading/CpuLoadingObserver;

.field private c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/monitor/HealthType;->a:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 2
    .line 3
    sput-object v0, Lcom/mediatek/duraspeed/monitor/a;->d:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 4
    .line 5
    return-void
.end method

.method public constructor <init>(Lcom/mediatek/duraspeed/monitor/IHealthCallback;)V
    .registers 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/mediatek/duraspeed/monitor/a;->a:Lcom/mediatek/duraspeed/monitor/IHealthCallback;

    .line 5
    .line 6
    new-instance p1, Lcom/mediatek/cpuloading/CpuLoadingObserver;

    .line 7
    .line 8
    invoke-direct {p1}, Lcom/mediatek/cpuloading/CpuLoadingObserver;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Lcom/mediatek/duraspeed/monitor/a;->b:Lcom/mediatek/cpuloading/CpuLoadingObserver;

    .line 12
    .line 13
    const/4 p1, 0x0

    .line 14
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/monitor/a;->c:Z

    .line 15
    .line 16
    return-void
.end method

.method static bridge synthetic a(Lcom/mediatek/duraspeed/monitor/a;)Z
    .registers 1

    .line 1
    iget-boolean p0, p0, Lcom/mediatek/duraspeed/monitor/a;->c:Z

    .line 2
    .line 3
    return p0
.end method

.method static bridge synthetic b(Lcom/mediatek/duraspeed/monitor/a;)Lcom/mediatek/duraspeed/monitor/IHealthCallback;
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/a;->a:Lcom/mediatek/duraspeed/monitor/IHealthCallback;

    .line 2
    .line 3
    return-object p0
.end method

.method static bridge synthetic c()Lcom/mediatek/duraspeed/monitor/HealthType;
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/monitor/a;->d:Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 2
    .line 3
    return-object v0
.end method


# virtual methods
.method public d()V
    .registers 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/monitor/a;->c:Z

    .line 3
    .line 4
    return-void
.end method

.method public e()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/a;->b:Lcom/mediatek/cpuloading/CpuLoadingObserver;

    .line 2
    .line 3
    new-instance v1, Lcom/mediatek/duraspeed/monitor/a$a;

    .line 4
    .line 5
    invoke-direct {v1, p0}, Lcom/mediatek/duraspeed/monitor/a$a;-><init>(Lcom/mediatek/duraspeed/monitor/a;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->setObserver(Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/a;->b:Lcom/mediatek/cpuloading/CpuLoadingObserver;

    .line 12
    .line 13
    invoke-virtual {p0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->startObserving()V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public f()V
    .registers 1

    .line 1
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/a;->b:Lcom/mediatek/cpuloading/CpuLoadingObserver;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/mediatek/cpuloading/CpuLoadingObserver;->stopObserving()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
