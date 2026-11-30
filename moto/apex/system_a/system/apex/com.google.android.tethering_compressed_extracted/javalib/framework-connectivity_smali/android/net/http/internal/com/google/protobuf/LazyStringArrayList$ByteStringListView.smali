.class Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;
.super Ljava/util/AbstractList;
.source "LazyStringArrayList.java"

# interfaces
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ByteStringListView"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Landroid/net/http/internal/com/google/protobuf/ByteString;",
        ">;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# instance fields
.field private final blacklist list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;


# direct methods
.method constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;)V
    .registers 2
    .param p1, "list"    # Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    .line 363
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 364
    iput-object p1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    .line 365
    return-void
.end method


# virtual methods
.method public blacklist add(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V
    .registers 4
    .param p1, "index"    # I
    .param p2, "s"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 386
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->-$$Nest$madd(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    .line 387
    iget v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->modCount:I

    .line 388
    return-void
.end method

.method public bridge synthetic whitelist test-api add(ILjava/lang/Object;)V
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

    .line 360
    check-cast p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->add(ILandroid/net/http/internal/com/google/protobuf/ByteString;)V

    return-void
.end method

.method public blacklist get(I)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 3
    .param p1, "index"    # I

    .line 369
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->getByteString(I)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic whitelist test-api get(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 360
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->get(I)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object p1

    return-object p1
.end method

.method public blacklist remove(I)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 4
    .param p1, "index"    # I

    .line 392
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    invoke-virtual {v0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->remove(I)Ljava/lang/String;

    move-result-object v0

    .line 393
    .local v0, "o":Ljava/lang/Object;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->modCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->modCount:I

    .line 394
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->-$$Nest$smasByteString(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic whitelist test-api remove(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 360
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->remove(I)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object p1

    return-object p1
.end method

.method public blacklist set(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;
    .registers 5
    .param p1, "index"    # I
    .param p2, "s"    # Landroid/net/http/internal/com/google/protobuf/ByteString;

    .line 379
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    invoke-static {v0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->-$$Nest$msetAndReturn(Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;ILandroid/net/http/internal/com/google/protobuf/ByteString;)Ljava/lang/Object;

    move-result-object v0

    .line 380
    .local v0, "o":Ljava/lang/Object;
    iget v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->modCount:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->modCount:I

    .line 381
    invoke-static {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->-$$Nest$smasByteString(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object v1

    return-object v1
.end method

.method public bridge synthetic whitelist test-api set(ILjava/lang/Object;)Ljava/lang/Object;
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

    .line 360
    check-cast p2, Landroid/net/http/internal/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1, p2}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->set(ILandroid/net/http/internal/com/google/protobuf/ByteString;)Landroid/net/http/internal/com/google/protobuf/ByteString;

    move-result-object p1

    return-object p1
.end method

.method public whitelist test-api size()I
    .registers 2

    .line 374
    iget-object v0, p0, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList$ByteStringListView;->list:Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/LazyStringArrayList;->size()I

    move-result v0

    return v0
.end method
