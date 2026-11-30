.class public abstract Lcom/android/safetycenter/SafetySourceIssues;
.super Ljava/lang/Object;
.source "SafetySourceIssues.java"


# direct methods
.method public static findAction(Landroid/safetycenter/SafetySourceIssue;Ljava/lang/String;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 3

    .line 45
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getCustomNotification()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 46
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getCustomNotification()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object v0

    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue$Notification;->getActions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/safetycenter/SafetySourceIssues;->findAction(Ljava/util/List;Ljava/lang/String;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object v0

    goto :goto_1a

    :cond_19
    const/4 v0, 0x0

    :goto_1a
    if-nez v0, :cond_25

    .line 49
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getActions()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/safetycenter/SafetySourceIssues;->findAction(Ljava/util/List;Ljava/lang/String;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    return-object p0

    :cond_25
    return-object v0
.end method

.method private static findAction(Ljava/util/List;Ljava/lang/String;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 5

    const/4 v0, 0x0

    .line 57
    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 58
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/safetycenter/SafetySourceIssue$Action;

    .line 59
    invoke-virtual {v1}, Landroid/safetycenter/SafetySourceIssue$Action;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    return-object v1

    :cond_18
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static isPrimaryAction(Landroid/safetycenter/SafetySourceIssue;Ljava/lang/String;)Z
    .registers 5

    .line 75
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1e

    .line 76
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getCustomNotification()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 77
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getCustomNotification()Landroid/safetycenter/SafetySourceIssue$Notification;

    move-result-object v0

    invoke-virtual {v0}, Landroid/safetycenter/SafetySourceIssue$Notification;->getActions()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/android/safetycenter/SafetySourceIssues;->matchesFirst(Ljava/util/List;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    move v0, v2

    goto :goto_1f

    :cond_1e
    move v0, v1

    .line 78
    :goto_1f
    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue;->getActions()Ljava/util/List;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/android/safetycenter/SafetySourceIssues;->matchesFirst(Ljava/util/List;Ljava/lang/String;)Z

    move-result p0

    if-nez v0, :cond_2d

    if-eqz p0, :cond_2c

    goto :goto_2d

    :cond_2c
    return v1

    :cond_2d
    :goto_2d
    return v2
.end method

.method private static matchesFirst(Ljava/util/List;Ljava/lang/String;)Z
    .registers 4

    .line 83
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_19

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/safetycenter/SafetySourceIssue$Action;

    invoke-virtual {p0}, Landroid/safetycenter/SafetySourceIssue$Action;->getId()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_19

    const/4 p0, 0x1

    return p0

    :cond_19
    return v1
.end method
