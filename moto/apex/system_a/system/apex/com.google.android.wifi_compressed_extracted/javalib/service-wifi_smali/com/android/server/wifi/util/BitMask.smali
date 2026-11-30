.class public Lcom/android/server/wifi/util/BitMask;
.super Ljava/lang/Object;
.source "BitMask.java"


# instance fields
.field public value:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/android/server/wifi/util/BitMask;->value:I

    return-void
.end method


# virtual methods
.method public testAndClear(I)Z
    .registers 4

    .line 36
    iget v0, p0, Lcom/android/server/wifi/util/BitMask;->value:I

    and-int v1, v0, p1

    if-eqz v1, :cond_8

    const/4 v1, 0x1

    goto :goto_9

    :cond_8
    const/4 v1, 0x0

    :goto_9
    not-int p1, p1

    and-int/2addr p1, v0

    .line 37
    iput p1, p0, Lcom/android/server/wifi/util/BitMask;->value:I

    return v1
.end method
