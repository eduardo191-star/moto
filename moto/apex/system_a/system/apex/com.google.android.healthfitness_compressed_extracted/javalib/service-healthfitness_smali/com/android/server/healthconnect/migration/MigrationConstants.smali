.class public abstract Lcom/android/server/healthconnect/migration/MigrationConstants;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# static fields
.field public static final EXECUTION_TIME_BUFFER_MINUTES:Ljava/time/Duration;

.field public static final IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

.field public static final IN_PROGRESS_STATE_TIMEOUT_HOURS:Ljava/time/Duration;

.field public static final MIGRATION_COMPLETION_JOB_RUN_INTERVAL_DAYS:Ljava/time/Duration;

.field public static final MIGRATION_PAUSE_JOB_RUN_INTERVAL_HOURS:Ljava/time/Duration;

.field public static final MIGRATION_STATE_CHANGE_NAMESPACE:Ljava/lang/String;

.field public static final NON_IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

.field public static final PREMATURE_MIGRATION_TIMEOUT_DATE:Ljava/time/LocalDate;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 1
    const-class v0, Lcom/android/server/healthconnect/migration/MigrationStateChangeJob;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_STATE_CHANGE_NAMESPACE:Ljava/lang/String;

    .line 8
    .line 9
    const/4 v0, 0x6

    .line 10
    const/16 v1, 0xf

    .line 11
    .line 12
    const/16 v2, 0x7e7

    .line 13
    .line 14
    invoke-static {v2, v0, v1}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->PREMATURE_MIGRATION_TIMEOUT_DATE:Ljava/time/LocalDate;

    .line 19
    .line 20
    const-wide/16 v0, 0x78

    .line 21
    .line 22
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

    .line 27
    .line 28
    const-wide/16 v0, 0xf

    .line 29
    .line 30
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->NON_IDLE_STATE_TIMEOUT_DAYS:Ljava/time/Duration;

    .line 35
    .line 36
    const-wide/16 v0, 0xc

    .line 37
    .line 38
    invoke-static {v0, v1}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->IN_PROGRESS_STATE_TIMEOUT_HOURS:Ljava/time/Duration;

    .line 43
    .line 44
    const-wide/16 v0, 0x1e

    .line 45
    .line 46
    invoke-static {v0, v1}, Ljava/time/Duration;->ofMinutes(J)Ljava/time/Duration;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->EXECUTION_TIME_BUFFER_MINUTES:Ljava/time/Duration;

    .line 51
    .line 52
    const-wide/16 v0, 0x1

    .line 53
    .line 54
    invoke-static {v0, v1}, Ljava/time/Duration;->ofDays(J)Ljava/time/Duration;

    .line 55
    .line 56
    .line 57
    move-result-object v0

    .line 58
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_COMPLETION_JOB_RUN_INTERVAL_DAYS:Ljava/time/Duration;

    .line 59
    .line 60
    const-wide/16 v0, 0x4

    .line 61
    .line 62
    invoke-static {v0, v1}, Ljava/time/Duration;->ofHours(J)Ljava/time/Duration;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    sput-object v0, Lcom/android/server/healthconnect/migration/MigrationConstants;->MIGRATION_PAUSE_JOB_RUN_INTERVAL_HOURS:Ljava/time/Duration;

    .line 67
    .line 68
    return-void
.end method
