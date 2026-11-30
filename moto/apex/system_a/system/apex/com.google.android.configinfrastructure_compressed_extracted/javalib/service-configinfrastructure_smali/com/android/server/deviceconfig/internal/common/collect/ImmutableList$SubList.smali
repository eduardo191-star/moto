.class Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;
.super Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.source "ImmutableList.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SubList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList<",
        "TE;>;"
    }
.end annotation


# instance fields
.field final transient length:I

.field final transient offset:I

.field final synthetic this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;


# direct methods
.method constructor <init>(Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;II)V
    .registers 4

    .line 465
    iput-object p1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;-><init>()V

    .line 466
    iput p2, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->offset:I

    .line 467
    iput p3, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->length:I

    return-void
.end method


# virtual methods
.method public get(I)Ljava/lang/Object;
    .registers 3

    .line 494
    iget v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->length:I

    invoke-static {p1, v0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkElementIndex(II)I

    .line 495
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->offset:I

    add-int/2addr p1, p0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method internalArray()[Ljava/lang/Object;
    .registers 1

    .line 479
    iget-object p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->internalArray()[Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method internalArrayEnd()I
    .registers 3

    .line 489
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->internalArrayStart()I

    move-result v0

    iget v1, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->offset:I

    add-int/2addr v0, v1

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->length:I

    add-int/2addr v0, p0

    return v0
.end method

.method internalArrayStart()I
    .registers 2

    .line 484
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableCollection;->internalArrayStart()I

    move-result v0

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->offset:I

    add-int/2addr v0, p0

    return v0
.end method

.method public size()I
    .registers 1

    .line 472
    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->length:I

    return p0
.end method

.method public subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;
    .registers 4

    .line 500
    iget v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->length:I

    invoke-static {p1, p2, v0}, Lcom/android/server/deviceconfig/internal/common/base/Preconditions;->checkPositionIndexes(III)V

    .line 501
    iget-object v0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->this$0:Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    iget p0, p0, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->offset:I

    add-int/2addr p1, p0

    add-int/2addr p2, p0

    invoke-virtual {v0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
    .registers 3

    .line 461
    invoke-virtual {p0, p1, p2}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList$SubList;->subList(II)Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method writeReplace()Ljava/lang/Object;
    .registers 1

    .line 515
    invoke-super {p0}, Lcom/android/server/deviceconfig/internal/common/collect/ImmutableList;->writeReplace()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
