.class Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener;
.super Ljava/lang/Object;
.source "ScrollIdentify.java"

# interfaces
.implements Lcom/mediatek/boostfwk/info/ActivityInfo$ActivityChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ActivityListener"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 133
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify$ActivityListener;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist onAllActivityPaused(Landroid/content/Context;)V
    .registers 4
    .param p1, "c"    # Landroid/content/Context;

    .line 140
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$sfgetsInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 141
    invoke-static {}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$sfgetsInstance()Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;->-$$Nest$fputscrollerLock(Lcom/mediatek/boostfwk/identify/scroll/ScrollIdentify;Ljava/lang/Object;)V

    .line 143
    :cond_e
    return-void
.end method

.method public blacklist onChange(Landroid/content/Context;)V
    .registers 2
    .param p1, "c"    # Landroid/content/Context;

    .line 136
    return-void
.end method
