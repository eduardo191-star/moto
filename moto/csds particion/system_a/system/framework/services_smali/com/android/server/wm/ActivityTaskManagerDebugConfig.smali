.class public Lcom/android/server/wm/ActivityTaskManagerDebugConfig;
.super Ljava/lang/Object;
.source "ActivityTaskManagerDebugConfig.java"


# static fields
.field public static volatile APPEND_CATEGORY_NAME:Z = false

.field public static DEBUG_ACTIVITY_STARTS:Z = false

.field public static DEBUG_ALL:Z = false

.field public static DEBUG_ALL_ACTIVITIES:Z = false

.field public static DEBUG_APP:Z = false

.field public static DEBUG_CLEANUP:Z = false

.field public static DEBUG_IDLE:Z = false

.field public static DEBUG_METRICS:Z = false

.field public static DEBUG_PERMISSIONS_REVIEW:Z = false

.field public static DEBUG_RECENTS:Z = false

.field public static DEBUG_RECENTS_TRIM_TASKS:Z = false

.field public static DEBUG_RELEASE:Z = false

.field public static DEBUG_RESULTS:Z = false

.field public static DEBUG_ROOT_TASK:Z = false

.field public static DEBUG_SWITCH:Z = false

.field public static DEBUG_TRANSITION:Z = false

.field public static DEBUG_USER_LEAVING:Z = false

.field public static DEBUG_VISIBILITY:Z = false

.field static final POSTFIX_ADD_REMOVE:Ljava/lang/String;

.field static final POSTFIX_APP:Ljava/lang/String;

.field static final POSTFIX_CLEANUP:Ljava/lang/String;

.field public static final POSTFIX_CONFIGURATION:Ljava/lang/String;

.field static final POSTFIX_CONTAINERS:Ljava/lang/String;

.field static final POSTFIX_FOCUS:Ljava/lang/String;

.field static final POSTFIX_IDLE:Ljava/lang/String;

.field static final POSTFIX_IMMERSIVE:Ljava/lang/String;

.field public static final POSTFIX_LOCKTASK:Ljava/lang/String;

.field static final POSTFIX_PAUSE:Ljava/lang/String;

.field static final POSTFIX_RECENTS:Ljava/lang/String;

.field static final POSTFIX_RELEASE:Ljava/lang/String;

.field static final POSTFIX_RESULTS:Ljava/lang/String;

.field static final POSTFIX_ROOT_TASK:Ljava/lang/String;

.field static final POSTFIX_SAVED_STATE:Ljava/lang/String;

.field static final POSTFIX_STATES:Ljava/lang/String;

.field public static final POSTFIX_SWITCH:Ljava/lang/String;

.field static final POSTFIX_TASKS:Ljava/lang/String;

.field static final POSTFIX_TRANSITION:Ljava/lang/String;

.field static final POSTFIX_USER_LEAVING:Ljava/lang/String;

.field static final POSTFIX_VISIBILITY:Ljava/lang/String;

.field static final TAG_ATM:Ljava/lang/String; = "ActivityTaskManager"

