.class Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$1;
.super Ljava/lang/ThreadLocal;
.source "AnimationTimeUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/boostfwk/utils/AnimationTimeUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/ThreadLocal<",
        "Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/ThreadLocal;-><init>()V

    return-void
.end method


# virtual methods
.method protected blacklist initialValue()Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;
    .registers 3

    .line 56
    new-instance v0, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;-><init>(Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState-IA;)V

    return-object v0
.end method

.method protected bridge synthetic whitelist test-api initialValue()Ljava/lang/Object;
    .registers 2

    .line 53
    invoke-virtual {p0}, Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$1;->initialValue()Lcom/mediatek/boostfwk/utils/AnimationTimeUtils$AnimationState;

    move-result-object v0

    return-object v0
.end method
