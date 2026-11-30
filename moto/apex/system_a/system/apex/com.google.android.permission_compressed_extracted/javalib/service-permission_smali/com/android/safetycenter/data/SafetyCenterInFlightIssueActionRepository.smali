.class final Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;
.super Ljava/lang/Object;
.source "SafetyCenterInFlightIssueActionRepository.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    .line 55
    iput-object p1, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method actionIsInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Z
    .registers 2

    .line 110
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method clear()V
    .registers 1

    .line 157
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->clear()V

    return-void
.end method

.method clearForUser(I)V
    .registers 4

    .line 163
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_24

    .line 164
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 165
    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v1

    if-ne v1, p1, :cond_21

    .line 166
    iget-object v1, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_21
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_24
    return-void
.end method

.method dump(Ljava/io/PrintWriter;)V
    .registers 9

    .line 144
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    .line 145
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ACTIONS IN FLIGHT ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_1d
    if-ge v1, v0, :cond_65

    .line 147
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    invoke-static {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object v2

    .line 148
    iget-object v3, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    .line 149
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v5, v3

    .line 150
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\t["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "] "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "(duration="

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms)"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 152
    :cond_65
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    return-void
.end method

.method getInFlightActions(Ljava/lang/String;I)Landroid/util/ArraySet;
    .registers 8

    .line 115
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    const/4 v1, 0x0

    .line 116
    :goto_6
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_30

    .line 117
    iget-object v2, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;

    .line 118
    invoke-virtual {v2}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    .line 119
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2d

    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v3

    if-ne v3, p2, :cond_2d

    .line 120
    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    :cond_2d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_30
    return-object v0
.end method

.method getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue$Action;
    .registers 3

    .line 134
    invoke-virtual {p0, p1}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->actionIsInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 139
    :cond_8
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetySourceIssueActionId()Ljava/lang/String;

    move-result-object p0

    .line 138
    invoke-static {p2, p0}, Lcom/android/safetycenter/SafetySourceIssues;->findAction(Landroid/safetycenter/SafetySourceIssue;Ljava/lang/String;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    return-object p0
.end method

.method markSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)V
    .registers 4

    .line 60
    iget-object p0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    .line 61
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    .line 60
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method unmarkSafetyCenterIssueActionInFlight(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;I)Z
    .registers 13

    .line 74
    iget-object v0, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mSafetyCenterIssueActionsInFlight:Landroid/util/ArrayMap;

    .line 75
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    const/4 v1, 0x0

    .line 76
    const-string v2, "SafetyCenterInFlight"

    if-nez v0, :cond_23

    .line 77
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Attempt to unmark unknown in-flight action: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 77
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 84
    :cond_23
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;->getSafetyCenterIssueKey()Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;

    move-result-object v3

    if-nez p2, :cond_2b

    const/4 v4, 0x0

    goto :goto_2f

    .line 85
    :cond_2b
    invoke-virtual {p2}, Landroid/safetycenter/SafetySourceIssue;->getIssueTypeId()Ljava/lang/String;

    move-result-object v4

    .line 86
    :goto_2f
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/time/Duration;->ofMillis(J)Ljava/time/Duration;

    move-result-object v0

    .line 89
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getSafetySourceId()Ljava/lang/String;

    move-result-object v5

    .line 90
    invoke-virtual {v3}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueKey;->getUserId()I

    move-result v3

    iget-object v6, p0, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->mContext:Landroid/content/Context;

    invoke-static {v3, v6}, Lcom/android/safetycenter/UserProfileGroup;->getProfileTypeOfUser(ILandroid/content/Context;)I

    move-result v3

    .line 88
    invoke-static {v5, v3, v4, v0, p3}, Lcom/android/safetycenter/logging/SafetyCenterStatsdLogger;->writeInlineActionSystemEvent(Ljava/lang/String;ILjava/lang/String;Ljava/time/Duration;I)V

    if-eqz p2, :cond_58

    .line 96
    invoke-virtual {p0, p1, p2}, Lcom/android/safetycenter/data/SafetyCenterInFlightIssueActionRepository;->getSafetySourceIssueAction(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;Landroid/safetycenter/SafetySourceIssue;)Landroid/safetycenter/SafetySourceIssue$Action;

    move-result-object p0

    if-nez p0, :cond_56

    goto :goto_58

    :cond_56
    const/4 p0, 0x1

    return p0

    .line 98
    :cond_58
    :goto_58
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Attempt to unmark in-flight action for a non-existent issue or action: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    invoke-static {p1}, Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIds;->toUserFriendlyString(Lcom/android/permission/jarjar/com/android/safetycenter/internaldata/SafetyCenterIssueActionId;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 98
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method
