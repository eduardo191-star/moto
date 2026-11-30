.class public final Landroid/app/AutomaticZenRule$Builder;
.super Ljava/lang/Object;
.source "AutomaticZenRule.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/app/AutomaticZenRule;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAllowManualInvocation:Z

.field private blacklist mConditionId:Landroid/net/Uri;

.field private blacklist mConfigurationActivity:Landroid/content/ComponentName;

.field private blacklist mCreationTime:J

.field private blacklist mDescription:Ljava/lang/String;

.field private blacklist mDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

.field private blacklist mEnabled:Z

.field private blacklist mIconResId:I

.field private blacklist mInterruptionFilter:I

.field private blacklist mName:Ljava/lang/String;

.field private blacklist mOwner:Landroid/content/ComponentName;

.field private blacklist mPkg:Ljava/lang/String;

.field private blacklist mPolicy:Landroid/service/notification/ZenPolicy;

.field private blacklist mType:I


# direct methods
.method public constructor whitelist <init>(Landroid/app/AutomaticZenRule;)V
    .registers 4
    .param p1, "rule"    # Landroid/app/AutomaticZenRule;

    .line 695
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 683
    const/4 v0, 0x2

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mInterruptionFilter:I

    .line 684
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/app/AutomaticZenRule$Builder;->mEnabled:Z

    .line 685
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mConfigurationActivity:Landroid/content/ComponentName;

    .line 686
    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mPolicy:Landroid/service/notification/ZenPolicy;

    .line 687
    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 688
    const/4 v0, -0x1

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mType:I

    .line 696
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mName:Ljava/lang/String;

    .line 697
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getOwner()Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mOwner:Landroid/content/ComponentName;

    .line 698
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getConditionId()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mConditionId:Landroid/net/Uri;

    .line 699
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getInterruptionFilter()I

    move-result v0

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mInterruptionFilter:I

    .line 700
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->isEnabled()Z

    move-result v0

    iput-boolean v0, p0, Landroid/app/AutomaticZenRule$Builder;->mEnabled:Z

    .line 701
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getConfigurationActivity()Landroid/content/ComponentName;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mConfigurationActivity:Landroid/content/ComponentName;

    .line 702
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getZenPolicy()Landroid/service/notification/ZenPolicy;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mPolicy:Landroid/service/notification/ZenPolicy;

    .line 703
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getDeviceEffects()Landroid/service/notification/ZenDeviceEffects;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 704
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getType()I

    move-result v0

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mType:I

    .line 705
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getTriggerDescription()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mDescription:Ljava/lang/String;

    .line 706
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getIconResId()I

    move-result v0

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mIconResId:I

    .line 707
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->isManualInvocationAllowed()Z

    move-result v0

    iput-boolean v0, p0, Landroid/app/AutomaticZenRule$Builder;->mAllowManualInvocation:Z

    .line 708
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getCreationTime()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/app/AutomaticZenRule$Builder;->mCreationTime:J

    .line 709
    invoke-virtual {p1}, Landroid/app/AutomaticZenRule;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mPkg:Ljava/lang/String;

    .line 710
    return-void
.end method

