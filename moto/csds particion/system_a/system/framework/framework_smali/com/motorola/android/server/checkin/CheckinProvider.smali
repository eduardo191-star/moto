.class public Lcom/motorola/android/server/checkin/CheckinProvider;
.super Landroid/content/ContentProvider;
.source "CheckinProvider.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;,
        Lcom/motorola/android/server/checkin/CheckinProvider$OpenHelper;,
        Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;
    }
.end annotation


# static fields
.field private static final blacklist CHECKIN_INTENT:Ljava/lang/String; = "com.motorola.blur.service.blur.Actions.CHECKIN"

.field public static final blacklist CHECKIN_PRIVACY_OTA_EVENT_TAGS:Ljava/lang/String; = "CHECKIN_FAILURE,CHECKIN_SUCCESS,DEVICE_PROPERTIES,DEV_ATTRIBS:SW,MOT_CCE_STATS:CS_Notif_FFA,MOT_OTA:LOG,MOT_PRIVACY_PROFILE"

.field private static final blacklist CHECKIN_REQUEST_ID:Ljava/lang/String; = "com.motorola.blur.service.blur.checkin.request_id"

.field private static final blacklist CRASH_LIMIT:I = 0x19

.field private static final blacklist CRASH_SIZE:I = 0x4000

.field private static final blacklist DATABASE_FILENAME:Ljava/lang/String; = "checkin_mot.db"

.field private static final blacklist DATABASE_VERSION:I = 0x3

.field private static final blacklist DELETE_COUNT:I = 0x64

.field private static final blacklist EVENT_LIMIT:I = 0x3e8

.field private static final blacklist EVENT_SIZE:I = 0x2000

.field private static final blacklist EVENT_TAGS:Ljava/lang/String; = "."

.field public static final blacklist PRIV_BITFIELD:J = 0x1L

.field private static final blacklist PROCESS_TAGS:Ljava/lang/String; = "."

.field private static final blacklist PROPERTIES_PERMISSION:Ljava/lang/String; = "android.permission.ACCESS_CHECKIN_PROPERTIES"

.field private static final blacklist TAG:Ljava/lang/String; = "CheckinProvider"


# instance fields
.field private blacklist _allEventTagsAllowed:Z

.field private blacklist _allProcessTagsAllowed:Z

.field private volatile blacklist _checkinEventTags:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;",
            ">;"
        }
    .end annotation
.end field

.field private volatile blacklist _checkinProcessTags:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist _eventLimit:I

.field private final blacklist _eventLock:Ljava/lang/Object;

.field private blacklist _logLevel:I

.field private blacklist _privBitField:J

.field private blacklist _requestedCheckin:Z

.field private blacklist _storedEvents:I

.field private blacklist mEventInsertThread:Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;

.field private blacklist mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

.field private final blacklist mStatsLock:Ljava/lang/Object;


