.class public interface abstract Landroid/net/http/internal/com/google/protobuf/MessageLite;
.super Ljava/lang/Object;
.source "MessageLite.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/MessageLiteOrBuilder;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
    }
.end annotation


# virtual methods
.method public abstract blacklist getParserForType()Landroid/net/http/internal/com/google/protobuf/Parser;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/net/http/internal/com/google/protobuf/Parser<",
            "+",
            "Landroid/net/http/internal/com/google/protobuf/MessageLite;",
            ">;"
        }
    .end annotation
.end method

.method public abstract blacklist getSerializedSize()I
.end method

.method public abstract blacklist newBuilderForType()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
.end method

.method public abstract blacklist toBuilder()Landroid/net/http/internal/com/google/protobuf/MessageLite$Builder;
.end method

.method public abstract blacklist toByteArray()[B
.end method

.method public abstract blacklist toByteString()Landroid/net/http/internal/com/google/protobuf/ByteString;
.end method

.method public abstract blacklist writeDelimitedTo(Ljava/io/OutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeTo(Landroid/net/http/internal/com/google/protobuf/CodedOutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method public abstract blacklist writeTo(Ljava/io/OutputStream;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method
