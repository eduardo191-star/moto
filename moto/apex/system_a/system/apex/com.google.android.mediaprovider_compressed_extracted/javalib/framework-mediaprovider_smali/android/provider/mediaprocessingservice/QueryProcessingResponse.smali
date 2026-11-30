.class public final Landroid/provider/mediaprocessingservice/QueryProcessingResponse;
.super Ljava/lang/Object;
.source "QueryProcessingResponse.java"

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
            "Landroid/provider/mediaprocessingservice/QueryProcessingResponse;",
            ">;"
        }
    .end annotation
.end field

.field private static final blacklist TAG:Ljava/lang/String; = "QueryProcessingResponse"


# instance fields
.field private final blacklist mEmbeddingVector:Landroid/provider/mediaprocessingservice/EmbeddingVector;

.field private final blacklist mSearchQuery:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 93
    new-instance v0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse$1;

    invoke-direct {v0}, Landroid/provider/mediaprocessingservice/QueryProcessingResponse$1;-><init>()V

    sput-object v0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "searchQuery must not be null"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mSearchQuery:Ljava/lang/String;

    .line 69
    const-class v0, Landroid/provider/mediaprocessingservice/EmbeddingVector;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readParcelable(Ljava/lang/ClassLoader;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/provider/mediaprocessingservice/EmbeddingVector;

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mEmbeddingVector:Landroid/provider/mediaprocessingservice/EmbeddingVector;

    .line 70
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/mediaprocessingservice/QueryProcessingResponse-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Landroid/provider/mediaprocessingservice/EmbeddingVector;)V
    .registers 4
    .param p1, "searchQuery"    # Ljava/lang/String;
    .param p2, "embedding"    # Landroid/provider/mediaprocessingservice/EmbeddingVector;

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    const-string v0, "searchQuery must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 63
    iput-object p1, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mSearchQuery:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mEmbeddingVector:Landroid/provider/mediaprocessingservice/EmbeddingVector;

    .line 65
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 111
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getEmbeddingVector()Landroid/provider/mediaprocessingservice/EmbeddingVector;
    .registers 2

    .line 89
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mEmbeddingVector:Landroid/provider/mediaprocessingservice/EmbeddingVector;

    return-object v0
.end method

.method public blacklist getSearchQuery()Ljava/lang/String;
    .registers 2

    .line 79
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mSearchQuery:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 119
    const-string v0, "dest must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 120
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mSearchQuery:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 121
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/QueryProcessingResponse;->mEmbeddingVector:Landroid/provider/mediaprocessingservice/EmbeddingVector;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeParcelable(Landroid/os/Parcelable;I)V

    .line 122
    return-void
.end method
