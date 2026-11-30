.class Landroid/widget/RemoteViews$SetDrawableTint;
.super Landroid/widget/RemoteViews$Action;
.source "RemoteViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/RemoteViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SetDrawableTint"
.end annotation


# instance fields
.field blacklist mColorFilter:I

.field blacklist mFilterMode:Landroid/graphics/PorterDuff$Mode;

.field blacklist mTargetBackground:Z


# direct methods
.method constructor blacklist <init>(IZILandroid/graphics/PorterDuff$Mode;)V
    .registers 6
    .param p1, "id"    # I
    .param p2, "targetBackground"    # Z
    .param p3, "colorFilter"    # I
    .param p4, "mode"    # Landroid/graphics/PorterDuff$Mode;

    .line 1870
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/widget/RemoteViews$Action;-><init>(Landroid/widget/RemoteViews$Action-IA;)V

    .line 1871
    iput p1, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mViewId:I

    .line 1872
    iput-boolean p2, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mTargetBackground:Z

    .line 1873
    iput p3, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mColorFilter:I

    .line 1874
    iput-object p4, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mFilterMode:Landroid/graphics/PorterDuff$Mode;

    .line 1875
    return-void
.end method

.method constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 1877
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/widget/RemoteViews$Action;-><init>(Landroid/widget/RemoteViews$Action-IA;)V

    .line 1878
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mViewId:I

    .line 1879
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iput-boolean v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mTargetBackground:Z

    .line 1880
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mColorFilter:I

    .line 1881
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/PorterDuff;->intToMode(I)Landroid/graphics/PorterDuff$Mode;

    move-result-object v0

    iput-object v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mFilterMode:Landroid/graphics/PorterDuff$Mode;

    .line 1882
    return-void
.end method


# virtual methods
.method public blacklist apply(Landroid/view/View;Landroid/view/ViewGroup;Landroid/widget/RemoteViews$ActionApplyParams;)V
    .registers 9
    .param p1, "root"    # Landroid/view/View;
    .param p2, "rootParent"    # Landroid/view/ViewGroup;
    .param p3, "params"    # Landroid/widget/RemoteViews$ActionApplyParams;

    .line 1893
    iget v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mViewId:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1894
    .local v0, "target":Landroid/view/View;
    if-nez v0, :cond_9

    return-void

    .line 1897
    :cond_9
    const/4 v1, 0x0

    .line 1898
    .local v1, "targetDrawable":Landroid/graphics/drawable/Drawable;
    iget-boolean v2, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mTargetBackground:Z

    if-eqz v2, :cond_13

    .line 1899
    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_1e

    .line 1900
    :cond_13
    instance-of v2, v0, Landroid/widget/ImageView;

    if-eqz v2, :cond_1e

    .line 1901
    move-object v2, v0

    check-cast v2, Landroid/widget/ImageView;

    .line 1902
    .local v2, "imageView":Landroid/widget/ImageView;
    invoke-virtual {v2}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 1905
    .end local v2    # "imageView":Landroid/widget/ImageView;
    :cond_1e
    :goto_1e
    if-eqz v1, :cond_2b

    .line 1906
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    iget v3, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mColorFilter:I

    iget-object v4, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mFilterMode:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 1908
    :cond_2b
    return-void
.end method

.method public greylist-max-o getActionTag()I
    .registers 2

    .line 1912
    const/4 v0, 0x3

    return v0
.end method

.method public blacklist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 1885
    iget v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mViewId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1886
    iget-boolean v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mTargetBackground:Z

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1887
    iget v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mColorFilter:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1888
    iget-object v0, p0, Landroid/widget/RemoteViews$SetDrawableTint;->mFilterMode:Landroid/graphics/PorterDuff$Mode;

    invoke-static {v0}, Landroid/graphics/PorterDuff;->modeToInt(Landroid/graphics/PorterDuff$Mode;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 1889
    return-void
.end method
