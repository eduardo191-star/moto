.class public final Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;
.super Ljava/lang/Object;
.source "MediaProcessingResponse.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mEmbeddingVectorList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mExtractedLabels:Ljava/lang/String;

.field private final blacklist mProcessingGenerationNumber:J

.field private final blacklist mUri:Landroid/net/Uri;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmEmbeddingVectorList(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)Ljava/util/List;
    .registers 1

    iget-object p0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mEmbeddingVectorList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmExtractedLabels(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mExtractedLabels:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmProcessingGenerationNumber(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)J
    .registers 3

    iget-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mProcessingGenerationNumber:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUri(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)Landroid/net/Uri;
    .registers 1

    iget-object p0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mUri:Landroid/net/Uri;

    return-object p0
.end method

.method public constructor blacklist <init>(Landroid/net/Uri;J)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "processingGenerationNumber"    # J

    .line 307
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 308
    const-string v0, "URI cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 309
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    const-string v1, "media"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 312
    iput-object p1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mUri:Landroid/net/Uri;

    .line 313
    iput-wide p2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mProcessingGenerationNumber:J

    .line 314
    return-void

    .line 310
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid URI authority: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist build()Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    .registers 3

    .line 349
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;-><init>(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;Landroid/provider/mediaprocessingservice/MediaProcessingResponse-IA;)V

    return-object v0
.end method

.method public blacklist setEmbeddingVectorList(Ljava/util/List;)Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;)",
            "Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;"
        }
    .end annotation

    .line 338
    .local p1, "embeddingVectorList":Ljava/util/List;, "Ljava/util/List<Landroid/provider/mediaprocessingservice/EmbeddingVector;>;"
    iput-object p1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mEmbeddingVectorList:Ljava/util/List;

    .line 339
    return-object p0
.end method

.method public blacklist setExtractedLabels(Ljava/lang/String;)Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;
    .registers 2
    .param p1, "extractedLabels"    # Ljava/lang/String;

    .line 325
    iput-object p1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->mExtractedLabels:Ljava/lang/String;

    .line 326
    return-object p0
.end method
