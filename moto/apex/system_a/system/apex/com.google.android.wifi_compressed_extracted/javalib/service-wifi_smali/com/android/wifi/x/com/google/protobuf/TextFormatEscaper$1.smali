.class Lcom/android/wifi/x/com/google/protobuf/TextFormatEscaper$1;
.super Ljava/lang/Object;
.source "TextFormatEscaper.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/TextFormatEscaper$ByteSequence;


# instance fields
.field final synthetic val$input:Lcom/android/wifi/x/com/google/protobuf/ByteString;


# direct methods
.method constructor <init>(Lcom/android/wifi/x/com/google/protobuf/ByteString;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/TextFormatEscaper$1;->val$input:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public byteAt(I)B
    .registers 2

    .line 105
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/TextFormatEscaper$1;->val$input:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->byteAt(I)B

    move-result p0

    return p0
.end method

.method public size()I
    .registers 1

    .line 100
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/TextFormatEscaper$1;->val$input:Lcom/android/wifi/x/com/google/protobuf/ByteString;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/ByteString;->size()I

    move-result p0

    return p0
.end method
