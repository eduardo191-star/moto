.class public Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;
.super Ljava/lang/Object;
.source "OpenIntToFieldHashMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/math/util/OpenIntToFieldHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "Iterator"
.end annotation


# instance fields
.field private current:I

.field private next:I

.field private final referenceCount:I

.field final synthetic this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;


# direct methods
.method private constructor <init>(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)V
    .registers 3
    .param p1, "this$0"    # Lorg/apache/commons/math/util/OpenIntToFieldHashMap;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 510
    .local p0, "this":Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;, "Lorg/apache/commons/math/util/OpenIntToFieldHashMap<TT;>.Iterator;"
    iput-object p1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 513
    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->count:I
    invoke-static {p1}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)I

    move-result v0

    iput v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->referenceCount:I

    .line 516
    const/4 v0, -0x1

    iput v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->next:I

    .line 518
    :try_start_e
    invoke-virtual {p0}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->advance()V
    :try_end_11
    .catch Ljava/util/NoSuchElementException; {:try_start_e .. :try_end_11} :catch_12

    .line 521
    goto :goto_13

    .line 519
    :catch_12
    move-exception v0

    .line 523
    :goto_13
    return-void
.end method

.method synthetic constructor <init>(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;Lorg/apache/commons/math/util/OpenIntToFieldHashMap$1;)V
    .registers 3
    .param p1, "x0"    # Lorg/apache/commons/math/util/OpenIntToFieldHashMap;
    .param p2, "x1"    # Lorg/apache/commons/math/util/OpenIntToFieldHashMap$1;

    .line 496
    .local p0, "this":Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;, "Lorg/apache/commons/math/util/OpenIntToFieldHashMap<TT;>.Iterator;"
    invoke-direct {p0, p1}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;-><init>(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)V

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

    .line 575
    .local p0, "this":Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;, "Lorg/apache/commons/math/util/OpenIntToFieldHashMap<TT;>.Iterator;"
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->referenceCount:I

    iget-object v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->count:I
    invoke-static {v1}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_33

    .line 580
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->next:I

    iput v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->current:I

    .line 584
    :goto_f
    :try_start_f
    iget-object v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->states:[B
    invoke-static {v0}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$400(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)[B

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->next:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->next:I

    aget-byte v0, v0, v1
    :try_end_1d
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_f .. :try_end_1d} :catch_21

    if-eq v0, v3, :cond_20

    goto :goto_f

    .line 592
    :cond_20
    goto :goto_29

    .line 587
    :catch_21
    move-exception v0

    .line 588
    .local v0, "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    const/4 v1, -0x2

    iput v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->next:I

    .line 589
    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->current:I

    if-ltz v1, :cond_2a

    .line 594
    .end local v0    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :goto_29
    return-void

    .line 590
    .restart local v0    # "e":Ljava/lang/ArrayIndexOutOfBoundsException;
    :cond_2a
    sget-object v1, Lorg/apache/commons/math/exception/util/LocalizedFormats;->ITERATOR_EXHAUSTED:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lorg/apache/commons/math/MathRuntimeException;->createNoSuchElementException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/NoSuchElementException;

    move-result-object v1

    throw v1

    .line 576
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

    .line 530
    .local p0, "this":Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;, "Lorg/apache/commons/math/util/OpenIntToFieldHashMap<TT;>.Iterator;"
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->next:I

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

    .line 541
    .local p0, "this":Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;, "Lorg/apache/commons/math/util/OpenIntToFieldHashMap<TT;>.Iterator;"
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->referenceCount:I

    iget-object v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->count:I
    invoke-static {v1}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_23

    .line 544
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->current:I

    if-ltz v0, :cond_1a

    .line 547
    iget-object v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->keys:[I
    invoke-static {v0}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$200(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)[I

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->current:I

    aget v0, v0, v1

    return v0

    .line 545
    :cond_1a
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->ITERATOR_EXHAUSTED:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createNoSuchElementException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/NoSuchElementException;

    move-result-object v0

    throw v0

    .line 542
    :cond_23
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->MAP_MODIFIED_WHILE_ITERATING:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createConcurrentModificationException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/ConcurrentModificationException;

    move-result-object v0

    throw v0
.end method

.method public value()Lorg/apache/commons/math/FieldElement;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/util/ConcurrentModificationException;,
            Ljava/util/NoSuchElementException;
        }
    .end annotation

    .line 558
    .local p0, "this":Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;, "Lorg/apache/commons/math/util/OpenIntToFieldHashMap<TT;>.Iterator;"
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->referenceCount:I

    iget-object v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->count:I
    invoke-static {v1}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$100(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_23

    .line 561
    iget v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->current:I

    if-ltz v0, :cond_1a

    .line 564
    iget-object v0, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->this$0:Lorg/apache/commons/math/util/OpenIntToFieldHashMap;

    # getter for: Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->values:[Lorg/apache/commons/math/FieldElement;
    invoke-static {v0}, Lorg/apache/commons/math/util/OpenIntToFieldHashMap;->access$300(Lorg/apache/commons/math/util/OpenIntToFieldHashMap;)[Lorg/apache/commons/math/FieldElement;

    move-result-object v0

    iget v1, p0, Lorg/apache/commons/math/util/OpenIntToFieldHashMap$Iterator;->current:I

    aget-object v0, v0, v1

    return-object v0

    .line 562
    :cond_1a
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->ITERATOR_EXHAUSTED:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createNoSuchElementException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/NoSuchElementException;

    move-result-object v0

    throw v0

    .line 559
    :cond_23
    sget-object v0, Lorg/apache/commons/math/exception/util/LocalizedFormats;->MAP_MODIFIED_WHILE_ITERATING:Lorg/apache/commons/math/exception/util/LocalizedFormats;

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lorg/apache/commons/math/MathRuntimeException;->createConcurrentModificationException(Lorg/apache/commons/math/exception/util/Localizable;[Ljava/lang/Object;)Ljava/util/ConcurrentModificationException;

    move-result-object v0

    throw v0
.end method
