.class public final Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;
.super Ljava/lang/Object;
.source "CellBroadcastStatsLog.java"


# static fields
.field public static final blacklist ANNOTATION_ID_DEFAULT_STATE:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_EXCLUSIVE_STATE:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_IS_UID:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_STATE_NESTED:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_TRIGGER_STATE_RESET:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field

.field public static final blacklist ANNOTATION_ID_TRUNCATE_TIMESTAMP:B
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "InlinedApi"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    const/4 v0, 0x1

    .line 144
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_IS_UID:B

    const/4 v0, 0x2

    .line 149
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_TRUNCATE_TIMESTAMP:B

    const/4 v0, 0x3

    .line 154
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_PRIMARY_FIELD:B

    const/4 v0, 0x4

    .line 159
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_EXCLUSIVE_STATE:B

    const/4 v0, 0x5

    .line 164
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_PRIMARY_FIELD_FIRST_UID:B

    const/4 v0, 0x6

    .line 169
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_DEFAULT_STATE:B

    const/4 v0, 0x7

    .line 174
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_TRIGGER_STATE_RESET:B

    const/16 v0, 0x8

    .line 179
    sput-byte v0, Lcom/android/cellbroadcastservice/CellBroadcastStatsLog;->ANNOTATION_ID_STATE_NESTED:B

    return-void
.end method

.method public static blacklist write(III)V
    .registers 4

    .line 210
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 211
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 212
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 213
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 215
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 216
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method

.method public static blacklist write(IILjava/lang/String;)V
    .registers 4

    .line 232
    invoke-static {}, Landroid/util/StatsEvent;->newBuilder()Landroid/util/StatsEvent$Builder;

    move-result-object v0

    .line 233
    invoke-virtual {v0, p0}, Landroid/util/StatsEvent$Builder;->setAtomId(I)Landroid/util/StatsEvent$Builder;

    .line 234
    invoke-virtual {v0, p1}, Landroid/util/StatsEvent$Builder;->writeInt(I)Landroid/util/StatsEvent$Builder;

    .line 235
    invoke-virtual {v0, p2}, Landroid/util/StatsEvent$Builder;->writeString(Ljava/lang/String;)Landroid/util/StatsEvent$Builder;

    .line 237
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->usePooledBuffer()Landroid/util/StatsEvent$Builder;

    .line 238
    invoke-virtual {v0}, Landroid/util/StatsEvent$Builder;->build()Landroid/util/StatsEvent;

    move-result-object p0

    invoke-static {p0}, Landroid/util/StatsLog;->write(Landroid/util/StatsEvent;)V

    return-void
.end method
