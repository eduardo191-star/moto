.class public abstract Lcom/android/safetycenter/data/SafetyEventFix;
.super Ljava/lang/Object;
.source "SafetyEventFix.java"


# direct methods
.method private static getSourceIssueIds(Landroid/safetycenter/SafetySourceData;)Landroid/util/ArraySet;
    .registers 4

    .line 104
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceData;->getIssues()Ljava/util/List;

    move-result-object p0

    .line 105
    new-instance v0, Landroid/util/ArraySet;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(I)V

    const/4 v1, 0x0

    .line 106
    :goto_e
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 107
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/safetycenter/SafetySourceIssue;

    invoke-virtual {v2}, Landroid/safetycenter/SafetySourceIssue;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_24
    return-object v0
.end method

.method public static maybeOverrideSafetyEvent(Lcom/android/safetycenter/data/SafetyCenterDataManager;Ljava/lang/String;Landroid/safetycenter/SafetySourceData;Landroid/safetycenter/SafetyEvent;I)Landroid/safetycenter/SafetyEvent;
    .registers 7

    if-eqz p2, :cond_83

    .line 63
    invoke-virtual {p3}, Landroid/safetycenter/SafetyEvent;->getType()I

    move-result v0

    const/16 v1, 0x64

    if-eq v0, v1, :cond_c

    goto/16 :goto_83

    .line 68
    :cond_c
    invoke-virtual {p0, p1, p4}, Lcom/android/safetycenter/data/SafetyCenterDataManager;->getInFlightActions(Ljava/lang/String;I)Landroid/util/ArraySet;

    move-result-object p0

    .line 70
    invoke-virtual {p0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_17

    goto :goto_43

    .line 76
    :cond_17
    invoke-static {p2}, Lcom/android/safetycenter/data/SafetyEventFix;->getSourceIssueIds(Landroid/safetycenter/SafetySourceData;)Landroid/util/ArraySet;

    move-result-object p1

    .line 77
    invoke-virtual {p0}, Landroid/util/ArraySet;->size()I

    move-result p2

    const/4 p4, 0x1

    sub-int/2addr p2, p4

    :goto_21
    if-ltz p2, :cond_3d

    .line 80
    invoke-virtual {p0, p2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 81
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v0

    .line 82
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v0

    .line 83
    invoke-virtual {p1, v0}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 84
    invoke-virtual {p0, p2}, Landroid/util/ArraySet;->removeAt(I)Ljava/lang/Object;

    :cond_3a
    add-int/lit8 p2, p2, -0x1

    goto :goto_21

    .line 88
    :cond_3d
    invoke-virtual {p0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_44

    :goto_43
    return-object p3

    .line 92
    :cond_44
    invoke-virtual {p0}, Landroid/util/ArraySet;->size()I

    move-result p1

    const-string p2, "SafetyEventFix"

    if-le p1, p4, :cond_5e

    .line 93
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Multiple actions resolved, not overriding "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p3

    :cond_5e
    const/4 p1, 0x0

    .line 97
    invoke-virtual {p0, p1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 98
    invoke-static {p0}, Lcom/android/safetycenter/data/SafetyEventFix;->newActionSucceededEvent(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/safetycenter/SafetyEvent;

    move-result-object p0

    .line 99
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "Replacing incoming "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " with "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0

    :cond_83
    :goto_83
    return-object p3
.end method

.method private static newActionSucceededEvent(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Landroid/safetycenter/SafetyEvent;
    .registers 3

    .line 113
    new-instance v0, Landroid/safetycenter/SafetyEvent$Builder;

    const/16 v1, 0x12c

    invoke-direct {v0, v1}, Landroid/safetycenter/SafetyEvent$Builder;-><init>(I)V

    .line 114
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceIssueId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/safetycenter/SafetyEvent$Builder;->setSafetySourceIssueId(Ljava/lang/String;)Landroid/safetycenter/SafetyEvent$Builder;

    move-result-object v0

    .line 115
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetySourceIssueActionId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/safetycenter/SafetyEvent$Builder;->setSafetySourceIssueActionId(Ljava/lang/String;)Landroid/safetycenter/SafetyEvent$Builder;

    move-result-object p0

    .line 116
    invoke-virtual {p0}, Landroid/safetycenter/SafetyEvent$Builder;->build()Landroid/safetycenter/SafetyEvent;

    move-result-object p0

    return-object p0
.end method
