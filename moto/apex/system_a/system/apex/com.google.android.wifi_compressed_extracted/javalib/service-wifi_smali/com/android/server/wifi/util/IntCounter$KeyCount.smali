.class public Lcom/android/server/wifi/util/IntCounter$KeyCount;
.super Ljava/lang/Object;
.source "IntCounter.java"


# instance fields
.field public count:I

.field public key:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lcom/android/server/wifi/util/IntCounter$KeyCount;->key:I

    .line 43
    iput p2, p0, Lcom/android/server/wifi/util/IntCounter$KeyCount;->count:I

    return-void
.end method
