.class Ljava/util/ImmutableCollections$NoPreloadHolder;
.super Ljava/lang/Object;
.source "ImmutableCollections.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/util/ImmutableCollections;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NoPreloadHolder"
.end annotation


# static fields
.field private static final blacklist REVERSE:Z

.field private static final blacklist SALT32L:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$sfgetREVERSE()Z
    .registers 1

    .line 0
    sget-boolean v0, Ljava/util/ImmutableCollections$NoPreloadHolder;->REVERSE:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetSALT32L()J
    .registers 2

    .line 0
    sget-wide v0, Ljava/util/ImmutableCollections$NoPreloadHolder;->SALT32L:J

    return-wide v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 8

    .line 80
    const-wide v0, 0x243f6a8885a308d3L

    .line 91
    .local v0, "color":J
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 93
    .local v2, "seed":J
    mul-long v4, v0, v2

    const/16 v6, 0x10

    shr-long/2addr v4, v6

    long-to-int v4, v4

    int-to-long v4, v4

    const-wide v6, 0xffffffffL

    and-long/2addr v4, v6

    sput-wide v4, Ljava/util/ImmutableCollections$NoPreloadHolder;->SALT32L:J

    .line 95
    sget-wide v4, Ljava/util/ImmutableCollections$NoPreloadHolder;->SALT32L:J

    const-wide/16 v6, 0x1

    and-long/2addr v4, v6

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_25

    const/4 v4, 0x1

    goto :goto_26

    :cond_25
    const/4 v4, 0x0

    :goto_26
    sput-boolean v4, Ljava/util/ImmutableCollections$NoPreloadHolder;->REVERSE:Z

    .line 96
    .end local v0    # "color":J
    .end local v2    # "seed":J
    return-void
.end method

.method private constructor blacklist <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
