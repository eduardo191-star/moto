.class Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;
.super Ljava/io/ByteArrayOutputStream;
.source "ThreadDumper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljdk/internal/vm/ThreadDumper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "BoundedByteArrayOutputStream"
.end annotation


# instance fields
.field final blacklist max:I


# direct methods
.method constructor blacklist <init>(I)V
    .registers 2
    .param p1, "max"    # I

    .line 346
    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 347
    iput p1, p0, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;->max:I

    .line 348
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 1

    .line 364
    return-void
.end method

.method public whitelist test-api write(I)V
    .registers 4
    .param p1, "b"    # I

    .line 351
    iget v0, p0, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;->max:I

    iget v1, p0, Ljava/io/ByteArrayOutputStream;->count:I

    if-ge v0, v1, :cond_9

    .line 352
    invoke-super {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 354
    :cond_9
    return-void
.end method

.method public whitelist test-api write([BII)V
    .registers 6
    .param p1, "b"    # [B
    .param p2, "off"    # I
    .param p3, "len"    # I

    .line 357
    iget v0, p0, Ljdk/internal/vm/ThreadDumper$BoundedByteArrayOutputStream;->max:I

    iget v1, p0, Ljava/io/ByteArrayOutputStream;->count:I

    sub-int/2addr v0, v1

    .line 358
    .local v0, "remaining":I
    if-lez v0, :cond_e

    .line 359
    invoke-static {p3, v0}, Ljava/lang/Integer;->min(II)I

    move-result v1

    invoke-super {p0, p1, p2, v1}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 361
    :cond_e
    return-void
.end method
