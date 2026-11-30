.class public final Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;
.super Ljava/lang/Object;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final mDocumentCountMap:Ljava/util/Map;

.field public final mDocumentLimitStartThreshold:I

.field public final mPerPackageDocumentCountLimit:I

.field public mTotalDocumentCount:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .registers 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentLimitStartThreshold:I

    .line 5
    .line 6
    iput p2, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mPerPackageDocumentCountLimit:I

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 10
    .line 11
    new-instance p2, Landroid/util/ArrayMap;

    .line 12
    .line 13
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-direct {p2, v0}, Landroid/util/ArrayMap;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object p2, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 21
    .line 22
    invoke-interface {p2}, Ljava/util/Map;->clear()V

    .line 23
    .line 24
    .line 25
    iput p1, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 26
    .line 27
    move p2, p1

    .line 28
    :goto_1b
    invoke-interface {p3}, Ljava/util/List;->size()I

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-ge p2, v0, :cond_5c

    .line 33
    .line 34
    invoke-interface {p3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;

    .line 39
    .line 40
    iget v1, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumAliveDocuments()I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    add-int/2addr v2, v1

    .line 47
    iput v2, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 48
    .line 49
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNamespace()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-static {v1}, Lcom/android/server/appsearch/external/localstorage/util/PrefixUtil;->getPackageName(Ljava/lang/String;)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 58
    .line 59
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    if-eqz v2, :cond_45

    .line 68
    .line 69
    move-object v3, v2

    .line 70
    :cond_45
    check-cast v3, Ljava/lang/Integer;

    .line 71
    .line 72
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    invoke-virtual {v0}, Lcom/android/server/appsearch/icing/proto/NamespaceStorageInfoProto;->getNumAliveDocuments()I

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    add-int/2addr v0, v2

    .line 81
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 86
    .line 87
    invoke-interface {v2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    add-int/lit8 p2, p2, 0x1

    .line 91
    .line 92
    goto :goto_1b

    .line 93
    :cond_5c
    return-void
.end method


# virtual methods
.method public final reportDocumentsRemoved(Ljava/lang/String;I)V
    .registers 5

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    if-gtz p2, :cond_6

    .line 5
    .line 6
    goto :goto_33

    .line 7
    :cond_6
    iget v0, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 8
    .line 9
    sub-int/2addr v0, p2

    .line 10
    iput v0, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mTotalDocumentCount:I

    .line 11
    .line 12
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 13
    .line 14
    check-cast v0, Landroid/util/ArrayMap;

    .line 15
    .line 16
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Ljava/lang/Integer;

    .line 21
    .line 22
    if-eqz v0, :cond_33

    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    iget-object p0, p0, Lcom/android/server/appsearch/external/localstorage/DocumentLimiter;->mDocumentCountMap:Ljava/util/Map;

    .line 29
    .line 30
    if-lt p2, v1, :cond_25

    .line 31
    .line 32
    check-cast p0, Landroid/util/ArrayMap;

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_25
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    sub-int/2addr v0, p2

    .line 43
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    check-cast p0, Landroid/util/ArrayMap;

    .line 48
    .line 49
    invoke-virtual {p0, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    :cond_33
    :goto_33
    return-void
.end method
