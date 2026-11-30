.class public Lcom/mediatek/boostfwk/BoostFwkManager$RefreshRate;
.super Ljava/lang/Object;
.source "BoostFwkManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/BoostFwkManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RefreshRate"
.end annotation


# static fields
.field public static final blacklist FLING_FINISH:I = 0x2

.field public static final blacklist FLING_FRICTION_UPDATE:I = 0x5

.field public static final blacklist FLING_START:I = 0x0

.field public static final blacklist FLING_UPDATE:I = 0x1

.field public static final blacklist SCROLLER_INIT:I = 0x3

.field public static final blacklist TOUCH_SCROLL_ENABLE:I = 0x4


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

    .line 93
    iput-object p1, p0, Lcom/mediatek/boostfwk/BoostFwkManager$RefreshRate;->this$0:Lcom/mediatek/boostfwk/BoostFwkManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
