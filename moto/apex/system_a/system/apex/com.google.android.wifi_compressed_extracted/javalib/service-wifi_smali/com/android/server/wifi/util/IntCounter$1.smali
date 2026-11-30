.class Lcom/android/server/wifi/util/IntCounter$1;
.super Ljava/lang/Object;
.source "IntCounter.java"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field private mIndex:I

.field final synthetic this$0:Lcom/android/server/wifi/util/IntCounter;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/util/IntCounter;)V
    .registers 2

    .line 92
    iput-object p1, p0, Lcom/android/server/wifi/util/IntCounter$1;->this$0:Lcom/android/server/wifi/util/IntCounter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 93
    iput p1, p0, Lcom/android/server/wifi/util/IntCounter$1;->mIndex:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 97
    iget v0, p0, Lcom/android/server/wifi/util/IntCounter$1;->mIndex:I

    iget-object p0, p0, Lcom/android/server/wifi/util/IntCounter$1;->this$0:Lcom/android/server/wifi/util/IntCounter;

    invoke-virtual {p0}, Landroid/util/SparseIntArray;->size()I

    move-result p0

    if-ge v0, p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method public next()Lcom/android/server/wifi/util/IntCounter$KeyCount;
    .registers 5

    .line 102
    new-instance v0, Lcom/android/server/wifi/util/IntCounter$KeyCount;

    iget-object v1, p0, Lcom/android/server/wifi/util/IntCounter$1;->this$0:Lcom/android/server/wifi/util/IntCounter;

    iget v2, p0, Lcom/android/server/wifi/util/IntCounter$1;->mIndex:I

    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    iget-object v2, p0, Lcom/android/server/wifi/util/IntCounter$1;->this$0:Lcom/android/server/wifi/util/IntCounter;

    iget v3, p0, Lcom/android/server/wifi/util/IntCounter$1;->mIndex:I

    invoke-virtual {v2, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/android/server/wifi/util/IntCounter$KeyCount;-><init>(II)V

    .line 103
    iget v1, p0, Lcom/android/server/wifi/util/IntCounter$1;->mIndex:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/android/server/wifi/util/IntCounter$1;->mIndex:I

    return-object v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .registers 1

    .line 92
    invoke-virtual {p0}, Lcom/android/server/wifi/util/IntCounter$1;->next()Lcom/android/server/wifi/util/IntCounter$KeyCount;

    move-result-object p0

    return-object p0
.end method
