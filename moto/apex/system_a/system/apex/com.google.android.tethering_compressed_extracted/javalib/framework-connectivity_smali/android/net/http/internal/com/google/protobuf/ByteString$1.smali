.class Landroid/net/http/internal/com/google/protobuf/ByteString$1;
.super Landroid/net/http/internal/com/google/protobuf/ByteString$AbstractByteIterator;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/http/internal/com/google/protobuf/ByteString;->iterator()Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final blacklist limit:I

.field private blacklist position:I

.field final synthetic blacklist this$0:Landroid/net/http/internal/com/google/protobuf/ByteString;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 3
    .param p1, "this$0"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 157
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->this$0:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString$AbstractByteIterator;-><init>()V

    .line 158
    const/4 v0, 0x0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->position:I

    .line 159
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->this$0:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->limit:I

    return-void
.end method


# virtual methods
.method public whitelist test-api hasNext()Z
    .registers 3

    .line 163
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->position:I

    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->limit:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public blacklist nextByte()B
    .registers 3

    .line 168
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->position:I

    .line 169
    .local v0, "currentPos":I
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->limit:I

    if-ge v0, v1, :cond_11

    .line 172
    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->position:I

    .line 173
    iget-object v1, p0, Landroid/net/http/internal/com/google/protobuf/ByteString$1;->this$0:Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {v1, v0}, Landroid/net/http/internal/com/google/protobuf/ByteString;->internalByteAt(I)B

    move-result v1

    return v1

    .line 170
    :cond_11
    new-instance v1, Ljava/util/NoSuchElementException;

    invoke-direct {v1}, Ljava/util/NoSuchElementException;-><init>()V

    throw v1
.end method
