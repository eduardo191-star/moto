.class public final Landroid/service/notification/SystemZenRules;
.super Ljava/lang/Object;
.source "SystemZenRules.java"


# static fields
.field public static final blacklist PACKAGE_ANDROID:Ljava/lang/String; = "android"

.field private static final blacklist TAG:Ljava/lang/String; = "SystemZenRules"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 266
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist getDaysOfWeekForLocale(Ljava/util/Calendar;)[I
    .registers 6
    .param p0, "c"    # Ljava/util/Calendar;

    .line 238
    const/4 v0, 0x7

    new-array v1, v0, [I

    .line 239
    .local v1, "daysOfWeek":[I
    invoke-virtual {p0}, Ljava/util/Calendar;->getFirstDayOfWeek()I

    move-result v2

    .line 240
    .local v2, "currentDay":I
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_8
    array-length v4, v1

    if-ge v3, v4, :cond_15

    .line 241
    if-le v2, v0, :cond_e

    const/4 v2, 0x1

    .line 242
    :cond_e
    aput v2, v1, v3

    .line 243
    add-int/lit8 v2, v2, 0x1

    .line 240
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 245
    .end local v3    # "i":I
    :cond_15
    return-object v1
.end method

.method private static blacklist getLocale(Landroid/content/Context;)Ljava/util/Locale;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 249
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getShortDaysSummary(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ScheduleInfo;)Ljava/lang/String;
    .registers 15
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "schedule"    # Landroid/service/notification/ZenModeConfig$ScheduleInfo;

    .line 148
    iget-object v0, p1, Landroid/service/notification/ZenModeConfig$ScheduleInfo;->days:[I

    .line 149
    .local v0, "days":[I
    if-eqz v0, :cond_b6

    array-length v1, v0

    if-lez v1, :cond_b6

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 151
    .local v1, "sb":Ljava/lang/StringBuilder;
    invoke-static {p0}, Landroid/service/notification/SystemZenRules;->getLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v2

    .line 152
    .local v2, "cStart":Ljava/util/Calendar;
    invoke-static {p0}, Landroid/service/notification/SystemZenRules;->getLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v3

    .line 153
    .local v3, "cEnd":Ljava/util/Calendar;
    invoke-static {v2}, Landroid/service/notification/SystemZenRules;->getDaysOfWeekForLocale(Ljava/util/Calendar;)[I

    move-result-object v4

    .line 157
    .local v4, "daysOfWeek":[I
    const/high16 v5, -0x80000000

    .line 158
    .local v5, "startDay":I
    const/high16 v6, -0x80000000

    .line 159
    .local v6, "lastSeenDay":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_25
    array-length v8, v4

    if-ge v7, v8, :cond_ab

    .line 160
    aget v8, v4, v7

    .line 166
    .local v8, "day":I
    add-int/lit8 v9, v6, 0x1

    const/4 v10, 0x1

    if-ne v7, v9, :cond_31

    move v9, v10

    goto :goto_32

    :cond_31
    const/4 v9, 0x0

    .line 167
    .local v9, "output":Z
    :goto_32
    const/4 v11, 0x0

    .local v11, "j":I
    :goto_33
    array-length v12, v0

    if-ge v11, v12, :cond_4c

    .line 168
    aget v12, v0, v11

    if-ne v8, v12, :cond_49

    .line 170
    add-int/lit8 v12, v6, 0x1

    if-ne v7, v12, :cond_41

    .line 173
    move v6, v7

    .line 174
    const/4 v9, 0x0

    goto :goto_43

    .line 178
    :cond_41
    move v5, v7

    .line 179
    move v6, v7

    .line 185
    :goto_43
    array-length v12, v4

    sub-int/2addr v12, v10

    if-ne v7, v12, :cond_4c

    .line 186
    const/4 v9, 0x1

    goto :goto_4c

    .line 167
    :cond_49
    add-int/lit8 v11, v11, 0x1

    goto :goto_33

    .line 195
    .end local v11    # "j":I
    :cond_4c
    :goto_4c
    if-eqz v9, :cond_a7

    .line 198
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_5f

    .line 199
    nop

    .line 200
    const v10, 0x1040a92

    invoke-virtual {p0, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    .line 199
    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 203
    :cond_5f
    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v11, "EEE"

    invoke-static {p0}, Landroid/service/notification/SystemZenRules;->getLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v12

    invoke-direct {v10, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 204
    .local v10, "dayFormat":Ljava/text/SimpleDateFormat;
    const/4 v11, 0x7

    if-ne v5, v6, :cond_7e

    .line 206
    aget v12, v4, v5

    invoke-virtual {v2, v11, v12}, Ljava/util/Calendar;->set(II)V

    .line 207
    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_a7

    .line 210
    :cond_7e
    aget v12, v4, v5

    invoke-virtual {v2, v11, v12}, Ljava/util/Calendar;->set(II)V

    .line 211
    aget v12, v4, v6

    invoke-virtual {v3, v11, v12}, Ljava/util/Calendar;->set(II)V

    .line 212
    nop

    .line 214
    invoke-virtual {v2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v11

    .line 215
    invoke-virtual {v3}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    filled-new-array {v11, v12}, [Ljava/lang/Object;

    move-result-object v11

    .line 212
    const v12, 0x1040a93

    invoke-virtual {p0, v12, v11}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .end local v8    # "day":I
    .end local v9    # "output":Z
    .end local v10    # "dayFormat":Ljava/text/SimpleDateFormat;
    :cond_a7
    :goto_a7
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_25

    .line 220
    .end local v7    # "i":I
    :cond_ab
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_b6

    .line 221
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    return-object v7

    .line 224
    .end local v1    # "sb":Ljava/lang/StringBuilder;
    .end local v2    # "cStart":Ljava/util/Calendar;
    .end local v3    # "cEnd":Ljava/util/Calendar;
    .end local v4    # "daysOfWeek":[I
    .end local v5    # "startDay":I
    .end local v6    # "lastSeenDay":I
    :cond_b6
    const/4 v1, 0x0

    return-object v1
.end method

.method public static blacklist getTriggerDescriptionForScheduleEvent(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$EventInfo;)Ljava/lang/String;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "event"    # Landroid/service/notification/ZenModeConfig$EventInfo;

    .line 258
    iget-object v0, p1, Landroid/service/notification/ZenModeConfig$EventInfo;->calName:Ljava/lang/String;

    if-eqz v0, :cond_7

    .line 259
    iget-object v0, p1, Landroid/service/notification/ZenModeConfig$EventInfo;->calName:Ljava/lang/String;

    return-object v0

    .line 261
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1040a91

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist getTriggerDescriptionForScheduleTime(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ScheduleInfo;)Ljava/lang/String;
    .registers 7
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "schedule"    # Landroid/service/notification/ZenModeConfig$ScheduleInfo;

    .line 124
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-static {p0, p1}, Landroid/service/notification/SystemZenRules;->getShortDaysSummary(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ScheduleInfo;)Ljava/lang/String;

    move-result-object v1

    .line 126
    .local v1, "daysSummary":Ljava/lang/String;
    if-nez v1, :cond_d

    .line 128
    const/4 v2, 0x0

    return-object v2

    .line 130
    :cond_d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    const v2, 0x1040a92

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    iget v2, p1, Landroid/service/notification/ZenModeConfig$ScheduleInfo;->startHour:I

    iget v3, p1, Landroid/service/notification/ZenModeConfig$ScheduleInfo;->startMinute:I

    .line 134
    invoke-static {p0, v2, v3}, Landroid/service/notification/SystemZenRules;->timeString(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v2

    iget v3, p1, Landroid/service/notification/ZenModeConfig$ScheduleInfo;->endHour:I

    iget v4, p1, Landroid/service/notification/ZenModeConfig$ScheduleInfo;->endMinute:I

    .line 135
    invoke-static {p0, v3, v4}, Landroid/service/notification/SystemZenRules;->timeString(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/Object;

    move-result-object v2

    .line 132
    const v3, 0x1040a93

    invoke-virtual {p0, v3, v2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method public static blacklist isSystemOwnedRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z
    .registers 3
    .param p0, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 68
    const-string v0, "android"

    iget-object v1, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->pkg:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static blacklist maybeUpgradeRules(Landroid/content/Context;Landroid/service/notification/ZenModeConfig;)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "config"    # Landroid/service/notification/ZenModeConfig;

    .line 51
    iget-object v0, p1, Landroid/service/notification/ZenModeConfig;->automaticRules:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 52
    .local v1, "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    invoke-static {v1}, Landroid/service/notification/SystemZenRules;->isSystemOwnedRule(Landroid/service/notification/ZenModeConfig$ZenRule;)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 53
    iget v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_24

    .line 54
    invoke-static {p0, v1}, Landroid/service/notification/SystemZenRules;->upgradeSystemProviderRule(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ZenRule;)V

    .line 56
    :cond_24
    invoke-static {}, Landroid/app/Flags;->modesUi()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 57
    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/service/notification/ZenModeConfig$ZenRule;->allowManualInvocation:Z

    .line 60
    .end local v1    # "rule":Landroid/service/notification/ZenModeConfig$ZenRule;
    :cond_2d
    goto :goto_a

    .line 61
    :cond_2e
    return-void
.end method

.method private static blacklist timeString(Landroid/content/Context;II)Ljava/lang/String;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "hour"    # I
    .param p2, "minute"    # I

    .line 231
    invoke-static {p0}, Landroid/service/notification/SystemZenRules;->getLocale(Landroid/content/Context;)Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/Locale;)Ljava/util/Calendar;

    move-result-object v0

    .line 232
    .local v0, "c":Ljava/util/Calendar;
    const/16 v1, 0xb

    invoke-virtual {v0, v1, p1}, Ljava/util/Calendar;->set(II)V

    .line 233
    const/16 v1, 0xc

    invoke-virtual {v0, v1, p2}, Ljava/util/Calendar;->set(II)V

    .line 234
    invoke-static {p0}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static blacklist updateTriggerDescription(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ZenRule;)Z
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 95
    iget-object v0, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-static {v0}, Landroid/service/notification/ZenModeConfig;->tryParseScheduleConditionId(Landroid/net/Uri;)Landroid/service/notification/ZenModeConfig$ScheduleInfo;

    move-result-object v0

    .line 96
    .local v0, "scheduleInfo":Landroid/service/notification/ZenModeConfig$ScheduleInfo;
    if-eqz v0, :cond_12

    .line 97
    nop

    .line 98
    invoke-static {p0, v0}, Landroid/service/notification/SystemZenRules;->getTriggerDescriptionForScheduleTime(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ScheduleInfo;)Ljava/lang/String;

    move-result-object v1

    .line 97
    invoke-static {p1, v1}, Landroid/service/notification/SystemZenRules;->updateTriggerDescription(Landroid/service/notification/ZenModeConfig$ZenRule;Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 100
    :cond_12
    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-static {v1}, Landroid/service/notification/ZenModeConfig;->tryParseEventConditionId(Landroid/net/Uri;)Landroid/service/notification/ZenModeConfig$EventInfo;

    move-result-object v1

    .line 101
    .local v1, "eventInfo":Landroid/service/notification/ZenModeConfig$EventInfo;
    if-eqz v1, :cond_24

    .line 102
    nop

    .line 103
    invoke-static {p0, v1}, Landroid/service/notification/SystemZenRules;->getTriggerDescriptionForScheduleEvent(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$EventInfo;)Ljava/lang/String;

    move-result-object v2

    .line 102
    invoke-static {p1, v2}, Landroid/service/notification/SystemZenRules;->updateTriggerDescription(Landroid/service/notification/ZenModeConfig$ZenRule;Ljava/lang/String;)Z

    move-result v2

    return v2

    .line 105
    :cond_24
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t determine type of system-owned ZenRule "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SystemZenRules"

    invoke-static {v3, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    const/4 v2, 0x0

    return v2
.end method

.method private static blacklist updateTriggerDescription(Landroid/service/notification/ZenModeConfig$ZenRule;Ljava/lang/String;)Z
    .registers 3
    .param p0, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;
    .param p1, "triggerDescription"    # Ljava/lang/String;

    .line 110
    iget-object v0, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    invoke-static {v0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 111
    iput-object p1, p0, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    .line 112
    const/4 v0, 0x1

    return v0

    .line 114
    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist upgradeSystemProviderRule(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ZenRule;)V
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "rule"    # Landroid/service/notification/ZenModeConfig$ZenRule;

    .line 73
    iget-object v0, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-static {v0}, Landroid/service/notification/ZenModeConfig;->tryParseScheduleConditionId(Landroid/net/Uri;)Landroid/service/notification/ZenModeConfig$ScheduleInfo;

    move-result-object v0

    .line 74
    .local v0, "scheduleInfo":Landroid/service/notification/ZenModeConfig$ScheduleInfo;
    if-eqz v0, :cond_12

    .line 75
    const/4 v1, 0x1

    iput v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    .line 76
    invoke-static {p0, v0}, Landroid/service/notification/SystemZenRules;->getTriggerDescriptionForScheduleTime(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$ScheduleInfo;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    .line 77
    return-void

    .line 79
    :cond_12
    iget-object v1, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->conditionId:Landroid/net/Uri;

    invoke-static {v1}, Landroid/service/notification/ZenModeConfig;->tryParseEventConditionId(Landroid/net/Uri;)Landroid/service/notification/ZenModeConfig$EventInfo;

    move-result-object v1

    .line 80
    .local v1, "eventInfo":Landroid/service/notification/ZenModeConfig$EventInfo;
    if-eqz v1, :cond_24

    .line 81
    const/4 v2, 0x2

    iput v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->type:I

    .line 82
    invoke-static {p0, v1}, Landroid/service/notification/SystemZenRules;->getTriggerDescriptionForScheduleEvent(Landroid/content/Context;Landroid/service/notification/ZenModeConfig$EventInfo;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p1, Landroid/service/notification/ZenModeConfig$ZenRule;->triggerDescription:Ljava/lang/String;

    .line 83
    return-void

    .line 85
    :cond_24
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Couldn\'t determine type of system-owned ZenRule "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SystemZenRules"

    invoke-static {v3, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    return-void
.end method
