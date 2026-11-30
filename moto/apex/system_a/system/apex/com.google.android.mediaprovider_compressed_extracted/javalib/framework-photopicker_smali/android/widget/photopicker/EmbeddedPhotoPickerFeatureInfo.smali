.class public final Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;
.super Ljava/lang/Object;
.source "EmbeddedPhotoPickerFeatureInfo.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo$Builder;
    }
.end annotation


# static fields
.field public static final whitelist CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mAccentColor:J

.field private final blacklist mHighlightAlbumId:Ljava/lang/String;

.field private final blacklist mHighlightSearchMediaTextQuery:Ljava/lang/String;

.field private final blacklist mHighlightType:I

.field private final blacklist mLaunchedPickerInExpandedState:Z

.field private final blacklist mLocationMetadataRequested:Z

.field private final blacklist mMaxSelectionLimit:I

.field private final blacklist mMimeTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mOrderedSelection:Z

.field private final blacklist mPreSelectedUris:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mThemeNightMode:I


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 564
    new-instance v0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo$1;

    invoke-direct {v0}, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo$1;-><init>()V

    sput-object v0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 5
    .param p1, "in"    # Landroid/os/Parcel;

    .line 525
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 526
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 527
    .local v0, "mimeTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->readStringList(Ljava/util/List;)V

    .line 528
    iput-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMimeTypes:Ljava/util/List;

    .line 529
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v1

    iput-wide v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mAccentColor:J

    .line 530
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    iput-boolean v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mOrderedSelection:Z

    .line 531
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMaxSelectionLimit:I

    .line 532
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 533
    .local v1, "preSelectedUris":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/net/Uri;>;"
    sget-object v2, Landroid/net/Uri;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p1, v1, v2}, Landroid/os/Parcel;->readTypedList(Ljava/util/List;Landroid/os/Parcelable$Creator;)V

    .line 534
    iput-object v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mPreSelectedUris:Ljava/util/List;

    .line 535
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mThemeNightMode:I

    .line 536
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightSearchMediaTextQuery:Ljava/lang/String;

    .line 537
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightAlbumId:Ljava/lang/String;

    .line 538
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    iput v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightType:I

    .line 539
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLaunchedPickerInExpandedState:Z

    .line 540
    invoke-virtual {p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    iput-boolean v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLocationMetadataRequested:Z

    .line 541
    return-void
.end method

.method synthetic constructor blacklist <init>(Landroid/os/Parcel;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo-IA;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;-><init>(Landroid/os/Parcel;)V

    return-void
.end method

.method private constructor blacklist <init>(Ljava/util/List;JZILjava/util/List;ILjava/lang/String;Ljava/lang/String;IZZ)V
    .registers 13
    .param p2, "accentColor"    # J
    .param p4, "orderedSelection"    # Z
    .param p5, "maxSelectionLimit"    # I
    .param p7, "themeNightMode"    # I
    .param p8, "highlightSearchMediaQuery"    # Ljava/lang/String;
    .param p9, "highlightAlbumId"    # Ljava/lang/String;
    .param p10, "highlightType"    # I
    .param p11, "launchedPickerInExpandedState"    # Z
    .param p12, "locationMetadataRequested"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;JZI",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IZZ)V"
        }
    .end annotation

    .line 92
    .local p1, "mimeTypes":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p6, "preSelectedUris":Ljava/util/List;, "Ljava/util/List<Landroid/net/Uri;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    iput-object p1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMimeTypes:Ljava/util/List;

    .line 94
    iput-wide p2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mAccentColor:J

    .line 95
    iput-boolean p4, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mOrderedSelection:Z

    .line 96
    iput p5, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMaxSelectionLimit:I

    .line 97
    iput-object p6, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mPreSelectedUris:Ljava/util/List;

    .line 98
    iput p7, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mThemeNightMode:I

    .line 99
    iput-object p8, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightSearchMediaTextQuery:Ljava/lang/String;

    .line 100
    iput-object p9, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightAlbumId:Ljava/lang/String;

    .line 101
    iput p10, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightType:I

    .line 102
    iput-boolean p11, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLaunchedPickerInExpandedState:Z

    .line 103
    iput-boolean p12, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLocationMetadataRequested:Z

    .line 104
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/util/List;JZILjava/util/List;ILjava/lang/String;Ljava/lang/String;IZZLandroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo-IA;)V
    .registers 14

    invoke-direct/range {p0 .. p12}, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;-><init>(Ljava/util/List;JZILjava/util/List;ILjava/lang/String;Ljava/lang/String;IZZ)V

    return-void
.end method


# virtual methods
.method public whitelist describeContents()I
    .registers 2

    .line 560
    const/4 v0, 0x0

    return v0
.end method

.method public whitelist getAccentColor()J
    .registers 3

    .line 117
    iget-wide v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mAccentColor:J

    return-wide v0
.end method

.method public whitelist getHighlightAlbumId()Ljava/lang/String;
    .registers 2

    .line 142
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightAlbumId:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getHighlightSearchMediaTextQuery()Ljava/lang/String;
    .registers 2

    .line 133
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightSearchMediaTextQuery:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist getHighlightType()I
    .registers 2

    .line 151
    iget v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightType:I

    return v0
.end method

.method public whitelist getMaxSelectionLimit()I
    .registers 2

    .line 110
    iget v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMaxSelectionLimit:I

    return v0
.end method

.method public whitelist getMimeTypes()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 121
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMimeTypes:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getPreSelectedUris()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation

    .line 107
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mPreSelectedUris:Ljava/util/List;

    return-object v0
.end method

.method public whitelist getThemeNightMode()I
    .registers 2

    .line 124
    iget v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mThemeNightMode:I

    return v0
.end method

.method public blacklist isLocationMetadataRequested()Z
    .registers 2

    .line 164
    iget-boolean v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLocationMetadataRequested:Z

    return v0
.end method

.method public whitelist isOrderedSelection()Z
    .registers 2

    .line 113
    iget-boolean v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mOrderedSelection:Z

    return v0
.end method

.method public whitelist isPickerLaunchedInExpandedState()Z
    .registers 2

    .line 159
    iget-boolean v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLaunchedPickerInExpandedState:Z

    return v0
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 4

    .line 579
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EmbeddedPhotoPickerFeatureInfo{mMimeTypes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMimeTypes:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAccentColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mAccentColor:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mOrderedSelection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mOrderedSelection:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mMaxSelectionLimit="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMaxSelectionLimit:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPreSelectedUris="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mPreSelectedUris:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mThemeNightMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mThemeNightMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mHighlightSearchMediaQuery="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightSearchMediaTextQuery:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mHighlightAlbumId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightAlbumId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mHighlightType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mLaunchedPickerInExpandedState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v2, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLaunchedPickerInExpandedState:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLocationMetadataRequested:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist writeToParcel(Landroid/os/Parcel;I)V
    .registers 5
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 545
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMimeTypes:Ljava/util/List;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeStringList(Ljava/util/List;)V

    .line 546
    iget-wide v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mAccentColor:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 547
    iget-boolean v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mOrderedSelection:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 548
    iget v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mMaxSelectionLimit:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 549
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mPreSelectedUris:Ljava/util/List;

    invoke-virtual {p1, v0, p2}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 550
    iget v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mThemeNightMode:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 551
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightSearchMediaTextQuery:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 552
    iget-object v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightAlbumId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 553
    iget v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mHighlightType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 554
    iget-boolean v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLaunchedPickerInExpandedState:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 555
    iget-boolean v0, p0, Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;->mLocationMetadataRequested:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 556
    return-void
.end method
