.class public Landroid/app/appsearch/GenericDocument$Builder;
.super Ljava/lang/Object;
.source "go/retraceme 2c0e925127424c327c5e66453ea14f87f51a1081b8a399fcea94e473f4e168c1"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/appsearch/GenericDocument;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<BuilderType:",
        "Landroid/app/appsearch/GenericDocument$Builder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final blacklist mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TBuilderType;"
        }
    .end annotation
.end field

.field private final blacklist mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;


# direct methods
.method public constructor whitelist <init>(Landroid/app/appsearch/GenericDocument;)V
    .registers 3

    .line 26
    new-instance v0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    invoke-static {p1}, Landroid/app/appsearch/GenericDocument;->-$$Nest$fgetmDocumentParcel(Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    invoke-direct {p0, v0}, Landroid/app/appsearch/GenericDocument$Builder;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;)V

    return-void
.end method

.method constructor blacklist <init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;)V
    .registers 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 25
    iput-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    iput-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 14
    .line 15
    new-instance v0, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 16
    .line 17
    invoke-direct {v0, p1, p2, p3}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 21
    .line 22
    return-void
.end method

.method private blacklist validatePropertyName(Ljava/lang/String;)V
    .registers 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-nez p0, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 9
    .line 10
    const-string p1, "Property name cannot be blank."

    .line 11
    .line 12
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    throw p0
.end method


