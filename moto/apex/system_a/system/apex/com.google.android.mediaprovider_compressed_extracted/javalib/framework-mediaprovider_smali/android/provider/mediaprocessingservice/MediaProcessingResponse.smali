.class public final Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
.super Ljava/lang/Object;
.source "MediaProcessingResponse.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;
    }
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingResponse;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "MediaProcessingResponse"


# instance fields
.field private transient blacklist mCachedEmbeddings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;"
        }
    .end annotation
.end field

.field private transient blacklist mEmbeddingVectorList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;"
        }
    .end annotation
.end field

.field private transient blacklist mEmbeddingsDeserialized:Z

.field private blacklist mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

.field private blacklist mEmbeddingsSize:I

.field private final blacklist mExtractedLabels:Ljava/lang/String;

.field private final transient blacklist mLock:Ljava/lang/Object;

.field private final blacklist mProcessingGenerationNumber:J

.field private final blacklist mUri:Landroid/net/Uri;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 206
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$1;

    invoke-direct {v0}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$1;-><init>()V

    sput-object v0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    .line 81
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mLock:Ljava/lang/Object;

    .line 97
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    const-class v0, Landroid/net/Uri;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mUri:Landroid/net/Uri;

    .line 99
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mProcessingGenerationNumber:J

    .line 100
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mExtractedLabels:Ljava/lang/String;

    .line 101
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSize:I

    .line 102
    const-class v0, Landroid/os/SharedMemory;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/os/SharedMemory;

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    .line 104
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    if-nez v0, :cond_55

    .line 105
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    .line 106
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    .line 108
    :cond_55
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/mediaprocessingservice/MediaProcessingResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)V
    .registers 4
    .param p1, "builder"    # Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    .line 80
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    .line 81
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mLock:Ljava/lang/Object;

    .line 87
    invoke-static {p1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->-$$Nest$fgetmUri(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mUri:Landroid/net/Uri;

    .line 88
    invoke-static {p1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->-$$Nest$fgetmProcessingGenerationNumber(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mProcessingGenerationNumber:J

    .line 89
    invoke-static {p1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->-$$Nest$fgetmExtractedLabels(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mExtractedLabels:Ljava/lang/String;

    .line 90
    invoke-static {p1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;->-$$Nest$fgetmEmbeddingVectorList(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingVectorList:Ljava/util/List;

    .line 91
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;Landroid/provider/mediaprocessingservice/MediaProcessingResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;-><init>(Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;)V

    return-void
.end method

.method public static blacklist builder(Landroid/net/Uri;J)Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;
    .registers 4
    .param p0, "uri"    # Landroid/net/Uri;
    .param p1, "processingGenerationNumber"    # J

    .line 283
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;

    invoke-direct {v0, p0, p1, p2}, Landroid/provider/mediaprocessingservice/MediaProcessingResponse$Builder;-><init>(Landroid/net/Uri;J)V

    return-object v0
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 225
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public blacklist getEmbeddingVectorList()Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;"
        }
    .end annotation

    .line 159
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingVectorList:Ljava/util/List;

    if-eqz v0, :cond_b

    iget-boolean v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    if-nez v0, :cond_b

    .line 160
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingVectorList:Ljava/util/List;

    return-object v0

    .line 163
    :cond_b
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 164
    :try_start_e
    iget-boolean v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    if-eqz v1, :cond_20

    .line 165
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    if-eqz v1, :cond_19

    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    goto :goto_1e

    :cond_19
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_1e
    monitor-exit v0

    return-object v1

    .line 168
    :cond_20
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    const/4 v2, 0x1

    if-eqz v1, :cond_c0

    iget v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSize:I
    :try_end_27
    .catchall {:try_start_e .. :try_end_27} :catchall_cd

    if-nez v1, :cond_2b

    goto/16 :goto_c0

    .line 174
    :cond_2b
    const/4 v1, 0x0

    .line 176
    .local v1, "buffer":Ljava/nio/ByteBuffer;
    const/4 v3, 0x0

    :try_start_2d
    iget-object v4, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    invoke-virtual {v4}, Landroid/os/SharedMemory;->mapReadOnly()Ljava/nio/ByteBuffer;

    move-result-object v4

    move-object v1, v4

    .line 177
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v4

    iget v5, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSize:I

    if-ne v4, v5, :cond_6a

    .line 183
    iget v4, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSize:I

    new-array v4, v4, [B

    .line 184
    .local v4, "bytes":[B
    invoke-virtual {v1, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 185
    invoke-static {v4}, Landroid/provider/mediaprocessingservice/EmbeddingVectorSerializer;->deserializeList([B)Ljava/util/List;

    move-result-object v5

    iput-object v5, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_49} :catch_9c
    .catchall {:try_start_2d .. :try_end_49} :catchall_9a

    .line 190
    .end local v4    # "bytes":[B
    if-eqz v1, :cond_4e

    .line 191
    :try_start_4b
    invoke-static {v1}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V

    .line 194
    :cond_4e
    iget-object v4, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    if-eqz v4, :cond_59

    .line 195
    iget-object v4, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    invoke-virtual {v4}, Landroid/os/SharedMemory;->close()V

    .line 196
    iput-object v3, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    .line 198
    :cond_59
    iput-boolean v2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    .line 199
    nop

    .line 201
    iget-object v2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    if-eqz v2, :cond_63

    iget-object v2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    goto :goto_68

    :cond_63
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_68
    monitor-exit v0
    :try_end_69
    .catchall {:try_start_4b .. :try_end_69} :catchall_cd

    return-object v2

    .line 178
    :cond_6a
    :try_start_6a
    const-string v4, "MediaProcessingResponse"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SharedMemory size mismatch, expected "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSize:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " but got "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 180
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 178
    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    new-instance v4, Ljava/lang/IllegalStateException;

    const-string v5, "SharedMemory size mismatch"

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    throw v4
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_9a} :catch_9c
    .catchall {:try_start_6a .. :try_end_9a} :catchall_9a

    .line 190
    .restart local v1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    :catchall_9a
    move-exception v4

    goto :goto_ac

    .line 186
    :catch_9c
    move-exception v4

    .line 187
    .local v4, "e":Ljava/lang/Exception;
    :try_start_9d
    const-string v5, "MediaProcessingResponse"

    const-string v6, "Failed to deserialize embeddings"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 188
    new-instance v5, Ljava/lang/RuntimeException;

    const-string v6, "Failed to retrieve embedding vector list"

    invoke-direct {v5, v6, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v1    # "buffer":Ljava/nio/ByteBuffer;
    .end local p0    # "this":Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    throw v5
    :try_end_ac
    .catchall {:try_start_9d .. :try_end_ac} :catchall_9a

    .line 190
    .end local v4    # "e":Ljava/lang/Exception;
    .restart local v1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    :goto_ac
    if-eqz v1, :cond_b1

    .line 191
    :try_start_ae
    invoke-static {v1}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V

    .line 194
    :cond_b1
    iget-object v5, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    if-eqz v5, :cond_bc

    .line 195
    iget-object v5, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    invoke-virtual {v5}, Landroid/os/SharedMemory;->close()V

    .line 196
    iput-object v3, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsSharedMemory:Landroid/os/SharedMemory;

    .line 198
    :cond_bc
    iput-boolean v2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    .line 199
    nop

    .end local p0    # "this":Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    throw v4

    .line 169
    .end local v1    # "buffer":Ljava/nio/ByteBuffer;
    .restart local p0    # "this":Landroid/provider/mediaprocessingservice/MediaProcessingResponse;
    :cond_c0
    :goto_c0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    .line 170
    iput-boolean v2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingsDeserialized:Z

    .line 171
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mCachedEmbeddings:Ljava/util/List;

    monitor-exit v0

    return-object v1

    .line 202
    :catchall_cd
    move-exception v1

    monitor-exit v0
    :try_end_cf
    .catchall {:try_start_ae .. :try_end_cf} :catchall_cd

    throw v1
.end method

.method public blacklist getExtractedLabels()Ljava/lang/String;
    .registers 2

    .line 137
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mExtractedLabels:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getProcessingGenerationNumber()J
    .registers 3

    .line 129
    iget-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mProcessingGenerationNumber:J

    return-wide v0
.end method

.method public blacklist getUri()Landroid/net/Uri;
    .registers 2

    .line 117
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 9
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 234
    const-string v0, "MediaProcessingResponse"

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 235
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mUri:Landroid/net/Uri;

    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 236
    iget-wide v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mProcessingGenerationNumber:J

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->writeLong(J)V

    .line 237
    iget-object v1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mExtractedLabels:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 239
    const/4 v1, 0x0

    .line 240
    .local v1, "sharedMem":Landroid/os/SharedMemory;
    const/4 v2, 0x0

    .line 242
    .local v2, "dataSize":I
    iget-object v3, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingVectorList:Ljava/util/List;

    if-eqz v3, :cond_57

    iget-object v3, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingVectorList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_57

    .line 243
    const/4 v3, 0x0

    .line 245
    .local v3, "data":[B
    :try_start_23
    iget-object v4, p0, Landroid/provider/mediaprocessingservice/MediaProcessingResponse;->mEmbeddingVectorList:Ljava/util/List;

    invoke-static {v4}, Landroid/provider/mediaprocessingservice/EmbeddingVectorSerializer;->serializeList(Ljava/util/List;)[B

    move-result-object v4
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_29} :catch_2b

    move-object v3, v4

    .line 248
    goto :goto_31

    .line 246
    :catch_2b
    move-exception v4

    .line 247
    .local v4, "e":Ljava/io/IOException;
    const-string v5, "Failed to serialize embeddings for parceling"

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 250
    .end local v4    # "e":Ljava/io/IOException;
    :goto_31
    if-eqz v3, :cond_57

    array-length v4, v3

    if-lez v4, :cond_57

    .line 251
    array-length v2, v3

    .line 253
    :try_start_37
    const-string v4, "EmbeddingVectors"

    invoke-static {v4, v2}, Landroid/os/SharedMemory;->create(Ljava/lang/String;I)Landroid/os/SharedMemory;

    move-result-object v4

    move-object v1, v4

    .line 254
    invoke-virtual {v1}, Landroid/os/SharedMemory;->mapReadWrite()Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 255
    .local v4, "buffer":Ljava/nio/ByteBuffer;
    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 256
    invoke-static {v4}, Landroid/os/SharedMemory;->unmap(Ljava/nio/ByteBuffer;)V

    .line 258
    sget v5, Landroid/system/OsConstants;->PROT_READ:I

    invoke-virtual {v1, v5}, Landroid/os/SharedMemory;->setProtect(I)Z
    :try_end_4d
    .catch Landroid/system/ErrnoException; {:try_start_37 .. :try_end_4d} :catch_4f

    .line 263
    nop

    .end local v4    # "buffer":Ljava/nio/ByteBuffer;
    goto :goto_57

    .line 259
    :catch_4f
    move-exception v4

    .line 260
    .local v4, "e":Landroid/system/ErrnoException;
    const-string v5, "Failed to create/map SharedMemory for parceling"

    invoke-static {v0, v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 261
    const/4 v1, 0x0

    .line 262
    const/4 v2, 0x0

    .line 267
    .end local v3    # "data":[B
    .end local v4    # "e":Landroid/system/ErrnoException;
    :cond_57
    :goto_57
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 268
    invoke-virtual {p1, v1, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 270
    if-eqz v1, :cond_62

    .line 271
    invoke-virtual {v1}, Landroid/os/SharedMemory;->close()V

    .line 273
    :cond_62
    return-void
.end method
