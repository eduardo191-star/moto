.class public final Lcom/android/server/SystemTimeZone;
.super Ljava/lang/Object;
.source "SystemTimeZone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/SystemTimeZone$TimeZoneConfidence;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEFAULT_TIME_ZONE_ID:Ljava/lang/String; = "GMT"

.field private static final TAG:Ljava/lang/String; = "SystemTimeZone"

.field public static final TIME_ZONE_CONFIDENCE_HIGH:I = 0x64

.field public static final TIME_ZONE_CONFIDENCE_LOW:I = 0x0

.field private static final TIME_ZONE_CONFIDENCE_SYSTEM_PROPERTY:Ljava/lang/String; = "persist.sys.timezone_confidence"

.field private static final TIME_ZONE_SYSTEM_PROPERTY:Ljava/lang/String; = "persist.sys.timezone"

.field private static final sTimeZoneDebugLog:Landroid/util/LocalLog;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 81
    new-instance v0, Landroid/util/LocalLog;

    const/16 v1, 0x1e

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/util/LocalLog;-><init>(IZ)V

    sput-object v0, Lcom/android/server/SystemTimeZone;->sTimeZoneDebugLog:Landroid/util/LocalLog;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addDebugLogEntry(Ljava/lang/String;)V
    .registers 2
    .param p0, "logMsg"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 106
    sget-object v0, Lcom/android/server/SystemTimeZone;->sTimeZoneDebugLog:Landroid/util/LocalLog;

    invoke-virtual {v0, p0}, Landroid/util/LocalLog;->log(Ljava/lang/String;)V

    .line 107
    return-void
.end method

.method public static dump(Ljava/io/PrintWriter;)V
    .registers 2
    .param p0, "writer"    # Ljava/io/PrintWriter;

    .line 192
    sget-object v0, Lcom/android/server/SystemTimeZone;->sTimeZoneDebugLog:Landroid/util/LocalLog;

    invoke-virtual {v0, p0}, Landroid/util/LocalLog;->dump(Ljava/io/PrintWriter;)V

    .line 193
    return-void
.end method

.method public static getTimeZoneConfidence()I
    .registers 2

    .line 175
    const-string/jumbo v0, "persist.sys.timezone_confidence"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 177
    .local v0, "confidence":I
    invoke-static {v0}, Lcom/android/server/SystemTimeZone;->isValidTimeZoneConfidence(I)Z

    move-result v1

    if-nez v1, :cond_f

    .line 178
    const/4 v0, 0x0

    .line 180
    :cond_f
    return v0
.end method

