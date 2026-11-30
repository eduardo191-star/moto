.class Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;
.super Ljava/lang/Object;
.source "TlvParser.java"


# instance fields
.field private final mByteBuffer:Ljava/nio/ByteBuffer;


# direct methods
.method static bridge synthetic -$$Nest$mread(Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;I)[B
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->read(I)[B

    move-result-object p0

    return-object p0
.end method

.method constructor <init>([B)V
    .registers 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {p1}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->mByteBuffer:Ljava/nio/ByteBuffer;

    return-void
.end method

.method private read(I)[B
    .registers 2

    .line 53
    new-array p1, p1, [B

    .line 55
    :try_start_2
    iget-object p0, p0, Lcom/android/server/uwb/secure/iso7816/TlvParser$ByteArrayWrapper;->mByteBuffer:Ljava/nio/ByteBuffer;

    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    :try_end_7
    .catch Ljava/nio/BufferUnderflowException; {:try_start_2 .. :try_end_7} :catch_8

    return-object p1

    .line 57
    :catch_8
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Not enough bytes"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
