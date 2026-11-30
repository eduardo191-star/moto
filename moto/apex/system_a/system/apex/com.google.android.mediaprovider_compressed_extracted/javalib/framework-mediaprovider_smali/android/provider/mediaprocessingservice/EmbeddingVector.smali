.class public final Landroid/provider/mediaprocessingservice/EmbeddingVector;
.super Ljava/lang/Object;
.source "EmbeddingVector.java"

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
            "Landroid/provider/mediaprocessingservice/EmbeddingVector;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mModelSignature:Ljava/lang/String;

.field private final blacklist mValues:[F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 90
    new-instance v0, Landroid/provider/mediaprocessingservice/EmbeddingVector$1;

    invoke-direct {v0}, Landroid/provider/mediaprocessingservice/EmbeddingVector$1;-><init>()V

    sput-object v0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 4
    .param p1, "in"    # Landroid/os/Parcel;

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    invoke-virtual {p1}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    const-string v1, "EmbeddingVector values array must not be null"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mValues:[F

    .line 63
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mModelSignature:Ljava/lang/String;

    .line 64
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/provider/mediaprocessingservice/EmbeddingVector-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/provider/mediaprocessingservice/EmbeddingVector;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method public constructor blacklist <init>([FLjava/lang/String;)V
    .registers 4
    .param p1, "values"    # [F
    .param p2, "modelSignature"    # Ljava/lang/String;

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    const-string v0, "values must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 54
    const-string v0, "modelSignature must not be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 56
    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    iput-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mValues:[F

    .line 57
    iput-object p2, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mModelSignature:Ljava/lang/String;

    .line 58
    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 107
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist getModelSignature()Ljava/lang/String;
    .registers 2

    .line 86
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mModelSignature:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getValues()[F
    .registers 2

    .line 73
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mValues:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 116
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 117
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mValues:[F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 118
    iget-object v0, p0, Landroid/provider/mediaprocessingservice/EmbeddingVector;->mModelSignature:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 119
    return-void
.end method
