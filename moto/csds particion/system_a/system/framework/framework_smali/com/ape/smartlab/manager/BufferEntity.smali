.class public Lcom/ape/smartlab/manager/BufferEntity;
.super Ljava/lang/Object;
.source "BufferEntity.java"


# instance fields
.field public blacklist buffer:[B

.field public blacklist usedSize:I


# direct methods
.method public constructor blacklist <init>([B)V
    .registers 3
    .param p1, "buffer"    # [B

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    if-nez p1, :cond_a

    .line 15
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/ape/smartlab/manager/BufferEntity;->setValue([BI)Lcom/ape/smartlab/manager/BufferEntity;

    goto :goto_e

    .line 17
    :cond_a
    array-length v0, p1

    invoke-virtual {p0, p1, v0}, Lcom/ape/smartlab/manager/BufferEntity;->setValue([BI)Lcom/ape/smartlab/manager/BufferEntity;

    .line 19
    :goto_e
    return-void
.end method

.method public constructor blacklist <init>([BI)V
    .registers 3
    .param p1, "buffer"    # [B
    .param p2, "usedSize"    # I

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    invoke-virtual {p0, p1, p2}, Lcom/ape/smartlab/manager/BufferEntity;->setValue([BI)Lcom/ape/smartlab/manager/BufferEntity;

    .line 23
    return-void
.end method


# virtual methods
.method public blacklist setValue([BI)Lcom/ape/smartlab/manager/BufferEntity;
    .registers 3
    .param p1, "buffer"    # [B
    .param p2, "usedSize"    # I

    .line 26
    iput-object p1, p0, Lcom/ape/smartlab/manager/BufferEntity;->buffer:[B

    .line 27
    iput p2, p0, Lcom/ape/smartlab/manager/BufferEntity;->usedSize:I

    .line 28
    return-object p0
.end method
