.class public Lcom/android/server/wifi/util/IntHistogram$Bucket;
.super Ljava/lang/Object;
.source "IntHistogram.java"


# instance fields
.field public count:I

.field public end:I

.field public start:I


# direct methods
.method public constructor <init>(III)V
    .registers 4

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    iput p1, p0, Lcom/android/server/wifi/util/IntHistogram$Bucket;->start:I

    .line 59
    iput p2, p0, Lcom/android/server/wifi/util/IntHistogram$Bucket;->end:I

    .line 60
    iput p3, p0, Lcom/android/server/wifi/util/IntHistogram$Bucket;->count:I

    return-void
.end method
