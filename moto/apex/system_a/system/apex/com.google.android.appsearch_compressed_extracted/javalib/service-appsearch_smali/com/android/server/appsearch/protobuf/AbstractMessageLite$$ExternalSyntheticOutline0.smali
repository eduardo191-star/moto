.class public abstract synthetic Lcom/android/server/appsearch/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# direct methods
.method public static m(IIIII)I
    .registers 5

    mul-int/2addr p0, p1

    .line 10
    div-int/2addr p0, p2

    add-int/2addr p0, p3

    .line 11
    invoke-static {p0, p4}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static synthetic m(Ljava/lang/Object;)V
    .registers 1

    .line 1
    if-nez p0, :cond_3

    .line 2
    .line 3
    return-void

    .line 4
    :cond_3
    new-instance p0, Ljava/lang/ClassCastException;

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 7
    .line 8
    .line 9
    throw p0
.end method
