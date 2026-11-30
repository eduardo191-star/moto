.class public final Landroid/provider/mediaprocessingservice/MediaProcessingRequest;
.super Ljava/lang/Object;
.source "MediaProcessingRequest.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation


# static fields
.field public static final blacklist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/provider/mediaprocessingservice/MediaProcessingRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mMediaType:I

.field private final blacklist mProcessingGenerationNumber:J

.field private final blacklist mUri:Landroid/net/Uri;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 99
    new-instance v0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest$1;

    invoke-direct {v0}, Landroid/provider/mediaprocessingservice/MediaProcessingRequest$1;-><init>()V

    sput-object v0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/Uri;IJ)V
    .registers 7
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "mediaType"    # I
    .param p3, "processingGenerationNumber"    # J

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    const-string v1, "media"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 62
    iput-object p1, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mUri:Landroid/net/Uri;

    .line 63
    iput p2, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mMediaType:I

    .line 64
    iput-wide p3, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mProcessingGenerationNumber:J

    .line 65
    return-void

    .line 60
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid URI authority"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mUri:Landroid/net/Uri;

    .line 69
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    const-string v1, "media"

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 72
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mMediaType:I

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mProcessingGenerationNumber:J

    .line 74
    return-void

    .line 70
    :cond_2e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Invalid URI authority"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/mediaprocessingservice/MediaProcessingRequest-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;-><init>(Landroid/os/Parcel;)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 95
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getMediaType()I
    .registers 2

    .line 128
    iget v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mMediaType:I

    return v0
.end method

.method public blacklist getProcessingGenerationNumber()J
    .registers 3

    .line 141
    iget-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mProcessingGenerationNumber:J

    return-wide v0
.end method

.method public blacklist getUri()Landroid/net/Uri;
    .registers 2

    .line 119
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mUri:Landroid/net/Uri;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 84
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 86
    iget v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mMediaType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    iget-wide v0, p0, Landroid/provider/mediaprocessingservice/MediaProcessingRequest;->mProcessingGenerationNumber:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 88
    return-void
.end method
