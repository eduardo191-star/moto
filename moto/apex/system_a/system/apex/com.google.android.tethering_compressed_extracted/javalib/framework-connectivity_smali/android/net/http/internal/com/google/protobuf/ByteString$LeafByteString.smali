.class abstract Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;
.super Landroid/net/http/internal/com/google/protobuf/ByteString;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/http/internal/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "LeafByteString"
.end annotation


# static fields
.field private static final whitelist serialVersionUID:J = 0x1L


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 965
    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString;-><init>()V

    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/net/http/internal/com/google/protobuf/ByteString-IA;)V
    .registers 2

    invoke-direct {p0}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;-><init>()V

    return-void
.end method


# virtual methods
.method abstract blacklist equalsRange(Landroid/net/http/internal/com/google/protobuf/ByteString;II)Z
.end method

.method protected final blacklist getTreeDepth()I
    .registers 2

    .line 941
    const/4 v0, 0x0

    return v0
.end method

.method protected final blacklist isBalanced()Z
    .registers 2

    .line 946
    const/4 v0, 0x1

    return v0
.end method

.method blacklist writeToReverse(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V
    .registers 2
    .param p1, "byteOutput"    # Landroid/net/http/internal/com/google/protobuf/ByteOutput;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 951
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/ByteString$LeafByteString;->writeTo(Landroid/net/http/internal/com/google/protobuf/ByteOutput;)V

    .line 952
    return-void
.end method
