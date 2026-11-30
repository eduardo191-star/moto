.class Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;
.super Lcom/android/permission/jarjar/com/google/protobuf/ByteString$AbstractByteIterator;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->iterator()Lcom/android/permission/jarjar/com/google/protobuf/ByteString$ByteIterator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final limit:I

.field private position:I

.field final synthetic this$0:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;


# direct methods
.method constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/ByteString;)V
    .registers 3

    .line 157
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->this$0:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$AbstractByteIterator;-><init>()V

    const/4 v0, 0x0

    .line 158
    iput v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->position:I

    .line 159
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p1

    iput p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->limit:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .registers 2

    .line 163
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->position:I

    iget p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->limit:I

    if-ge v0, p0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    const/4 p0, 0x0

    return p0
.end method

.method public nextByte()B
    .registers 3

    .line 168
    iget v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->position:I

    .line 169
    iget v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->limit:I

    if-ge v0, v1, :cond_11

    add-int/lit8 v1, v0, 0x1

    .line 172
    iput v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->position:I

    .line 173
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;->this$0:Lcom/android/permission/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p0, v0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;->internalByteAt(I)B

    move-result p0

    return p0

    .line 170
    :cond_11
    new-instance p0, Ljava/util/NoSuchElementException;

    invoke-direct {p0}, Ljava/util/NoSuchElementException;-><init>()V

    throw p0
.end method