.method public constructor whitelist <init>(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 4
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "conditionId"    # Landroid/net/Uri;

    .line 712
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 683
    const/4 v0, 0x2

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mInterruptionFilter:I

    .line 684
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/app/AutomaticZenRule$Builder;->mEnabled:Z

    .line 685
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mConfigurationActivity:Landroid/content/ComponentName;

    .line 686
    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mPolicy:Landroid/service/notification/ZenPolicy;

    .line 687
    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 688
    const/4 v0, -0x1

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mType:I

    .line 713
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mName:Ljava/lang/String;

    .line 714
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    iput-object v0, p0, Landroid/app/AutomaticZenRule$Builder;->mConditionId:Landroid/net/Uri;

    .line 715
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/app/AutomaticZenRule;
    .registers 10

    .line 865
    new-instance v8, Landroid/app/AutomaticZenRule;

    iget-object v1, p0, Landroid/app/AutomaticZenRule$Builder;->mName:Ljava/lang/String;

    iget-object v2, p0, Landroid/app/AutomaticZenRule$Builder;->mOwner:Landroid/content/ComponentName;

    iget-object v3, p0, Landroid/app/AutomaticZenRule$Builder;->mConfigurationActivity:Landroid/content/ComponentName;

    iget-object v4, p0, Landroid/app/AutomaticZenRule$Builder;->mConditionId:Landroid/net/Uri;

    iget-object v5, p0, Landroid/app/AutomaticZenRule$Builder;->mPolicy:Landroid/service/notification/ZenPolicy;

    iget v6, p0, Landroid/app/AutomaticZenRule$Builder;->mInterruptionFilter:I

    iget-boolean v7, p0, Landroid/app/AutomaticZenRule$Builder;->mEnabled:Z

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Landroid/app/AutomaticZenRule;-><init>(Ljava/lang/String;Landroid/content/ComponentName;Landroid/content/ComponentName;Landroid/net/Uri;Landroid/service/notification/ZenPolicy;IZ)V

    .line 867
    .local v0, "rule":Landroid/app/AutomaticZenRule;
    iget-object v1, p0, Landroid/app/AutomaticZenRule$Builder;->mDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    invoke-static {v0, v1}, Landroid/app/AutomaticZenRule;->-$$Nest$fputmDeviceEffects(Landroid/app/AutomaticZenRule;Landroid/service/notification/ZenDeviceEffects;)V

    .line 868
    iget-wide v1, p0, Landroid/app/AutomaticZenRule$Builder;->mCreationTime:J

    invoke-static {v0, v1, v2}, Landroid/app/AutomaticZenRule;->-$$Nest$fputcreationTime(Landroid/app/AutomaticZenRule;J)V

    .line 869
    iget v1, p0, Landroid/app/AutomaticZenRule$Builder;->mType:I

    invoke-static {v0, v1}, Landroid/app/AutomaticZenRule;->-$$Nest$fputmType(Landroid/app/AutomaticZenRule;I)V

    .line 870
    iget-object v1, p0, Landroid/app/AutomaticZenRule$Builder;->mDescription:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/app/AutomaticZenRule;->-$$Nest$fputmTriggerDescription(Landroid/app/AutomaticZenRule;Ljava/lang/String;)V

    .line 871
    iget v1, p0, Landroid/app/AutomaticZenRule$Builder;->mIconResId:I

    invoke-static {v0, v1}, Landroid/app/AutomaticZenRule;->-$$Nest$fputmIconResId(Landroid/app/AutomaticZenRule;I)V

    .line 872
    iget-boolean v1, p0, Landroid/app/AutomaticZenRule$Builder;->mAllowManualInvocation:Z

    invoke-static {v0, v1}, Landroid/app/AutomaticZenRule;->-$$Nest$fputmAllowManualInvocation(Landroid/app/AutomaticZenRule;Z)V

    .line 873
    iget-object v1, p0, Landroid/app/AutomaticZenRule$Builder;->mPkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/AutomaticZenRule;->setPackageName(Ljava/lang/String;)V

    .line 875
    return-object v0
.end method

.method public whitelist setConditionId(Landroid/net/Uri;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "conditionId"    # Landroid/net/Uri;

    .line 745
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mConditionId:Landroid/net/Uri;

    .line 746
    return-object p0
.end method

.method public whitelist setConfigurationActivity(Landroid/content/ComponentName;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "configurationActivity"    # Landroid/content/ComponentName;

    .line 780
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mConfigurationActivity:Landroid/content/ComponentName;

    .line 781
    return-object p0
.end method

.method public blacklist setCreationTime(J)Landroid/app/AutomaticZenRule$Builder;
    .registers 3
    .param p1, "creationTime"    # J

    .line 851
    iput-wide p1, p0, Landroid/app/AutomaticZenRule$Builder;->mCreationTime:J

    .line 852
    return-object p0
.end method

.method public whitelist setDeviceEffects(Landroid/service/notification/ZenDeviceEffects;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "deviceEffects"    # Landroid/service/notification/ZenDeviceEffects;

    .line 805
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mDeviceEffects:Landroid/service/notification/ZenDeviceEffects;

    .line 806
    return-object p0
.end method

.method public whitelist setEnabled(Z)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "enabled"    # Z

    .line 762
    iput-boolean p1, p0, Landroid/app/AutomaticZenRule$Builder;->mEnabled:Z

    .line 763
    return-object p0
.end method

.method public whitelist setIconResId(I)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "iconResId"    # I

    .line 833
    iput p1, p0, Landroid/app/AutomaticZenRule$Builder;->mIconResId:I

    .line 834
    return-object p0
.end method

.method public whitelist setInterruptionFilter(I)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "interruptionFilter"    # I

    .line 754
    iput p1, p0, Landroid/app/AutomaticZenRule$Builder;->mInterruptionFilter:I

    .line 755
    return-object p0
.end method

.method public whitelist setManualInvocationAllowed(Z)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "allowManualInvocation"    # Z

    .line 842
    iput-boolean p1, p0, Landroid/app/AutomaticZenRule$Builder;->mAllowManualInvocation:Z

    .line 843
    return-object p0
.end method

.method public whitelist setName(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "name"    # Ljava/lang/String;

    .line 721
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mName:Ljava/lang/String;

    .line 722
    return-object p0
.end method

.method public whitelist setOwner(Landroid/content/ComponentName;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "owner"    # Landroid/content/ComponentName;

    .line 737
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mOwner:Landroid/content/ComponentName;

    .line 738
    return-object p0
.end method

.method public blacklist setPackage(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "pkg"    # Ljava/lang/String;

    .line 860
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mPkg:Ljava/lang/String;

    .line 861
    return-object p0
.end method

.method public whitelist setTriggerDescription(Ljava/lang/String;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "description"    # Ljava/lang/String;

    .line 825
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mDescription:Ljava/lang/String;

    .line 826
    return-object p0
.end method

.method public whitelist setType(I)Landroid/app/AutomaticZenRule$Builder;
    .registers 3
    .param p1, "type"    # I

    .line 813
    invoke-static {p1}, Landroid/app/AutomaticZenRule;->-$$Nest$smcheckValidType(I)I

    move-result v0

    iput v0, p0, Landroid/app/AutomaticZenRule$Builder;->mType:I

    .line 814
    return-object p0
.end method

.method public whitelist setZenPolicy(Landroid/service/notification/ZenPolicy;)Landroid/app/AutomaticZenRule$Builder;
    .registers 2
    .param p1, "policy"    # Landroid/service/notification/ZenPolicy;

    .line 791
    iput-object p1, p0, Landroid/app/AutomaticZenRule$Builder;->mPolicy:Landroid/service/notification/ZenPolicy;

    .line 792
    return-object p0
.end method
