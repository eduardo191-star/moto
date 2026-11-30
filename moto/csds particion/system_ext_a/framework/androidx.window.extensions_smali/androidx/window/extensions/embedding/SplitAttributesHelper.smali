.class Landroidx/window/extensions/embedding/SplitAttributesHelper;
.super Ljava/lang/Object;
.source "SplitAttributesHelper.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isDraggableExpandType(Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 4
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 54
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getDividerAttributes()Landroidx/window/extensions/embedding/DividerAttributes;

    move-result-object v0

    .line 55
    .local v0, "dividerAttributes":Landroidx/window/extensions/embedding/DividerAttributes;
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getSplitType()Landroidx/window/extensions/embedding/SplitAttributes$SplitType;

    move-result-object v1

    instance-of v1, v1, Landroidx/window/extensions/embedding/SplitAttributes$SplitType$ExpandContainersSplitType;

    if-eqz v1, :cond_17

    if-eqz v0, :cond_17

    .line 57
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/DividerAttributes;->getDividerType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_17

    const/4 v1, 0x1

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    .line 55
    :goto_18
    return v1
.end method

.method static isReversedLayout(Landroidx/window/extensions/embedding/SplitAttributes;Landroid/content/res/Configuration;)Z
    .registers 5
    .param p0, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p1, "configuration"    # Landroid/content/res/Configuration;

    .line 33
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_30

    .line 43
    :pswitch_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid layout direction:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 44
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitAttributes;->getLayoutDirection()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 41
    :pswitch_26
    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v0

    if-ne v0, v2, :cond_2d

    move v1, v2

    :cond_2d
    return v1

    .line 39
    :pswitch_2e
    return v2

    .line 36
    :pswitch_2f
    return v1

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_2f
        :pswitch_2e
        :pswitch_9
        :pswitch_26
        :pswitch_2f
        :pswitch_2e
    .end packed-switch
.end method
