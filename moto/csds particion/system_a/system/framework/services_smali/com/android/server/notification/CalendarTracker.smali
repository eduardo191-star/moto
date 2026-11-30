.class public Lcom/android/server/notification/CalendarTracker;
.super Ljava/lang/Object;
.source "CalendarTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/notification/CalendarTracker$Callback;,
        Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    }
.end annotation


# static fields
.field private static final ATTENDEE_PROJECTION:[Ljava/lang/String;

.field private static final ATTENDEE_SELECTION:Ljava/lang/String; = "event_id = ? AND attendeeEmail = ?"

.field private static final DEBUG:Z

.field private static final DEBUG_ATTENDEES:Z = false

.field private static final EVENT_CHECK_LOOKAHEAD:I = 0x5265c00

.field private static final INSTANCE_ORDER_BY:Ljava/lang/String; = "begin ASC"

.field private static final INSTANCE_PROJECTION:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "ConditionProviders.CT"


# instance fields
.field private mCallback:Lcom/android/server/notification/CalendarTracker$Callback;

.field private final mObserver:Landroid/database/ContentObserver;

.field private mRegistered:Z

.field private final mSystemContext:Landroid/content/Context;

.field private final mUserContext:Landroid/content/Context;


# direct methods
.method static bridge synthetic -$$Nest$fgetmCallback(Lcom/android/server/notification/CalendarTracker;)Lcom/android/server/notification/CalendarTracker$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/CalendarTracker;->mCallback:Lcom/android/server/notification/CalendarTracker$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserContext(Lcom/android/server/notification/CalendarTracker;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetDEBUG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    return v0
.end method

.method static constructor <clinit>()V
    .registers 10

    .line 41
    const-string v0, "ConditionProviders"

    const/4 v1, 0x3

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    .line 46
    const-string v8, "calendar_id"

    const-string v9, "availability"

    const-string v1, "begin"

    const-string v2, "end"

    const-string/jumbo v3, "title"

    const-string/jumbo v4, "visible"

    const-string v5, "event_id"

    const-string v6, "calendar_displayName"

    const-string/jumbo v7, "ownerAccount"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/notification/CalendarTracker;->INSTANCE_PROJECTION:[Ljava/lang/String;

    .line 60
    const-string v0, "attendeeEmail"

    const-string v1, "attendeeStatus"

    const-string v2, "event_id"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/notification/CalendarTracker;->ATTENDEE_PROJECTION:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Context;)V
    .registers 5
    .param p1, "systemContext"    # Landroid/content/Context;
    .param p2, "userContext"    # Landroid/content/Context;

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 276
    new-instance v0, Lcom/android/server/notification/CalendarTracker$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/notification/CalendarTracker$1;-><init>(Lcom/android/server/notification/CalendarTracker;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/notification/CalendarTracker;->mObserver:Landroid/database/ContentObserver;

    .line 76
    iput-object p1, p0, Lcom/android/server/notification/CalendarTracker;->mSystemContext:Landroid/content/Context;

    .line 77
    iput-object p2, p0, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    .line 78
    return-void
.end method

.method private static attendeeStatusToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "status"    # I

    .line 243
    packed-switch p0, :pswitch_data_24

    .line 249
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ATTENDEE_STATUS_UNKNOWN_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 248
    :pswitch_15
    const-string v0, "ATTENDEE_STATUS_TENTATIVE"

    return-object v0

    .line 247
    :pswitch_18
    const-string v0, "ATTENDEE_STATUS_INVITED"

    return-object v0

    .line 246
    :pswitch_1b
    const-string v0, "ATTENDEE_STATUS_DECLINED"

    return-object v0

    .line 245
    :pswitch_1e
    const-string v0, "ATTENDEE_STATUS_ACCEPTED"

    return-object v0

    .line 244
    :pswitch_21
    const-string v0, "ATTENDEE_STATUS_NONE"

    return-object v0

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method private static availabilityToString(I)Ljava/lang/String;
    .registers 3
    .param p0, "availability"    # I

    .line 254
    packed-switch p0, :pswitch_data_1e

    .line 258
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "AVAILABILITY_UNKNOWN_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 257
    :pswitch_15
    const-string v0, "AVAILABILITY_TENTATIVE"

    return-object v0

    .line 256
    :pswitch_18
    const-string v0, "AVAILABILITY_FREE"

    return-object v0

    .line 255
    :pswitch_1b
    const-string v0, "AVAILABILITY_BUSY"

    return-object v0

    :pswitch_data_1e
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method private getCalendarsWithAccess()Landroid/util/ArraySet;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArraySet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 93
    const-string v0, "ConditionProviders.CT"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 94
    .local v1, "start":J
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 95
    .local v3, "rt":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    const-string v4, "_id"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v7

    .line 96
    .local v7, "projection":[Ljava/lang/String;
    const-string v4, "calendar_access_level >= 500 AND sync_events = 1"

    .line 99
    .local v4, "selection":Ljava/lang/String;
    const/4 v11, 0x0

    .line 101
    .local v11, "cursor":Landroid/database/Cursor;
    :try_start_14
    iget-object v5, p0, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v6, Landroid/provider/CalendarContract$Calendars;->CONTENT_URI:Landroid/net/Uri;

    const-string v8, "calendar_access_level >= 500 AND sync_events = 1"

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v5 .. v10}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v5

    move-object v11, v5

    .line 103
    :goto_25
    if-eqz v11, :cond_3e

    invoke-interface {v11}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_3e

    .line 104
    const/4 v5, 0x0

    invoke-interface {v11, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_39
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_14 .. :try_end_39} :catch_3c
    .catchall {:try_start_14 .. :try_end_39} :catchall_3a

    goto :goto_25

    .line 109
    :catchall_3a
    move-exception v0

    goto :goto_6c

    .line 106
    :catch_3c
    move-exception v5

    goto :goto_44

    .line 109
    :cond_3e
    if-eqz v11, :cond_4e

    .line 110
    :goto_40
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    goto :goto_4e

    .line 106
    :goto_44
    nop

    .line 107
    .local v5, "e":Landroid/database/sqlite/SQLiteException;
    :try_start_45
    const-string v6, "error querying calendar content provider"

    invoke-static {v0, v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4a
    .catchall {:try_start_45 .. :try_end_4a} :catchall_3a

    .line 109
    nop

    .end local v5    # "e":Landroid/database/sqlite/SQLiteException;
    if-eqz v11, :cond_4e

    .line 110
    goto :goto_40

    .line 113
    :cond_4e
    :goto_4e
    sget-boolean v5, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v5, :cond_6b

    .line 114
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "getCalendarsWithAccess took "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v1

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    :cond_6b
    return-object v3

    .line 109
    :goto_6c
    if-eqz v11, :cond_71

    .line 110
    invoke-interface {v11}, Landroid/database/Cursor;->close()V

    .line 112
    :cond_71
    throw v0
.end method

.method private meetsAttendee(Landroid/service/notification/ZenModeConfig$EventInfo;ILjava/lang/String;)Z
    .registers 23
    .param p1, "filter"    # Landroid/service/notification/ZenModeConfig$EventInfo;
    .param p2, "eventId"    # I
    .param p3, "email"    # Ljava/lang/String;

    .line 183
    move-object/from16 v1, p3

    const-string/jumbo v2, "meetsAttendee took "

    const-string v3, "ConditionProviders.CT"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 184
    .local v4, "start":J
    const-string v12, "event_id = ? AND attendeeEmail = ?"

    .line 185
    .local v12, "selection":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    .line 190
    .local v10, "selectionArgs":[Ljava/lang/String;
    const/4 v13, 0x0

    .line 192
    .local v13, "cursor":Landroid/database/Cursor;
    const/4 v14, 0x0

    move-object/from16 v15, p0

    :try_start_19
    iget-object v0, v15, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    sget-object v7, Landroid/provider/CalendarContract$Attendees;->CONTENT_URI:Landroid/net/Uri;

    sget-object v8, Lcom/android/server/notification/CalendarTracker;->ATTENDEE_PROJECTION:[Ljava/lang/String;

    const/4 v11, 0x0

    move-object v9, v12

    invoke-virtual/range {v6 .. v11}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    move-object v13, v0

    .line 194
    const/4 v0, 0x1

    if-eqz v13, :cond_101

    invoke-interface {v13}, Landroid/database/Cursor;->getCount()I

    move-result v6

    if-nez v6, :cond_3b

    move-object/from16 v16, v10

    move-object/from16 v17, v12

    move/from16 v10, p2

    goto/16 :goto_107

    .line 198
    :cond_3b
    const/4 v6, 0x0

    .line 199
    .local v6, "rt":Z
    :goto_3c
    invoke-interface {v13}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_da

    .line 200
    invoke-interface {v13, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v7

    .line 201
    .local v7, "rowEventId":J
    invoke-interface {v13, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 202
    .local v9, "rowEmail":Ljava/lang/String;
    const/4 v11, 0x2

    invoke-interface {v13, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    .line 203
    .local v11, "status":I
    move-object/from16 v14, p1

    iget v0, v14, Landroid/service/notification/ZenModeConfig$EventInfo;->reply:I

    invoke-static {v0, v11}, Lcom/android/server/notification/CalendarTracker;->meetsReply(II)Z

    move-result v0

    .line 204
    .local v0, "meetsReply":Z
    sget-boolean v16, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z
    :try_end_59
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_19 .. :try_end_59} :catch_d2
    .catchall {:try_start_19 .. :try_end_59} :catchall_c9

    if-eqz v16, :cond_a1

    move-object/from16 v16, v10

    .end local v10    # "selectionArgs":[Ljava/lang/String;
    .local v16, "selectionArgs":[Ljava/lang/String;
    :try_start_5d
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_62
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_5d .. :try_end_62} :catch_9a
    .catchall {:try_start_5d .. :try_end_62} :catchall_93

    move-object/from16 v17, v12

    .end local v12    # "selection":Ljava/lang/String;
    .local v17, "selection":Ljava/lang/String;
    :try_start_64
    const-string v12, ""

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string/jumbo v12, "status=%s, meetsReply=%s"

    .line 207
    invoke-static {v11}, Lcom/android/server/notification/CalendarTracker;->attendeeStatusToString(I)Ljava/lang/String;

    move-result-object v14

    move/from16 v18, v11

    .end local v11    # "status":I
    .local v18, "status":I
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    filled-new-array {v14, v11}, [Ljava/lang/Object;

    move-result-object v11

    .line 206
    invoke-static {v12, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 204
    invoke-static {v3, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_88
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_64 .. :try_end_88} :catch_8e
    .catchall {:try_start_64 .. :try_end_88} :catchall_89

    goto :goto_a7

    .line 217
    .end local v0    # "meetsReply":Z
    .end local v6    # "rt":Z
    .end local v7    # "rowEventId":J
    .end local v9    # "rowEmail":Ljava/lang/String;
    .end local v18    # "status":I
    :catchall_89
    move-exception v0

    move/from16 v10, p2

    goto/16 :goto_15c

    .line 213
    :catch_8e
    move-exception v0

    move/from16 v10, p2

    goto/16 :goto_133

    .line 217
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v12    # "selection":Ljava/lang/String;
    :catchall_93
    move-exception v0

    move-object/from16 v17, v12

    move/from16 v10, p2

    .end local v12    # "selection":Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    goto/16 :goto_15c

    .line 213
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v12    # "selection":Ljava/lang/String;
    :catch_9a
    move-exception v0

    move-object/from16 v17, v12

    move/from16 v10, p2

    .end local v12    # "selection":Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    goto/16 :goto_133

    .line 204
    .end local v16    # "selectionArgs":[Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v0    # "meetsReply":Z
    .restart local v6    # "rt":Z
    .restart local v7    # "rowEventId":J
    .restart local v9    # "rowEmail":Ljava/lang/String;
    .restart local v10    # "selectionArgs":[Ljava/lang/String;
    .restart local v11    # "status":I
    .restart local v12    # "selection":Ljava/lang/String;
    :cond_a1
    move-object/from16 v16, v10

    move/from16 v18, v11

    move-object/from16 v17, v12

    .line 208
    .end local v10    # "selectionArgs":[Ljava/lang/String;
    .end local v11    # "status":I
    .end local v12    # "selection":Ljava/lang/String;
    .restart local v16    # "selectionArgs":[Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    .restart local v18    # "status":I
    :goto_a7
    move/from16 v10, p2

    int-to-long v11, v10

    cmp-long v11, v7, v11

    if-nez v11, :cond_be

    :try_start_ae
    invoke-static {v9, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11
    :try_end_b2
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_ae .. :try_end_b2} :catch_bb
    .catchall {:try_start_ae .. :try_end_b2} :catchall_b8

    if-eqz v11, :cond_be

    if-eqz v0, :cond_be

    const/4 v11, 0x1

    goto :goto_bf

    .line 217
    .end local v0    # "meetsReply":Z
    .end local v6    # "rt":Z
    .end local v7    # "rowEventId":J
    .end local v9    # "rowEmail":Ljava/lang/String;
    .end local v18    # "status":I
    :catchall_b8
    move-exception v0

    goto/16 :goto_15c

    .line 213
    :catch_bb
    move-exception v0

    goto/16 :goto_133

    .line 208
    .restart local v0    # "meetsReply":Z
    .restart local v6    # "rt":Z
    .restart local v7    # "rowEventId":J
    .restart local v9    # "rowEmail":Ljava/lang/String;
    .restart local v18    # "status":I
    :cond_be
    const/4 v11, 0x0

    :goto_bf
    nop

    .line 210
    .local v11, "eventMeets":Z
    or-int/2addr v6, v11

    .line 211
    .end local v0    # "meetsReply":Z
    .end local v7    # "rowEventId":J
    .end local v9    # "rowEmail":Ljava/lang/String;
    .end local v11    # "eventMeets":Z
    .end local v18    # "status":I
    move-object/from16 v10, v16

    move-object/from16 v12, v17

    const/4 v0, 0x1

    const/4 v14, 0x0

    goto/16 :goto_3c

    .line 217
    .end local v6    # "rt":Z
    .end local v16    # "selectionArgs":[Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v10    # "selectionArgs":[Ljava/lang/String;
    .restart local v12    # "selection":Ljava/lang/String;
    :catchall_c9
    move-exception v0

    move-object/from16 v16, v10

    move-object/from16 v17, v12

    move/from16 v10, p2

    .end local v10    # "selectionArgs":[Ljava/lang/String;
    .end local v12    # "selection":Ljava/lang/String;
    .restart local v16    # "selectionArgs":[Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    goto/16 :goto_15c

    .line 213
    .end local v16    # "selectionArgs":[Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v10    # "selectionArgs":[Ljava/lang/String;
    .restart local v12    # "selection":Ljava/lang/String;
    :catch_d2
    move-exception v0

    move-object/from16 v16, v10

    move-object/from16 v17, v12

    move/from16 v10, p2

    .end local v10    # "selectionArgs":[Ljava/lang/String;
    .end local v12    # "selection":Ljava/lang/String;
    .restart local v16    # "selectionArgs":[Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    goto :goto_133

    .line 199
    .end local v16    # "selectionArgs":[Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v6    # "rt":Z
    .restart local v10    # "selectionArgs":[Ljava/lang/String;
    .restart local v12    # "selection":Ljava/lang/String;
    :cond_da
    move-object/from16 v16, v10

    move-object/from16 v17, v12

    move/from16 v10, p2

    .line 212
    .end local v10    # "selectionArgs":[Ljava/lang/String;
    .end local v12    # "selection":Ljava/lang/String;
    .restart local v16    # "selectionArgs":[Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    nop

    .line 217
    nop

    .line 218
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 220
    sget-boolean v0, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v0, :cond_100

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 212
    :cond_100
    return v6

    .line 194
    .end local v6    # "rt":Z
    .end local v16    # "selectionArgs":[Ljava/lang/String;
    .end local v17    # "selection":Ljava/lang/String;
    .restart local v10    # "selectionArgs":[Ljava/lang/String;
    .restart local v12    # "selection":Ljava/lang/String;
    :cond_101
    move-object/from16 v16, v10

    move-object/from16 v17, v12

    move/from16 v10, p2

    .line 195
    .end local v10    # "selectionArgs":[Ljava/lang/String;
    .end local v12    # "selection":Ljava/lang/String;
    .restart local v16    # "selectionArgs":[Ljava/lang/String;
    .restart local v17    # "selection":Ljava/lang/String;
    :goto_107
    :try_start_107
    sget-boolean v0, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v0, :cond_110

    const-string v0, "No attendees found"

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_110
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_107 .. :try_end_110} :catch_bb
    .catchall {:try_start_107 .. :try_end_110} :catchall_b8

    .line 196
    :cond_110
    nop

    .line 217
    if-eqz v13, :cond_116

    .line 218
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 220
    :cond_116
    sget-boolean v0, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v0, :cond_131

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :cond_131
    const/4 v0, 0x1

    return v0

    .line 213
    :goto_133
    nop

    .line 214
    .local v0, "e":Landroid/database/sqlite/SQLiteException;
    :try_start_134
    const-string v6, "error querying attendees content provider"

    invoke-static {v3, v6, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_139
    .catchall {:try_start_134 .. :try_end_139} :catchall_b8

    .line 215
    nop

    .line 217
    if-eqz v13, :cond_13f

    .line 218
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 220
    :cond_13f
    sget-boolean v6, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v6, :cond_15a

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    :cond_15a
    const/4 v2, 0x0

    return v2

    .line 217
    .end local v0    # "e":Landroid/database/sqlite/SQLiteException;
    :goto_15c
    if-eqz v13, :cond_161

    .line 218
    invoke-interface {v13}, Landroid/database/Cursor;->close()V

    .line 220
    :cond_161
    sget-boolean v6, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v6, :cond_17c

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    :cond_17c
    throw v0
.end method

.method private static meetsReply(II)Z
    .registers 5
    .param p0, "reply"    # I
    .param p1, "attendeeStatus"    # I

    .line 263
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p0, :pswitch_data_16

    .line 272
    return v0

    .line 265
    :pswitch_6
    if-ne p1, v1, :cond_9

    move v0, v1

    :cond_9
    return v0

    .line 267
    :pswitch_a
    if-eq p1, v1, :cond_f

    const/4 v2, 0x4

    if-ne p1, v2, :cond_10

    :cond_f
    move v0, v1

    :cond_10
    return v0

    .line 270
    :pswitch_11
    const/4 v2, 0x2

    if-eq p1, v2, :cond_15

    move v0, v1

    :cond_15
    return v0

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_11
        :pswitch_a
        :pswitch_6
    .end packed-switch
.end method

.method private setRegistered(Z)V
    .registers 7
    .param p1, "registered"    # Z

    .line 225
    iget-boolean v0, p0, Lcom/android/server/notification/CalendarTracker;->mRegistered:Z

    if-ne v0, p1, :cond_5

    return-void

    .line 226
    :cond_5
    iget-object v0, p0, Lcom/android/server/notification/CalendarTracker;->mSystemContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 227
    .local v0, "cr":Landroid/content/ContentResolver;
    iget-object v1, p0, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUserId()I

    move-result v1

    .line 228
    .local v1, "userId":I
    iget-boolean v2, p0, Lcom/android/server/notification/CalendarTracker;->mRegistered:Z

    const-string v3, "ConditionProviders.CT"

    if-eqz v2, :cond_35

    .line 229
    sget-boolean v2, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v2, :cond_30

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "unregister content observer u="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    :cond_30
    iget-object v2, p0, Lcom/android/server/notification/CalendarTracker;->mObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 232
    :cond_35
    iput-boolean p1, p0, Lcom/android/server/notification/CalendarTracker;->mRegistered:Z

    .line 233
    sget-boolean v2, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v2, :cond_58

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "mRegistered = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " u="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_58
    iget-boolean v2, p0, Lcom/android/server/notification/CalendarTracker;->mRegistered:Z

    if-eqz v2, :cond_8b

    .line 235
    sget-boolean v2, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z

    if-eqz v2, :cond_75

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "register content observer u="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 236
    :cond_75
    sget-object v2, Landroid/provider/CalendarContract$Instances;->CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/android/server/notification/CalendarTracker;->mObserver:Landroid/database/ContentObserver;

    const/4 v4, 0x1

    invoke-virtual {v0, v2, v4, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 237
    sget-object v2, Landroid/provider/CalendarContract$Events;->CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/android/server/notification/CalendarTracker;->mObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v4, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 238
    sget-object v2, Landroid/provider/CalendarContract$Calendars;->CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/android/server/notification/CalendarTracker;->mObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v4, v3, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;I)V

    .line 240
    :cond_8b
    return-void
.end method


# virtual methods
.method public checkEvent(Landroid/service/notification/ZenModeConfig$EventInfo;J)Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .registers 38
    .param p1, "filter"    # Landroid/service/notification/ZenModeConfig$EventInfo;
    .param p2, "time"    # J

    .line 120
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p2

    const-string v5, "ConditionProviders.CT"

    sget-object v0, Landroid/provider/CalendarContract$Instances;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v6

    .line 121
    .local v6, "uriBuilder":Landroid/net/Uri$Builder;
    invoke-static {v6, v3, v4}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 122
    const-wide/32 v7, 0x5265c00

    add-long v9, v3, v7

    invoke-static {v6, v9, v10}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 123
    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v9

    .line 124
    .local v9, "uri":Landroid/net/Uri;
    const/4 v10, 0x0

    .line 125
    .local v10, "cursor":Landroid/database/Cursor;
    new-instance v0, Lcom/android/server/notification/CalendarTracker$CheckEventResult;

    invoke-direct {v0}, Lcom/android/server/notification/CalendarTracker$CheckEventResult;-><init>()V

    move-object v15, v0

    .line 126
    .local v15, "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    add-long/2addr v7, v3

    iput-wide v7, v15, Lcom/android/server/notification/CalendarTracker$CheckEventResult;->recheckAt:J

    .line 128
    :try_start_27
    iget-object v0, v1, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    sget-object v13, Lcom/android/server/notification/CalendarTracker;->INSTANCE_PROJECTION:[Ljava/lang/String;

    const-string v16, "begin ASC"
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_31} :catch_23b
    .catchall {:try_start_27 .. :try_end_31} :catchall_233

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object v12, v9

    move-object v7, v15

    .end local v15    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .local v7, "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    move-object v15, v0

    :try_start_36
    invoke-virtual/range {v11 .. v16}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_3a} :catch_22b
    .catchall {:try_start_36 .. :try_end_3a} :catchall_223

    move-object v10, v0

    .line 130
    :try_start_3b
    invoke-direct/range {p0 .. p0}, Lcom/android/server/notification/CalendarTracker;->getCalendarsWithAccess()Landroid/util/ArraySet;

    move-result-object v0

    .line 131
    .local v0, "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :goto_3f
    if-eqz v10, :cond_211

    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z

    move-result v8

    if-eqz v8, :cond_211

    .line 132
    const/4 v8, 0x0

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    .line 133
    .local v11, "begin":J
    const/4 v13, 0x1

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    .line 134
    .local v14, "end":J
    const/4 v8, 0x2

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    .line 135
    .local v17, "title":Ljava/lang/String;
    const/4 v8, 0x3

    invoke-interface {v10, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    if-ne v8, v13, :cond_5f

    move v8, v13

    goto :goto_60

    :cond_5f
    const/4 v8, 0x0

    .line 136
    .local v8, "calendarVisible":Z
    :goto_60
    const/4 v13, 0x4

    invoke-interface {v10, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v13
    :try_end_65
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_65} :catch_207
    .catchall {:try_start_3b .. :try_end_65} :catchall_1fc

    .line 137
    .local v13, "eventId":I
    move-object/from16 v27, v6

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .local v27, "uriBuilder":Landroid/net/Uri$Builder;
    const/4 v6, 0x5

    :try_start_68
    invoke-interface {v10, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v6
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6c} :catch_1f3
    .catchall {:try_start_68 .. :try_end_6c} :catchall_1ea

    .line 138
    .local v6, "name":Ljava/lang/String;
    move-object/from16 v28, v9

    .end local v9    # "uri":Landroid/net/Uri;
    .local v28, "uri":Landroid/net/Uri;
    const/4 v9, 0x6

    :try_start_6f
    invoke-interface {v10, v9}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9
    :try_end_73
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_73} :catch_1e3
    .catchall {:try_start_6f .. :try_end_73} :catchall_1dc

    .line 139
    .local v9, "owner":Ljava/lang/String;
    move-object/from16 v29, v7

    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .local v29, "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    const/4 v7, 0x7

    :try_start_76
    invoke-interface {v10, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v18

    move-wide/from16 v30, v18

    .line 140
    .local v30, "calendarId":J
    const/16 v7, 0x8

    invoke-interface {v10, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7
    :try_end_82
    .catch Ljava/lang/Exception; {:try_start_76 .. :try_end_82} :catch_1d4
    .catchall {:try_start_76 .. :try_end_82} :catchall_1cc

    .line 141
    .local v7, "availability":I
    move-object/from16 v32, v10

    .end local v10    # "cursor":Landroid/database/Cursor;
    .local v32, "cursor":Landroid/database/Cursor;
    :try_start_84
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-virtual {v0, v10}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v10

    .line 142
    .local v10, "canAccessCal":Z
    sget-boolean v18, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_8e} :catch_1c9
    .catchall {:try_start_84 .. :try_end_8e} :catchall_1c6

    if-eqz v18, :cond_d9

    .line 143
    move-object/from16 v33, v0

    .end local v0    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .local v33, "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :try_start_92
    const-string/jumbo v0, "title=%s time=%s-%s vis=%s availability=%s eventId=%s name=%s owner=%s calId=%s canAccessCal=%s"

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, v11, v12}, Ljava/util/Date;-><init>(J)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, v14, v15}, Ljava/util/Date;-><init>(J)V

    .line 145
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    .line 146
    invoke-static {v7}, Lcom/android/server/notification/CalendarTracker;->availabilityToString(I)Ljava/lang/String;

    move-result-object v21

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    .line 147
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v26

    move-object/from16 v18, v1

    move-object/from16 v19, v2

    move-object/from16 v23, v6

    move-object/from16 v24, v9

    filled-new-array/range {v17 .. v26}, [Ljava/lang/Object;

    move-result-object v1

    .line 143
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_db

    .line 175
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .end local v8    # "calendarVisible":Z
    .end local v9    # "owner":Ljava/lang/String;
    .end local v10    # "canAccessCal":Z
    .end local v11    # "begin":J
    .end local v13    # "eventId":I
    .end local v14    # "end":J
    .end local v17    # "title":Ljava/lang/String;
    .end local v30    # "calendarId":J
    .end local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :catchall_c7
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v1, v29

    move-object/from16 v10, v32

    goto/16 :goto_250

    .line 172
    :catch_d0
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v1, v29

    move-object/from16 v10, v32

    goto/16 :goto_242

    .line 142
    .restart local v0    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "availability":I
    .restart local v8    # "calendarVisible":Z
    .restart local v9    # "owner":Ljava/lang/String;
    .restart local v10    # "canAccessCal":Z
    .restart local v11    # "begin":J
    .restart local v13    # "eventId":I
    .restart local v14    # "end":J
    .restart local v17    # "title":Ljava/lang/String;
    .restart local v30    # "calendarId":J
    :cond_d9
    move-object/from16 v33, v0

    .line 149
    .end local v0    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .restart local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :goto_db
    cmp-long v0, v3, v11

    if-ltz v0, :cond_e5

    cmp-long v0, v3, v14

    if-gez v0, :cond_e5

    const/4 v0, 0x1

    goto :goto_e6

    :cond_e5
    const/4 v0, 0x0

    .line 150
    .local v0, "meetsTime":Z
    :goto_e6
    if-eqz v8, :cond_110

    if-eqz v10, :cond_110

    move-object/from16 v1, p1

    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$EventInfo;->calName:Ljava/lang/String;

    if-nez v2, :cond_f4

    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$EventInfo;->calendarId:Ljava/lang/Long;

    if-eqz v2, :cond_f5

    :cond_f4
    goto :goto_f8

    :cond_f5
    move/from16 v18, v8

    goto :goto_10e

    :goto_f8
    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$EventInfo;->calendarId:Ljava/lang/Long;

    .line 152
    move/from16 v18, v8

    .end local v8    # "calendarVisible":Z
    .local v18, "calendarVisible":Z
    invoke-static/range {v30 .. v31}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v2, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10e

    iget-object v2, v1, Landroid/service/notification/ZenModeConfig$EventInfo;->calName:Ljava/lang/String;

    .line 153
    invoke-static {v2, v6}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_10c} :catch_d0
    .catchall {:try_start_92 .. :try_end_10c} :catchall_c7

    if-eqz v2, :cond_114

    :cond_10e
    :goto_10e
    const/4 v2, 0x1

    goto :goto_115

    .line 150
    .end local v18    # "calendarVisible":Z
    .restart local v8    # "calendarVisible":Z
    :cond_110
    move-object/from16 v1, p1

    move/from16 v18, v8

    .line 153
    .end local v8    # "calendarVisible":Z
    .restart local v18    # "calendarVisible":Z
    :cond_114
    const/4 v2, 0x0

    :goto_115
    nop

    .line 154
    .local v2, "meetsCalendar":Z
    const/4 v8, 0x1

    if-eq v7, v8, :cond_11b

    const/4 v8, 0x1

    goto :goto_11c

    :cond_11b
    const/4 v8, 0x0

    .line 155
    .local v8, "meetsAvailability":Z
    :goto_11c
    if-eqz v2, :cond_1ad

    if-eqz v8, :cond_1ad

    .line 156
    :try_start_120
    sget-boolean v16, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z
    :try_end_122
    .catch Ljava/lang/Exception; {:try_start_120 .. :try_end_122} :catch_1a9
    .catchall {:try_start_120 .. :try_end_122} :catchall_1a5

    if-eqz v16, :cond_12c

    move/from16 v16, v2

    .end local v2    # "meetsCalendar":Z
    .local v16, "meetsCalendar":Z
    :try_start_126
    const-string v2, "  MEETS CALENDAR & AVAILABILITY"

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12b
    .catch Ljava/lang/Exception; {:try_start_126 .. :try_end_12b} :catch_d0
    .catchall {:try_start_126 .. :try_end_12b} :catchall_c7

    goto :goto_12e

    .end local v16    # "meetsCalendar":Z
    .restart local v2    # "meetsCalendar":Z
    :cond_12c
    move/from16 v16, v2

    .line 157
    .end local v2    # "meetsCalendar":Z
    .restart local v16    # "meetsCalendar":Z
    :goto_12e
    move-object/from16 v2, p0

    :try_start_130
    invoke-direct {v2, v1, v13, v9}, Lcom/android/server/notification/CalendarTracker;->meetsAttendee(Landroid/service/notification/ZenModeConfig$EventInfo;ILjava/lang/String;)Z

    move-result v19

    .line 158
    .local v19, "meetsAttendee":Z
    if-eqz v19, :cond_19d

    .line 159
    sget-boolean v20, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z
    :try_end_138
    .catch Ljava/lang/Exception; {:try_start_130 .. :try_end_138} :catch_172
    .catchall {:try_start_130 .. :try_end_138} :catchall_16b

    if-eqz v20, :cond_14e

    :try_start_13a
    const-string v1, "    MEETS ATTENDEE"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13f
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_13f} :catch_147
    .catchall {:try_start_13a .. :try_end_13f} :catchall_140

    goto :goto_14e

    .line 175
    .end local v0    # "meetsTime":Z
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .end local v8    # "meetsAvailability":Z
    .end local v9    # "owner":Ljava/lang/String;
    .end local v10    # "canAccessCal":Z
    .end local v11    # "begin":J
    .end local v13    # "eventId":I
    .end local v14    # "end":J
    .end local v16    # "meetsCalendar":Z
    .end local v17    # "title":Ljava/lang/String;
    .end local v18    # "calendarVisible":Z
    .end local v19    # "meetsAttendee":Z
    .end local v30    # "calendarId":J
    .end local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :catchall_140
    move-exception v0

    move-object/from16 v1, v29

    move-object/from16 v10, v32

    goto/16 :goto_250

    .line 172
    :catch_147
    move-exception v0

    move-object/from16 v1, v29

    move-object/from16 v10, v32

    goto/16 :goto_242

    .line 160
    .restart local v0    # "meetsTime":Z
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "availability":I
    .restart local v8    # "meetsAvailability":Z
    .restart local v9    # "owner":Ljava/lang/String;
    .restart local v10    # "canAccessCal":Z
    .restart local v11    # "begin":J
    .restart local v13    # "eventId":I
    .restart local v14    # "end":J
    .restart local v16    # "meetsCalendar":Z
    .restart local v17    # "title":Ljava/lang/String;
    .restart local v18    # "calendarVisible":Z
    .restart local v19    # "meetsAttendee":Z
    .restart local v30    # "calendarId":J
    .restart local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :cond_14e
    :goto_14e
    if-eqz v0, :cond_179

    .line 161
    :try_start_150
    sget-boolean v1, Lcom/android/server/notification/CalendarTracker;->DEBUG:Z
    :try_end_152
    .catch Ljava/lang/Exception; {:try_start_150 .. :try_end_152} :catch_172
    .catchall {:try_start_150 .. :try_end_152} :catchall_16b

    if-eqz v1, :cond_159

    :try_start_154
    const-string v1, "      MEETS TIME"

    invoke-static {v5, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_159
    .catch Ljava/lang/Exception; {:try_start_154 .. :try_end_159} :catch_147
    .catchall {:try_start_154 .. :try_end_159} :catchall_140

    .line 162
    :cond_159
    move/from16 v20, v0

    move-object/from16 v1, v29

    const/4 v0, 0x1

    .end local v0    # "meetsTime":Z
    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .local v1, "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .local v20, "meetsTime":Z
    :try_start_15e
    iput-boolean v0, v1, Lcom/android/server/notification/CalendarTracker$CheckEventResult;->inEvent:Z

    goto :goto_17d

    .line 175
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .end local v8    # "meetsAvailability":Z
    .end local v9    # "owner":Ljava/lang/String;
    .end local v10    # "canAccessCal":Z
    .end local v11    # "begin":J
    .end local v13    # "eventId":I
    .end local v14    # "end":J
    .end local v16    # "meetsCalendar":Z
    .end local v17    # "title":Ljava/lang/String;
    .end local v18    # "calendarVisible":Z
    .end local v19    # "meetsAttendee":Z
    .end local v20    # "meetsTime":Z
    .end local v30    # "calendarId":J
    .end local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :catchall_161
    move-exception v0

    move-object/from16 v10, v32

    goto/16 :goto_250

    .line 172
    :catch_166
    move-exception v0

    move-object/from16 v10, v32

    goto/16 :goto_242

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catchall_16b
    move-exception v0

    :goto_16c
    move-object/from16 v1, v29

    move-object/from16 v10, v32

    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    goto/16 :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catch_172
    move-exception v0

    :goto_173
    move-object/from16 v1, v29

    move-object/from16 v10, v32

    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    goto/16 :goto_242

    .line 160
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v0    # "meetsTime":Z
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "availability":I
    .restart local v8    # "meetsAvailability":Z
    .restart local v9    # "owner":Ljava/lang/String;
    .restart local v10    # "canAccessCal":Z
    .restart local v11    # "begin":J
    .restart local v13    # "eventId":I
    .restart local v14    # "end":J
    .restart local v16    # "meetsCalendar":Z
    .restart local v17    # "title":Ljava/lang/String;
    .restart local v18    # "calendarVisible":Z
    .restart local v19    # "meetsAttendee":Z
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v30    # "calendarId":J
    .restart local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :cond_179
    move/from16 v20, v0

    move-object/from16 v1, v29

    .line 164
    .end local v0    # "meetsTime":Z
    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v20    # "meetsTime":Z
    :goto_17d
    cmp-long v0, v11, v3

    if-lez v0, :cond_18d

    move-object v0, v6

    move/from16 v21, v7

    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .local v0, "name":Ljava/lang/String;
    .local v21, "availability":I
    iget-wide v6, v1, Lcom/android/server/notification/CalendarTracker$CheckEventResult;->recheckAt:J

    cmp-long v6, v11, v6

    if-gez v6, :cond_190

    .line 165
    iput-wide v11, v1, Lcom/android/server/notification/CalendarTracker$CheckEventResult;->recheckAt:J

    goto :goto_1b8

    .line 164
    .end local v0    # "name":Ljava/lang/String;
    .end local v21    # "availability":I
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "availability":I
    :cond_18d
    move-object v0, v6

    move/from16 v21, v7

    .line 166
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .restart local v0    # "name":Ljava/lang/String;
    .restart local v21    # "availability":I
    :cond_190
    cmp-long v6, v14, v3

    if-lez v6, :cond_1b8

    iget-wide v6, v1, Lcom/android/server/notification/CalendarTracker$CheckEventResult;->recheckAt:J

    cmp-long v6, v14, v6

    if-gez v6, :cond_1b8

    .line 167
    iput-wide v14, v1, Lcom/android/server/notification/CalendarTracker$CheckEventResult;->recheckAt:J
    :try_end_19c
    .catch Ljava/lang/Exception; {:try_start_15e .. :try_end_19c} :catch_166
    .catchall {:try_start_15e .. :try_end_19c} :catchall_161

    goto :goto_1b8

    .line 158
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v20    # "meetsTime":Z
    .end local v21    # "availability":I
    .local v0, "meetsTime":Z
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "availability":I
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :cond_19d
    move/from16 v20, v0

    move-object v0, v6

    move/from16 v21, v7

    move-object/from16 v1, v29

    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .local v0, "name":Ljava/lang/String;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v20    # "meetsTime":Z
    .restart local v21    # "availability":I
    goto :goto_1b8

    .line 175
    .end local v0    # "name":Ljava/lang/String;
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v8    # "meetsAvailability":Z
    .end local v9    # "owner":Ljava/lang/String;
    .end local v10    # "canAccessCal":Z
    .end local v11    # "begin":J
    .end local v13    # "eventId":I
    .end local v14    # "end":J
    .end local v16    # "meetsCalendar":Z
    .end local v17    # "title":Ljava/lang/String;
    .end local v18    # "calendarVisible":Z
    .end local v19    # "meetsAttendee":Z
    .end local v20    # "meetsTime":Z
    .end local v21    # "availability":I
    .end local v30    # "calendarId":J
    .end local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catchall_1a5
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_16c

    .line 172
    :catch_1a9
    move-exception v0

    move-object/from16 v2, p0

    goto :goto_173

    .line 155
    .local v0, "meetsTime":Z
    .restart local v2    # "meetsCalendar":Z
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v7    # "availability":I
    .restart local v8    # "meetsAvailability":Z
    .restart local v9    # "owner":Ljava/lang/String;
    .restart local v10    # "canAccessCal":Z
    .restart local v11    # "begin":J
    .restart local v13    # "eventId":I
    .restart local v14    # "end":J
    .restart local v17    # "title":Ljava/lang/String;
    .restart local v18    # "calendarVisible":Z
    .restart local v30    # "calendarId":J
    .restart local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    :cond_1ad
    move/from16 v20, v0

    move/from16 v16, v2

    move-object v0, v6

    move/from16 v21, v7

    move-object/from16 v1, v29

    move-object/from16 v2, p0

    .line 171
    .end local v0    # "meetsTime":Z
    .end local v2    # "meetsCalendar":Z
    .end local v6    # "name":Ljava/lang/String;
    .end local v7    # "availability":I
    .end local v8    # "meetsAvailability":Z
    .end local v9    # "owner":Ljava/lang/String;
    .end local v10    # "canAccessCal":Z
    .end local v11    # "begin":J
    .end local v13    # "eventId":I
    .end local v14    # "end":J
    .end local v17    # "title":Ljava/lang/String;
    .end local v18    # "calendarVisible":Z
    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v30    # "calendarId":J
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :cond_1b8
    :goto_1b8
    move-object v7, v1

    move-object v1, v2

    move-object/from16 v6, v27

    move-object/from16 v9, v28

    move-object/from16 v10, v32

    move-object/from16 v0, v33

    move-object/from16 v2, p1

    goto/16 :goto_3f

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v33    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catchall_1c6
    move-exception v0

    move-object v2, v1

    goto :goto_16c

    .line 172
    :catch_1c9
    move-exception v0

    move-object v2, v1

    goto :goto_173

    .line 175
    .end local v32    # "cursor":Landroid/database/Cursor;
    .local v10, "cursor":Landroid/database/Cursor;
    :catchall_1cc
    move-exception v0

    move-object v2, v1

    move-object/from16 v32, v10

    move-object/from16 v1, v29

    .end local v10    # "cursor":Landroid/database/Cursor;
    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    .restart local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catch_1d4
    move-exception v0

    move-object v2, v1

    move-object/from16 v32, v10

    move-object/from16 v1, v29

    .end local v10    # "cursor":Landroid/database/Cursor;
    .end local v29    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_242

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .local v7, "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catchall_1dc
    move-exception v0

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v32, v10

    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catch_1e3
    move-exception v0

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v32, v10

    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_242

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v28    # "uri":Landroid/net/Uri;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .local v9, "uri":Landroid/net/Uri;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catchall_1ea
    move-exception v0

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v28, v9

    move-object/from16 v32, v10

    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v28    # "uri":Landroid/net/Uri;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v28    # "uri":Landroid/net/Uri;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catch_1f3
    move-exception v0

    move-object v2, v1

    move-object v1, v7

    move-object/from16 v28, v9

    move-object/from16 v32, v10

    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v28    # "uri":Landroid/net/Uri;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_242

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .local v6, "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catchall_1fc
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object v1, v7

    move-object/from16 v28, v9

    move-object/from16 v32, v10

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto/16 :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catch_207
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object v1, v7

    move-object/from16 v28, v9

    move-object/from16 v32, v10

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    goto :goto_242

    .line 131
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .local v0, "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .restart local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :cond_211
    move-object/from16 v33, v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object v1, v7

    move-object/from16 v28, v9

    move-object/from16 v32, v10

    .line 175
    .end local v0    # "calendars":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Long;>;"
    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    .restart local v32    # "cursor":Landroid/database/Cursor;
    if-eqz v32, :cond_220

    .line 176
    invoke-interface/range {v32 .. v32}, Landroid/database/Cursor;->close()V

    .line 179
    :cond_220
    move-object/from16 v10, v32

    goto :goto_24e

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .end local v32    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catchall_223
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object v1, v7

    move-object/from16 v28, v9

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    goto :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .restart local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v9    # "uri":Landroid/net/Uri;
    :catch_22b
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object v1, v7

    move-object/from16 v28, v9

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v7    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v9    # "uri":Landroid/net/Uri;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    goto :goto_242

    .line 175
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .restart local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v15    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catchall_233
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object/from16 v28, v9

    move-object v1, v15

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v15    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    goto :goto_250

    .line 172
    .end local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .end local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v28    # "uri":Landroid/net/Uri;
    .restart local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v9    # "uri":Landroid/net/Uri;
    .restart local v15    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    :catch_23b
    move-exception v0

    move-object v2, v1

    move-object/from16 v27, v6

    move-object/from16 v28, v9

    move-object v1, v15

    .end local v6    # "uriBuilder":Landroid/net/Uri$Builder;
    .end local v9    # "uri":Landroid/net/Uri;
    .end local v15    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v1    # "result":Lcom/android/server/notification/CalendarTracker$CheckEventResult;
    .restart local v27    # "uriBuilder":Landroid/net/Uri$Builder;
    .restart local v28    # "uri":Landroid/net/Uri;
    :goto_242
    nop

    .line 173
    .local v0, "e":Ljava/lang/Exception;
    :try_start_243
    const-string v6, "error reading calendar"

    invoke-static {v5, v6, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_248
    .catchall {:try_start_243 .. :try_end_248} :catchall_24f

    .line 175
    nop

    .end local v0    # "e":Ljava/lang/Exception;
    if-eqz v10, :cond_24e

    .line 176
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 179
    :cond_24e
    :goto_24e
    return-object v1

    .line 175
    :catchall_24f
    move-exception v0

    :goto_250
    if-eqz v10, :cond_255

    .line 176
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 178
    :cond_255
    throw v0
.end method

.method public dump(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .registers 4
    .param p1, "prefix"    # Ljava/lang/String;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 87
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "mCallback="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/notification/CalendarTracker;->mCallback:Lcom/android/server/notification/CalendarTracker$Callback;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 88
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "mRegistered="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/android/server/notification/CalendarTracker;->mRegistered:Z

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 89
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string/jumbo v0, "u="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/notification/CalendarTracker;->mUserContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getUserId()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 90
    return-void
.end method

.method public setCallback(Lcom/android/server/notification/CalendarTracker$Callback;)V
    .registers 3
    .param p1, "callback"    # Lcom/android/server/notification/CalendarTracker$Callback;

    .line 81
    iget-object v0, p0, Lcom/android/server/notification/CalendarTracker;->mCallback:Lcom/android/server/notification/CalendarTracker$Callback;

    if-ne v0, p1, :cond_5

    return-void

    .line 82
    :cond_5
    iput-object p1, p0, Lcom/android/server/notification/CalendarTracker;->mCallback:Lcom/android/server/notification/CalendarTracker$Callback;

    .line 83
    iget-object v0, p0, Lcom/android/server/notification/CalendarTracker;->mCallback:Lcom/android/server/notification/CalendarTracker$Callback;

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-direct {p0, v0}, Lcom/android/server/notification/CalendarTracker;->setRegistered(Z)V

    .line 84
    return-void
.end method
