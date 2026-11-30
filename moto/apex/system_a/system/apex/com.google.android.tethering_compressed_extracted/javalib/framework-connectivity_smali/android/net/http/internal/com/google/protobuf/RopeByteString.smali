.class final Landroid/net/http/internal/com/google/protobuf/RopeByteString;
.super Landroid/net/http/internal/com/google/protobuf/ByteString;
.source "RopeByteString.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/RopeByteString$Balancer;,
        Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;,
        Landroid/net/http/internal/com/google/protobuf/RopeByteString$RopeInputStream;
    }
.end annotation


# static fields
.field static final blacklist minLengthByDepth:[I

.field private static final whitelist serialVersionUID:J = 0x1L


# instance fields
.field private final blacklist left:Landroid/net/http/internal/com/google/protobuf/ByteString;

.field private final blacklist leftLength:I

.field private final blacklist right:Landroid/net/http/internal/com/google/protobuf/ByteString;

.field private final blacklist totalLength:I

.field private final blacklist treeDepth:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetleft(Landroid/net/http/internal/com/google/protobuf/RopeByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetright(Landroid/net/http/internal/com/google/protobuf/RopeByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 60
    const/16 v0, 0x2f

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->minLengthByDepth:[I

    return-void

    :array_a
    .array-data 4
        0x1
        0x1
        0x2
        0x3
        0x5
        0x8
        0xd
        0x15
        0x22
        0x37
        0x59
        0x90
        0xe9
        0x179
        0x262
        0x3db
        0x63d
        0xa18
        0x1055
        0x1a6d
        0x2ac2
        0x452f
        0x6ff1
        0xb520
        0x12511
        0x1da31
        0x2ff42
        0x4d973
        0x7d8b5
        0xcb228
        0x148add
        0x213d05
        0x35c7e2
        0x5704e7
        0x8cccc9
        0xe3d1b0
        0x1709e79
        0x2547029
        0x3c50ea2
        0x6197ecb
        0x9de8d6d
        0xff80c38
        0x19d699a5
        0x29cea5dd
        0x43a53f82
        0x6d73e55f
        0x7fffffff
    .end array-data
.end method

.method private constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 5
    .param p1, "left"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "right"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 123
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;-><init>()V

    .line 124
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 125
    iput-object p2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 126
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    .line 127
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    .line 128
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v0

    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->treeDepth:I

    .line 129
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/RopeByteString-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method static blacklist concatenate(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 7
    .param p0, "left"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "right"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 145
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-nez v0, :cond_7

    .line 146
    return-object p0

    .line 149
    :cond_7
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    if-nez v0, :cond_e

    .line 150
    return-object p1

    .line 153
    :cond_e
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v1

    add-int/2addr v0, v1

    .line 154
    .local v0, "newLength":I
    const/16 v1, 0x80

    if-ge v0, v1, :cond_20

    .line 157
    invoke-static {p0, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->concatenateBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 160
    :cond_20
    instance-of v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    if-eqz v2, :cond_69

    .line 161
    move-object v2, p0

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    .line 162
    .local v2, "leftRope":Landroid/net/http/internal/com/google/protobuf/RopeByteString;
    iget-object v3, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v3

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v4

    add-int/2addr v3, v4

    if-ge v3, v1, :cond_42

    .line 173
    iget-object v1, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-static {v1, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->concatenateBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    .line 174
    .local v1, "newRight":Landroid/net/http/internal/com/google/protobuf/ByteString;
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    iget-object v4, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-direct {v3, v4, v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-object v3

    .line 177
    .end local v1    # "newRight":Landroid/net/http/internal/com/google/protobuf/ByteString;
    :cond_42
    iget-object v1, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v1

    iget-object v3, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v3

    if-le v1, v3, :cond_69

    .line 178
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->getTreeDepth()I

    move-result v1

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v3

    if-le v1, v3, :cond_69

    .line 184
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    iget-object v3, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-direct {v1, v3, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 185
    .restart local v1    # "newRight":Landroid/net/http/internal/com/google/protobuf/ByteString;
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    iget-object v4, v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-direct {v3, v4, v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-object v3

    .line 190
    .end local v1    # "newRight":Landroid/net/http/internal/com/google/protobuf/ByteString;
    .end local v2    # "leftRope":Landroid/net/http/internal/com/google/protobuf/RopeByteString;
    :cond_69
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v1

    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->getTreeDepth()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    .line 191
    .local v1, "newDepth":I
    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->minLength(I)I

    move-result v2

    if-lt v0, v2, :cond_83

    .line 193
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    invoke-direct {v2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-object v2

    .line 196
    :cond_83
    new-instance v2, Landroid/net/http/internal/com/google/protobuf/RopeByteString$Balancer;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$Balancer;-><init>(Landroid/net/http/internal/com/google/protobuf/RopeByteString-IA;)V

    invoke-static {v2, p0, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$Balancer;->-$$Nest$mbalance(Landroid/net/http/internal/com/google/protobuf/RopeByteString$Balancer;Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist concatenateBytes(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 6
    .param p0, "left"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "right"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 208
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    .line 209
    .local v0, "leftSize":I
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v1

    .line 210
    .local v1, "rightSize":I
    add-int v2, v0, v1

    new-array v2, v2, [B

    .line 211
    .local v2, "bytes":[B
    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v3, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyTo([BIII)V

    .line 212
    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyTo([BIII)V

    .line 213
    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v3

    return-object v3
.end method

.method private blacklist equalsFragments(Landroid/net/http/internal/com/google/protobuf/ByteString;)Z
    .registers 14
    .param p1, "other"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 519
    const/4 v0, 0x0

    .line 520
    .local v0, "thisOffset":I
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/RopeByteString-IA;)V

    .line 521
    .local v1, "thisIter":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;>;"
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;

    .line 523
    .local v3, "thisString":Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;
    const/4 v4, 0x0

    .line 524
    .local v4, "thatOffset":I
    new-instance v5, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;

    invoke-direct {v5, p1, v2}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/RopeByteString-IA;)V

    .line 525
    .local v5, "thatIter":Ljava/util/Iterator;, "Ljava/util/Iterator<Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;>;"
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;

    .line 527
    .local v2, "thatString":Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;
    const/4 v6, 0x0

    .line 529
    .local v6, "pos":I
    :goto_1a
    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;->size()I

    move-result v7

    sub-int/2addr v7, v0

    .line 530
    .local v7, "thisRemaining":I
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;->size()I

    move-result v8

    sub-int/2addr v8, v4

    .line 531
    .local v8, "thatRemaining":I
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v9

    .line 535
    .local v9, "bytesToCompare":I
    if-nez v0, :cond_2f

    .line 536
    invoke-virtual {v3, v2, v4, v9}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;->equalsRange(Landroid/net/http/internal/com/google/protobuf/ByteString;II)Z

    move-result v10

    goto :goto_33

    .line 537
    :cond_2f
    invoke-virtual {v2, v3, v0, v9}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;->equalsRange(Landroid/net/http/internal/com/google/protobuf/ByteString;II)Z

    move-result v10

    :goto_33
    nop

    .line 538
    .local v10, "stillEqual":Z
    if-nez v10, :cond_38

    .line 539
    const/4 v11, 0x0

    return v11

    .line 542
    :cond_38
    add-int/2addr v6, v9

    .line 543
    iget v11, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    if-lt v6, v11, :cond_49

    .line 544
    iget v11, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    if-ne v6, v11, :cond_43

    .line 545
    const/4 v11, 0x1

    return v11

    .line 547
    :cond_43
    new-instance v11, Ljava/lang/IllegalStateException;

    invoke-direct {v11}, Ljava/lang/IllegalStateException;-><init>()V

    throw v11

    .line 550
    :cond_49
    if-ne v9, v7, :cond_54

    .line 551
    const/4 v0, 0x0

    .line 552
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v3, v11

    check-cast v3, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;

    goto :goto_55

    .line 554
    :cond_54
    add-int/2addr v0, v9

    .line 556
    :goto_55
    if-ne v9, v8, :cond_60

    .line 557
    const/4 v4, 0x0

    .line 558
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v2, v11

    check-cast v2, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;

    goto :goto_61

    .line 560
    :cond_60
    add-int/2addr v4, v9

    .line 562
    .end local v7    # "thisRemaining":I
    .end local v8    # "thatRemaining":I
    .end local v9    # "bytesToCompare":I
    .end local v10    # "stillEqual":Z
    :goto_61
    goto :goto_1a
.end method

.method static blacklist minLength(I)I
    .registers 2
    .param p0, "depth"    # I

    .line 240
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->minLengthByDepth:[I

    array-length v0, v0

    if-lt p0, v0, :cond_9

    .line 241
    const v0, 0x7fffffff

    return v0

    .line 243
    :cond_9
    sget-object v0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->minLengthByDepth:[I

    aget v0, v0, p0

    return v0
.end method

.method static blacklist newInstanceForTest(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/RopeByteString;
    .registers 3
    .param p0, "left"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p1, "right"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 227
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    invoke-direct {v0, p0, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-object v0
.end method

.method private whitelist readObject(Ljava/io/ObjectInputStream;)V
    .registers 4
    .param p1, "in"    # Ljava/io/ObjectInputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 791
    new-instance v0, Ljava/io/InvalidObjectException;

    const-string v1, "RopeByteStream instances are not to be serialized directly"

    invoke-direct {v0, v1}, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist asReadOnlyByteBuffer()Ljava/nio/ByteBuffer;
    .registers 3

    .line 399
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 400
    .local v0, "byteBuffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asReadOnlyBuffer()Ljava/nio/ByteBuffer;

    move-result-object v1

    return-object v1
.end method

.method public blacklist asReadOnlyByteBufferList()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .line 407
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 408
    .local v0, "result":Ljava/util/List;, "Ljava/util/List<Ljava/nio/ByteBuffer;>;"
    new-instance v1, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/RopeByteString-IA;)V

    .line 409
    .local v1, "pieces":Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;
    :goto_b
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1d

    .line 410
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$PieceIterator;->next()Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;

    move-result-object v2

    .line 411
    .local v2, "byteString":Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;
    invoke-virtual {v2}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;->asReadOnlyByteBuffer()Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 412
    .end local v2    # "byteString":Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;
    goto :goto_b

    .line 413
    :cond_1d
    return-object v0
.end method

.method public blacklist byteAt(I)B
    .registers 3
    .param p1, "index"    # I

    .line 257
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    invoke-static {p1, v0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->checkIndex(II)V

    .line 258
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->internalByteAt(I)B

    move-result v0

    return v0
.end method

.method public blacklist copyTo(Ljava/nio/ByteBuffer;)V
    .registers 3
    .param p1, "target"    # Ljava/nio/ByteBuffer;

    .line 393
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyTo(Ljava/nio/ByteBuffer;)V

    .line 394
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyTo(Ljava/nio/ByteBuffer;)V

    .line 395
    return-void
.end method

.method protected blacklist copyToInternal([BIII)V
    .registers 10
    .param p1, "target"    # [B
    .param p2, "sourceOffset"    # I
    .param p3, "targetOffset"    # I
    .param p4, "numberToCopy"    # I

    .line 380
    add-int v0, p2, p4

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-gt v0, v1, :cond_c

    .line 381
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyToInternal([BIII)V

    goto :goto_2c

    .line 382
    :cond_c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-lt p2, v0, :cond_1a

    .line 383
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v1, p2, v1

    invoke-virtual {v0, p1, v1, p3, p4}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyToInternal([BIII)V

    goto :goto_2c

    .line 385
    :cond_1a
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int/2addr v0, p2

    .line 386
    .local v0, "leftLength":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, p2, p3, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyToInternal([BIII)V

    .line 387
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    add-int v2, p3, v0

    sub-int v3, p4, v0

    const/4 v4, 0x0

    invoke-virtual {v1, p1, v4, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->copyToInternal([BIII)V

    .line 389
    .end local v0    # "leftLength":I
    :goto_2c
    return-void
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "other"    # Ljava/lang/Object;

    .line 482
    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    .line 483
    return v0

    .line 485
    :cond_4
    instance-of v1, p1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 486
    return v2

    .line 489
    :cond_a
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 490
    .local v1, "otherByteString":Landroid/net/http/internal/com/google/protobuf/ByteString;
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v4

    if-eq v3, v4, :cond_16

    .line 491
    return v2

    .line 493
    :cond_16
    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    if-nez v3, :cond_1b

    .line 494
    return v0

    .line 502
    :cond_1b
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->peekCachedHashCode()I

    move-result v0

    .line 503
    .local v0, "thisHash":I
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->peekCachedHashCode()I

    move-result v3

    .line 504
    .local v3, "thatHash":I
    if-eqz v0, :cond_2a

    if-eqz v3, :cond_2a

    if-eq v0, v3, :cond_2a

    .line 505
    return v2

    .line 508
    :cond_2a
    invoke-direct {p0, v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->equalsFragments(Landroid/net/http/internal/com/google/protobuf/ByteString;)Z

    move-result v2

    return v2
.end method

.method protected blacklist getTreeDepth()I
    .registers 2

    .line 312
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->treeDepth:I

    return v0
.end method

.method blacklist internalByteAt(I)B
    .registers 4
    .param p1, "index"    # I

    .line 264
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-ge p1, v0, :cond_b

    .line 265
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->internalByteAt(I)B

    move-result v0

    return v0

    .line 268
    :cond_b
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->internalByteAt(I)B

    move-result v0

    return v0
.end method

.method protected blacklist isBalanced()Z
    .registers 3

    .line 324
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->treeDepth:I

    invoke-static {v1}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->minLength(I)I

    move-result v1

    if-lt v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method public blacklist isValidUtf8()Z
    .registers 5

    .line 457
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v0

    .line 458
    .local v0, "leftPartial":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v3

    invoke-virtual {v1, v0, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v1

    .line 459
    .local v1, "state":I
    if-nez v1, :cond_18

    const/4 v2, 0x1

    :cond_18
    return v2
.end method

.method public blacklist iterator()Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;
    .registers 2

    .line 278
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RopeByteString$1;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$1;-><init>(Landroid/net/http/internal/com/google/protobuf/RopeByteString;)V

    return-object v0
.end method

.method public bridge synthetic whitelist test-api iterator()Ljava/util/Iterator;
    .registers 2

    .line 45
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->iterator()Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;

    move-result-object v0

    return-object v0
.end method

.method public blacklist newCodedInput()Landroid/net/http/internal/com/google/protobuf/CodedInputStream;
    .registers 3

    .line 589
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->asReadOnlyByteBufferList()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/net/http/internal/com/google/protobuf/CodedInputStream;->newInstance(Ljava/lang/Iterable;Z)Landroid/net/http/internal/com/google/protobuf/CodedInputStream;

    move-result-object v0

    return-object v0
.end method

.method public blacklist newInput()Ljava/io/InputStream;
    .registers 2

    .line 594
    new-instance v0, Landroid/net/http/internal/com/google/protobuf/RopeByteString$RopeInputStream;

    invoke-direct {v0, p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString$RopeInputStream;-><init>(Landroid/net/http/internal/com/google/protobuf/RopeByteString;)V

    return-object v0
.end method

.method protected blacklist partialHash(III)I
    .registers 10
    .param p1, "h"    # I
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 567
    add-int v0, p2, p3

    .line 568
    .local v0, "toIndex":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-gt v0, v1, :cond_d

    .line 569
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialHash(III)I

    move-result v1

    return v1

    .line 570
    :cond_d
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-lt p2, v1, :cond_1c

    .line 571
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v2, p2, v2

    invoke-virtual {v1, p1, v2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialHash(III)I

    move-result v1

    return v1

    .line 573
    :cond_1c
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int/2addr v1, p2

    .line 574
    .local v1, "leftLength":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v2, p1, p2, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialHash(III)I

    move-result v2

    .line 575
    .local v2, "leftPartial":I
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    const/4 v4, 0x0

    sub-int v5, p3, v1

    invoke-virtual {v3, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialHash(III)I

    move-result v3

    return v3
.end method

.method protected blacklist partialIsValidUtf8(III)I
    .registers 10
    .param p1, "state"    # I
    .param p2, "offset"    # I
    .param p3, "length"    # I

    .line 464
    add-int v0, p2, p3

    .line 465
    .local v0, "toIndex":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-gt v0, v1, :cond_d

    .line 466
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v1

    return v1

    .line 467
    :cond_d
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-lt p2, v1, :cond_1c

    .line 468
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v2, p2, v2

    invoke-virtual {v1, p1, v2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v1

    return v1

    .line 470
    :cond_1c
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int/2addr v1, p2

    .line 471
    .local v1, "leftLength":I
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v2, p1, p2, v1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v2

    .line 472
    .local v2, "leftPartial":I
    iget-object v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    const/4 v4, 0x0

    sub-int v5, p3, v1

    invoke-virtual {v3, v2, v4, v5}, Landroid/net/http/internal/com/google/protobuf/ByteString;->partialIsValidUtf8(III)I

    move-result v3

    return v3
.end method

.method public blacklist size()I
    .registers 2

    .line 273
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    return v0
.end method

.method public blacklist substring(II)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 8
    .param p1, "beginIndex"    # I
    .param p2, "endIndex"    # I

    .line 342
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    invoke-static {p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->checkRange(III)I

    move-result v0

    .line 344
    .local v0, "length":I
    if-nez v0, :cond_b

    .line 346
    sget-object v1, Landroid/net/http/internal/com/google/protobuf/ByteString;->EMPTY:Landroid/net/http/internal/com/google/protobuf/ByteString;

    return-object v1

    .line 349
    :cond_b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->totalLength:I

    if-ne v0, v1, :cond_10

    .line 351
    return-object p0

    .line 355
    :cond_10
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-gt p2, v1, :cond_1b

    .line 357
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->substring(II)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 360
    :cond_1b
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-lt p1, v1, :cond_2e

    .line 362
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v2, p1, v2

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v3, p2, v3

    invoke-virtual {v1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->substring(II)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1

    .line 366
    :cond_2e
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->substring(I)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    .line 367
    .local v1, "leftSub":Landroid/net/http/internal/com/google/protobuf/ByteString;
    iget-object v2, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v3, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v3, p2, v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->substring(II)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v2

    .line 371
    .local v2, "rightSub":Landroid/net/http/internal/com/google/protobuf/ByteString;
    new-instance v3, Landroid/net/http/internal/com/google/protobuf/RopeByteString;

    invoke-direct {v3, v1, v2}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;-><init>(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-object v3
.end method

.method protected blacklist toStringInternal(Ljava/nio/charset/Charset;)Ljava/lang/String;
    .registers 4
    .param p1, "charset"    # Ljava/nio/charset/Charset;

    .line 449
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->toByteArray()[B

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method whitelist writeReplace()Ljava/lang/Object;
    .registers 2

    .line 787
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->wrap([B)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V
    .registers 3
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/ByteOutput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 437
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 438
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 439
    return-void
.end method

.method public blacklist writeTo(Ljava/io/OutputStream;)V
    .registers 3
    .param p1, "outputStream"    # Ljava/io/OutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Ljava/io/OutputStream;)V

    .line 419
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeTo(Ljava/io/OutputStream;)V

    .line 420
    return-void
.end method

.method blacklist writeToInternal(Ljava/io/OutputStream;II)V
    .registers 8
    .param p1, "out"    # Ljava/io/OutputStream;
    .param p2, "sourceOffset"    # I
    .param p3, "numberToWrite"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 424
    add-int v0, p2, p3

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-gt v0, v1, :cond_c

    .line 425
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    goto :goto_2a

    .line 426
    :cond_c
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    if-lt p2, v0, :cond_1a

    .line 427
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int v1, p2, v1

    invoke-virtual {v0, p1, v1, p3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    goto :goto_2a

    .line 429
    :cond_1a
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->leftLength:I

    sub-int/2addr v0, p2

    .line 430
    .local v0, "numberToWriteInLeft":I
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, p1, p2, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    .line 431
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    const/4 v2, 0x0

    sub-int v3, p3, v0

    invoke-virtual {v1, p1, v2, v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeToInternal(Ljava/io/OutputStream;II)V

    .line 433
    .end local v0    # "numberToWriteInLeft":I
    :goto_2a
    return-void
.end method

.method blacklist writeToReverse(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V
    .registers 3
    .param p1, "output"    # Landroid/net/http/internal/com/google/protobuf/ByteOutput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->right:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeToReverse(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 444
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/RopeByteString;->left:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->writeToReverse(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 445
    return-void
.end method
