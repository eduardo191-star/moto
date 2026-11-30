.class public Lcom/android/server/am/ActivityManagerDebugConfig;
.super Ljava/lang/Object;
.source "ActivityManagerDebugConfig.java"


# static fields
.field public static APPEND_CATEGORY_NAME:Z = false

.field public static DEBUG_ALL:Z = false

.field public static DEBUG_ALLOWLISTS:Z = false

.field public static DEBUG_ANR:Z = false

.field public static DEBUG_BACKGROUND_CHECK:Z = false

.field public static DEBUG_BACKUP:Z = false

.field public static DEBUG_BROADCAST:Z = false

.field public static DEBUG_BROADCAST_LIGHT:Z = false

.field public static DEBUG_COMPACTION:Z = false

.field public static DEBUG_FOREGROUND_SERVICE:Z = false

.field public static DEBUG_FREEZER:Z = false

.field public static DEBUG_LRU:Z = false

.field public static DEBUG_MU:Z = false

.field public static DEBUG_NETWORK:Z = false

.field public static DEBUG_OOM_ADJ:Z = false

.field public static DEBUG_OOM_ADJ_REASON:Z = false

.field public static DEBUG_PERMISSIONS_REVIEW:Z = false

.field public static DEBUG_POWER:Z = false

.field public static DEBUG_POWER_QUICK:Z = false

.field public static DEBUG_PROCESSES:Z = false

.field public static DEBUG_PROCESS_OBSERVERS:Z = false

.field public static DEBUG_PROVIDER:Z = false

.field public static DEBUG_PSS:Z = false

.field public static DEBUG_RSS:Z = false

.field public static DEBUG_SERVICE:Z = false

.field public static DEBUG_SERVICE_EXECUTING:Z = false

.field public static DEBUG_UID_OBSERVERS:Z = false

.field public static DEBUG_USAGE_STATS:Z = false

.field static final LOG_WRITER_INFO:Ljava/io/PrintWriter;

.field static final POSTFIX_BACKUP:Ljava/lang/String;

.field static final POSTFIX_BROADCAST:Ljava/lang/String;

.field static final POSTFIX_CLEANUP:Ljava/lang/String;

.field static final POSTFIX_LRU:Ljava/lang/String;

.field static final POSTFIX_MU:Ljava/lang/String; = "_MU"

.field static final POSTFIX_NETWORK:Ljava/lang/String; = "_Network"

.field static final POSTFIX_OOM_ADJ:Ljava/lang/String;

.field static final POSTFIX_POWER:Ljava/lang/String;

.field static final POSTFIX_PROCESSES:Ljava/lang/String;

.field static final POSTFIX_PROCESS_OBSERVERS:Ljava/lang/String;

.field static final POSTFIX_PSS:Ljava/lang/String;

.field static final POSTFIX_RSS:Ljava/lang/String;

.field static final POSTFIX_SERVICE:Ljava/lang/String;

.field static final POSTFIX_SERVICE_EXECUTING:Ljava/lang/String;

.field static final POSTFIX_UID_OBSERVERS:Ljava/lang/String;

.field static final TAG_AM:Ljava/lang/String; = "ActivityManager"

