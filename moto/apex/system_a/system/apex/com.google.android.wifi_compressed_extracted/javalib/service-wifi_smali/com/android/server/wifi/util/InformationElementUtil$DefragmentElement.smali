.class Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;
.super Ljava/lang/Object;
.source "InformationElementUtil.java"


# instance fields
.field public bytes:[B

.field public bytesRead:I


# direct methods
.method constructor <init>([BIII)V
    .registers 8

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytesRead:I

    if-nez p1, :cond_9

    goto :goto_5b

    .line 85
    :cond_9
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 86
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object p1

    .line 87
    invoke-virtual {p1, p2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 89
    :try_start_1b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    const/16 v2, 0xff

    and-int/2addr v1, v2

    if-eq v1, p3, :cond_25

    goto :goto_5b

    .line 91
    :cond_25
    invoke-virtual {v0, p3}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 92
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 95
    :cond_2b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result p3

    and-int/2addr p3, v2

    .line 96
    new-array v1, p3, [B

    .line 97
    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 98
    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 100
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->mark()Ljava/nio/Buffer;

    .line 101
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    if-gtz v1, :cond_42

    goto :goto_4b

    .line 102
    :cond_42
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->get()B

    move-result v1

    and-int/2addr v1, v2

    if-ne p3, v2, :cond_4b

    if-eq v1, p4, :cond_2b

    .line 105
    :cond_4b
    :goto_4b
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->reset()Ljava/nio/Buffer;
    :try_end_4e
    .catch Ljava/io/IOException; {:try_start_1b .. :try_end_4e} :catch_5b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_1b .. :try_end_4e} :catch_5b
    .catch Ljava/nio/BufferUnderflowException; {:try_start_1b .. :try_end_4e} :catch_5b

    .line 123
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p3

    iput-object p3, p0, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytes:[B

    .line 124
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result p1

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/android/server/wifi/util/InformationElementUtil$DefragmentElement;->bytesRead:I

    :catch_5b
    :goto_5b
    return-void
.end method