.method public static getTimeZoneId()Ljava/lang/String;
    .registers 1

    .line 185
    const-string/jumbo v0, "persist.sys.timezone"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static initializeTimeZoneSettingsIfRequired()V
    .registers 4

    .line 90
    const-string/jumbo v0, "persist.sys.timezone"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 91
    .local v0, "timezoneProperty":Ljava/lang/String;
    invoke-static {v0}, Lcom/android/server/SystemTimeZone;->isValidTimeZoneId(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_32

    .line 92
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "initializeTimeZoneSettingsIfRequired():persist.sys.timezone is not valid ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "); setting to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "GMT"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 95
    .local v1, "logInfo":Ljava/lang/String;
    const-string v3, "SystemTimeZone"

    invoke-static {v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    const/4 v3, 0x0

    invoke-static {v2, v3, v1}, Lcom/android/server/SystemTimeZone;->setTimeZoneId(Ljava/lang/String;ILjava/lang/String;)Z

    .line 98
    .end local v1    # "logInfo":Ljava/lang/String;
    :cond_32
    return-void
.end method

.method private static isValidTimeZoneConfidence(I)Z
    .registers 2
    .param p0, "confidence"    # I

    .line 196
    if-ltz p0, :cond_8

    const/16 v0, 0x64

    if-gt p0, v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private static isValidTimeZoneId(Ljava/lang/String;)Z
    .registers 2
    .param p0, "timeZoneId"    # Ljava/lang/String;

    .line 200
    if-eqz p0, :cond_14

    .line 201
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_14

    .line 202
    invoke-static {}, Lcom/android/i18n/timezone/ZoneInfoDb;->getInstance()Lcom/android/i18n/timezone/ZoneInfoDb;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/i18n/timezone/ZoneInfoDb;->hasTimeZone(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    .line 200
    :goto_15
    return v0
.end method

.method private static setTimeZoneConfidence(I)Z
    .registers 4
    .param p0, "newConfidence"    # I

    .line 160
    invoke-static {}, Lcom/android/server/SystemTimeZone;->getTimeZoneConfidence()I

    move-result v0

    .line 161
    .local v0, "currentConfidence":I
    if-eq v0, p0, :cond_13

    .line 162
    nop

    .line 163
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 162
    const-string/jumbo v2, "persist.sys.timezone_confidence"

    invoke-static {v2, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 168
    const/4 v1, 0x1

    return v1

    .line 170
    :cond_13
    const/4 v1, 0x0

    return v1
.end method

.method public static setTimeZoneId(Ljava/lang/String;ILjava/lang/String;)Z
    .registers 9
    .param p0, "timeZoneId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "confidence"    # I
    .param p2, "logInfo"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 125
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    invoke-static {p0}, Lcom/android/server/SystemTimeZone;->isValidTimeZoneId(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_d

    :cond_c
    goto :goto_57

    .line 133
    :cond_d
    const/4 v0, 0x0

    .line 134
    .local v0, "timeZoneChanged":Z
    const-class v1, Lcom/android/server/SystemTimeZone;

    monitor-enter v1

    .line 135
    :try_start_11
    invoke-static {}, Lcom/android/server/SystemTimeZone;->getTimeZoneId()Ljava/lang/String;

    move-result-object v2

    .line 136
    .local v2, "currentTimeZoneId":Ljava/lang/String;
    if-eqz v2, :cond_1d

    invoke-virtual {v2, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_27

    :cond_1d
    goto :goto_20

    .line 151
    .end local v2    # "currentTimeZoneId":Ljava/lang/String;
    :catchall_1e
    move-exception v2

    goto :goto_55

    .line 137
    .restart local v2    # "currentTimeZoneId":Ljava/lang/String;
    :goto_20
    const-string/jumbo v3, "persist.sys.timezone"

    invoke-static {v3, p0}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const/4 v0, 0x1

    .line 143
    :cond_27
    invoke-static {p1}, Lcom/android/server/SystemTimeZone;->setTimeZoneConfidence(I)Z

    move-result v3

    .line 144
    .local v3, "timeZoneConfidenceChanged":Z
    if-nez v0, :cond_2f

    if-eqz v3, :cond_53

    .line 145
    :cond_2f
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Time zone or confidence set:  (new) timeZoneId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", (new) confidence="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", logInfo="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 149
    .local v4, "logMsg":Ljava/lang/String;
    invoke-static {v4}, Lcom/android/server/SystemTimeZone;->addDebugLogEntry(Ljava/lang/String;)V

    .line 151
    .end local v2    # "currentTimeZoneId":Ljava/lang/String;
    .end local v3    # "timeZoneConfidenceChanged":Z
    .end local v4    # "logMsg":Ljava/lang/String;
    :cond_53
    monitor-exit v1

    .line 153
    return v0

    .line 151
    :goto_55
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_11 .. :try_end_56} :catchall_1e

    throw v2

    .line 126
    .end local v0    # "timeZoneChanged":Z
    :goto_57
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setTimeZoneId: Invalid time zone ID. timeZoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", confidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", logInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/SystemTimeZone;->addDebugLogEntry(Ljava/lang/String;)V

    .line 130
    const/4 v0, 0x0

    return v0
.end method
