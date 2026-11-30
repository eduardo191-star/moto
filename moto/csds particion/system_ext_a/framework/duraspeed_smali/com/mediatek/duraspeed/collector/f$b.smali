.class Lcom/mediatek/duraspeed/collector/f$b;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# instance fields
.field public a:Z

.field public b:Landroid/os/CountDownTimer;

.field final synthetic c:Lcom/mediatek/duraspeed/collector/f;


# direct methods
.method public constructor <init>(Lcom/mediatek/duraspeed/collector/f;Landroid/os/CountDownTimer;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/f$b;->c:Lcom/mediatek/duraspeed/collector/f;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/collector/f$b;->a:Z

    .line 8
    .line 9
    iput-object p2, p0, Lcom/mediatek/duraspeed/collector/f$b;->b:Landroid/os/CountDownTimer;

    .line 10
    .line 11
    return-void
.end method
