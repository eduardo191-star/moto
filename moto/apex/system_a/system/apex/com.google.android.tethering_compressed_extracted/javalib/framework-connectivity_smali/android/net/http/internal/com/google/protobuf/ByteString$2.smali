.class Landroid/net/http/internal/com/google/protobuf/ByteString$2;
.super Ljava/lang/Object;
.source "ByteString.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Landroid/net/http/internal/com/google/protobuf/ByteString;",
        ">;"
    }
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 282
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist compare(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)I
    .registers 7
    .param p1, "former"    # Landroid/net/http/internal/com/google/protobuf/ByteString;
    .param p2, "latter"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 285
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->iterator()Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;

    move-result-object v0

    .line 286
    .local v0, "formerBytes":Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;
    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->iterator()Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;

    move-result-object v1

    .line 288
    .local v1, "latterBytes":Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;
    :goto_8
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 289
    nop

    .line 290
    invoke-interface {v0}, Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v2

    invoke-static {v2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->-$$Nest$smtoInt(B)I

    move-result v2

    invoke-interface {v1}, Landroid/net/http/internal/com/google/protobuf/ByteString$ByteIterator;->nextByte()B

    move-result v3

    invoke-static {v3}, Landroid/net/http/internal/com/google/protobuf/ByteString;->-$$Nest$smtoInt(B)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Integer;->compare(II)I

    move-result v2

    .line 291
    .local v2, "result":I
    if-eqz v2, :cond_2c

    .line 292
    return v2

    .line 294
    .end local v2    # "result":I
    :cond_2c
    goto :goto_8

    .line 295
    :cond_2d
    invoke-virtual {p1}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v2

    invoke-virtual {p2}, Landroid/net/http/internal/com/google/protobuf/ByteString;->size()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Integer;->compare(II)I

    move-result v2

    return v2
.end method

.method public bridge synthetic whitelist test-api compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 282
    check-cast p1, Landroid/net/http/internal/com/google/protobuf/ByteString;

    check-cast p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/ByteString$2;->compare(Landroid/net/http/internal/com/google/protobuf/ByteString;Landroid/net/http/internal/com/google/protobuf/ByteString;)I

    move-result p1

    return p1
.end method
