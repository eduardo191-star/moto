.class Lcom/mediatek/res/AsyncDrawableCache$1;
.super Ljava/util/ArrayList;
.source "AsyncDrawableCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/res/AsyncDrawableCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 59
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 61
    const-string v0, "com.bbl.mobilebanking"

    invoke-virtual {p0, v0}, Lcom/mediatek/res/AsyncDrawableCache$1;->add(Ljava/lang/Object;)Z

    .line 62
    const-string v0, "air.tv.douyu.android"

    invoke-virtual {p0, v0}, Lcom/mediatek/res/AsyncDrawableCache$1;->add(Ljava/lang/Object;)Z

    .line 63
    return-void
.end method
