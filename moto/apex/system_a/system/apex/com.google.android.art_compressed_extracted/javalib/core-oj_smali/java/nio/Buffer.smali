.class public abstract Ljava/nio/Buffer;
.super Ljava/lang/Object;
.source "Buffer.java"


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field static final greylist-max-o SPLITERATOR_CHARACTERISTICS:I = 0x4050

.field static final blacklist UNSAFE:Ljdk/internal/misc/Unsafe;


# instance fields
.field final greylist _elementSizeShift:I

.field greylist address:J

.field private greylist-max-r capacity:I

.field private greylist limit:I

.field private greylist-max-o mark:I

.field greylist position:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 191
    nop

    .line 193
    invoke-static {}, Ljdk/internal/misc/Unsafe;->getUnsafe()Ljdk/internal/misc/Unsafe;

    move-result-object v0

    sput-object v0, Ljava/nio/Buffer;->UNSAFE:Ljdk/internal/misc/Unsafe;

    .line 821
    new-instance v0, Ljava/nio/Buffer$1;

    invoke-direct {v0}, Ljava/nio/Buffer$1;-><init>()V

    invoke-static {v0}, Ljdk/internal/access/SharedSecrets;->setJavaNioAccess(Ljdk/internal/access/JavaNioAccess;)V

    .line 916
    return-void
.end method

.method constructor greylist-max-o <init>(IIIII)V
    .registers 9
    .param p1, "mark"    # I
    .param p2, "pos"    # I
    .param p3, "lim"    # I
    .param p4, "cap"    # I
    .param p5, "elementSizeShift"    # I

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 206
    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 208
    const/4 v0, 0x0

    iput v0, p0, Ljava/nio/Buffer;->position:I

    .line 254
    if-ltz p4, :cond_41

    .line 256
    iput p4, p0, Ljava/nio/Buffer;->capacity:I

    .line 257
    invoke-virtual {p0, p3}, Ljava/nio/Buffer;->limit(I)Ljava/nio/Buffer;

    .line 258
    invoke-virtual {p0, p2}, Ljava/nio/Buffer;->position(I)Ljava/nio/Buffer;

    .line 259
    if-ltz p1, :cond_3e

    .line 260
    if-gt p1, p2, :cond_1a

    .line 263
    iput p1, p0, Ljava/nio/Buffer;->mark:I

    goto :goto_3e

    .line 261
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mark > position: ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 266
    :cond_3e
    :goto_3e
    iput p5, p0, Ljava/nio/Buffer;->_elementSizeShift:I

    .line 267
    return-void

    .line 255
    :cond_41
    invoke-static {p4}, Ljava/nio/Buffer;->createCapacityException(I)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method static greylist-max-o checkBounds(III)V
    .registers 6
    .param p0, "off"    # I
    .param p1, "len"    # I
    .param p2, "size"    # I

    .line 780
    or-int v0, p0, p1

    add-int v1, p0, p1

    or-int/2addr v0, v1

    add-int v1, p0, p1

    sub-int v1, p2, v1

    or-int/2addr v0, v1

    if-ltz v0, :cond_d

    .line 784
    return-void

    .line 782
    :cond_d
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "off="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", len="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " out of bounds (size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static blacklist createCapacityException(I)Ljava/lang/IllegalArgumentException;
    .registers 4
    .param p0, "capacity"    # I

    .line 292
    nop

    .line 293
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "capacity < 0: ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " < 0)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private blacklist createLimitException(I)Ljava/lang/IllegalArgumentException;
    .registers 5
    .param p1, "newLimit"    # I

    .line 400
    const/4 v0, 0x0

    .line 402
    .local v0, "msg":Ljava/lang/String;
    iget v1, p0, Ljava/nio/Buffer;->capacity:I

    if-le p1, v1, :cond_26

    .line 403
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "newLimit > capacity: ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljava/nio/Buffer;->capacity:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3d

    .line 405
    :cond_26
    nop

    .line 406
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "newLimit < 0: ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " < 0)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 409
    :goto_3d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private blacklist createPositionException(I)Ljava/lang/IllegalArgumentException;
    .registers 5
    .param p1, "newPosition"    # I

    .line 346
    const/4 v0, 0x0

    .line 348
    .local v0, "msg":Ljava/lang/String;
    iget v1, p0, Ljava/nio/Buffer;->limit:I

    if-le p1, v1, :cond_26

    .line 349
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "newPosition > limit: ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " > "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljava/nio/Buffer;->limit:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3d

    .line 351
    :cond_26
    nop

    .line 352
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "newPosition < 0: ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " < 0)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 355
    :goto_3d
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method static blacklist createSameBufferException()Ljava/lang/IllegalArgumentException;
    .registers 2

    .line 279
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The source buffer is this buffer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public abstract whitelist test-api array()Ljava/lang/Object;
.end method

