.class abstract Lcom/android/server/art/jarjar/com/google/protobuf/ByteString$LeafByteString;
.super Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "LeafByteString"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method constructor <init>()V
    .registers 1

    .line 928
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;-><init>()V

    return-void
.end method
