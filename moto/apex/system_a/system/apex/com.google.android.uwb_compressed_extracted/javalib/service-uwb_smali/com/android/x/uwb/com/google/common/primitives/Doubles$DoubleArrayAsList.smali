.class Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;
.super Ljava/util/AbstractList;
.source "Doubles.java"

# interfaces
.implements Ljava/util/RandomAccess;
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J


# instance fields
.field final array:[D

.field final end:I

.field final start:I


# direct methods
.method constructor <init>([D)V
    .registers 4

    const/4 v0, 0x0

    .line 592
    array-length v1, p1

    invoke-direct {p0, p1, v0, v1}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;-><init>([DII)V

    return-void
.end method

.method constructor <init>([DII)V
    .registers 4

    .line 595
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 596
    iput-object p1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    .line 597
    iput p2, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    .line 598
    iput p3, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    return-void
.end method


# virtual methods
.method public contains(Ljava/lang/Object;)Z
    .registers 5

    .line 620
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    check-cast p1, Ljava/lang/Double;

    .line 621
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    iget p1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    # invokes: Lcom/android/x/uwb/com/google/common/primitives/Doubles;->indexOf([DDII)I
    invoke-static {v0, v1, v2, p1, p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->access$000([DDII)I

    move-result p0

    const/4 p1, -0x1

    if-eq p0, p1, :cond_19

    const/4 p0, 0x1

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 10

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 672
    :cond_4
    instance-of v1, p1, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;

    if-eqz v1, :cond_30

    .line 673
    check-cast p1, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;

    .line 674
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->size()I

    move-result v1

    .line 675
    invoke-virtual {p1}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eq v2, v1, :cond_16

    return v3

    :cond_16
    move v2, v3

    :goto_17
    if-ge v2, v1, :cond_2f

    .line 679
    iget-object v4, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    iget v5, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    add-int/2addr v5, v2

    aget-wide v4, v4, v5

    iget-object v6, p1, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    iget v7, p1, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    add-int/2addr v7, v2

    aget-wide v6, v6, v7

    cmpl-double v4, v4, v6

    if-eqz v4, :cond_2c

    return v3

    :cond_2c
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_2f
    return v0

    .line 685
    :cond_30
    invoke-super {p0, p1}, Ljava/util/AbstractList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public get(I)Ljava/lang/Double;
    .registers 3

    .line 613
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkElementIndex(II)I

    .line 614
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    add-int/2addr p0, p1

    aget-wide p0, v0, p0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .registers 2

    .line 584
    invoke-virtual {p0, p1}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->get(I)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public hashCode()I
    .registers 5

    .line 691
    iget v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    const/4 v1, 0x1

    :goto_3
    iget v2, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    if-ge v0, v2, :cond_15

    mul-int/lit8 v1, v1, 0x1f

    .line 692
    iget-object v2, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    aget-wide v2, v2, v0

    invoke-static {v2, v3}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->hashCode(D)I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_15
    return v1
.end method

.method public indexOf(Ljava/lang/Object;)I
    .registers 6

    .line 627
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_1a

    .line 628
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    iget p1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    iget v3, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    # invokes: Lcom/android/x/uwb/com/google/common/primitives/Doubles;->indexOf([DDII)I
    invoke-static {v0, v1, v2, p1, v3}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->access$000([DDII)I

    move-result p1

    if-ltz p1, :cond_1a

    .line 630
    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    sub-int/2addr p1, p0

    return p1

    :cond_1a
    const/4 p0, -0x1

    return p0
.end method

.method public isEmpty()Z
    .registers 1

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method public lastIndexOf(Ljava/lang/Object;)I
    .registers 6

    .line 639
    instance-of v0, p1, Ljava/lang/Double;

    if-eqz v0, :cond_1a

    .line 640
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v1

    iget p1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    iget v3, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    # invokes: Lcom/android/x/uwb/com/google/common/primitives/Doubles;->lastIndexOf([DDII)I
    invoke-static {v0, v1, v2, p1, v3}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->access$100([DDII)I

    move-result p1

    if-ltz p1, :cond_1a

    .line 642
    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    sub-int/2addr p1, p0

    return p1

    :cond_1a
    const/4 p0, -0x1

    return p0
.end method

.method public set(ILjava/lang/Double;)Ljava/lang/Double;
    .registers 6

    .line 650
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkElementIndex(II)I

    .line 651
    iget-object v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    add-int v1, p0, p1

    aget-wide v1, v0, v1

    add-int/2addr p0, p1

    .line 653
    invoke-static {p2}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide p1

    aput-wide p1, v0, p0

    .line 654
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 584
    check-cast p2, Ljava/lang/Double;

    invoke-virtual {p0, p1, p2}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->set(ILjava/lang/Double;)Ljava/lang/Double;

    move-result-object p0

    return-object p0
.end method

.method public size()I
    .registers 2

    .line 603
    iget v0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    sub-int/2addr v0, p0

    return v0
.end method

.method public subList(II)Ljava/util/List;
    .registers 5

    .line 659
    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->size()I

    move-result v0

    .line 660
    invoke-static {p1, p2, v0}, Lcom/android/x/uwb/com/google/common/base/Preconditions;->checkPositionIndexes(III)V

    if-ne p1, p2, :cond_c

    .line 662
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0

    .line 664
    :cond_c
    new-instance v0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    iget p0, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    add-int/2addr p1, p0

    add-int/2addr p0, p2

    invoke-direct {v0, v1, p1, p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;-><init>([DII)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    .line 699
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0xc

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v1, 0x5b

    .line 700
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    iget v2, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    aget-wide v1, v1, v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    .line 701
    iget v1, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->start:I

    :goto_1b
    add-int/lit8 v1, v1, 0x1

    iget v2, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->end:I

    if-ge v1, v2, :cond_2e

    .line 702
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/x/uwb/com/google/common/primitives/Doubles$DoubleArrayAsList;->array:[D

    aget-wide v2, v2, v1

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    goto :goto_1b

    :cond_2e
    const/16 p0, 0x5d

    .line 704
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