.method public abstract whitelist test-api arrayOffset()I
.end method

.method abstract blacklist base()Ljava/lang/Object;
.end method

.method public final whitelist test-api capacity()I
    .registers 2

    .line 303
    iget v0, p0, Ljava/nio/Buffer;->capacity:I

    return v0
.end method

.method final greylist-max-o checkIndex(I)I
    .registers 5
    .param p1, "i"    # I

    .line 756
    if-ltz p1, :cond_7

    iget v0, p0, Ljava/nio/Buffer;->limit:I

    if-ge p1, v0, :cond_7

    .line 760
    return p1

    .line 758
    :cond_7
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " out of bounds (limit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljava/nio/Buffer;->limit:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final greylist-max-o checkIndex(II)I
    .registers 6
    .param p1, "i"    # I
    .param p2, "nb"    # I

    .line 764
    if-ltz p1, :cond_8

    iget v0, p0, Ljava/nio/Buffer;->limit:I

    sub-int/2addr v0, p1

    if-gt p2, v0, :cond_8

    .line 768
    return p1

    .line 766
    :cond_8
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "index="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " out of bounds (limit="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ljava/nio/Buffer;->limit:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", nb="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final blacklist checkScope()V
    .registers 1

    .line 794
    return-void
.end method

.method public whitelist test-api clear()Ljava/nio/Buffer;
    .registers 2

    .line 459
    const/4 v0, 0x0

    iput v0, p0, Ljava/nio/Buffer;->position:I

    .line 460
    iget v0, p0, Ljava/nio/Buffer;->capacity:I

    iput v0, p0, Ljava/nio/Buffer;->limit:I

    .line 461
    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 462
    return-object p0
.end method

.method final greylist-max-o discardMark()V
    .registers 2

    .line 776
    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 777
    return-void
.end method

.method public abstract whitelist test-api duplicate()Ljava/nio/Buffer;
.end method

.method public whitelist test-api flip()Ljava/nio/Buffer;
    .registers 2

    .line 487
    iget v0, p0, Ljava/nio/Buffer;->position:I

    iput v0, p0, Ljava/nio/Buffer;->limit:I

    .line 488
    const/4 v0, 0x0

    iput v0, p0, Ljava/nio/Buffer;->position:I

    .line 489
    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 490
    return-object p0
.end method

.method public greylist-max-o getElementSizeShift()I
    .registers 2

    .line 816
    iget v0, p0, Ljava/nio/Buffer;->_elementSizeShift:I

    return v0
.end method

.method public abstract whitelist test-api hasArray()Z
.end method

.method public final whitelist test-api hasRemaining()Z
    .registers 3

    .line 533
    iget v0, p0, Ljava/nio/Buffer;->position:I

    iget v1, p0, Ljava/nio/Buffer;->limit:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public abstract whitelist test-api isDirect()Z
.end method

.method public abstract whitelist test-api isReadOnly()Z
.end method

.method public final whitelist test-api limit()I
    .registers 2

    .line 364
    iget v0, p0, Ljava/nio/Buffer;->limit:I

    return v0
.end method

.method public whitelist test-api limit(I)Ljava/nio/Buffer;
    .registers 5
    .param p1, "newLimit"    # I

    .line 382
    iget v0, p0, Ljava/nio/Buffer;->capacity:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le p1, v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    if-gez p1, :cond_c

    move v1, v2

    :cond_c
    or-int/2addr v0, v1

    if-nez v0, :cond_1f

    .line 384
    iput p1, p0, Ljava/nio/Buffer;->limit:I

    .line 385
    iget v0, p0, Ljava/nio/Buffer;->position:I

    if-le v0, p1, :cond_17

    iput p1, p0, Ljava/nio/Buffer;->position:I

    .line 386
    :cond_17
    iget v0, p0, Ljava/nio/Buffer;->mark:I

    if-le v0, p1, :cond_1e

    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 387
    :cond_1e
    return-object p0

    .line 383
    :cond_1f
    invoke-direct {p0, p1}, Ljava/nio/Buffer;->createLimitException(I)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method public whitelist test-api mark()Ljava/nio/Buffer;
    .registers 2

    .line 418
    iget v0, p0, Ljava/nio/Buffer;->position:I

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 419
    return-object p0
.end method

.method final greylist-max-o markValue()I
    .registers 2

    .line 772
    iget v0, p0, Ljava/nio/Buffer;->mark:I

    return v0
.end method

