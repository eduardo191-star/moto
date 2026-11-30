.class public Lcom/mediatek/boostfwk/BoostFwkManager$ViewEvent;
.super Ljava/lang/Object;
.source "BoostFwkManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/BoostFwkManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewEvent"
.end annotation


# static fields
.field public static final blacklist SURFACEVIEW_VISIBILITY:I = 0x1

.field public static final blacklist TEXTUREVIEW_VISIBILITY:I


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

    .line 103
    iput-object p1, p0, Lcom/mediatek/boostfwk/BoostFwkManager$ViewEvent;->this$0:Lcom/mediatek/boostfwk/BoostFwkManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
