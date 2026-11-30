.class Lcom/mediatek/duraspeed/monitor/a$a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Lcom/mediatek/cpuloading/CpuLoadingObserver$Observer;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/duraspeed/monitor/a;->e()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/monitor/a;


# direct methods
.method constructor <init>(Lcom/mediatek/duraspeed/monitor/a;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/monitor/a$a;->a:Lcom/mediatek/duraspeed/monitor/a;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onHighCpuLoading(I)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/monitor/a$a;->a:Lcom/mediatek/duraspeed/monitor/a;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/monitor/a;->a(Lcom/mediatek/duraspeed/monitor/a;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_16

    .line 8
    .line 9
    iget-object p0, p0, Lcom/mediatek/duraspeed/monitor/a$a;->a:Lcom/mediatek/duraspeed/monitor/a;

    .line 10
    .line 11
    invoke-static {p0}, Lcom/mediatek/duraspeed/monitor/a;->b(Lcom/mediatek/duraspeed/monitor/a;)Lcom/mediatek/duraspeed/monitor/IHealthCallback;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {}, Lcom/mediatek/duraspeed/monitor/a;->c()Lcom/mediatek/duraspeed/monitor/HealthType;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    int-to-float p1, p1

    .line 20
    invoke-interface {p0, v0, p1}, Lcom/mediatek/duraspeed/monitor/IHealthCallback;->onPoorHealth(Lcom/mediatek/duraspeed/monitor/HealthType;F)V

    .line 21
    .line 22
    .line 23
    :cond_16
    return-void
.end method