.method final greylist-max-o nextGetIndex()I
    .registers 3

    .line 711
    iget v0, p0, Ljava/nio/Buffer;->position:I

    .line 712
    .local v0, "p":I
    iget v1, p0, Ljava/nio/Buffer;->limit:I

    if-ge v0, v1, :cond_b

    .line 714
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ljava/nio/Buffer;->position:I

    .line 715
    return v0

    .line 713
    :cond_b
    new-instance v1, Ljava/nio/BufferUnderflowException;

    invoke-direct {v1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v1
.end method

.method final greylist-max-o nextGetIndex(I)I
    .registers 4
    .param p1, "nb"    # I

    .line 719
    iget v0, p0, Ljava/nio/Buffer;->position:I

    .line 720
    .local v0, "p":I
    iget v1, p0, Ljava/nio/Buffer;->limit:I

    sub-int/2addr v1, v0

    if-lt v1, p1, :cond_c

    .line 722
    add-int v1, v0, p1

    iput v1, p0, Ljava/nio/Buffer;->position:I

    .line 723
    return v0

    .line 721
    :cond_c
    new-instance v1, Ljava/nio/BufferUnderflowException;

    invoke-direct {v1}, Ljava/nio/BufferUnderflowException;-><init>()V

    throw v1
.end method

.method final greylist-max-o nextPutIndex()I
    .registers 3

    .line 734
    iget v0, p0, Ljava/nio/Buffer;->position:I

    .line 735
    .local v0, "p":I
    iget v1, p0, Ljava/nio/Buffer;->limit:I

    if-ge v0, v1, :cond_b

    .line 737
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ljava/nio/Buffer;->position:I

    .line 738
    return v0

    .line 736
    :cond_b
    new-instance v1, Ljava/nio/BufferOverflowException;

    invoke-direct {v1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw v1
.end method

.method final greylist-max-o nextPutIndex(I)I
    .registers 4
    .param p1, "nb"    # I

    .line 742
    iget v0, p0, Ljava/nio/Buffer;->position:I

    .line 743
    .local v0, "p":I
    iget v1, p0, Ljava/nio/Buffer;->limit:I

    sub-int/2addr v1, v0

    if-lt v1, p1, :cond_c

    .line 745
    add-int v1, v0, p1

    iput v1, p0, Ljava/nio/Buffer;->position:I

    .line 746
    return v0

    .line 744
    :cond_c
    new-instance v1, Ljava/nio/BufferOverflowException;

    invoke-direct {v1}, Ljava/nio/BufferOverflowException;-><init>()V

    throw v1
.end method

.method public final whitelist test-api position()I
    .registers 2

    .line 312
    iget v0, p0, Ljava/nio/Buffer;->position:I

    return v0
.end method

.method public whitelist test-api position(I)Ljava/nio/Buffer;
    .registers 5
    .param p1, "newPosition"    # I

    .line 329
    iget v0, p0, Ljava/nio/Buffer;->limit:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le p1, v0, :cond_8

    move v0, v2

    goto :goto_9

    :cond_8
    move v0, v1

    :goto_9
    if-gez p1, :cond_c

    move v1, v2

    :cond_c
    or-int/2addr v0, v1

    if-nez v0, :cond_19

    .line 331
    iget v0, p0, Ljava/nio/Buffer;->mark:I

    if-le v0, p1, :cond_16

    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 332
    :cond_16
    iput p1, p0, Ljava/nio/Buffer;->position:I

    .line 333
    return-object p0

    .line 330
    :cond_19
    invoke-direct {p0, p1}, Ljava/nio/Buffer;->createPositionException(I)Ljava/lang/IllegalArgumentException;

    move-result-object v0

    throw v0
.end method

.method public final whitelist test-api remaining()I
    .registers 3

    .line 521
    iget v0, p0, Ljava/nio/Buffer;->limit:I

    iget v1, p0, Ljava/nio/Buffer;->position:I

    sub-int/2addr v0, v1

    .line 522
    .local v0, "rem":I
    if-lez v0, :cond_9

    move v1, v0

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    return v1
.end method

.method public whitelist test-api reset()Ljava/nio/Buffer;
    .registers 3

    .line 434
    iget v0, p0, Ljava/nio/Buffer;->mark:I

    .line 435
    .local v0, "m":I
    if-ltz v0, :cond_7

    .line 437
    iput v0, p0, Ljava/nio/Buffer;->position:I

    .line 438
    return-object p0

    .line 436
    :cond_7
    new-instance v1, Ljava/nio/InvalidMarkException;

    invoke-direct {v1}, Ljava/nio/InvalidMarkException;-><init>()V

    throw v1
.end method

.method public whitelist test-api rewind()Ljava/nio/Buffer;
    .registers 2

    .line 509
    const/4 v0, 0x0

    iput v0, p0, Ljava/nio/Buffer;->position:I

    .line 510
    const/4 v0, -0x1

    iput v0, p0, Ljava/nio/Buffer;->mark:I

    .line 511
    return-object p0
.end method

.method public abstract whitelist test-api slice()Ljava/nio/Buffer;
.end method

.method public abstract whitelist test-api slice(II)Ljava/nio/Buffer;
.end method
