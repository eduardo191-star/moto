.class public final Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;
.super Ljava/io/ByteArrayOutputStream;
.source "ExposedByteArrayOutputStream.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 28
    return-void
.end method

.method public constructor blacklist <init>(I)V
    .registers 2
    .param p1, "initialCapacity"    # I

    .line 31
    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 32
    return-void
.end method


# virtual methods
.method public blacklist array()[B
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->buf:[B

    return-object v0
.end method

.method public blacklist setCountManually(I)V
    .registers 2
    .param p1, "count"    # I

    .line 42
    iput p1, p0, Lcom/android/org/conscrypt/ExposedByteArrayOutputStream;->count:I

    .line 43
    return-void
.end method
