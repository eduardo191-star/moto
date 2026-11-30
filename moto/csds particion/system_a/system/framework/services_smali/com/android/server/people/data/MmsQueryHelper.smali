.class Lcom/android/server/people/data/MmsQueryHelper;
.super Ljava/lang/Object;
.source "MmsQueryHelper.java"


# static fields
.field private static final MILLIS_PER_SECONDS:J = 0x3e8L

.field private static final MSG_BOX_TO_EVENT_TYPE:Landroid/util/SparseIntArray;

.field private static final TAG:Ljava/lang/String; = "MmsQueryHelper"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentCountryIso:Ljava/lang/String;

.field private final mEventConsumer:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lcom/android/server/people/data/Event;",
            ">;"
        }
    .end annotation
.end field

.field private mLastMessageTimestamp:J


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 41
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lcom/android/server/people/data/MmsQueryHelper;->MSG_BOX_TO_EVENT_TYPE:Landroid/util/SparseIntArray;

    .line 44
    sget-object v0, Lcom/android/server/people/data/MmsQueryHelper;->MSG_BOX_TO_EVENT_TYPE:Landroid/util/SparseIntArray;

    const/4 v1, 0x1

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 45
    sget-object v0, Lcom/android/server/people/data/MmsQueryHelper;->MSG_BOX_TO_EVENT_TYPE:Landroid/util/SparseIntArray;

    const/4 v1, 0x2

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 46
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/util/function/BiConsumer;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/function/BiConsumer<",
            "Ljava/lang/String;",
            "Lcom/android/server/people/data/Event;",
            ">;)V"
        }
    .end annotation

    .line 58
    .local p2, "eventConsumer":Ljava/util/function/BiConsumer;, "Ljava/util/function/BiConsumer<Ljava/lang/String;Lcom/android/server/people/data/Event;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lcom/android/server/people/data/MmsQueryHelper;->mContext:Landroid/content/Context;

    .line 60
    iput-object p2, p0, Lcom/android/server/people/data/MmsQueryHelper;->mEventConsumer:Ljava/util/function/BiConsumer;

    .line 61
    iget-object v0, p0, Lcom/android/server/people/data/MmsQueryHelper;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/people/data/Utils;->getCurrentCountryIso(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/people/data/MmsQueryHelper;->mCurrentCountryIso:Ljava/lang/String;

    .line 62
    return-void
.end method

.method private addEvent(Ljava/lang/String;JI)Z
    .registers 8
    .param p1, "phoneNumber"    # Ljava/lang/String;
    .param p2, "date"    # J
    .param p4, "msgBox"    # I

    .line 144
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/people/data/MmsQueryHelper;->validateEvent(Ljava/lang/String;JI)Z

    move-result v0

    if-nez v0, :cond_8

    .line 145
    const/4 v0, 0x0

    return v0

    .line 147
    :cond_8
    sget-object v0, Lcom/android/server/people/data/MmsQueryHelper;->MSG_BOX_TO_EVENT_TYPE:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p4}, Landroid/util/SparseIntArray;->get(I)I

    move-result v0

    .line 148
    .local v0, "eventType":I
    iget-object v1, p0, Lcom/android/server/people/data/MmsQueryHelper;->mEventConsumer:Ljava/util/function/BiConsumer;

    new-instance v2, Lcom/android/server/people/data/Event;

    invoke-direct {v2, p2, p3, v0}, Lcom/android/server/people/data/Event;-><init>(JI)V

    invoke-interface {v1, p1, v2}, Ljava/util/function/BiConsumer;->accept(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 149
    const/4 v1, 0x1

    return v1
.end method

.method private getMmsAddress(Ljava/lang/String;I)Ljava/lang/String;
    .registers 14
    .param p1, "msgId"    # Ljava/lang/String;
    .param p2, "msgBox"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 115
    invoke-static {p1}, Landroid/provider/Telephony$Mms$Addr;->getAddrUriForMessage(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v6

    .line 116
    .local v6, "addressUri":Landroid/net/Uri;
    const-string v7, "address"

    const-string/jumbo v8, "type"

    filled-new-array {v7, v8}, [Ljava/lang/String;

    move-result-object v2

    .line 117
    .local v2, "projection":[Ljava/lang/String;
    const/4 v9, 0x0

    .line 118
    .local v9, "address":Ljava/lang/String;
    iget-object v0, p0, Lcom/android/server/people/data/MmsQueryHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, v6

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 120
    .local v0, "cursor":Landroid/database/Cursor;
    const/4 v1, 0x0

    if-nez v0, :cond_2f

    .line 121
    :try_start_1f
    const-string v3, "MmsQueryHelper"

    const-string v4, "Cursor is null when querying MMS address table."

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_26
    .catchall {:try_start_1f .. :try_end_26} :catchall_2d

    .line 122
    nop

    .line 136
    if-eqz v0, :cond_2c

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 122
    :cond_2c
    return-object v1

    .line 118
    :catchall_2d
    move-exception v1

    goto :goto_66

    .line 124
    :cond_2f
    :goto_2f
    :try_start_2f
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_55

    .line 126
    invoke-interface {v0, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 127
    .local v3, "typeIndex":I
    invoke-interface {v0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    .line 129
    .local v4, "type":I
    const/4 v5, 0x1

    if-ne p2, v5, :cond_44

    const/16 v5, 0x89

    if-eq v4, v5, :cond_4b

    :cond_44
    const/4 v5, 0x2

    if-ne p2, v5, :cond_54

    const/16 v5, 0x97

    if-ne v4, v5, :cond_54

    .line 132
    :cond_4b
    invoke-interface {v0, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 133
    .local v5, "addrIndex":I
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10
    :try_end_53
    .catchall {:try_start_2f .. :try_end_53} :catchall_2d

    move-object v9, v10

    .line 135
    .end local v3    # "typeIndex":I
    .end local v4    # "type":I
    .end local v5    # "addrIndex":I
    :cond_54
    goto :goto_2f

    .line 136
    :cond_55
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 137
    .end local v0    # "cursor":Landroid/database/Cursor;
    invoke-static {v9}, Landroid/provider/Telephony$Mms;->isPhoneNumber(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5f

    .line 138
    return-object v1

    .line 140
    :cond_5f
    iget-object v0, p0, Lcom/android/server/people/data/MmsQueryHelper;->mCurrentCountryIso:Ljava/lang/String;

    invoke-static {v9, v0}, Landroid/telephony/PhoneNumberUtils;->formatNumberToE164(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 118
    .restart local v0    # "cursor":Landroid/database/Cursor;
    :goto_66
    if-eqz v0, :cond_70

    :try_start_68
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :try_end_6b
    .catchall {:try_start_68 .. :try_end_6b} :catchall_6c

    goto :goto_70

    :catchall_6c
    move-exception v3

    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_70
    :goto_70
    throw v1
.end method

.method private validateEvent(Ljava/lang/String;JI)Z
    .registers 7
    .param p1, "phoneNumber"    # Ljava/lang/String;
    .param p2, "date"    # J
    .param p4, "msgBox"    # I

    .line 153
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_16

    sget-object v0, Lcom/android/server/people/data/MmsQueryHelper;->MSG_BOX_TO_EVENT_TYPE:Landroid/util/SparseIntArray;

    .line 155
    invoke-virtual {v0, p4}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 153
    :goto_17
    return v0
.end method


# virtual methods
.method getLastMessageTimestamp()J
    .registers 3

    .line 110
    iget-wide v0, p0, Lcom/android/server/people/data/MmsQueryHelper;->mLastMessageTimestamp:J

    return-wide v0
.end method

.method querySince(J)Z
    .registers 21
    .param p1, "sinceTime"    # J

    .line 70
    move-object/from16 v1, p0

    const-string v0, "_id"

    const-string v2, "date"

    const-string/jumbo v3, "msg_box"

    filled-new-array {v0, v2, v3}, [Ljava/lang/String;

    move-result-object v6

    .line 71
    .local v6, "projection":[Ljava/lang/String;
    const-string v10, "date > ?"

    .line 73
    .local v10, "selection":Ljava/lang/String;
    const-wide/16 v11, 0x3e8

    div-long v4, p1, v11

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v8

    .line 74
    .local v8, "selectionArgs":[Ljava/lang/String;
    const/4 v13, 0x0

    .line 75
    .local v13, "hasResults":Z
    invoke-static {}, Landroid/os/Binder;->allowBlockingForCurrentThread()V

    .line 77
    :try_start_1f
    iget-object v4, v1, Lcom/android/server/people/data/MmsQueryHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    const/4 v9, 0x0

    move-object v7, v10

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_2d
    .catchall {:try_start_1f .. :try_end_2d} :catchall_3d

    .line 79
    .local v4, "cursor":Landroid/database/Cursor;
    if-nez v4, :cond_47

    .line 80
    :try_start_2f
    const-string v0, "MmsQueryHelper"

    const-string v2, "Cursor is null when querying MMS table."

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36
    .catchall {:try_start_2f .. :try_end_36} :catchall_44

    .line 81
    nop

    .line 102
    if-eqz v4, :cond_3f

    :try_start_39
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_3c
    .catchall {:try_start_39 .. :try_end_3c} :catchall_3d

    goto :goto_3f

    .line 104
    .end local v4    # "cursor":Landroid/database/Cursor;
    :catchall_3d
    move-exception v0

    goto :goto_a0

    .restart local v4    # "cursor":Landroid/database/Cursor;
    :cond_3f
    :goto_3f
    invoke-static {}, Landroid/os/Binder;->defaultBlockingForCurrentThread()V

    .line 81
    const/4 v0, 0x0

    return v0

    .line 77
    :catchall_44
    move-exception v0

    move-object v2, v0

    goto :goto_93

    .line 83
    :cond_47
    :goto_47
    :try_start_47
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_8b

    .line 85
    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v5

    .line 86
    .local v5, "msgIdIndex":I
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    .line 89
    .local v7, "msgId":Ljava/lang/String;
    invoke-interface {v4, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 90
    .local v9, "dateIndex":I
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    mul-long/2addr v14, v11

    .line 93
    .local v14, "date":J
    invoke-interface {v4, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v16

    move/from16 v17, v16

    .line 94
    .local v17, "msgBoxIndex":I
    move/from16 v11, v17

    .end local v17    # "msgBoxIndex":I
    .local v11, "msgBoxIndex":I
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    .line 96
    .local v12, "msgBox":I
    move-object/from16 v16, v2

    move-object/from16 v17, v3

    iget-wide v2, v1, Lcom/android/server/people/data/MmsQueryHelper;->mLastMessageTimestamp:J

    invoke-static {v2, v3, v14, v15}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    iput-wide v2, v1, Lcom/android/server/people/data/MmsQueryHelper;->mLastMessageTimestamp:J

    .line 97
    invoke-direct {v1, v7, v12}, Lcom/android/server/people/data/MmsQueryHelper;->getMmsAddress(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    .line 98
    .local v2, "address":Ljava/lang/String;
    if-eqz v2, :cond_84

    invoke-direct {v1, v2, v14, v15, v12}, Lcom/android/server/people/data/MmsQueryHelper;->addEvent(Ljava/lang/String;JI)Z

    move-result v3
    :try_end_80
    .catchall {:try_start_47 .. :try_end_80} :catchall_44

    if-eqz v3, :cond_84

    .line 99
    const/4 v3, 0x1

    move v13, v3

    .line 101
    .end local v2    # "address":Ljava/lang/String;
    .end local v5    # "msgIdIndex":I
    .end local v7    # "msgId":Ljava/lang/String;
    .end local v9    # "dateIndex":I
    .end local v11    # "msgBoxIndex":I
    .end local v12    # "msgBox":I
    .end local v14    # "date":J
    :cond_84
    move-object/from16 v2, v16

    move-object/from16 v3, v17

    const-wide/16 v11, 0x3e8

    goto :goto_47

    .line 102
    :cond_8b
    :try_start_8b
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_3d

    .line 104
    .end local v4    # "cursor":Landroid/database/Cursor;
    invoke-static {}, Landroid/os/Binder;->defaultBlockingForCurrentThread()V

    .line 105
    nop

    .line 106
    return v13

    .line 77
    .restart local v4    # "cursor":Landroid/database/Cursor;
    :goto_93
    if-eqz v4, :cond_9e

    :try_start_95
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_98
    .catchall {:try_start_95 .. :try_end_98} :catchall_99

    goto :goto_9e

    :catchall_99
    move-exception v0

    move-object v3, v0

    :try_start_9b
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9e
    :goto_9e
    nop

    .end local v6    # "projection":[Ljava/lang/String;
    .end local v8    # "selectionArgs":[Ljava/lang/String;
    .end local v10    # "selection":Ljava/lang/String;
    .end local v13    # "hasResults":Z
    .end local p0    # "this":Lcom/android/server/people/data/MmsQueryHelper;
    .end local p1    # "sinceTime":J
    throw v2
    :try_end_a0
    .catchall {:try_start_9b .. :try_end_a0} :catchall_3d

    .line 104
    .end local v4    # "cursor":Landroid/database/Cursor;
    .restart local v6    # "projection":[Ljava/lang/String;
    .restart local v8    # "selectionArgs":[Ljava/lang/String;
    .restart local v10    # "selection":Ljava/lang/String;
    .restart local v13    # "hasResults":Z
    .restart local p0    # "this":Lcom/android/server/people/data/MmsQueryHelper;
    .restart local p1    # "sinceTime":J
    :goto_a0
    invoke-static {}, Landroid/os/Binder;->defaultBlockingForCurrentThread()V

    .line 105
    throw v0
.end method
