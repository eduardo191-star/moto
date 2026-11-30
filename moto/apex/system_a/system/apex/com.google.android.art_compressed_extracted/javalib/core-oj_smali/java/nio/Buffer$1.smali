.class Ljava/nio/Buffer$1;
.super Ljava/lang/Object;
.source "Buffer.java"

# interfaces
.implements Ljdk/internal/access/JavaNioAccess;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/nio/Buffer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 822
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist pageSize()I
    .registers 2

    .line 913
    invoke-static {}, Ljava/nio/Bits;->pageSize()I

    move-result v0

    return v0
.end method
