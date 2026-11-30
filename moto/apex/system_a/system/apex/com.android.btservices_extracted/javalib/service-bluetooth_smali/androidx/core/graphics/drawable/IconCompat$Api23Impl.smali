.class Landroidx/core/graphics/drawable/IconCompat$Api23Impl;
.super Ljava/lang/Object;
.source "IconCompat.java"


# annotations
.annotation build Lcom/android/bluetooth/x/androidx/annotation/RequiresApi;
    value = 0x17
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/core/graphics/drawable/IconCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Api23Impl"
.end annotation


# direct methods
.method static getResId(Ljava/lang/Object;)I
    .registers 1
    .param p0    # Ljava/lang/Object;
        .annotation build Lcom/android/bluetooth/x/androidx/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/bluetooth/x/androidx/annotation/DrawableRes;
    .end annotation

    .annotation build Lcom/android/bluetooth/x/androidx/annotation/IdRes;
    .end annotation

    .line 1215
    invoke-static {p0}, Landroidx/core/graphics/drawable/IconCompat$Api28Impl;->getResId(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method
