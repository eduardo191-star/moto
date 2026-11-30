.class Lcom/android/server/wifi/util/IntHistogram$1;
.super Ljava/lang/Object;
.source "IntHistogram.java"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field private mBucketIndex:I

.field final synthetic this$0:Lcom/android/server/wifi/util/IntHistogram;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/util/IntHistogram;)V
    .registers 2

    .line 235
    iput-object p1, p0, Lcom/android/server/wifi/util/IntHistogram$1;->this$0:Lcom/android/server/wifi/util/IntHistogram;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 236
    iput p1, p0, Lcom/android/server/wifi/util/IntHistogram$1;->mBucketIndex:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 240
    iget v0, p0, Lcom/android/server/wifi/util/IntHistogram$1;->mBucketIndex:I

    iget-object p0, p0, Lcom/android/server/wifi/util/IntHistogram$1;->this$0:Lcom/android/server/wifi/util/IntHistogram;

    invoke-static {p0}, Lcom/android/server/wifi/util/IntHistogram;->-$$Nest$fgetmBuckets(Lcom/android/server/wifi/util/IntHistogram;)Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    if-ge v0, p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/android/server/wifi/util/IntHistogram$Bucket;
    .registers 3

    .line 245
    iget-object v0, p0, Lcom/android/server/wifi/util/IntHistogram$1;->this$0:Lcom/android/server/wifi/util/IntHistogram;

    iget v1, p0, Lcom/android/server/wifi/util/IntHistogram$1;->mBucketIndex:I

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/IntHistogram;->getBucketByIndex(I)Lcom/android/server/wifi/util/IntHistogram$Bucket;

    move-result-object v0

    .line 246
    iget v1, p0, Lcom/android/server/wifi/util/IntHistogram$1;->mBucketIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/util/IntHistogram$1;->mBucketIndex:I

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 1

    .line 235
    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntHistogram$1;->next()Lcom/android/server/wifi/util/IntHistogram$Bucket;

    move-result-object p0

    return-object p0
.end method
