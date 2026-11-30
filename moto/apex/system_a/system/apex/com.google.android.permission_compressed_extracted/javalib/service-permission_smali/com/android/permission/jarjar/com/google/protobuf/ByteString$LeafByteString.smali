.class abstract Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LeafByteString;
.super Lcom/android/permission/jarjar/com/google/protobuf/ByteString;
.source "ByteString.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/permission/jarjar/com/google/protobuf/ByteString;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x408
    name = "LeafByteString"
.end annotation


# static fields
.field private static final serialVersionUID:J = 0x1L


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 965
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/ByteString$1;)V
    .registers 2

    .line 936
    invoke-direct {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ByteString$LeafByteString;-><init>()V

    return-void
.end method
