.class Lcom/mediatek/boostfwk/utils/Config$1;
.super Ljava/util/ArrayList;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/utils/Config;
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

    .line 310
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 312
    const-string v0, "android"

    invoke-virtual {p0, v0}, Lcom/mediatek/boostfwk/utils/Config$1;->add(Ljava/lang/Object;)Z

    .line 313
    return-void
.end method
