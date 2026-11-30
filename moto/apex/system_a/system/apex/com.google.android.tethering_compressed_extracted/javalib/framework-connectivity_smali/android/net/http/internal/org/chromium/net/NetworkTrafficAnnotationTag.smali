.class public Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;
.super Ljava/lang/Object;
.source "NetworkTrafficAnnotationTag.java"


# static fields
.field public static final blacklist MISSING_TRAFFIC_ANNOTATION:Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

.field public static final blacklist NO_TRAFFIC_ANNOTATION_YET:Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

.field public static final blacklist TRAFFIC_ANNOTATION_FOR_TESTS:Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;


# instance fields
.field private final blacklist mHashCode:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 31
    nop

    .line 32
    const-string v0, "undefined"

    const-string v1, "Nothing here yet."

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->createComplete(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    move-result-object v1

    sput-object v1, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->NO_TRAFFIC_ANNOTATION_YET:Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    .line 38
    nop

    .line 39
    const-string v1, "Function called without traffic annotation."

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->createComplete(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->MISSING_TRAFFIC_ANNOTATION:Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    .line 42
    nop

    .line 43
    const-string v0, "test"

    const-string v1, "Traffic annotation for unit, browser and other tests"

    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->createComplete(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->TRAFFIC_ANNOTATION_FOR_TESTS:Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    .line 42
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;)V
    .registers 3
    .param p1, "uniqueId"    # Ljava/lang/String;

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    invoke-static {p1}, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->iterativeHash(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->mHashCode:I

    .line 91
    return-void
.end method

.method public static blacklist createComplete(Ljava/lang/String;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;
    .registers 3
    .param p0, "uniqueId"    # Ljava/lang/String;
    .param p1, "proto"    # Ljava/lang/String;

    .line 57
    new-instance v0, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method static blacklist iterativeHash(Ljava/lang/String;)I
    .registers 11
    .param p0, "s"    # Ljava/lang/String;

    .line 104
    const-wide/16 v0, 0x0

    .line 106
    .local v0, "acc":J
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    .line 107
    .local v2, "bytes":[B
    array-length v3, v2

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v3, :cond_1b

    aget-byte v5, v2, v4

    .line 108
    .local v5, "b":B
    const-wide/16 v6, 0x1f

    mul-long/2addr v6, v0

    int-to-long v8, v5

    add-long/2addr v6, v8

    const-wide/32 v8, 0x839c501

    rem-long v0, v6, v8

    .line 107
    .end local v5    # "b":B
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 111
    :cond_1b
    long-to-int v3, v0

    return v3
.end method


# virtual methods
.method public blacklist getHashCode()I
    .registers 2

    .line 79
    iget v0, p0, Landroid/net/http/internal/org/chromium/net/NetworkTrafficAnnotationTag;->mHashCode:I

    return v0
.end method
