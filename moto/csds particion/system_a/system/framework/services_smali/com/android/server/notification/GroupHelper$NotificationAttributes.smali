.class public Lcom/android/server/notification/GroupHelper$NotificationAttributes;
.super Ljava/lang/Object;
.source "GroupHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/notification/GroupHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "NotificationAttributes"
.end annotation


# instance fields
.field public final flags:I

.field public final icon:Landroid/graphics/drawable/Icon;

.field public final iconColor:I

.field public final visibility:I


# direct methods
.method public constructor <init>(ILandroid/graphics/drawable/Icon;II)V
    .registers 5
    .param p1, "flags"    # I
    .param p2, "icon"    # Landroid/graphics/drawable/Icon;
    .param p3, "iconColor"    # I
    .param p4, "visibility"    # I

    .line 397
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 398
    iput p1, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->flags:I

    .line 399
    iput-object p2, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->icon:Landroid/graphics/drawable/Icon;

    .line 400
    iput p3, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->iconColor:I

    .line 401
    iput p4, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->visibility:I

    .line 402
    return-void
.end method

.method public constructor <init>(Lcom/android/server/notification/GroupHelper$NotificationAttributes;)V
    .registers 3
    .param p1, "attr"    # Lcom/android/server/notification/GroupHelper$NotificationAttributes;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 404
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 405
    iget v0, p1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->flags:I

    iput v0, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->flags:I

    .line 406
    iget-object v0, p1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->icon:Landroid/graphics/drawable/Icon;

    iput-object v0, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->icon:Landroid/graphics/drawable/Icon;

    .line 407
    iget v0, p1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->iconColor:I

    iput v0, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->iconColor:I

    .line 408
    iget v0, p1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->visibility:I

    iput v0, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->visibility:I

    .line 409
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "o"    # Ljava/lang/Object;

    .line 413
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 414
    return v0

    .line 416
    :cond_4
    instance-of v1, p1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;

    const/4 v2, 0x0

    if-eqz v1, :cond_2b

    move-object v1, p1

    check-cast v1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;

    .line 419
    .local v1, "that":Lcom/android/server/notification/GroupHelper$NotificationAttributes;
    iget v3, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->flags:I

    iget v4, v1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->flags:I

    if-ne v3, v4, :cond_29

    iget v3, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->iconColor:I

    iget v4, v1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->iconColor:I

    if-ne v3, v4, :cond_29

    iget-object v3, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->icon:Landroid/graphics/drawable/Icon;

    iget-object v4, v1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->icon:Landroid/graphics/drawable/Icon;

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Icon;->sameAs(Landroid/graphics/drawable/Icon;)Z

    move-result v3

    if-eqz v3, :cond_29

    iget v3, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->visibility:I

    iget v4, v1, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->visibility:I

    if-ne v3, v4, :cond_29

    goto :goto_2a

    :cond_29
    move v0, v2

    :goto_2a
    return v0

    .line 417
    .end local v1    # "that":Lcom/android/server/notification/GroupHelper$NotificationAttributes;
    :cond_2b
    return v2
.end method

.method public hashCode()I
    .registers 5

    .line 425
    iget v0, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->flags:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget v1, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->iconColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->icon:Landroid/graphics/drawable/Icon;

    iget v3, p0, Lcom/android/server/notification/GroupHelper$NotificationAttributes;->visibility:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method
