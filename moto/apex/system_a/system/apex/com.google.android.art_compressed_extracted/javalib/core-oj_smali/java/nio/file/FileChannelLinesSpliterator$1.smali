.class Ljava/nio/file/FileChannelLinesSpliterator$1;
.super Ljava/lang/Object;
.source "FileChannelLinesSpliterator.java"

# interfaces
.implements Ljava/nio/channels/ReadableByteChannel;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljava/nio/file/FileChannelLinesSpliterator;->getBufferedReader()Ljava/io/BufferedReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Ljava/nio/file/FileChannelLinesSpliterator;


# direct methods
.method constructor blacklist <init>(Ljava/nio/file/FileChannelLinesSpliterator;)V
    .registers 2
    .param p1, "this$0"    # Ljava/nio/file/FileChannelLinesSpliterator;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 127
    iput-object p1, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 162
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v0}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetfc(Ljava/nio/file/FileChannelLinesSpliterator;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->close()V

    .line 163
    return-void
.end method

.method public whitelist test-api isOpen()Z
    .registers 2

    .line 157
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v0}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetfc(Ljava/nio/file/FileChannelLinesSpliterator;)Ljava/nio/channels/FileChannel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/channels/spi/AbstractInterruptibleChannel;->isOpen()Z

    move-result v0

    return v0
.end method

.method public whitelist test-api read(Ljava/nio/ByteBuffer;)I
    .registers 8
    .param p1, "dst"    # Ljava/nio/ByteBuffer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 130
    iget-object v0, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v0}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetfence(Ljava/nio/file/FileChannelLinesSpliterator;)I

    move-result v0

    iget-object v1, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v1}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetindex(Ljava/nio/file/FileChannelLinesSpliterator;)I

    move-result v1

    sub-int/2addr v0, v1

    .line 131
    .local v0, "bytesToRead":I
    const/4 v1, -0x1

    if-nez v0, :cond_11

    .line 132
    return v1

    .line 135
    :cond_11
    invoke-virtual {p1}, Ljava/nio/Buffer;->remaining()I

    move-result v2

    if-ge v0, v2, :cond_38

    .line 139
    invoke-virtual {p1}, Ljava/nio/Buffer;->limit()I

    move-result v2

    .line 140
    .local v2, "oldLimit":I
    invoke-virtual {p1}, Ljava/nio/Buffer;->position()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {p1, v3}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 141
    iget-object v3, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v3}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetfc(Ljava/nio/file/FileChannelLinesSpliterator;)Ljava/nio/channels/FileChannel;

    move-result-object v3

    iget-object v4, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v4}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetindex(Ljava/nio/file/FileChannelLinesSpliterator;)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v3, p1, v4, v5}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    .line 142
    .local v3, "bytesRead":I
    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 143
    .end local v2    # "oldLimit":I
    goto :goto_49

    .line 144
    .end local v3    # "bytesRead":I
    :cond_38
    iget-object v2, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v2}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetfc(Ljava/nio/file/FileChannelLinesSpliterator;)Ljava/nio/channels/FileChannel;

    move-result-object v2

    iget-object v3, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v3}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetindex(Ljava/nio/file/FileChannelLinesSpliterator;)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2, p1, v3, v4}, Ljava/nio/channels/FileChannel;->read(Ljava/nio/ByteBuffer;J)I

    move-result v3

    .line 146
    .restart local v3    # "bytesRead":I
    :goto_49
    if-ne v3, v1, :cond_57

    .line 147
    iget-object v1, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    iget-object v2, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v2}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetfence(Ljava/nio/file/FileChannelLinesSpliterator;)I

    move-result v2

    invoke-static {v1, v2}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fputindex(Ljava/nio/file/FileChannelLinesSpliterator;I)V

    .line 148
    return v3

    .line 151
    :cond_57
    iget-object v1, p0, Ljava/nio/file/FileChannelLinesSpliterator$1;->this$0:Ljava/nio/file/FileChannelLinesSpliterator;

    invoke-static {v1}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fgetindex(Ljava/nio/file/FileChannelLinesSpliterator;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Ljava/nio/file/FileChannelLinesSpliterator;->-$$Nest$fputindex(Ljava/nio/file/FileChannelLinesSpliterator;I)V

    .line 152
    return v3
.end method
