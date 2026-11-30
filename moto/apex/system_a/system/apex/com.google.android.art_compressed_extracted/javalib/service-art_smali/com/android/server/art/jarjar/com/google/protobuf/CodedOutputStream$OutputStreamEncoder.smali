.class final Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;
.super Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;
.source "CodedOutputStream.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OutputStreamEncoder"
.end annotation


# instance fields
.field private final out:Ljava/io/OutputStream;


# direct methods
.method constructor <init>(Ljava/io/OutputStream;I)V
    .registers 3

    .line 2668
    invoke-direct {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;-><init>(I)V

    if-eqz p1, :cond_8

    .line 2672
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->out:Ljava/io/OutputStream;

    return-void

    .line 2670
    :cond_8
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "out"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private doFlush()V
    .registers 5

    .line 3018
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->out:Ljava/io/OutputStream;

    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 3019
    iput v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    return-void
.end method

.method private flushIfNotAvailable(I)V
    .registers 4

    .line 3012
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    sub-int/2addr v0, v1

    if-ge v0, p1, :cond_a

    .line 3013
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    :cond_a
    return-void
.end method


# virtual methods
.method public flush()V
    .registers 2

    .line 2928
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    if-lez v0, :cond_7

    .line 2930
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    :cond_7
    return-void
.end method

.method public write(B)V
    .registers 4

    .line 2822
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    if-ne v0, v1, :cond_9

    .line 2823
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 2826
    :cond_9
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer(B)V

    return-void
.end method

.method public write([BII)V
    .registers 7

    .line 2936
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    sub-int v2, v0, v1

    if-lt v2, p3, :cond_18

    .line 2938
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2939
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2940
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    return-void

    :cond_18
    sub-int/2addr v0, v1

    .line 2945
    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    invoke-static {p1, p2, v2, v1, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 2948
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2949
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2950
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 2955
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    if-gt p3, v0, :cond_39

    .line 2957
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2958
    iput p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    goto :goto_3e

    .line 2961
    :cond_39
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->out:Ljava/io/OutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/OutputStream;->write([BII)V

    .line 2963
    :goto_3e
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr p1, p3

    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    return-void
.end method

.method public writeBool(IZ)V
    .registers 4

    const/16 v0, 0xb

    .line 2717
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    const/4 v0, 0x0

    .line 2718
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferTag(II)V

    int-to-byte p1, p2

    .line 2719
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer(B)V

    return-void
.end method

.method public writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 4

    const/4 v0, 0x2

    .line 2730
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    .line 2731
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeBytesNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    return-void
.end method

.method public writeBytesNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 3

    .line 2756
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 2757
    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/ByteOutput;)V

    return-void
.end method

.method public writeFixed32(II)V
    .registers 4

    const/16 v0, 0xe

    .line 2696
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    const/4 v0, 0x5

    .line 2697
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferTag(II)V

    .line 2698
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferFixed32NoTag(I)V

    return-void
.end method

.method public writeFixed32NoTag(I)V
    .registers 3

    const/4 v0, 0x4

    .line 2847
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 2848
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferFixed32NoTag(I)V

    return-void
.end method

.method public writeFixed64(IJ)V
    .registers 5

    const/16 v0, 0x12

    .line 2710
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    const/4 v0, 0x1

    .line 2711
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferTag(II)V

    .line 2712
    invoke-virtual {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferFixed64NoTag(J)V

    return-void
.end method

.method public writeFixed64NoTag(J)V
    .registers 4

    const/16 v0, 0x8

    .line 2859
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 2860
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferFixed64NoTag(J)V

    return-void
.end method

.method public writeInt32(II)V
    .registers 4

    const/16 v0, 0x14

    .line 2682
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    const/4 v0, 0x0

    .line 2683
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferTag(II)V

    .line 2684
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferInt32NoTag(I)V

    return-void
.end method

.method public writeInt32NoTag(I)V
    .registers 4

    if-ltz p1, :cond_6

    .line 2832
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    return-void

    :cond_6
    int-to-long v0, p1

    .line 2835
    invoke-virtual {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt64NoTag(J)V

    return-void
.end method

.method public writeLazy([BII)V
    .registers 4

    .line 2969
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->write([BII)V

    return-void
.end method

.method public writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 4

    const/4 v0, 0x2

    .line 2779
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    .line 2780
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeMessageNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    return-void
.end method

.method writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 5

    const/4 v0, 0x2

    .line 2786
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    .line 2787
    invoke-virtual {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeMessageNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V

    return-void
.end method

.method public writeMessageNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 3

    .line 2810
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->getSerializedSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 2811
    invoke-interface {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->writeTo(Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;)V

    return-void
.end method

.method writeMessageNoTag(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)V
    .registers 4

    .line 2816
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;

    invoke-virtual {v0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/AbstractMessageLite;->getSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 2817
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStreamWriter;

    invoke-interface {p2, p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->writeTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method

.method public writeMessageSetExtension(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 2793
    invoke-virtual {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    const/4 v2, 0x2

    .line 2794
    invoke-virtual {p0, v2, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32(II)V

    .line 2795
    invoke-virtual {p0, v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeMessage(ILcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    const/4 p1, 0x4

    .line 2796
    invoke-virtual {p0, v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    return-void
.end method

.method public writeRawMessageSetExtension(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x3

    .line 2802
    invoke-virtual {p0, v0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    const/4 v2, 0x2

    .line 2803
    invoke-virtual {p0, v2, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32(II)V

    .line 2804
    invoke-virtual {p0, v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeBytes(ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    const/4 p1, 0x4

    .line 2805
    invoke-virtual {p0, v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    return-void
.end method

.method public writeString(ILjava/lang/String;)V
    .registers 4

    const/4 v0, 0x2

    .line 2724
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeTag(II)V

    .line 2725
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeStringNoTag(Ljava/lang/String;)V

    return-void
.end method

.method public writeStringNoTag(Ljava/lang/String;)V
    .registers 7

    .line 2868
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3

    .line 2869
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v1

    add-int v2, v1, v0

    .line 2873
    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    if-le v2, v3, :cond_20

    .line 2878
    new-array v1, v0, [B

    const/4 v2, 0x0

    .line 2879
    invoke-static {p1, v1, v2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/CharSequence;[BII)I

    move-result v0

    .line 2880
    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    .line 2881
    invoke-virtual {p0, v1, v2, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeLazy([BII)V

    return-void

    :catch_1e
    move-exception v0

    goto :goto_78

    .line 2886
    :cond_20
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    sub-int/2addr v3, v0

    if-le v2, v3, :cond_28

    .line 2888
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->doFlush()V

    .line 2893
    :cond_28
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->computeUInt32SizeNoTag(I)I

    move-result v0

    .line 2894
    iget v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I
    :try_end_32
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_0 .. :try_end_32} :catch_1e

    if-ne v0, v1, :cond_50

    add-int v1, v2, v0

    .line 2898
    :try_start_36
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2899
    iget-object v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    iget v4, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->limit:I

    sub-int/2addr v4, v1

    invoke-static {p1, v3, v1, v4}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/CharSequence;[BII)I

    move-result v1

    .line 2902
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    sub-int v3, v1, v2

    sub-int/2addr v3, v0

    .line 2904
    invoke-virtual {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt32NoTag(I)V

    .line 2905
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    goto :goto_61

    :catch_4c
    move-exception v0

    goto :goto_67

    :catch_4e
    move-exception v0

    goto :goto_6d

    .line 2907
    :cond_50
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encodedLength(Ljava/lang/CharSequence;)I

    move-result v3

    .line 2908
    invoke-virtual {p0, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt32NoTag(I)V

    .line 2909
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->buffer:[B

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    invoke-static {p1, v0, v1, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/Utf8;->encode(Ljava/lang/CharSequence;[BII)I

    move-result v0

    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2911
    :goto_61
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    add-int/2addr v0, v3

    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I
    :try_end_66
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_36 .. :try_end_66} :catch_4e
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_36 .. :try_end_66} :catch_4c

    return-void

    .line 2919
    :goto_67
    :try_start_67
    new-instance v1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;

    invoke-direct {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutOfSpaceException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    .line 2915
    :goto_6d
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    iget v3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    sub-int/2addr v3, v2

    sub-int/2addr v1, v3

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->totalBytesWritten:I

    .line 2916
    iput v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->position:I

    .line 2917
    throw v0
    :try_end_78
    .catch Lcom/android/server/art/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException; {:try_start_67 .. :try_end_78} :catch_1e

    .line 2922
    :goto_78
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream;->inefficientWriteStringNoTag(Ljava/lang/String;Lcom/android/server/art/jarjar/com/google/protobuf/Utf8$UnpairedSurrogateException;)V

    return-void
.end method

.method public writeTag(II)V
    .registers 3

    .line 2677
    invoke-static {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->writeUInt32NoTag(I)V

    return-void
.end method

.method public writeUInt32(II)V
    .registers 4

    const/16 v0, 0x14

    .line 2689
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    const/4 v0, 0x0

    .line 2690
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferTag(II)V

    .line 2691
    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt32NoTag(I)V

    return-void
.end method

.method public writeUInt32NoTag(I)V
    .registers 3

    const/4 v0, 0x5

    .line 2841
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 2842
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt32NoTag(I)V

    return-void
.end method

.method public writeUInt64(IJ)V
    .registers 5

    const/16 v0, 0x14

    .line 2703
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    const/4 v0, 0x0

    .line 2704
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferTag(II)V

    .line 2705
    invoke-virtual {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt64NoTag(J)V

    return-void
.end method

.method public writeUInt64NoTag(J)V
    .registers 4

    const/16 v0, 0xa

    .line 2853
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$OutputStreamEncoder;->flushIfNotAvailable(I)V

    .line 2854
    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedOutputStream$AbstractBufferedEncoder;->bufferUInt64NoTag(J)V

    return-void
.end method
