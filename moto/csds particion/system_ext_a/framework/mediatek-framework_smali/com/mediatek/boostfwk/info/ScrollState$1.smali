.class Lcom/mediatek/boostfwk/info/ScrollState$1;
.super Ljava/lang/Object;
.source "ScrollState.java"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mediatek/boostfwk/info/ScrollState;->registerDisplyListenerIfNeeded()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 313
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist onDisplayAdded(I)V
    .registers 2
    .param p1, "displayId"    # I

    .line 316
    return-void
.end method

.method public whitelist onDisplayChanged(I)V
    .registers 2
    .param p1, "displayId"    # I

    .line 324
    if-nez p1, :cond_5

    .line 325
    invoke-static {}, Lcom/mediatek/boostfwk/info/ScrollState;->-$$Nest$smnotifyRefreshRateChangedIfNeeded()V

    .line 327
    :cond_5
    return-void
.end method

.method public whitelist onDisplayRemoved(I)V
    .registers 2
    .param p1, "displayId"    # I

    .line 320
    return-void
.end method
