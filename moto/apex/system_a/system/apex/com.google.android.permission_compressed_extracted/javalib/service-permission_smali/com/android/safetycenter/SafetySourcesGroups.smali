.class abstract Lcom/android/safetycenter/SafetySourcesGroups;
.super Ljava/lang/Object;
.source "SafetySourcesGroups.java"


# direct methods
.method static copyToBuilderWithoutSources(Landroid/safetycenter/config/SafetySourcesGroup;)Landroid/safetycenter/config/SafetySourcesGroup$Builder;
    .registers 3

    .line 31
    new-instance v0, Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    invoke-direct {v0}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;-><init>()V

    .line 33
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySourcesGroup;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setId(Ljava/lang/String;)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    move-result-object v0

    .line 34
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySourcesGroup;->getTitleResId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setTitleResId(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    move-result-object v0

    .line 35
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySourcesGroup;->getSummaryResId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setSummaryResId(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    move-result-object v0

    .line 36
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySourcesGroup;->getStatelessIconType()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setStatelessIconType(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    move-result-object v0

    .line 37
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v1

    if-eqz v1, :cond_32

    .line 38
    invoke-virtual {p0}, Landroid/safetycenter/config/SafetySourcesGroup;->getType()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setType(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    :cond_32
    return-object v0
.end method