.field static final TAG_WITH_CLASS_NAME:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 42
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    .line 48
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v2, Landroid/util/LogWriter;

    const/4 v3, 0x4

    const-string v4, "ActivityManager"

    invoke-direct {v2, v3, v4}, Landroid/util/LogWriter;-><init>(ILjava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    sput-object v1, Lcom/android/server/am/ActivityManagerDebugConfig;->LOG_WRITER_INFO:Ljava/io/PrintWriter;

    .line 52
    sput-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    .line 55
    sput-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ANR:Z

    .line 56
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    const/4 v2, 0x1

    if-nez v1, :cond_1d

    move v1, v0

    goto :goto_1e

    :cond_1d
    move v1, v2

    :goto_1e
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BACKGROUND_CHECK:Z

    .line 57
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_26

    move v1, v0

    goto :goto_27

    :cond_26
    move v1, v2

    :goto_27
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BACKUP:Z

    .line 58
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_2f

    move v1, v0

    goto :goto_30

    :cond_2f
    move v1, v2

    :goto_30
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    .line 59
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST:Z

    if-nez v1, :cond_38

    move v1, v0

    goto :goto_39

    :cond_38
    move v1, v2

    :goto_39
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_BROADCAST_LIGHT:Z

    .line 60
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_41

    move v1, v0

    goto :goto_42

    :cond_41
    move v1, v2

    :goto_42
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_COMPACTION:Z

    .line 61
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_4a

    move v1, v0

    goto :goto_4b

    :cond_4a
    move v1, v2

    :goto_4b
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_FREEZER:Z

    .line 62
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_53

    move v1, v0

    goto :goto_54

    :cond_53
    move v1, v2

    :goto_54
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_LRU:Z

    .line 63
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_5c

    move v1, v0

    goto :goto_5d

    :cond_5c
    move v1, v2

    :goto_5d
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_MU:Z

    .line 64
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_65

    move v1, v0

    goto :goto_66

    :cond_65
    move v1, v2

    :goto_66
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_NETWORK:Z

    .line 65
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_6e

    move v1, v0

    goto :goto_6f

    :cond_6e
    move v1, v2

    :goto_6f
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ:Z

    .line 66
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_77

    move v1, v0

    goto :goto_78

    :cond_77
    move v1, v2

    :goto_78
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_OOM_ADJ_REASON:Z

    .line 67
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_80

    move v1, v0

    goto :goto_81

    :cond_80
    move v1, v2

    :goto_81
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_POWER:Z

    .line 68
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_POWER:Z

    if-nez v1, :cond_89

    move v1, v0

    goto :goto_8a

    :cond_89
    move v1, v2

    :goto_8a
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_POWER_QUICK:Z

    .line 69
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_92

    move v1, v0

    goto :goto_93

    :cond_92
    move v1, v2

    :goto_93
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESS_OBSERVERS:Z

    .line 70
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_9b

    move v1, v0

    goto :goto_9c

    :cond_9b
    move v1, v2

    :goto_9c
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROCESSES:Z

    .line 71
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_a4

    move v1, v0

    goto :goto_a5

    :cond_a4
    move v1, v2

    :goto_a5
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PROVIDER:Z

    .line 72
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_ad

    move v1, v0

    goto :goto_ae

    :cond_ad
    move v1, v2

    :goto_ae
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PSS:Z

    .line 73
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_b6

    move v1, v0

    goto :goto_b7

    :cond_b6
    move v1, v2

    :goto_b7
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_RSS:Z

    .line 74
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_bf

    move v1, v0

    goto :goto_c0

    :cond_bf
    move v1, v2

    :goto_c0
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_SERVICE:Z

    .line 75
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_c8

    move v1, v0

    goto :goto_c9

    :cond_c8
    move v1, v2

    :goto_c9
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_FOREGROUND_SERVICE:Z

    .line 76
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_d1

    move v1, v0

    goto :goto_d2

    :cond_d1
    move v1, v2

    :goto_d2
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_SERVICE_EXECUTING:Z

    .line 77
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_da

    move v1, v0

    goto :goto_db

    :cond_da
    move v1, v2

    :goto_db
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    .line 78
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_e3

    move v1, v0

    goto :goto_e4

    :cond_e3
    move v1, v2

    :goto_e4
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_USAGE_STATS:Z

    .line 79
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_ec

    move v1, v0

    goto :goto_ed

    :cond_ec
    move v1, v2

    :goto_ed
    sput-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_PERMISSIONS_REVIEW:Z

    .line 80
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_f4

    goto :goto_f5

    :cond_f4
    move v0, v2

    :goto_f5
    sput-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_ALLOWLISTS:Z

    .line 83
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    const-string v1, ""

    if-eqz v0, :cond_100

    const-string v0, "_Backup"

    goto :goto_101

    :cond_100
    move-object v0, v1

    :goto_101
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_BACKUP:Ljava/lang/String;

    .line 84
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_10a

    const-string v0, "_Broadcast"

    goto :goto_10b

    :cond_10a
    move-object v0, v1

    :goto_10b
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_BROADCAST:Ljava/lang/String;

    .line 85
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_114

    const-string v0, "_Cleanup"

    goto :goto_115

    :cond_114
    move-object v0, v1

    :goto_115
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_CLEANUP:Ljava/lang/String;

    .line 86
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_11e

    const-string v0, "_LRU"

    goto :goto_11f

    :cond_11e
    move-object v0, v1

    :goto_11f
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_LRU:Ljava/lang/String;

    .line 89
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_128

    const-string v0, "_OomAdj"

    goto :goto_129

    :cond_128
    move-object v0, v1

    :goto_129
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_OOM_ADJ:Ljava/lang/String;

    .line 90
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_132

    const-string v0, "_Power"

    goto :goto_133

    :cond_132
    move-object v0, v1

    :goto_133
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_POWER:Ljava/lang/String;

    .line 91
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_13c

    .line 92
    const-string v0, "_ProcessObservers"

    goto :goto_13d

    :cond_13c
    move-object v0, v1

    :goto_13d
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_PROCESS_OBSERVERS:Ljava/lang/String;

    .line 93
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_146

    const-string v0, "_Processes"

    goto :goto_147

    :cond_146
    move-object v0, v1

    :goto_147
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_PROCESSES:Ljava/lang/String;

    .line 94
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_150

    const-string v0, "_Pss"

    goto :goto_151

    :cond_150
    move-object v0, v1

    :goto_151
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_PSS:Ljava/lang/String;

    .line 95
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_15a

    const-string v0, "_Rss"

    goto :goto_15b

    :cond_15a
    move-object v0, v1

    :goto_15b
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_RSS:Ljava/lang/String;

    .line 96
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_164

    const-string v0, "_Service"

    goto :goto_165

    :cond_164
    move-object v0, v1

    :goto_165
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_SERVICE:Ljava/lang/String;

    .line 98
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_16e

    const-string v0, "_ServiceExecuting"

    goto :goto_16f

    :cond_16e
    move-object v0, v1

    :goto_16f
    sput-object v0, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_SERVICE_EXECUTING:Ljava/lang/String;

    .line 99
    sget-boolean v0, Lcom/android/server/am/ActivityManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_178

    .line 100
    const-string v1, "_UidObservers"

    goto :goto_179

    :cond_178
    nop

    :goto_179
    sput-object v1, Lcom/android/server/am/ActivityManagerDebugConfig;->POSTFIX_UID_OBSERVERS:Ljava/lang/String;

    .line 99
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
