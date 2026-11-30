.class public Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;
.super Ljava/lang/Object;
.source "OpenIntToDoubleHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Iterator"
.end annotation


# instance fields
.field private current:I

.field private next:I

.field private final referenceCount:I

.field final synthetic this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;


# direct methods
.method private constructor <init>(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)V
    .registers 3
    .param p1, "this$0"    # Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 498
    iput-object p1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 501
    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->count:I
    invoke-static {p1}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->referenceCount:I

    .line 504
    const/4 v0, -0x1

    iput v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->next:I

    .line 506
    :try_start_e
    invoke-virtual {p0}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->advance()V
    :try_end_11
    .catch Ljava/util/NoSuchElementException; {:try_start_e .. :try_end_11} :catch_12

    .line 509
    goto :goto_13

    .line 507
    :catch_12
    move-exception v0

    .line 511
    :goto_13
    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$1;)V
    .registers 3
    .param p1, "x0"    # Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;
    .param p2, "x1"    # Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$1;

    .line 484
    invoke-direct {p0, p1}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;-><init>(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)V

    return-void
.end method


# virtual methods
.method public advance()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/ConcurrentModificationException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 563
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->referenceCount:I

    iget-object v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->count:I
    invoke-static {v1}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_33

    .line 568
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->next:I

    iput v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->current:I

    .line 572
    :goto_f
    :try_start_f
    iget-object v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->states:[B
    invoke-static {v0}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$400(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)[B

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->next:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->next:I

    aget-byte v0, v0, v1
    :try_end_1d
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_f .. :try_end_1d} :catch_21

    if-eq v0, v3, :cond_20

    goto :goto_f

    .line 580
    :cond_20
    goto :goto_29

    .line 575
    :catch_21
    move-exception v0

    .line 576
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    const/4 v1, -0x2

    iput v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->next:I

    .line 577
    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->current:I

    if-ltz v1, :cond_2a

    .line 582
    .end local v0    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :goto_29
    return-void

    .line 578
    .restart local v0    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :cond_2a
    sget-object v1, Lorg/apache/commons/math/exception/util/LocalizedFormats;->ITERATOR_EXHAUSTED:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lorg/apache/commons/math/MathRuntimeException;->createNoSuchElementException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/NoSuchElementException;

    move-result-object v1

    throw v1

    .line 564
    .end local v0    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :cond_33
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->MAP_MODIFIED_WHILE_ITERATING:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createConcurrentModificationException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/ConcurrentModificationException;

    move-result-object v0

    throw v0
.end method

.method public hasNext()Z
    .registers 2

    .line 518
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->next:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public key()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/ConcurrentModificationException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 529
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->referenceCount:I

    iget-object v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->count:I
    invoke-static {v1}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_23

    .line 532
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->current:I

    if-ltz v0, :cond_1a

    .line 535
    iget-object v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->keys:[I
    invoke-static {v0}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$200(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)[I

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->current:I

    aget v0, v0, v1

    return v0

    .line 533
    :cond_1a
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->ITERATOR_EXHAUSTED:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createNoSuchElementException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/NoSuchElementException;

    move-result-object v0

    throw v0

    .line 530
    :cond_23
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->MAP_MODIFIED_WHILE_ITERATING:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createConcurrentModificationException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/ConcurrentModificationException;

    move-result-object v0

    throw v0
.end method

.method public value()D
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/ConcurrentModificationException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 546
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->referenceCount:I

    iget-object v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->count:I
    invoke-static {v1}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_23

    .line 549
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->current:I

    if-ltz v0, :cond_1a

    .line 552
    iget-object v0, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->values:[D
    invoke-static {v0}, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;->access$300(Lorg/apache/commons/math/util/OpenIntToDoubleHashMap;)[D

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToDoubleHashMap$Iterator;->current:I

    aget-wide v0, v0, v1

    return-wide v0

    .line 550
    :cond_1a
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->ITERATOR_EXHAUSTED:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createNoSuchElementException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/NoSuchElementException;

    move-result-object v0

    throw v0

    .line 547
    :cond_23
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->MAP_MODIFIED_WHILE_ITERATING:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createConcurrentModificationException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/ConcurrentModificationException;

    move-result-object v0

    throw v0
.end method