.field static final TAG_WITH_CLASS_NAME:Z = false


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 36
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    .line 42
    sput-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    .line 45
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    const/4 v2, 0x1

    if-nez v1, :cond_c

    move v1, v0

    goto :goto_d

    :cond_c
    move v1, v2

    :goto_d
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL_ACTIVITIES:Z

    .line 47
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_15

    move v1, v0

    goto :goto_16

    :cond_15
    move v1, v2

    :goto_16
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RECENTS:Z

    .line 48
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RECENTS:Z

    if-nez v1, :cond_1e

    move v1, v0

    goto :goto_1f

    :cond_1e
    move v1, v2

    :goto_1f
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RECENTS_TRIM_TASKS:Z

    .line 49
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_27

    move v1, v0

    goto :goto_28

    :cond_27
    move v1, v2

    :goto_28
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ROOT_TASK:Z

    .line 50
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_30

    move v1, v0

    goto :goto_31

    :cond_30
    move v1, v2

    :goto_31
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_SWITCH:Z

    .line 51
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_39

    move v1, v0

    goto :goto_3a

    :cond_39
    move v1, v2

    :goto_3a
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_TRANSITION:Z

    .line 52
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_42

    move v1, v0

    goto :goto_43

    :cond_42
    move v1, v2

    :goto_43
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_VISIBILITY:Z

    .line 53
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL_ACTIVITIES:Z

    if-nez v1, :cond_4b

    move v1, v0

    goto :goto_4c

    :cond_4b
    move v1, v2

    :goto_4c
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_APP:Z

    .line 54
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL_ACTIVITIES:Z

    if-nez v1, :cond_54

    move v1, v0

    goto :goto_55

    :cond_54
    move v1, v2

    :goto_55
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_IDLE:Z

    .line 55
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL_ACTIVITIES:Z

    if-nez v1, :cond_5d

    move v1, v0

    goto :goto_5e

    :cond_5d
    move v1, v2

    :goto_5e
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RELEASE:Z

    .line 56
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_66

    move v1, v0

    goto :goto_67

    :cond_66
    move v1, v2

    :goto_67
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_USER_LEAVING:Z

    .line 57
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_6f

    move v1, v0

    goto :goto_70

    :cond_6f
    move v1, v2

    :goto_70
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_PERMISSIONS_REVIEW:Z

    .line 58
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_78

    move v1, v0

    goto :goto_79

    :cond_78
    move v1, v2

    :goto_79
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RESULTS:Z

    .line 59
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_81

    move v1, v0

    goto :goto_82

    :cond_81
    move v1, v2

    :goto_82
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ACTIVITY_STARTS:Z

    .line 60
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_8a

    move v1, v0

    goto :goto_8b

    :cond_8a
    move v1, v2

    :goto_8b
    sput-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_CLEANUP:Z

    .line 61
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ALL:Z

    if-nez v1, :cond_92

    goto :goto_93

    :cond_92
    move v0, v2

    :goto_93
    sput-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_METRICS:Z

    .line 64
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    const-string v1, ""

    if-eqz v0, :cond_9e

    const-string v0, "_App"

    goto :goto_9f

    :cond_9e
    move-object v0, v1

    :goto_9f
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_APP:Ljava/lang/String;

    .line 65
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_a8

    const-string v0, "_Cleanup"

    goto :goto_a9

    :cond_a8
    move-object v0, v1

    :goto_a9
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_CLEANUP:Ljava/lang/String;

    .line 66
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_b2

    const-string v0, "_Idle"

    goto :goto_b3

    :cond_b2
    move-object v0, v1

    :goto_b3
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_IDLE:Ljava/lang/String;

    .line 67
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_bc

    const-string v0, "_Release"

    goto :goto_bd

    :cond_bc
    move-object v0, v1

    :goto_bd
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_RELEASE:Ljava/lang/String;

    .line 68
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_c6

    const-string v0, "_UserLeaving"

    goto :goto_c7

    :cond_c6
    move-object v0, v1

    :goto_c7
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_USER_LEAVING:Ljava/lang/String;

    .line 69
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_d0

    const-string v0, "_AddRemove"

    goto :goto_d1

    :cond_d0
    move-object v0, v1

    :goto_d1
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_ADD_REMOVE:Ljava/lang/String;

    .line 70
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_da

    const-string v0, "_Configuration"

    goto :goto_db

    :cond_da
    move-object v0, v1

    :goto_db
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_CONFIGURATION:Ljava/lang/String;

    .line 71
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_e4

    const-string v0, "_Containers"

    goto :goto_e5

    :cond_e4
    move-object v0, v1

    :goto_e5
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_CONTAINERS:Ljava/lang/String;

    .line 72
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_ee

    const-string v0, "_Focus"

    goto :goto_ef

    :cond_ee
    move-object v0, v1

    :goto_ef
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_FOCUS:Ljava/lang/String;

    .line 73
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_f8

    const-string v0, "_Immersive"

    goto :goto_f9

    :cond_f8
    move-object v0, v1

    :goto_f9
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_IMMERSIVE:Ljava/lang/String;

    .line 74
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_102

    const-string v0, "_LockTask"

    goto :goto_103

    :cond_102
    move-object v0, v1

    :goto_103
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_LOCKTASK:Ljava/lang/String;

    .line 75
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_10c

    const-string v0, "_Pause"

    goto :goto_10d

    :cond_10c
    move-object v0, v1

    :goto_10d
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_PAUSE:Ljava/lang/String;

    .line 76
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_116

    const-string v0, "_Recents"

    goto :goto_117

    :cond_116
    move-object v0, v1

    :goto_117
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_RECENTS:Ljava/lang/String;

    .line 77
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_120

    const-string v0, "_SavedState"

    goto :goto_121

    :cond_120
    move-object v0, v1

    :goto_121
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_SAVED_STATE:Ljava/lang/String;

    .line 78
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_12a

    const-string v0, "_RootTask"

    goto :goto_12b

    :cond_12a
    move-object v0, v1

    :goto_12b
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_ROOT_TASK:Ljava/lang/String;

    .line 79
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_134

    const-string v0, "_States"

    goto :goto_135

    :cond_134
    move-object v0, v1

    :goto_135
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_STATES:Ljava/lang/String;

    .line 80
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_13e

    const-string v0, "_Switch"

    goto :goto_13f

    :cond_13e
    move-object v0, v1

    :goto_13f
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_SWITCH:Ljava/lang/String;

    .line 81
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_148

    const-string v0, "_Tasks"

    goto :goto_149

    :cond_148
    move-object v0, v1

    :goto_149
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_TASKS:Ljava/lang/String;

    .line 82
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_152

    const-string v0, "_Transition"

    goto :goto_153

    :cond_152
    move-object v0, v1

    :goto_153
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_TRANSITION:Ljava/lang/String;

    .line 83
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_15c

    const-string v0, "_Visibility"

    goto :goto_15d

    :cond_15c
    move-object v0, v1

    :goto_15d
    sput-object v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_VISIBILITY:Ljava/lang/String;

    .line 84
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->APPEND_CATEGORY_NAME:Z

    if-eqz v0, :cond_165

    const-string v1, "_Results"

    :cond_165
    sput-object v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_RESULTS:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
