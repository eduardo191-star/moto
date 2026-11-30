.class public Lcom/mediatek/boostfwk/BoostFwkManager$Draw;
.super Ljava/lang/Object;
.source "BoostFwkManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/BoostFwkManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Draw"
.end annotation


# static fields
.field public static final blacklist FRAME_DRAW:I = 0x0

.field public static final blacklist FRAME_DRAW_STEP:I = 0x1

.field public static final blacklist FRAME_OBTAIN_VIEW:I = 0x7

.field public static final blacklist FRAME_PREFETCHER:I = 0x4

.field public static final blacklist FRAME_PRE_ANIM:I = 0x5

.field public static final blacklist FRAME_REAL_DRAW:I = 0x6

.field public static final blacklist FRAME_RENDER_INFO:I = 0x3

.field public static final blacklist FRAME_REQUEST_VSYNC:I = 0x2


# instance fields
.field final synthetic blacklist this$0:Lcom/mediatek/boostfwk/BoostFwkManager;


# direct methods
.method public constructor blacklist <init>(Lcom/mediatek/boostfwk/BoostFwkManager;)V
    .registers 2
    .param p1, "this$0"    # Lcom/mediatek/boostfwk/BoostFwkManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 62
    iput-object p1, p0, Lcom/mediatek/boostfwk/BoostFwkManager$Draw;->this$0:Lcom/mediatek/boostfwk/BoostFwkManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
