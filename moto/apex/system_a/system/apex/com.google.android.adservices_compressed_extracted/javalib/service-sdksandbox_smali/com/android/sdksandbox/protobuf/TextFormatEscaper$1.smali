.class Lcom/android/sdksandbox/protobuf/TextFormatEscaper$1;
.super Ljava/lang/Object;
.source "TextFormatEscaper.java"

# interfaces
.implements Lcom/android/sdksandbox/protobuf/TextFormatEscaper$ByteSequence;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/sdksandbox/protobuf/TextFormatEscaper;->escapeBytes(Lcom/android/sdksandbox/protobuf/ByteString;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$input:Lcom/android/sdksandbox/protobuf/ByteString;


# direct methods
.method constructor <init>(Lcom/android/sdksandbox/protobuf/ByteString;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/android/sdksandbox/protobuf/TextFormatEscaper$1;->val$input:Lcom/android/sdksandbox/protobuf/ByteString;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public byteAt(I)B
    .registers 2

    .line 105
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/TextFormatEscaper$1;->val$input:Lcom/android/sdksandbox/protobuf/ByteString;

    invoke-virtual {p0, p1}, Lcom/android/sdksandbox/protobuf/ByteString;->byteAt(I)B

    move-result p0

    return p0
.end method

.method public size()I
    .registers 1

    .line 100
    iget-object p0, p0, Lcom/android/sdksandbox/protobuf/TextFormatEscaper$1;->val$input:Lcom/android/sdksandbox/protobuf/ByteString;

    invoke-virtual {p0}, Lcom/android/sdksandbox/protobuf/ByteString;->size()I

    move-result p0

    return p0
.end method
