.class public Landroid/provider/internal/aconfig/storage/PackageTable;
.super Ljava/lang/Object;
.source "PackageTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/internal/aconfig/storage/PackageTable$Header;,
        Landroid/provider/internal/aconfig/storage/PackageTable$Node;
    }
.end annotation


# static fields
.field private static final blacklist FINGERPRINT_BYTES:I = 0x8

.field private static final blacklist NODE_SKIP_BYTES:I = 0xc


# instance fields
.field private blacklist mBuffer:Ljava/nio/ByteBuffer;

.field private blacklist mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist fromBytes(Ljava/nio/ByteBuffer;)Landroid/provider/internal/aconfig/storage/PackageTable;
    .registers 3
    .param p0, "bytes"    # Ljava/nio/ByteBuffer;

    .line 37
    new-instance v0, Landroid/provider/internal/aconfig/storage/PackageTable;

    invoke-direct {v0}, Landroid/provider/internal/aconfig/storage/PackageTable;-><init>()V

    .line 38
    .local v0, "packageTable":Landroid/provider/internal/aconfig/storage/PackageTable;
    iput-object p0, v0, Landroid/provider/internal/aconfig/storage/PackageTable;->mBuffer:Ljava/nio/ByteBuffer;

    .line 39
    new-instance v1, Landroid/provider/internal/aconfig/storage/ByteBufferReader;

    invoke-direct {v1, p0}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;-><init>(Ljava/nio/ByteBuffer;)V

    invoke-static {v1}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$smfromBytes(Landroid/provider/internal/aconfig/storage/ByteBufferReader;)Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    move-result-object v1

    iput-object v1, v0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    .line 41
    return-object v0
.end method


# virtual methods
.method public blacklist get(Ljava/lang/String;)Landroid/provider/internal/aconfig/storage/PackageTable$Node;
    .registers 10
    .param p1, "packageName"    # Ljava/lang/String;

    .line 45
    iget-object v0, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v0}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmNodeOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v0

    iget-object v1, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v1}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmBucketOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x4

    .line 46
    .local v0, "numBuckets":I
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v1, v0}, Landroid/provider/internal/aconfig/storage/TableUtils;->getBucketIndex([BI)I

    move-result v1

    .line 47
    .local v1, "bucketIndex":I
    iget-object v2, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v2}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmBucketOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v2

    mul-int/lit8 v3, v1, 0x4

    add-int/2addr v2, v3

    .line 48
    .local v2, "newPosition":I
    iget-object v3, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v3}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmNodeOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v3

    const/4 v4, 0x0

    if-lt v2, v3, :cond_2c

    .line 49
    return-object v4

    .line 51
    :cond_2c
    new-instance v3, Landroid/provider/internal/aconfig/storage/ByteBufferReader;

    iget-object v5, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v3, v5}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;-><init>(Ljava/nio/ByteBuffer;)V

    .line 52
    .local v3, "reader":Landroid/provider/internal/aconfig/storage/ByteBufferReader;
    invoke-virtual {v3, v2}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->position(I)V

    .line 53
    invoke-virtual {v3}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->readInt()I

    move-result v5

    .line 55
    .local v5, "nodeIndex":I
    iget-object v6, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmNodeOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v6

    if-lt v5, v6, :cond_6c

    iget-object v6, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmFileSize(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v6

    if-lt v5, v6, :cond_4b

    goto :goto_6c

    .line 59
    :cond_4b
    :goto_4b
    const/4 v6, -0x1

    if-eq v5, v6, :cond_6b

    .line 60
    invoke-virtual {v3, v5}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->position(I)V

    .line 61
    iget-object v6, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmVersion(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v6

    invoke-static {v3, v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Node;->-$$Nest$smfromBytes(Landroid/provider/internal/aconfig/storage/ByteBufferReader;I)Landroid/provider/internal/aconfig/storage/PackageTable$Node;

    move-result-object v6

    .line 62
    .local v6, "node":Landroid/provider/internal/aconfig/storage/PackageTable$Node;
    invoke-static {v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Node;->-$$Nest$fgetmPackageName(Landroid/provider/internal/aconfig/storage/PackageTable$Node;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p1, v7}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_66

    .line 63
    return-object v6

    .line 65
    :cond_66
    invoke-static {v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Node;->-$$Nest$fgetmNextOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Node;)I

    move-result v5

    .line 66
    .end local v6    # "node":Landroid/provider/internal/aconfig/storage/PackageTable$Node;
    goto :goto_4b

    .line 68
    :cond_6b
    return-object v4

    .line 56
    :cond_6c
    :goto_6c
    return-object v4
.end method

.method public blacklist getHeader()Landroid/provider/internal/aconfig/storage/PackageTable$Header;
    .registers 2

    .line 86
    iget-object v0, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    return-object v0
.end method

.method public blacklist getPackageList()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v1}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmNumPackages(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 73
    .local v0, "list":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    new-instance v1, Landroid/provider/internal/aconfig/storage/ByteBufferReader;

    iget-object v2, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mBuffer:Ljava/nio/ByteBuffer;

    invoke-direct {v1, v2}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;-><init>(Ljava/nio/ByteBuffer;)V

    .line 74
    .local v1, "reader":Landroid/provider/internal/aconfig/storage/ByteBufferReader;
    iget-object v2, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v2}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmNodeOffset(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->position(I)V

    .line 75
    iget-object v2, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v2}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmVersion(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ne v2, v4, :cond_27

    move v2, v3

    goto :goto_29

    :cond_27
    const/16 v2, 0x8

    .line 76
    .local v2, "fingerprintBytes":I
    :goto_29
    iget-object v5, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v5}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmVersion(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v5

    const/4 v6, 0x3

    if-lt v5, v6, :cond_33

    move v3, v4

    .line 77
    .local v3, "redactionBytes":I
    :cond_33
    add-int v4, v2, v3

    add-int/lit8 v4, v4, 0xc

    .line 78
    .local v4, "skipBytes":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_38
    iget-object v6, p0, Landroid/provider/internal/aconfig/storage/PackageTable;->mHeader:Landroid/provider/internal/aconfig/storage/PackageTable$Header;

    invoke-static {v6}, Landroid/provider/internal/aconfig/storage/PackageTable$Header;->-$$Nest$fgetmNumPackages(Landroid/provider/internal/aconfig/storage/PackageTable$Header;)I

    move-result v6

    if-ge v5, v6, :cond_52

    .line 79
    invoke-virtual {v1}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->readString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 80
    invoke-virtual {v1}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->position()I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v1, v6}, Landroid/provider/internal/aconfig/storage/ByteBufferReader;->position(I)V

    .line 78
    add-int/lit8 v5, v5, 0x1

    goto :goto_38

    .line 82
    .end local v5    # "i":I
    :cond_52
    return-object v0
.end method
