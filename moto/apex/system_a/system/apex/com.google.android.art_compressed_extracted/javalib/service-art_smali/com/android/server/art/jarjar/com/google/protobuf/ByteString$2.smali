.class Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$2;
.super Ljava/lang/Object;
.source "ByteString.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I
    .registers 6

    .line 282
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->iterator()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;

    move-result-object p0

    .line 283
    invoke-virtual {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->iterator()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;

    move-result-object v0

    .line 285
    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    .line 287
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v1

    # invokes: Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toInt(B)I
    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->access$200(B)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 288
    invoke-interface {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v2

    # invokes: Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->toInt(B)I
    invoke-static {v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->access$200(B)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result v1

    if-eqz v1, :cond_8

    return v1

    .line 293
    :cond_33
    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;->size()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/Integer;->compareTo(Ljava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 279
    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    check-cast p2, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$2;->compare(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)I

    move-result p0

    return p0
.end method
