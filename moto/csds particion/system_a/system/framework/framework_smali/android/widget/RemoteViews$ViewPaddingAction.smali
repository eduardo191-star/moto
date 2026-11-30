.class Landroid/widget/RemoteViews$ViewPaddingAction;
.super Landroid/widget/RemoteViews$Action;
.source "RemoteViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/widget/RemoteViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ViewPaddingAction"
.end annotation


# instance fields
.field blacklist mBottom:I

.field blacklist mLeft:I

.field blacklist mRight:I

.field blacklist mTop:I


# direct methods
.method public constructor blacklist <init>(IIIII)V
    .registers 7
    .param p1, "viewId"    # I
    .param p2, "left"    # I
    .param p3, "top"    # I
    .param p4, "right"    # I
    .param p5, "bottom"    # I

    .line 3422
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/widget/RemoteViews$Action;-><init>(Landroid/widget/RemoteViews$Action-IA;)V

    .line 3423
    iput p1, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mViewId:I

    .line 3424
    iput p2, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mLeft:I

    .line 3425
    iput p3, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mTop:I

    .line 3426
    iput p4, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mRight:I

    .line 3427
    iput p5, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mBottom:I

    .line 3428
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/Parcel;)V
    .registers 3
    .param p1, "parcel"    # Landroid/os/Parcel;

    .line 3430
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Landroid/widget/RemoteViews$Action;-><init>(Landroid/widget/RemoteViews$Action-IA;)V

    .line 3431
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mViewId:I

    .line 3432
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mLeft:I

    .line 3433
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mTop:I

    .line 3434
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mRight:I

    .line 3435
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mBottom:I

    .line 3436
    return-void
.end method


# virtual methods
.method public blacklist apply(Landroid/view/View;Landroid/view/ViewGroup;Landroid/widget/RemoteViews$ActionApplyParams;)V
    .registers 9
    .param p1, "root"    # Landroid/view/View;
    .param p2, "rootParent"    # Landroid/view/ViewGroup;
    .param p3, "params"    # Landroid/widget/RemoteViews$ActionApplyParams;

    .line 3448
    iget v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mViewId:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3449
    .local v0, "target":Landroid/view/View;
    if-nez v0, :cond_9

    return-void

    .line 3450
    :cond_9
    iget v1, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mLeft:I

    iget v2, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mTop:I

    iget v3, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mRight:I

    iget v4, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mBottom:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 3451
    return-void
.end method

.method public greylist-max-o getActionTag()I
    .registers 2

    .line 3455
    const/16 v0, 0xe

    return v0
.end method

.method public blacklist writeToParcel(Landroid/os/Parcel;I)V
    .registers 4
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 3439
    iget v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mViewId:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3440
    iget v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mLeft:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3441
    iget v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mTop:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3442
    iget v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mRight:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3443
    iget v0, p0, Landroid/widget/RemoteViews$ViewPaddingAction;->mBottom:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3444
    return-void
.end method
