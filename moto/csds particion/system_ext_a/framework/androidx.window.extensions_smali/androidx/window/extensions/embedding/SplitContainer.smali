.class Landroidx/window/extensions/embedding/SplitContainer;
.super Ljava/lang/Object;
.source "SplitContainer.java"


# instance fields
.field private mCurrentSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

.field private final mIsPrimaryContainerMutable:Z

.field private mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

.field private final mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

.field private final mSplitRule:Landroidx/window/extensions/embedding/SplitRule;

.field private final mToken:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 13
    .param p1, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p2, "primaryActivity"    # Landroid/app/Activity;
    .param p3, "secondaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p4, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p5, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 63
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Landroidx/window/extensions/embedding/SplitContainer;-><init>(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Z)V

    .line 65
    return-void
.end method

.method constructor <init>(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Z)V
    .registers 9
    .param p1, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p2, "primaryActivity"    # Landroid/app/Activity;
    .param p3, "secondaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p4, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p5, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p6, "isPrimaryContainerMutable"    # Z

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 73
    iput-object p3, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 74
    iput-object p4, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSplitRule:Landroidx/window/extensions/embedding/SplitRule;

    .line 75
    invoke-virtual {p4}, Landroidx/window/extensions/embedding/SplitRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 76
    iput-object p5, p0, Landroidx/window/extensions/embedding/SplitContainer;->mCurrentSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 77
    new-instance v0, Landroid/os/Binder;

    const-string v1, "SplitContainer"

    invoke-direct {v0, v1}, Landroid/os/Binder;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mToken:Landroid/os/IBinder;

    .line 78
    iput-boolean p6, p0, Landroidx/window/extensions/embedding/SplitContainer;->mIsPrimaryContainerMutable:Z

    .line 80
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishPrimaryWithSecondary(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v0

    if-eqz v0, :cond_44

    .line 81
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getRunningActivityCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3f

    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 82
    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasActivity(Landroid/os/IBinder;)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 83
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addContainerToFinishOnExit(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    goto :goto_44

    .line 88
    :cond_3f
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addActivityToFinishOnExit(Landroid/app/Activity;)V

    .line 91
    :cond_44
    :goto_44
    invoke-static {p4}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishSecondaryWithPrimary(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v0

    if-eqz v0, :cond_51

    .line 92
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addContainerToFinishOnExit(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 94
    :cond_51
    return-void
.end method

.method static getFinishPrimaryWithSecondaryBehavior(Landroidx/window/extensions/embedding/SplitRule;)I
    .registers 2
    .param p0, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 233
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    if-eqz v0, :cond_c

    .line 234
    move-object v0, p0

    check-cast v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getFinishPrimaryWithSecondary()I

    move-result v0

    return v0

    .line 236
    :cond_c
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;

    if-eqz v0, :cond_18

    .line 237
    move-object v0, p0

    check-cast v0, Landroidx/window/extensions/embedding/SplitPairRule;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishPrimaryWithSecondary()I

    move-result v0

    return v0

    .line 239
    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method static getFinishSecondaryWithPrimaryBehavior(Landroidx/window/extensions/embedding/SplitRule;)I
    .registers 2
    .param p0, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 243
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    if-eqz v0, :cond_6

    .line 244
    const/4 v0, 0x1

    return v0

    .line 246
    :cond_6
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;

    if-eqz v0, :cond_12

    .line 247
    move-object v0, p0

    check-cast v0, Landroidx/window/extensions/embedding/SplitPairRule;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishSecondaryWithPrimary()I

    move-result v0

    return v0

    .line 249
    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method static isStickyPlaceholderRule(Landroidx/window/extensions/embedding/SplitRule;)Z
    .registers 2
    .param p0, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 253
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    if-nez v0, :cond_6

    .line 254
    const/4 v0, 0x0

    return v0

    .line 256
    :cond_6
    move-object v0, p0

    check-cast v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->isSticky()Z

    move-result v0

    return v0
.end method

.method static shouldFinishAssociatedContainerWhenAdjacent(I)Z
    .registers 3
    .param p0, "finishBehavior"    # I

    .line 228
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v1, 0x2

    if-ne p0, v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :cond_8
    :goto_8
    return v0
.end method

.method static shouldFinishAssociatedContainerWhenStacked(I)Z
    .registers 2
    .param p0, "finishBehavior"    # I

    .line 224
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method static shouldFinishPrimaryWithSecondary(Landroidx/window/extensions/embedding/SplitRule;)Z
    .registers 5
    .param p0, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 208
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    .line 209
    .local v0, "isPlaceholderContainer":Z
    instance-of v1, p0, Landroidx/window/extensions/embedding/SplitPairRule;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_13

    move-object v1, p0

    check-cast v1, Landroidx/window/extensions/embedding/SplitPairRule;

    .line 210
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishPrimaryWithSecondary()I

    move-result v1

    if-eqz v1, :cond_13

    move v1, v2

    goto :goto_14

    :cond_13
    move v1, v3

    .line 212
    .local v1, "shouldFinishPrimaryWithSecondary":Z
    :goto_14
    if-nez v1, :cond_1a

    if-eqz v0, :cond_19

    goto :goto_1a

    :cond_19
    move v2, v3

    :cond_1a
    :goto_1a
    return v2
.end method

.method static shouldFinishSecondaryWithPrimary(Landroidx/window/extensions/embedding/SplitRule;)Z
    .registers 5
    .param p0, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 216
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    .line 217
    .local v0, "isPlaceholderContainer":Z
    instance-of v1, p0, Landroidx/window/extensions/embedding/SplitPairRule;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_13

    move-object v1, p0

    check-cast v1, Landroidx/window/extensions/embedding/SplitPairRule;

    .line 218
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishSecondaryWithPrimary()I

    move-result v1

    if-eqz v1, :cond_13

    move v1, v2

    goto :goto_14

    :cond_13
    move v1, v3

    .line 220
    .local v1, "shouldFinishSecondaryWithPrimary":Z
    :goto_14
    if-nez v1, :cond_1a

    if-eqz v0, :cond_19

    goto :goto_1a

    :cond_19
    move v2, v3

    :cond_1a
    :goto_1a
    return v2
.end method


# virtual methods
.method getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 2

    .line 136
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mCurrentSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v0
.end method

.method getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;
    .registers 2

    .line 148
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    return-object v0
.end method

.method getMinDimensionsPair()Landroid/util/Pair;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Landroid/util/Size;",
            "Landroid/util/Size;",
            ">;"
        }
    .end annotation

    .line 182
    new-instance v0, Landroid/util/Pair;

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getMinDimensions()Landroid/util/Size;

    move-result-object v1

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 183
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getMinDimensions()Landroid/util/Size;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 182
    return-object v0
.end method

.method getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 2

    .line 105
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    return-object v0
.end method

.method getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 2

    .line 110
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    return-object v0
.end method

.method getSplitRule()Landroidx/window/extensions/embedding/SplitRule;
    .registers 2

    .line 115
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSplitRule:Landroidx/window/extensions/embedding/SplitRule;

    return-object v0
.end method

.method getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;
    .registers 2

    .line 176
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    return-object v0
.end method

.method getToken()Landroid/os/IBinder;
    .registers 2

    .line 153
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mToken:Landroid/os/IBinder;

    return-object v0
.end method

.method isPlaceholderContainer()Z
    .registers 2

    .line 187
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSplitRule:Landroidx/window/extensions/embedding/SplitRule;

    instance-of v0, v0, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    return v0
.end method

.method setPrimaryContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 4
    .param p1, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 97
    iget-boolean v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mIsPrimaryContainerMutable:Z

    if-eqz v0, :cond_7

    .line 100
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 101
    return-void

    .line 98
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Cannot update primary TaskFragmentContainer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method toSplitInfoIfStable()Landroidx/window/extensions/embedding/SplitInfo;
    .registers 6

    .line 198
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->toActivityStackIfStable()Landroidx/window/extensions/embedding/ActivityStack;

    move-result-object v0

    .line 199
    .local v0, "primaryActivityStack":Landroidx/window/extensions/embedding/ActivityStack;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->toActivityStackIfStable()Landroidx/window/extensions/embedding/ActivityStack;

    move-result-object v1

    .line 200
    .local v1, "secondaryActivityStack":Landroidx/window/extensions/embedding/ActivityStack;
    if-eqz v0, :cond_1f

    if-nez v1, :cond_11

    goto :goto_1f

    .line 203
    :cond_11
    new-instance v2, Landroidx/window/extensions/embedding/SplitInfo;

    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitContainer;->mCurrentSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitContainer;->mToken:Landroid/os/IBinder;

    .line 204
    invoke-static {v4}, Landroidx/window/extensions/embedding/SplitInfo$Token;->createFromBinder(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/SplitInfo$Token;

    move-result-object v4

    invoke-direct {v2, v0, v1, v3, v4}, Landroidx/window/extensions/embedding/SplitInfo;-><init>(Landroidx/window/extensions/embedding/ActivityStack;Landroidx/window/extensions/embedding/ActivityStack;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitInfo$Token;)V

    .line 203
    return-object v2

    .line 201
    :cond_1f
    :goto_1f
    const/4 v2, 0x0

    return-object v2
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SplitContainer{ primaryContainer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mPrimaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secondaryContainer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSecondaryContainer:Landroidx/window/extensions/embedding/TaskFragmentContainer;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", splitRule="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mSplitRule:Landroidx/window/extensions/embedding/SplitRule;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currentSplitAttributes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mCurrentSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", defaultSplitAttributes"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method updateCurrentSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 2
    .param p1, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 163
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mCurrentSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 164
    return-void
.end method

.method updateDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 2
    .param p1, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 171
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitContainer;->mDefaultSplitAttributes:Landroidx/window/extensions/embedding/SplitAttributes;

    .line 172
    return-void
.end method