# virtual methods
.method public whitelist build()Landroid/app/appsearch/GenericDocument;
    .registers 2

    .line 1
    new-instance v0, Landroid/app/appsearch/GenericDocument;

    .line 2
    .line 3
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->build()Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-direct {v0, p0}, Landroid/app/appsearch/GenericDocument;-><init>(Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public whitelist clearProperty(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->clearProperty(Ljava/lang/String;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 10
    .line 11
    return-object p0
.end method

.method public whitelist setCreationTimestampMillis(J)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TBuilderType;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 2
    .line 3
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setCreationTimestampMillis(J)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 7
    .line 8
    return-object p0
.end method

.method public whitelist setId(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setId(Ljava/lang/String;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 10
    .line 11
    return-object p0
.end method

.method public whitelist setNamespace(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setNamespace(Ljava/lang/String;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 10
    .line 11
    return-object p0
.end method

.method public blacklist setParentTypes(Ljava/util/List;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)TBuilderType;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setParentTypes(Ljava/util/List;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 7
    .line 8
    return-object p0
.end method

.method public varargs whitelist setPropertyBlobHandle(Ljava/lang/String;[Landroid/app/appsearch/AppSearchBlobHandle;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Landroid/app/appsearch/AppSearchBlobHandle;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    :goto_a
    array-length v1, p2

    .line 12
    if-ge v0, v1, :cond_1b

    .line 13
    .line 14
    aget-object v1, p2, v0

    .line 15
    .line 16
    if-eqz v1, :cond_14

    .line 17
    .line 18
    add-int/lit8 v0, v0, 0x1

    .line 19
    .line 20
    goto :goto_a

    .line 21
    :cond_14
    const-string p0, "The BlobHandle at "

    .line 22
    .line 23
    invoke-static {p0, v0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0

    .line 28
    :cond_1b
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 29
    .line 30
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[Landroid/app/appsearch/AppSearchBlobHandle;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 31
    .line 32
    .line 33
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 34
    .line 35
    return-object p0
.end method

.method public varargs whitelist setPropertyBoolean(Ljava/lang/String;[Z)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[Z)TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[Z)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 16
    .line 17
    return-object p0
.end method

.method public varargs whitelist setPropertyBytes(Ljava/lang/String;[[B)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[[B)TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    :goto_a
    array-length v1, p2

    .line 12
    if-ge v0, v1, :cond_1b

    .line 13
    .line 14
    aget-object v1, p2, v0

    .line 15
    .line 16
    if-eqz v1, :cond_14

    .line 17
    .line 18
    add-int/lit8 v0, v0, 0x1

    .line 19
    .line 20
    goto :goto_a

    .line 21
    :cond_14
    const-string p0, "The byte[] at "

    .line 22
    .line 23
    invoke-static {p0, v0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0

    .line 28
    :cond_1b
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 29
    .line 30
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[[B)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 31
    .line 32
    .line 33
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 34
    .line 35
    return-object p0
.end method

.method public varargs whitelist setPropertyDocument(Ljava/lang/String;[Landroid/app/appsearch/GenericDocument;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Landroid/app/appsearch/GenericDocument;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    array-length v0, p2

    .line 11
    new-array v0, v0, [Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    :goto_d
    array-length v2, p2

    .line 15
    if-ge v1, v2, :cond_24

    .line 16
    .line 17
    aget-object v2, p2, v1

    .line 18
    .line 19
    if-eqz v2, :cond_1d

    .line 20
    .line 21
    invoke-virtual {v2}, Landroid/app/appsearch/GenericDocument;->getDocumentParcel()Landroid/app/appsearch/safeparcel/GenericDocumentParcel;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    aput-object v2, v0, v1

    .line 26
    .line 27
    add-int/lit8 v1, v1, 0x1

    .line 28
    .line 29
    goto :goto_d

    .line 30
    :cond_1d
    const-string p0, "The document at "

    .line 31
    .line 32
    invoke-static {p0, v1}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    return-object p0

    .line 37
    :cond_24
    iget-object p2, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 38
    .line 39
    invoke-virtual {p2, p1, v0}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[Landroid/app/appsearch/safeparcel/GenericDocumentParcel;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 40
    .line 41
    .line 42
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 43
    .line 44
    return-object p0
.end method

.method public varargs whitelist setPropertyDouble(Ljava/lang/String;[D)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[D)TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[D)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 16
    .line 17
    return-object p0
.end method

.method public varargs whitelist setPropertyEmbedding(Ljava/lang/String;[Landroid/app/appsearch/EmbeddingVector;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Landroid/app/appsearch/EmbeddingVector;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    :goto_a
    array-length v1, p2

    .line 12
    if-ge v0, v1, :cond_1b

    .line 13
    .line 14
    aget-object v1, p2, v0

    .line 15
    .line 16
    if-eqz v1, :cond_14

    .line 17
    .line 18
    add-int/lit8 v0, v0, 0x1

    .line 19
    .line 20
    goto :goto_a

    .line 21
    :cond_14
    const-string p0, "The EmbeddingVector at "

    .line 22
    .line 23
    invoke-static {p0, v0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0

    .line 28
    :cond_1b
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 29
    .line 30
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[Landroid/app/appsearch/EmbeddingVector;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 31
    .line 32
    .line 33
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 34
    .line 35
    return-object p0
.end method

.method public varargs whitelist setPropertyLong(Ljava/lang/String;[J)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[J)TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 11
    .line 12
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[J)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 16
    .line 17
    return-object p0
.end method

.method public varargs whitelist setPropertyString(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p1}, Landroid/app/appsearch/GenericDocument$Builder;->validatePropertyName(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    :goto_a
    array-length v1, p2

    .line 12
    if-ge v0, v1, :cond_1b

    .line 13
    .line 14
    aget-object v1, p2, v0

    .line 15
    .line 16
    if-eqz v1, :cond_14

    .line 17
    .line 18
    add-int/lit8 v0, v0, 0x1

    .line 19
    .line 20
    goto :goto_a

    .line 21
    :cond_14
    const-string p0, "The String at "

    .line 22
    .line 23
    invoke-static {p0, v0}, Landroid/app/appsearch/AppSearchResult$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    return-object p0

    .line 28
    :cond_1b
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 29
    .line 30
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->putInPropertyMap(Ljava/lang/String;[Ljava/lang/String;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 31
    .line 32
    .line 33
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 34
    .line 35
    return-object p0
.end method

.method public whitelist setSchemaType(Ljava/lang/String;)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")TBuilderType;"
        }
    .end annotation

    .line 1
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 5
    .line 6
    invoke-virtual {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setSchemaType(Ljava/lang/String;)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 10
    .line 11
    return-object p0
.end method

.method public whitelist setScore(I)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TBuilderType;"
        }
    .end annotation

    .line 1
    if-ltz p1, :cond_a

    .line 2
    .line 3
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setScore(I)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 12
    .line 13
    const-string p1, "Document score cannot be negative."

    .line 14
    .line 15
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    throw p0
.end method

.method public whitelist setTtlMillis(J)Landroid/app/appsearch/GenericDocument$Builder;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)TBuilderType;"
        }
    .end annotation

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    cmp-long v0, p1, v0

    .line 4
    .line 5
    if-ltz v0, :cond_e

    .line 6
    .line 7
    iget-object v0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mDocumentParcelBuilder:Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 8
    .line 9
    invoke-virtual {v0, p1, p2}, Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;->setTtlMillis(J)Landroid/app/appsearch/safeparcel/GenericDocumentParcel$Builder;

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Landroid/app/appsearch/GenericDocument$Builder;->mBuilderTypeInstance:Landroid/app/appsearch/GenericDocument$Builder;

    .line 13
    .line 14
    return-object p0

    .line 15
    :cond_e
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 16
    .line 17
    const-string p1, "Document ttlMillis cannot be negative."

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0
.end method
