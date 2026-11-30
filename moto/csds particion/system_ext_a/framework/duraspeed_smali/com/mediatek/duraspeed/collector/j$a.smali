.class Lcom/mediatek/duraspeed/collector/j$a;
.super Landroid/media/IRecordingConfigDispatcher$Stub;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/collector/j;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/collector/j;


# direct methods
.method private constructor <init>(Lcom/mediatek/duraspeed/collector/j;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2
    iput-object p1, p0, Lcom/mediatek/duraspeed/collector/j$a;->a:Lcom/mediatek/duraspeed/collector/j;

    invoke-direct {p0}, Landroid/media/IRecordingConfigDispatcher$Stub;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/duraspeed/collector/j;Lcom/mediatek/duraspeed/collector/k;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/collector/j$a;-><init>(Lcom/mediatek/duraspeed/collector/j;)V

    return-void
.end method


# virtual methods
.method public dispatchRecordingConfigChange(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/media/AudioRecordingConfiguration;",
            ">;)V"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/collector/j$a;->a:Lcom/mediatek/duraspeed/collector/j;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/mediatek/duraspeed/collector/j;->k(Lcom/mediatek/duraspeed/collector/j;)Landroid/os/Handler;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Lcom/mediatek/duraspeed/collector/j$a$a;

    .line 8
    .line 9
    invoke-direct {v1, p0, p1}, Lcom/mediatek/duraspeed/collector/j$a$a;-><init>(Lcom/mediatek/duraspeed/collector/j$a;Ljava/util/List;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method