# direct methods
.method static bridge synthetic blacklist -$$Nest$minsertEvents(Lcom/motorola/android/server/checkin/CheckinProvider;[Landroid/content/ContentValues;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/motorola/android/server/checkin/CheckinProvider;->insertEvents([Landroid/content/ContentValues;I)V

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 3

    .line 70
    invoke-direct {p0}, Landroid/content/ContentProvider;-><init>()V

    .line 128
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_requestedCheckin:Z

    .line 131
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mStatsLock:Ljava/lang/Object;

    .line 137
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLock:Ljava/lang/Object;

    .line 138
    const/4 v1, -0x1

    iput v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 145
    const/16 v1, 0x3e8

    iput v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLimit:I

    .line 146
    const/4 v1, 0x4

    iput v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_logLevel:I

    .line 150
    iput-boolean v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allEventTagsAllowed:Z

    .line 151
    iput-boolean v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allProcessTagsAllowed:Z

    .line 154
    const-wide/16 v0, 0x1

    iput-wide v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_privBitField:J

    return-void
.end method

.method private blacklist checkPermissions(Landroid/net/Uri;)V
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;

    .line 1217
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-lt v0, v1, :cond_34

    .line 1221
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 1222
    .local v0, "table":Ljava/lang/String;
    const-string v1, "properties"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_33

    .line 1223
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.permission.ACCESS_CHECKIN_PROPERTIES"

    invoke-virtual {v1, v2}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2b

    goto :goto_33

    .line 1225
    :cond_2b
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "Cannot access checkin properties"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1227
    :cond_33
    :goto_33
    return-void

    .line 1218
    .end local v0    # "table":Ljava/lang/String;
    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid query URI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist deleteFromEvents(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "where"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/String;

    .line 1178
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1180
    const/4 v1, 0x0

    .line 1181
    .local v1, "count":I
    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    .line 1182
    .local v3, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "events"

    invoke-virtual {v3, v4, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v4

    move v1, v4

    .line 1183
    iget v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    sub-int/2addr v4, v1

    iput v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 1184
    iget v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    if-gez v4, :cond_21

    .line 1185
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v4

    iput v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 1187
    :cond_21
    iput-boolean v2, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_requestedCheckin:Z
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_23} :catch_27
    .catchall {:try_start_5 .. :try_end_23} :catchall_25

    .line 1188
    :try_start_23
    monitor-exit v0

    return v1

    .line 1194
    .end local v1    # "count":I
    .end local v3    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_25
    move-exception v1

    goto :goto_37

    .line 1189
    :catch_27
    move-exception v1

    .line 1190
    .local v1, "e":Ljava/lang/Exception;
    const-string v3, "CheckinProvider"

    const-string v4, "deleteFromEvents"

    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1191
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v3

    iput v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 1192
    monitor-exit v0

    return v2

    .line 1194
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_23 .. :try_end_38} :catchall_25

    throw v1
.end method

.method private blacklist getEventCount()I
    .registers 5

    .line 372
    const/4 v0, 0x0

    .line 374
    .local v0, "cursor":Landroid/database/Cursor;
    :try_start_1
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 375
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v2, "SELECT COUNT (_id) FROM events"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    move-object v0, v2

    .line 376
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_21

    .line 377
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v2
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1a} :catch_26
    .catchall {:try_start_1 .. :try_end_1a} :catchall_24

    .line 382
    if-eqz v0, :cond_20

    .line 383
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 384
    const/4 v0, 0x0

    .line 377
    :cond_20
    return v2

    .line 382
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :cond_21
    if-eqz v0, :cond_35

    .line 383
    goto :goto_31

    .line 382
    :catchall_24
    move-exception v1

    goto :goto_37

    .line 379
    :catch_26
    move-exception v1

    .line 380
    .local v1, "e":Ljava/lang/Exception;
    :try_start_27
    const-string v2, "CheckinProvider"

    const-string v3, "getEventCount"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2e
    .catchall {:try_start_27 .. :try_end_2e} :catchall_24

    .line 382
    nop

    .end local v1    # "e":Ljava/lang/Exception;
    if-eqz v0, :cond_35

    .line 383
    :goto_31
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 384
    const/4 v0, 0x0

    .line 387
    :cond_35
    const/4 v1, -0x1

    return v1

    .line 382
    :goto_37
    if-eqz v0, :cond_3d

    .line 383
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 384
    const/4 v0, 0x0

    .line 386
    :cond_3d
    throw v1
.end method

.method private blacklist initEventCount()V
    .registers 3

    .line 394
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLock:Ljava/lang/Object;

    monitor-enter v0

    .line 395
    :try_start_3
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v1

    iput v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 396
    monitor-exit v0

    .line 397
    return-void

    .line 396
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private blacklist initTags(Ljava/lang/String;)Ljava/util/HashSet;
    .registers 8
    .param p1, "commaSeparatedTags"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 234
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 236
    .local v0, "set":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 237
    .local v1, "beginEscape":Z
    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    .line 240
    .local v2, "tag":Ljava/lang/StringBuffer;
    if-nez p1, :cond_e

    .line 241
    return-object v0

    .line 244
    :cond_e
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_f
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_44

    .line 245
    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    .line 247
    .local v4, "ch":C
    const/16 v5, 0x5c

    if-ne v4, v5, :cond_21

    if-nez v1, :cond_21

    .line 248
    const/4 v1, 0x1

    goto :goto_41

    .line 250
    :cond_21
    if-eqz v1, :cond_28

    .line 251
    const/4 v1, 0x0

    .line 252
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    goto :goto_41

    .line 254
    :cond_28
    const/16 v5, 0x2c

    if-ne v4, v5, :cond_3e

    .line 255
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 256
    new-instance v5, Ljava/lang/StringBuffer;

    invoke-direct {v5}, Ljava/lang/StringBuffer;-><init>()V

    move-object v2, v5

    goto :goto_41

    .line 258
    :cond_3e
    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    .line 244
    .end local v4    # "ch":C
    :goto_41
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 263
    .end local v3    # "i":I
    :cond_44
    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 266
    return-object v0
.end method

.method private blacklist insertCrash(Landroid/content/ContentValues;)J
    .registers 8
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 1087
    :try_start_0
    const-string v0, "data"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 1088
    .local v0, "crashSize":I
    const/16 v1, 0x4000

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    if-gt v0, v1, :cond_34

    .line 1096
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v5, Lcom/motorola/android/provider/Checkin$Stats$Tag;->CRASHES_REPORTED:Lcom/motorola/android/provider/Checkin$Stats$Tag;

    invoke-static {v1, v5, v4, v2, v3}, Lcom/motorola/android/provider/Checkin;->updateStats(Landroid/content/ContentResolver;Lcom/motorola/android/provider/Checkin$Stats$Tag;ID)Landroid/net/Uri;

    .line 1100
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1101
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-wide/16 v2, -0x1

    .line 1102
    .local v2, "id":J
    const-string v4, "DELETE FROM crashes WHERE _id IN (SELECT _id FROM crashes ORDER BY _id DESC LIMIT -1 OFFSET 24)"

    invoke-virtual {v1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 1107
    const-string v4, "crashes"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, p1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v4

    move-wide v2, v4

    .line 1108
    return-wide v2

    .line 1090
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v2    # "id":J
    :cond_34
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v5, Lcom/motorola/android/provider/Checkin$Stats$Tag;->CRASHES_TRUNCATED:Lcom/motorola/android/provider/Checkin$Stats$Tag;

    invoke-static {v1, v5, v4, v2, v3}, Lcom/motorola/android/provider/Checkin;->updateStats(Landroid/content/ContentResolver;Lcom/motorola/android/provider/Checkin$Stats$Tag;ID)Landroid/net/Uri;

    .line 1092
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Too big: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .end local p1    # "values":Landroid/content/ContentValues;
    throw v1
    :try_end_5a
    .catchall {:try_start_0 .. :try_end_5a} :catchall_5a

    .line 1109
    .end local v0    # "crashSize":I
    .restart local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .restart local p1    # "values":Landroid/content/ContentValues;
    :catchall_5a
    move-exception v0

    .line 1111
    .local v0, "t":Ljava/lang/Throwable;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Error inserting crash: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "CheckinProvider"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1112
    const-wide/16 v1, -0x1

    return-wide v1
.end method

.method private blacklist insertEvent(Landroid/content/ContentValues;Ljava/lang/String;)J
    .registers 11
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "queryType"    # Ljava/lang/String;

    .line 644
    const-string v0, "tag"

    invoke-virtual {p1, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 645
    .local v0, "tag":Ljava/lang/String;
    const-string v1, "value"

    invoke-virtual {p1, v1}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 658
    .local v1, "value":Ljava/lang/String;
    const-string v2, "date"

    invoke-virtual {p1, v2}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1f

    .line 659
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 662
    :cond_1f
    const/4 v2, 0x0

    .line 664
    .local v2, "name":Ljava/lang/String;
    const-string v3, "name"

    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 665
    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 667
    invoke-virtual {p1, v3}, Landroid/content/ContentValues;->remove(Ljava/lang/String;)V

    .line 672
    :cond_2f
    const-string v3, "eventTags"

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v4, -0x1

    if-eqz v3, :cond_40

    .line 675
    invoke-direct {p0, v0, v2}, Lcom/motorola/android/server/checkin/CheckinProvider;->isInsertAllowed(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_6b

    .line 676
    return-wide v4

    .line 678
    :cond_40
    const-string v3, "processTags"

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6b

    .line 680
    iget-boolean v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allProcessTagsAllowed:Z

    if-nez v3, :cond_6b

    iget-object v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinProcessTags:Ljava/util/HashSet;

    invoke-virtual {v3, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6b

    .line 681
    const/4 v3, 0x3

    const-string v6, "CheckinProvider"

    invoke-static {v6, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_6a

    .line 682
    const-string v3, "insertEvents Process tag not allowed: %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v3, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 686
    :cond_6a
    return-wide v4

    .line 690
    :cond_6b
    iget-wide v6, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_privBitField:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v6, "privacy"

    invoke-virtual {p1, v6, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 691
    iget-object v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mEventInsertThread:Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;

    invoke-virtual {v3, p1}, Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;->queueInsert(Landroid/content/ContentValues;)V

    .line 693
    return-wide v4
.end method

.method private blacklist insertEvents([Landroid/content/ContentValues;I)V
    .registers 12
    .param p1, "events"    # [Landroid/content/ContentValues;
    .param p2, "numEvents"    # I

    .line 735
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 737
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0x0

    .line 738
    .local v1, "askForCheckin":Z
    const/4 v2, 0x0

    .line 739
    .local v2, "eventsDropped":I
    iget-object v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLock:Ljava/lang/Object;

    monitor-enter v3

    .line 742
    :try_start_b
    iget v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    const/4 v5, -0x1

    if-eq v4, v5, :cond_17

    iget v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    add-int/2addr v4, p2

    iget v6, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLimit:I

    if-lt v4, v6, :cond_66

    .line 744
    :cond_17
    iget v4, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 747
    .local v4, "eventsCurrent":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DELETE FROM events WHERE _id IN (SELECT _id FROM events ORDER BY date DESC LIMIT -1 OFFSET "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLimit:I

    add-int/lit8 v7, v7, -0x64

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 752
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v6

    iput v6, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 753
    iget v6, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    if-eq v6, v5, :cond_47

    .line 754
    iget v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    sub-int v2, v4, v5

    .line 757
    :cond_47
    const/4 v1, 0x1

    .line 758
    const-string v5, "CheckinProvider"

    const/4 v6, 0x3

    invoke-static {v5, v6}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v5

    if-eqz v5, :cond_66

    .line 759
    const-string v5, "CheckinProvider"

    const-string v6, "insertEvents removed events %d left"

    iget v7, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_66
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_b .. :try_end_66} :catch_97
    .catch Landroid/database/sqlite/SQLiteDatabaseCorruptException; {:try_start_b .. :try_end_66} :catch_88
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_b .. :try_end_66} :catch_79
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_66} :catch_6a
    .catchall {:try_start_b .. :try_end_66} :catchall_67

    .line 776
    .end local v4    # "eventsCurrent":I
    :cond_66
    :goto_66
    goto :goto_a6

    .line 808
    :catchall_67
    move-exception v4

    goto/16 :goto_12e

    .line 772
    :catch_6a
    move-exception v4

    .line 774
    .local v4, "e":Ljava/lang/Exception;
    :try_start_6b
    const-string v5, "CheckinProvider"

    const-string v6, "Exception:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 775
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    goto :goto_a6

    .line 769
    .end local v4    # "e":Ljava/lang/Exception;
    :catch_79
    move-exception v4

    .line 770
    .local v4, "e":Landroid/database/sqlite/SQLiteException;
    const-string v5, "CheckinProvider"

    const-string v6, "SQLiteException:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 771
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .end local v4    # "e":Landroid/database/sqlite/SQLiteException;
    goto :goto_66

    .line 766
    :catch_88
    move-exception v4

    .line 767
    .local v4, "ce":Landroid/database/sqlite/SQLiteDatabaseCorruptException;
    const-string v5, "CheckinProvider"

    const-string v6, "SQLiteDatabaseCorruptException:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 768
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .end local v4    # "ce":Landroid/database/sqlite/SQLiteDatabaseCorruptException;
    goto :goto_66

    .line 763
    :catch_97
    move-exception v4

    .line 764
    .local v4, "ioe":Landroid/database/sqlite/SQLiteDiskIOException;
    const-string v5, "CheckinProvider"

    const-string v6, "SQLiteDiskIOException:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 765
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I
    :try_end_a5
    .catchall {:try_start_6b .. :try_end_a5} :catchall_67

    .end local v4    # "ioe":Landroid/database/sqlite/SQLiteDiskIOException;
    goto :goto_66

    .line 779
    :goto_a6
    :try_start_a6
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 780
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_aa
    if-ge v4, p2, :cond_c4

    .line 781
    const-string v5, "events"

    aget-object v6, p1, v4

    const/4 v7, 0x0

    invoke-virtual {v0, v5, v7, v6}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v5

    .line 782
    .local v5, "rowId":J
    const-wide/16 v7, 0x0

    cmp-long v7, v5, v7

    if-ltz v7, :cond_c1

    .line 783
    iget v7, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    add-int/lit8 v7, v7, 0x1

    iput v7, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 780
    .end local v5    # "rowId":J
    :cond_c1
    add-int/lit8 v4, v4, 0x1

    goto :goto_aa

    .line 786
    .end local v4    # "i":I
    :cond_c4
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_c7
    .catch Landroid/database/sqlite/SQLiteDiskIOException; {:try_start_a6 .. :try_end_c7} :catch_f5
    .catch Landroid/database/sqlite/SQLiteDatabaseCorruptException; {:try_start_a6 .. :try_end_c7} :catch_e6
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_a6 .. :try_end_c7} :catch_d7
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_c7} :catch_c8
    .catchall {:try_start_a6 .. :try_end_c7} :catchall_67

    .line 800
    :goto_c7
    goto :goto_104

    .line 796
    :catch_c8
    move-exception v4

    .line 798
    .local v4, "e":Ljava/lang/Exception;
    :try_start_c9
    const-string v5, "CheckinProvider"

    const-string v6, "Exception:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 799
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    goto :goto_104

    .line 793
    .end local v4    # "e":Ljava/lang/Exception;
    :catch_d7
    move-exception v4

    .line 794
    .local v4, "e":Landroid/database/sqlite/SQLiteException;
    const-string v5, "CheckinProvider"

    const-string v6, "SQLiteException:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 795
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .end local v4    # "e":Landroid/database/sqlite/SQLiteException;
    goto :goto_c7

    .line 790
    :catch_e6
    move-exception v4

    .line 791
    .local v4, "ce":Landroid/database/sqlite/SQLiteDatabaseCorruptException;
    const-string v5, "CheckinProvider"

    const-string v6, "SQLiteDatabaseCorruptException:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 792
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .end local v4    # "ce":Landroid/database/sqlite/SQLiteDatabaseCorruptException;
    goto :goto_c7

    .line 787
    :catch_f5
    move-exception v4

    .line 788
    .local v4, "ioe":Landroid/database/sqlite/SQLiteDiskIOException;
    const-string v5, "CheckinProvider"

    const-string v6, "SQLiteDiskIOException:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 789
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I
    :try_end_103
    .catchall {:try_start_c9 .. :try_end_103} :catchall_67

    .end local v4    # "ioe":Landroid/database/sqlite/SQLiteDiskIOException;
    goto :goto_c7

    .line 802
    :goto_104
    :try_start_104
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_107
    .catch Ljava/lang/Exception; {:try_start_104 .. :try_end_107} :catch_108
    .catchall {:try_start_104 .. :try_end_107} :catchall_67

    .line 807
    goto :goto_116

    .line 803
    :catch_108
    move-exception v4

    .line 805
    .local v4, "e":Ljava/lang/Exception;
    :try_start_109
    const-string v5, "CheckinProvider"

    const-string v6, "Exception:"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 806
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getEventCount()I

    move-result v5

    iput v5, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    .line 808
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_116
    monitor-exit v3
    :try_end_117
    .catchall {:try_start_109 .. :try_end_117} :catchall_67

    .line 810
    if-eqz v2, :cond_128

    .line 811
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Lcom/motorola/android/provider/Checkin$Stats$Tag;->EVENTS_DROPPED:Lcom/motorola/android/provider/Checkin$Stats$Tag;

    const/4 v5, 0x0

    int-to-double v6, v2

    invoke-static {v3, v4, v5, v6, v7}, Lcom/motorola/android/provider/Checkin;->updateStats(Landroid/content/ContentResolver;Lcom/motorola/android/provider/Checkin$Stats$Tag;ID)Landroid/net/Uri;

    .line 815
    :cond_128
    if-eqz v1, :cond_12d

    .line 816
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->requestCheckin()V

    .line 818
    :cond_12d
    return-void

    .line 808
    :goto_12e
    :try_start_12e
    monitor-exit v3
    :try_end_12f
    .catchall {:try_start_12e .. :try_end_12f} :catchall_67

    throw v4
.end method

.method private blacklist insertStats(Landroid/content/ContentValues;)J
    .registers 19
    .param p1, "values"    # Landroid/content/ContentValues;

    .line 1001
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v3, v1, Lcom/motorola/android/server/checkin/CheckinProvider;->mStatsLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1002
    :try_start_7
    const-string v0, "tag"

    invoke-virtual {v2, v0}, Landroid/content/ContentValues;->getAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_7 .. :try_end_d} :catchall_15e

    move-object v4, v0

    .line 1003
    .local v4, "tag":Ljava/lang/String;
    if-eqz v4, :cond_145

    .line 1007
    const/4 v5, 0x0

    .line 1010
    .local v5, "cursor":Landroid/database/Cursor;
    :try_start_11
    iget-object v0, v1, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    move-object v15, v0

    .line 1011
    .local v15, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v8, "stats"

    const-string v0, "_id"

    const-string v6, "count"

    const-string v7, "sum"

    filled-new-array {v0, v6, v7}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "tag=?"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v11

    .line 1012
    const/4 v7, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v0, 0x0

    move-object v6, v15

    move-object/from16 v16, v15

    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .local v16, "db":Landroid/database/sqlite/SQLiteDatabase;
    move-object v15, v0

    invoke-virtual/range {v6 .. v15}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    move-object v5, v0

    .line 1016
    const/4 v0, 0x0

    if-eqz v5, :cond_12d

    invoke-interface {v5}, Landroid/database/Cursor;->moveToNext()Z

    move-result v6

    if-nez v6, :cond_45

    move-object/from16 v15, v16

    goto/16 :goto_12f

    .line 1021
    :cond_45
    const/4 v6, 0x0

    invoke-interface {v5, v6}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v6

    .line 1022
    .local v6, "id":J
    const/4 v8, 0x1

    invoke-interface {v5, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v8

    .line 1023
    .local v8, "count":I
    const/4 v9, 0x2

    invoke-interface {v5, v9}, Landroid/database/Cursor;->getDouble(I)D

    move-result-wide v9

    .line 1025
    .local v9, "sum":D
    const-string v11, "count"

    invoke-virtual {v2, v11}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v11

    .line 1026
    .local v11, "countAdd":Ljava/lang/Integer;
    if-eqz v11, :cond_61

    .line 1027
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v12

    add-int/2addr v8, v12

    .line 1029
    :cond_61
    const-string v12, "sum"

    invoke-virtual {v2, v12}, Landroid/content/ContentValues;->getAsDouble(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v12

    .line 1030
    .local v12, "sumAdd":Ljava/lang/Double;
    if-eqz v12, :cond_6e

    .line 1031
    invoke-virtual {v12}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    add-double/2addr v9, v13

    .line 1033
    :cond_6e
    if-gtz v8, :cond_c3

    const-wide/16 v13, 0x0

    cmpl-double v13, v9, v13

    if-nez v13, :cond_c3

    .line 1035
    invoke-virtual/range {v16 .. v16}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_79
    .catchall {:try_start_11 .. :try_end_79} :catchall_13d

    .line 1037
    :try_start_79
    const-string v13, "stats"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "_id="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    .line 1038
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14
    :try_end_92
    .catchall {:try_start_79 .. :try_end_92} :catchall_bb

    .line 1037
    move-object/from16 v15, v16

    .end local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :try_start_94
    invoke-virtual {v15, v13, v14, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1040
    invoke-virtual/range {p0 .. p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    sget-object v14, Lcom/motorola/android/provider/Checkin$Stats;->CONTENT_URI:Landroid/net/Uri;

    .line 1042
    invoke-static {v14, v6, v7}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v14

    .line 1041
    invoke-virtual {v13, v14, v0}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1045
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_ab
    .catchall {:try_start_94 .. :try_end_ab} :catchall_b9

    .line 1047
    :try_start_ab
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_13d

    .line 1048
    nop

    .line 1049
    nop

    .line 1072
    if-eqz v5, :cond_b5

    .line 1073
    :try_start_b2
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_b5
    monitor-exit v3
    :try_end_b6
    .catchall {:try_start_b2 .. :try_end_b6} :catchall_15e

    .line 1049
    const-wide/16 v13, -0x1

    return-wide v13

    .line 1047
    :catchall_b9
    move-exception v0

    goto :goto_be

    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_bb
    move-exception v0

    move-object/from16 v15, v16

    .end local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_be
    :try_start_be
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1048
    nop

    .end local v4    # "tag":Ljava/lang/String;
    .end local v5    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .end local p1    # "values":Landroid/content/ContentValues;
    throw v0

    .line 1033
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v4    # "tag":Ljava/lang/String;
    .restart local v5    # "cursor":Landroid/database/Cursor;
    .restart local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .restart local p1    # "values":Landroid/content/ContentValues;
    :cond_c3
    move-object/from16 v15, v16

    .line 1051
    .end local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_c8
    .catchall {:try_start_be .. :try_end_c8} :catchall_13d

    .line 1053
    if-eqz v11, :cond_d3

    .line 1054
    :try_start_ca
    const-string v13, "count"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v2, v13, v14}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1055
    :cond_d3
    const-string v13, "stats"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "_id="

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1056
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1055
    const/4 v14, 0x0

    invoke-virtual {v15, v13, v2, v0, v14}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1058
    if-eqz v12, :cond_fb

    .line 1059
    const-string v0, "sum"

    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-virtual {v2, v0, v13}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Double;)V

    .line 1060
    :cond_fb
    const-string v0, "stats"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "_id="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    .line 1061
    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1060
    const/4 v14, 0x0

    invoke-virtual {v15, v0, v2, v13, v14}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1063
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_11b
    .catchall {:try_start_ca .. :try_end_11b} :catchall_127

    .line 1065
    :try_start_11b
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_11e
    .catchall {:try_start_11b .. :try_end_11e} :catchall_13d

    .line 1066
    nop

    .line 1067
    nop

    .line 1072
    if-eqz v5, :cond_125

    .line 1073
    :try_start_122
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_125
    monitor-exit v3
    :try_end_126
    .catchall {:try_start_122 .. :try_end_126} :catchall_15e

    .line 1067
    return-wide v6

    .line 1065
    :catchall_127
    move-exception v0

    :try_start_128
    invoke-virtual {v15}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 1066
    nop

    .end local v4    # "tag":Ljava/lang/String;
    .end local v5    # "cursor":Landroid/database/Cursor;
    .end local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .end local p1    # "values":Landroid/content/ContentValues;
    throw v0

    .line 1016
    .end local v6    # "id":J
    .end local v8    # "count":I
    .end local v9    # "sum":D
    .end local v11    # "countAdd":Ljava/lang/Integer;
    .end local v12    # "sumAdd":Ljava/lang/Double;
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v4    # "tag":Ljava/lang/String;
    .restart local v5    # "cursor":Landroid/database/Cursor;
    .restart local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .restart local p1    # "values":Landroid/content/ContentValues;
    :cond_12d
    move-object/from16 v15, v16

    .line 1018
    .end local v16    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_12f
    const-string v0, "stats"

    const/4 v6, 0x0

    invoke-virtual {v15, v0, v6, v2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v6
    :try_end_136
    .catchall {:try_start_128 .. :try_end_136} :catchall_13d

    .line 1072
    if-eqz v5, :cond_13b

    .line 1073
    :try_start_138
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    :cond_13b
    monitor-exit v3

    .line 1018
    return-wide v6

    .line 1072
    .end local v15    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_13d
    move-exception v0

    if-eqz v5, :cond_143

    .line 1073
    invoke-interface {v5}, Landroid/database/Cursor;->close()V

    .line 1074
    :cond_143
    nop

    .end local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .end local p1    # "values":Landroid/content/ContentValues;
    throw v0

    .line 1004
    .end local v5    # "cursor":Landroid/database/Cursor;
    .restart local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .restart local p1    # "values":Landroid/content/ContentValues;
    :cond_145
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Tag required:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .end local p1    # "values":Landroid/content/ContentValues;
    throw v0

    .line 1075
    .end local v4    # "tag":Ljava/lang/String;
    .restart local p0    # "this":Lcom/motorola/android/server/checkin/CheckinProvider;
    .restart local p1    # "values":Landroid/content/ContentValues;
    :catchall_15e
    move-exception v0

    monitor-exit v3
    :try_end_160
    .catchall {:try_start_138 .. :try_end_160} :catchall_15e

    throw v0
.end method

.method private blacklist isInsertAllowed(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 9
    .param p1, "tagName"    # Ljava/lang/String;
    .param p2, "eventName"    # Ljava/lang/String;

    .line 697
    const/4 v0, 0x1

    .line 698
    .local v0, "result":Z
    iget-boolean v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allEventTagsAllowed:Z

    const/4 v2, 0x3

    const-string v3, "CheckinProvider"

    if-nez v1, :cond_59

    .line 699
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 700
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;

    .line 701
    .local v1, "events":Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;
    if-nez v1, :cond_37

    .line 702
    invoke-static {v3, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 703
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isInsertAllowed - all events with the tag allowed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3b

    .line 706
    :cond_37
    invoke-virtual {v1, p2}, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;->isAllowed(Ljava/lang/String;)Z

    move-result v0

    .line 708
    .end local v1    # "events":Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;
    :cond_3b
    :goto_3b
    goto :goto_59

    .line 710
    :cond_3c
    invoke-static {v3, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 711
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "isInsertAllowed - Event tag not allowed: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 714
    :cond_58
    const/4 v0, 0x0

    .line 718
    :cond_59
    :goto_59
    invoke-static {v3, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_89

    .line 719
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isInsertAllowed - The Event with tag="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " event="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " returns"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 722
    :cond_89
    return v0
.end method

.method private blacklist readAndSetProperties()V
    .registers 15

    .line 410
    const/4 v0, 0x0

    .line 411
    .local v0, "cursor":Landroid/database/Cursor;
    const-string v1, "CheckinProvider"

    const/4 v2, 0x3

    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_f

    .line 412
    const-string v3, "readAndSetProperties()"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    :cond_f
    :try_start_f
    iget-object v3, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v4

    .line 415
    .local v4, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v5, "properties"

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v12}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    move-object v0, v3

    .line 417
    const-string v3, "tag"

    invoke-interface {v0, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 418
    .local v3, "tag":I
    const-string v5, "value"

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 420
    .local v5, "value":I
    const/4 v6, 0x0

    .line 422
    .local v6, "initializedEventTags":Z
    :goto_30
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_1d4

    .line 424
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 425
    .local v7, "sTag":Ljava/lang/String;
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    .line 426
    .local v9, "sValue":Ljava/lang/String;
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v10
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_43} :catch_1f3
    .catchall {:try_start_f .. :try_end_43} :catchall_1f1

    const-string v11, "readAndSetProperties %s:%s"

    if-eqz v10, :cond_52

    .line 427
    :try_start_47
    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    :cond_52
    sget-object v10, Lcom/motorola/android/provider/Checkin$Properties$Tag;->EVENT_LIMIT:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_5c
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_5c} :catch_1f3
    .catchall {:try_start_47 .. :try_end_5c} :catchall_1f1

    if-eqz v10, :cond_a1

    .line 432
    :try_start_5e
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 433
    .local v8, "i":I
    const/16 v10, 0x3e8

    if-le v8, v10, :cond_90

    .line 434
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v10

    if-eqz v10, :cond_77

    .line 435
    filled-new-array {v7, v9}, [Ljava/lang/Object;

    move-result-object v10

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    :cond_77
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v10

    if-eqz v10, :cond_8e

    .line 438
    const-string v10, "setting log event limit: %d"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 440
    :cond_8e
    iput v8, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLimit:I
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_90} :catch_91
    .catchall {:try_start_5e .. :try_end_90} :catchall_1f1

    .line 444
    .end local v8    # "i":I
    :cond_90
    goto :goto_30

    .line 442
    :catch_91
    move-exception v8

    .line 443
    .local v8, "e":Ljava/lang/Exception;
    :try_start_92
    const-string v10, "failed setting EVENT_LIMIT:%s"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 445
    nop

    .end local v8    # "e":Ljava/lang/Exception;
    goto :goto_30

    .line 447
    :cond_a1
    sget-object v10, Lcom/motorola/android/provider/Checkin$Properties$Tag;->PROCESS_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_ab
    .catch Ljava/lang/Exception; {:try_start_92 .. :try_end_ab} :catch_1f3
    .catchall {:try_start_92 .. :try_end_ab} :catchall_1f1

    const-string v11, "."

    const/4 v12, 0x1

    if-eqz v10, :cond_f6

    .line 448
    if-nez v9, :cond_b8

    .line 449
    :try_start_b2
    const-string v10, "Value provided for Checkin.Properties.Tag.PROCESS_TAGS is null"

    invoke-static {v1, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f6

    .line 451
    :cond_b8
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v10

    if-eqz v10, :cond_cb

    .line 452
    const-string v10, "setting checkin.process_tags: %s"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v13

    invoke-static {v10, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 454
    :cond_cb
    invoke-direct {p0, v9}, Lcom/motorola/android/server/checkin/CheckinProvider;->initTags(Ljava/lang/String;)Ljava/util/HashSet;

    move-result-object v10

    iput-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinProcessTags:Ljava/util/HashSet;

    .line 459
    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinProcessTags:Ljava/util/HashSet;

    invoke-virtual {v10}, Ljava/util/HashSet;->size()I

    move-result v10

    if-ne v10, v12, :cond_e1

    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinProcessTags:Ljava/util/HashSet;

    invoke-virtual {v10, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f1

    :cond_e1
    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinProcessTags:Ljava/util/HashSet;

    .line 460
    invoke-virtual {v10}, Ljava/util/HashSet;->size()I

    move-result v10

    if-le v10, v12, :cond_f4

    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinProcessTags:Ljava/util/HashSet;

    invoke-virtual {v10, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f4

    .line 461
    :cond_f1
    iput-boolean v12, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allProcessTagsAllowed:Z

    goto :goto_f6

    .line 463
    :cond_f4
    iput-boolean v8, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allProcessTagsAllowed:Z

    .line 467
    :cond_f6
    :goto_f6
    sget-object v10, Lcom/motorola/android/provider/Checkin$Properties$Tag;->EVENT_TAGS:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_149

    .line 468
    if-nez v9, :cond_10a

    .line 469
    const-string v8, "Value provided for Checkin.Properties.Tag.EVENT_TAGS is null"

    invoke-static {v1, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_149

    .line 471
    :cond_10a
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v10

    if-eqz v10, :cond_11d

    .line 472
    const-string v10, "setting checkin.event_tags: %s"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v13

    invoke-static {v10, v13}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    :cond_11d
    invoke-virtual {p0, v9}, Lcom/motorola/android/server/checkin/CheckinProvider;->initEventTags(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v10

    iput-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    .line 480
    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v10

    if-ne v10, v12, :cond_133

    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    invoke-interface {v10, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_143

    :cond_133
    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    .line 481
    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v10

    if-le v10, v12, :cond_146

    iget-object v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    invoke-interface {v10, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_146

    .line 482
    :cond_143
    iput-boolean v12, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allEventTagsAllowed:Z

    goto :goto_148

    .line 484
    :cond_146
    iput-boolean v8, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allEventTagsAllowed:Z

    .line 487
    :goto_148
    const/4 v6, 0x1

    .line 490
    :cond_149
    :goto_149
    sget-object v8, Lcom/motorola/android/provider/Checkin$Properties$Tag;->LOG_LEVEL:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_153
    .catch Ljava/lang/Exception; {:try_start_b2 .. :try_end_153} :catch_1f3
    .catchall {:try_start_b2 .. :try_end_153} :catchall_1f1

    if-eqz v8, :cond_18b

    .line 492
    :try_start_155
    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v8

    .line 493
    .local v8, "i":I
    const/4 v10, 0x2

    if-gt v10, v8, :cond_178

    const/4 v10, 0x7

    if-gt v8, v10, :cond_178

    .line 494
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v10

    if-eqz v10, :cond_176

    .line 495
    const-string v10, "setting log level: %d"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 497
    :cond_176
    iput v8, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_logLevel:I
    :try_end_178
    .catch Ljava/lang/Exception; {:try_start_155 .. :try_end_178} :catch_17a
    .catchall {:try_start_155 .. :try_end_178} :catchall_1f1

    .line 501
    .end local v8    # "i":I
    :cond_178
    goto/16 :goto_30

    .line 499
    :catch_17a
    move-exception v8

    .line 500
    .local v8, "e":Ljava/lang/Exception;
    :try_start_17b
    const-string v10, "failed setting LOG_LEVEL:%s"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 502
    nop

    .end local v8    # "e":Ljava/lang/Exception;
    goto/16 :goto_30

    .line 504
    :cond_18b
    sget-object v8, Lcom/motorola/android/provider/Checkin$Properties$Tag;->PRIV_BITFIELD:Lcom/motorola/android/provider/Checkin$Properties$Tag;

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_195
    .catch Ljava/lang/Exception; {:try_start_17b .. :try_end_195} :catch_1f3
    .catchall {:try_start_17b .. :try_end_195} :catchall_1f1

    if-eqz v8, :cond_1d2

    .line 506
    :try_start_197
    invoke-static {v9}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    iput-wide v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_privBitField:J

    .line 507
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v8

    if-eqz v8, :cond_1bf

    .line 508
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "CheckinProvider.readAndSetProperties set _privBitField to "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-wide v10, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_privBitField:J

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1bf
    .catch Ljava/lang/Exception; {:try_start_197 .. :try_end_1bf} :catch_1c1
    .catchall {:try_start_197 .. :try_end_1bf} :catchall_1f1

    .line 514
    :cond_1bf
    goto/16 :goto_30

    .line 511
    :catch_1c1
    move-exception v8

    .line 512
    .restart local v8    # "e":Ljava/lang/Exception;
    :try_start_1c2
    const-string v10, "failed setting PRIV_BITFIELD:%s"

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v10, v11}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v1, v10, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 515
    nop

    .end local v8    # "e":Ljava/lang/Exception;
    goto/16 :goto_30

    .line 518
    .end local v7    # "sTag":Ljava/lang/String;
    .end local v9    # "sValue":Ljava/lang/String;
    :cond_1d2
    goto/16 :goto_30

    .line 521
    :cond_1d4
    if-nez v6, :cond_1eb

    .line 522
    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_1e1

    .line 523
    const-string v2, "database bringup - setting event tag white-list to OTA profile: CHECKIN_FAILURE,CHECKIN_SUCCESS,DEVICE_PROPERTIES,DEV_ATTRIBS:SW,MOT_CCE_STATS:CS_Notif_FFA,MOT_OTA:LOG,MOT_PRIVACY_PROFILE"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    :cond_1e1
    const-string v2, "CHECKIN_FAILURE,CHECKIN_SUCCESS,DEVICE_PROPERTIES,DEV_ATTRIBS:SW,MOT_CCE_STATS:CS_Notif_FFA,MOT_OTA:LOG,MOT_PRIVACY_PROFILE"

    invoke-virtual {p0, v2}, Lcom/motorola/android/server/checkin/CheckinProvider;->initEventTags(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v2

    iput-object v2, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_checkinEventTags:Ljava/util/Map;

    .line 527
    iput-boolean v8, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_allEventTagsAllowed:Z
    :try_end_1eb
    .catch Ljava/lang/Exception; {:try_start_1c2 .. :try_end_1eb} :catch_1f3
    .catchall {:try_start_1c2 .. :try_end_1eb} :catchall_1f1

    .line 532
    .end local v3    # "tag":I
    .end local v4    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v5    # "value":I
    .end local v6    # "initializedEventTags":Z
    :cond_1eb
    if-eqz v0, :cond_1fd

    :goto_1ed
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_1fd

    :catchall_1f1
    move-exception v1

    goto :goto_1fe

    .line 529
    :catch_1f3
    move-exception v2

    .line 530
    .local v2, "e":Ljava/lang/Exception;
    :try_start_1f4
    const-string v3, "failed to read and set properties"

    invoke-static {v1, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1f9
    .catchall {:try_start_1f4 .. :try_end_1f9} :catchall_1f1

    .line 532
    nop

    .end local v2    # "e":Ljava/lang/Exception;
    if-eqz v0, :cond_1fd

    goto :goto_1ed

    .line 534
    :cond_1fd
    :goto_1fd
    return-void

    .line 532
    :goto_1fe
    if-eqz v0, :cond_203

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 533
    :cond_203
    throw v1
.end method

.method private blacklist readEventCount()I
    .registers 3

    .line 400
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_eventLock:Ljava/lang/Object;

    monitor-enter v0

    .line 401
    :try_start_3
    iget v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_storedEvents:I

    monitor-exit v0

    return v1

    .line 402
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private blacklist requestCheckin()V
    .registers 4

    .line 540
    iget-boolean v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_requestedCheckin:Z

    if-eqz v0, :cond_5

    .line 541
    return-void

    .line 543
    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->_requestedCheckin:Z

    .line 544
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.motorola.blur.service.blur.Actions.CHECKIN"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 545
    .local v0, "i":Landroid/content/Intent;
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 546
    new-instance v1, Ljava/util/Random;

    invoke-direct {v1}, Ljava/util/Random;-><init>()V

    invoke-virtual {v1}, Ljava/util/Random;->nextInt()I

    move-result v1

    const-string v2, "com.motorola.blur.service.blur.checkin.request_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 547
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 548
    return-void
.end method


# virtual methods
.method public whitelist delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "where"    # Ljava/lang/String;
    .param p3, "args"    # [Ljava/lang/String;

    .line 1145
    invoke-direct {p0, p1}, Lcom/motorola/android/server/checkin/CheckinProvider;->checkPermissions(Landroid/net/Uri;)V

    .line 1146
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_49

    .line 1147
    if-eqz p2, :cond_30

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_17

    goto :goto_30

    .line 1148
    :cond_17
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WHERE clause not supported for delete: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1151
    :cond_30
    :goto_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1152
    const/4 p3, 0x0

    goto :goto_54

    .line 1153
    :cond_49
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_af

    .line 1157
    :goto_54
    const/4 v0, 0x0

    .line 1158
    .local v0, "count":I
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "events"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, "CheckinProvider"

    if-eqz v1, :cond_86

    .line 1159
    invoke-direct {p0, p1, p2, p3}, Lcom/motorola/android/server/checkin/CheckinProvider;->deleteFromEvents(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 1160
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->readEventCount()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%d events delete %d left"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_a2

    .line 1163
    :cond_86
    :try_start_86
    iget-object v1, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1164
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_9a} :catch_9c

    move v0, v2

    .line 1167
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    goto :goto_a2

    .line 1165
    :catch_9c
    move-exception v1

    .line 1166
    .local v1, "e":Ljava/lang/Exception;
    const-string v2, "delete: Error in deleting database"

    invoke-static {v3, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1169
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_a2
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 1170
    return v0

    .line 1154
    .end local v0    # "count":I
    :cond_af
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid delete URI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist getType(Landroid/net/Uri;)Ljava/lang/String;
    .registers 5
    .param p1, "uri"    # Landroid/net/Uri;

    .line 1199
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_2a

    .line 1200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vnd.android.cursor.dir/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1201
    :cond_2a
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_53

    .line 1202
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "vnd.android.cursor.item/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 1204
    :cond_53
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid URI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist initEventTags(Ljava/lang/String;)Ljava/util/Map;
    .registers 11
    .param p1, "commaSeparatedTags"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;",
            ">;"
        }
    .end annotation

    .line 276
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 279
    .local v0, "result":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;>;"
    if-eqz p1, :cond_89

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_89

    .line 285
    :cond_f
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_18
    if-ge v4, v2, :cond_4f

    aget-object v5, v1, v4

    .line 287
    .local v5, "tagString":Ljava/lang/String;
    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 288
    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 287
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 290
    .local v6, "eventList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 292
    .local v7, "tagName":Ljava/lang/String;
    invoke-interface {v6, v3}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 295
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_44

    const/4 v8, 0x0

    goto :goto_49

    :cond_44
    new-instance v8, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;

    invoke-direct {v8, v6}, Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;-><init>(Ljava/util/List;)V

    .line 296
    .local v8, "events":Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;
    :goto_49
    invoke-interface {v0, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    .end local v5    # "tagString":Ljava/lang/String;
    .end local v6    # "eventList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v7    # "tagName":Ljava/lang/String;
    .end local v8    # "events":Lcom/motorola/android/server/checkin/CheckinProvider$AllowedList;
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 299
    :cond_4f
    const/4 v1, 0x3

    const-string v2, "CheckinProvider"

    invoke-static {v2, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_88

    .line 300
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initEventTags - input: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "initEventTags - all the tags with allowed list are cached: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 302
    invoke-interface {v0}, Ljava/util/Map;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 301
    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    :cond_88
    return-object v0

    .line 280
    :cond_89
    :goto_89
    return-object v0
.end method

.method public whitelist insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    .registers 9
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;

    .line 598
    invoke-direct {p0, p1}, Lcom/motorola/android/server/checkin/CheckinProvider;->checkPermissions(Landroid/net/Uri;)V

    .line 601
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 603
    .local v0, "table":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_76

    .line 608
    const/4 v1, 0x0

    :try_start_1a
    const-string v2, "events"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 609
    const-string v2, "tagType"

    invoke-virtual {p1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p2, v2}, Lcom/motorola/android/server/checkin/CheckinProvider;->insertEvent(Landroid/content/ContentValues;Ljava/lang/String;)J

    move-result-wide v2

    .local v2, "id":J
    goto :goto_55

    .line 610
    .end local v2    # "id":J
    :cond_2d
    const-string v2, "stats"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 611
    invoke-direct {p0, p2}, Lcom/motorola/android/server/checkin/CheckinProvider;->insertStats(Landroid/content/ContentValues;)J

    move-result-wide v2

    .restart local v2    # "id":J
    goto :goto_55

    .line 612
    .end local v2    # "id":J
    :cond_3a
    const-string v2, "crashes"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    .line 613
    invoke-direct {p0, p2}, Lcom/motorola/android/server/checkin/CheckinProvider;->insertCrash(Landroid/content/ContentValues;)J

    move-result-wide v2

    .restart local v2    # "id":J
    goto :goto_55

    .line 615
    .end local v2    # "id":J
    :cond_47
    iget-object v2, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 616
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {v2, v0, v1, p2}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    .line 617
    .local v3, "id":J
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->readAndSetProperties()V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_54} :catch_6d

    move-wide v2, v3

    .line 622
    .end local v3    # "id":J
    .local v2, "id":J
    :goto_55
    nop

    .line 624
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-gez v4, :cond_5d

    .line 625
    return-object v1

    .line 627
    :cond_5d
    invoke-static {p1, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object p1

    .line 628
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-virtual {v4, p1, v1}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V

    .line 629
    return-object p1

    .line 619
    .end local v2    # "id":J
    :catch_6d
    move-exception v2

    .line 620
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "CheckinProvider"

    const-string v4, "insert: Error in inserting the data to database"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 621
    return-object v1

    .line 604
    .end local v2    # "e":Ljava/lang/Exception;
    :cond_76
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid insert URI: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist onCreate()Z
    .registers 5

    .line 552
    new-instance v0, Lcom/motorola/android/server/checkin/CheckinProvider$OpenHelper;

    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/motorola/android/server/checkin/CheckinProvider$OpenHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    .line 555
    new-instance v0, Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;

    const/16 v1, 0x10

    const-wide/16 v2, 0x1f4

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;-><init>(Lcom/motorola/android/server/checkin/CheckinProvider;IJ)V

    iput-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mEventInsertThread:Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;

    .line 556
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mEventInsertThread:Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;

    invoke-virtual {v0}, Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;->start()V

    .line 557
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->readAndSetProperties()V

    .line 558
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->initEventCount()V

    .line 559
    const/4 v0, 0x3

    const-string v1, "CheckinProvider"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 560
    invoke-direct {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->readEventCount()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v2, "Current Event Count is : %d"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 562
    :cond_3f
    const/4 v0, 0x1

    return v0
.end method

.method public whitelist query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .registers 21
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "select"    # [Ljava/lang/String;
    .param p3, "where"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/String;
    .param p5, "sort"    # Ljava/lang/String;

    .line 567
    move-object v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/String;

    .line 568
    .local v4, "table":Ljava/lang/String;
    invoke-direct/range {p0 .. p1}, Lcom/motorola/android/server/checkin/CheckinProvider;->checkPermissions(Landroid/net/Uri;)V

    .line 569
    const-string v0, "events"

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v5, "CheckinProvider"

    if-eqz v0, :cond_33

    .line 570
    const/4 v0, 0x3

    invoke-static {v5, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 571
    const-string v0, "flushing event queue"

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v0, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 573
    :cond_2e
    iget-object v0, v1, Lcom/motorola/android/server/checkin/CheckinProvider;->mEventInsertThread:Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;

    invoke-virtual {v0}, Lcom/motorola/android/server/checkin/CheckinProvider$EventInsertThread;->queueFlush()V

    .line 575
    :cond_33
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    move-object v3, v0

    .line 576
    .local v3, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    invoke-virtual {v3, v4}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 577
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v6, 0x2

    if-ne v0, v6, :cond_62

    .line 578
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "_id="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static/range {p1 .. p1}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/database/sqlite/SQLiteQueryBuilder;->appendWhere(Ljava/lang/CharSequence;)V

    goto :goto_6d

    .line 579
    :cond_62
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v6, 0x1

    if-ne v0, v6, :cond_a5

    .line 583
    :goto_6d
    const/4 v14, 0x0

    .line 585
    .local v14, "cursor":Landroid/database/Cursor;
    :try_start_6e
    iget-object v0, v1, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    .line 586
    .local v7, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v6, v3

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    move-object/from16 v10, p4

    move-object/from16 v13, p5

    invoke-virtual/range {v6 .. v13}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    move-object v14, v0

    .line 587
    if-eqz v14, :cond_91

    .line 588
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-interface {v14, v0, v2}, Landroid/database/Cursor;->setNotificationUri(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_91} :catch_92

    .line 592
    .end local v7    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :cond_91
    goto :goto_a4

    .line 590
    :catch_92
    move-exception v0

    .line 591
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v3}, Landroid/database/sqlite/SQLiteQueryBuilder;->getTables()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "query: Error in querying table %s"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 593
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_a4
    return-object v14

    .line 580
    .end local v14    # "cursor":Landroid/database/Cursor;
    :cond_a5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid query URI: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .registers 10
    .param p1, "uri"    # Landroid/net/Uri;
    .param p2, "values"    # Landroid/content/ContentValues;
    .param p3, "where"    # Ljava/lang/String;
    .param p4, "args"    # [Ljava/lang/String;

    .line 1120
    invoke-direct {p0, p1}, Lcom/motorola/android/server/checkin/CheckinProvider;->checkPermissions(Landroid/net/Uri;)V

    .line 1121
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_49

    .line 1122
    if-eqz p3, :cond_30

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_17

    goto :goto_30

    .line 1123
    :cond_17
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WHERE clause not supported for update: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1126
    :cond_30
    :goto_30
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "_id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Landroid/content/ContentUris;->parseId(Landroid/net/Uri;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 1127
    const/4 p4, 0x0

    goto :goto_54

    .line 1128
    :cond_49
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_81

    .line 1132
    :goto_54
    iget-object v0, p0, Lcom/motorola/android/server/checkin/CheckinProvider;->mOpenHelper:Landroid/database/sqlite/SQLiteOpenHelper;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1133
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0x0

    .line 1135
    .local v1, "count":I
    :try_start_5b
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2, p2, p3, p4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v2

    move v1, v2

    .line 1136
    invoke-virtual {p0}, Lcom/motorola/android/server/checkin/CheckinProvider;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v3}, Landroid/content/ContentResolver;->notifyChange(Landroid/net/Uri;Landroid/database/ContentObserver;)V
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_77} :catch_78

    .line 1139
    goto :goto_80

    .line 1137
    :catch_78
    move-exception v2

    .line 1138
    .local v2, "e":Ljava/lang/Exception;
    const-string v3, "CheckinProvider"

    const-string v4, "Update: Error in updating database"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1140
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_80
    return v1

    .line 1129
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "count":I
    :cond_81
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid update URI: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
