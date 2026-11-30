.class public final Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;
.super Landroid/app/appsearch/GenericDocument$Builder;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public mPackageIdentifiers:Ljava/util/Set;


# virtual methods
.method public final bridge synthetic build()Landroid/app/appsearch/GenericDocument;
    .registers 1

    .line 92
    invoke-virtual {p0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->build()Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;

    move-result-object p0

    return-object p0
.end method

.method public final build()Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->mPackageIdentifiers:Ljava/util/Set;

    .line 2
    .line 3
    check-cast v0, Landroid/util/ArraySet;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    new-array v0, v0, [Ljava/lang/String;

    .line 10
    .line 11
    iget-object v1, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->mPackageIdentifiers:Ljava/util/Set;

    .line 12
    .line 13
    check-cast v1, Landroid/util/ArraySet;

    .line 14
    .line 15
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const/4 v2, 0x2

    .line 20
    new-array v2, v2, [I

    .line 21
    .line 22
    const/4 v3, 0x1

    .line 23
    const/16 v4, 0x20

    .line 24
    .line 25
    aput v4, v2, v3

    .line 26
    .line 27
    const/4 v4, 0x0

    .line 28
    aput v1, v2, v4

    .line 29
    .line 30
    sget-object v1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    .line 31
    .line 32
    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, [[B

    .line 37
    .line 38
    iget-object v2, p0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1$Builder;->mPackageIdentifiers:Ljava/util/Set;

    .line 39
    .line 40
    check-cast v2, Landroid/util/ArraySet;

    .line 41
    .line 42
    invoke-virtual {v2}, Landroid/util/ArraySet;->iterator()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    :goto_2d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 47
    .line 48
    .line 49
    move-result v5

    .line 50
    if-eqz v5, :cond_47

    .line 51
    .line 52
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    check-cast v5, Landroid/app/appsearch/PackageIdentifier;

    .line 57
    .line 58
    invoke-virtual {v5}, Landroid/app/appsearch/PackageIdentifier;->getPackageName()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    aput-object v6, v0, v4

    .line 63
    .line 64
    invoke-virtual {v5}, Landroid/app/appsearch/PackageIdentifier;->getSha256Certificate()[B

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    aput-object v5, v1, v4

    .line 69
    .line 70
    add-int/2addr v4, v3

    .line 71
    goto :goto_2d

    .line 72
    :cond_47
    const-string v2, "packageName"

    .line 73
    .line 74
    invoke-virtual {p0, v2, v0}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;

    .line 75
    .line 76
    .line 77
    const-string v0, "sha256Cert"

    .line 78
    .line 79
    invoke-virtual {p0, v0, v1}, Landroid/app/appsearch/GenericDocument$Builder;->setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;

    .line 80
    .line 81
    .line 82
    new-instance v0, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;

    .line 83
    .line 84
    invoke-super {p0}, Landroid/app/appsearch/GenericDocument$Builder;->build()Landroid/app/appsearch/GenericDocument;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-direct {v0, p0}, Lcom/android/server/appsearch/external/localstorage/visibilitystore/VisibilityDocumentV1;-><init>(Landroid/app/appsearch/GenericDocument;)V

    .line 89
    .line 90
    .line 91
    return-object v0
.end method
