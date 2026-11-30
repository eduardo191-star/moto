.class public final enum Lcom/android/internal/protolog/ProtoLogGroup;
.super Ljava/lang/Enum;
.source "ProtoLogGroup.java"

# interfaces
.implements Lcom/android/internal/protolog/common/IProtoLogGroup;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/protolog/ProtoLogGroup$Consts;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/android/internal/protolog/ProtoLogGroup;",
        ">;",
        "Lcom/android/internal/protolog/common/IProtoLogGroup;"
    }
.end annotation


# static fields
.field private static final synthetic blacklist $VALUES:[Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist TEST_GROUP:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_ADD_REMOVE:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_ANIM:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_APP_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_APP_TRANSITIONS_ANIM:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_BOOT:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_CONFIGURATION:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_CONTAINERS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_CONTENT_RECORDING:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_DIMMER:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_DRAW:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_DREAM:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_EMBEDDED_WINDOWS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_FOCUS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_FOCUS_LIGHT:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_IME:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_IMMERSIVE:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_KEEP_SCREEN_ON:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_LOCKTASK:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_ORIENTATION:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_RECENTS_ANIMATIONS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_REMOTE_ANIMATIONS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_RESIZE:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_SCREEN_ON:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_STARTING_WINDOW:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_STATES:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_SWITCH:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_SYNC_ENGINE:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_TASKS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_TPL:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_WINDOW_INSETS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_WINDOW_MOVEMENT:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_WINDOW_ORGANIZER:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_WINDOW_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_DEBUG_WINDOW_TRANSITIONS_MIN:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_ERROR:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_SHOW_SURFACE_ALLOC:Lcom/android/internal/protolog/ProtoLogGroup;

.field public static final enum blacklist WM_SHOW_TRANSACTIONS:Lcom/android/internal/protolog/ProtoLogGroup;


# instance fields
.field private final blacklist mEnabled:Z

.field private volatile blacklist mLogToLogcat:Z

.field private volatile blacklist mLogToProto:Z

.field private final blacklist mTag:Ljava/lang/String;


# direct methods
.method private static synthetic blacklist $values()[Lcom/android/internal/protolog/ProtoLogGroup;
    .registers 40

    .line 29
    sget-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_ERROR:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v1, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_ORIENTATION:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v2, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_FOCUS_LIGHT:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v3, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BOOT:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v4, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_RESIZE:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v5, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_ADD_REMOVE:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v6, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONFIGURATION:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v7, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_SWITCH:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v8, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONTAINERS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v9, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_FOCUS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v10, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_IMMERSIVE:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v11, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_LOCKTASK:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v12, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_STATES:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v13, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_TASKS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v14, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_STARTING_WINDOW:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v15, Lcom/android/internal/protolog/ProtoLogGroup;->WM_SHOW_TRANSACTIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v16, Lcom/android/internal/protolog/ProtoLogGroup;->WM_SHOW_SURFACE_ALLOC:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v17, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_APP_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v18, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_ANIM:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v19, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_APP_TRANSITIONS_ANIM:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v20, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_RECENTS_ANIMATIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v21, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_DRAW:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v22, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_REMOTE_ANIMATIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v23, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_SCREEN_ON:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v24, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_KEEP_SCREEN_ON:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v25, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_MOVEMENT:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v26, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_IME:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v27, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_ORGANIZER:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v28, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_SYNC_ENGINE:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v29, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v30, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_TRANSITIONS_MIN:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v31, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_INSETS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v32, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONTENT_RECORDING:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v33, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v34, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v35, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_DREAM:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v36, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_DIMMER:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v37, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_TPL:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v38, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_EMBEDDED_WINDOWS:Lcom/android/internal/protolog/ProtoLogGroup;

    sget-object v39, Lcom/android/internal/protolog/ProtoLogGroup;->TEST_GROUP:Lcom/android/internal/protolog/ProtoLogGroup;

    filled-new-array/range {v0 .. v39}, [Lcom/android/internal/protolog/ProtoLogGroup;

    move-result-object v0

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 15

    .line 30
    new-instance v7, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v5, 0x1

    const-string v6, "WindowManager"

    const-string v1, "WM_ERROR"

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v7, Lcom/android/internal/protolog/ProtoLogGroup;->WM_ERROR:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 31
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v13, 0x0

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_ORIENTATION"

    const/4 v10, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_ORIENTATION:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 33
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v6, 0x0

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_FOCUS_LIGHT"

    const/4 v3, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_FOCUS_LIGHT:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 35
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_BOOT"

    const/4 v10, 0x3

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BOOT:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 37
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_RESIZE"

    const/4 v3, 0x4

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_RESIZE:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 39
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_ADD_REMOVE"

    const/4 v10, 0x5

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_ADD_REMOVE:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 41
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_CONFIGURATION"

    const/4 v3, 0x6

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONFIGURATION:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 43
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_SWITCH"

    const/4 v10, 0x7

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_SWITCH:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 45
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_CONTAINERS"

    const/16 v3, 0x8

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONTAINERS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 47
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_FOCUS"

    const/16 v10, 0x9

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_FOCUS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 49
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_IMMERSIVE"

    const/16 v3, 0xa

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_IMMERSIVE:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 51
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_LOCKTASK"

    const/16 v10, 0xb

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_LOCKTASK:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 53
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_STATES"

    const/16 v3, 0xc

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_STATES:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 55
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_TASKS"

    const/16 v10, 0xd

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_TASKS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 57
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_STARTING_WINDOW"

    const/16 v3, 0xe

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_STARTING_WINDOW:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 59
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_SHOW_TRANSACTIONS"

    const/16 v10, 0xf

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_SHOW_TRANSACTIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 61
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_SHOW_SURFACE_ALLOC"

    const/16 v3, 0x10

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_SHOW_SURFACE_ALLOC:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 63
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_APP_TRANSITIONS"

    const/16 v10, 0x11

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_APP_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 65
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_ANIM"

    const/16 v3, 0x12

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_ANIM:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 66
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_APP_TRANSITIONS_ANIM"

    const/16 v10, 0x13

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_APP_TRANSITIONS_ANIM:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 68
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_RECENTS_ANIMATIONS"

    const/16 v3, 0x14

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_RECENTS_ANIMATIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 70
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_DRAW"

    const/16 v10, 0x15

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_DRAW:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 71
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_REMOTE_ANIMATIONS"

    const/16 v3, 0x16

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_REMOTE_ANIMATIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 73
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_SCREEN_ON"

    const/16 v10, 0x17

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_SCREEN_ON:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 74
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_KEEP_SCREEN_ON"

    const/16 v3, 0x18

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_KEEP_SCREEN_ON:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 76
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_WINDOW_MOVEMENT"

    const/16 v10, 0x19

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_MOVEMENT:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 78
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_IME"

    const/16 v3, 0x1a

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_IME:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 80
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_WINDOW_ORGANIZER"

    const/16 v10, 0x1b

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_ORGANIZER:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 82
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_SYNC_ENGINE"

    const/16 v3, 0x1c

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_SYNC_ENGINE:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 84
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_WINDOW_TRANSITIONS"

    const/16 v10, 0x1d

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 86
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v6, 0x1

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_WINDOW_TRANSITIONS_MIN"

    const/16 v3, 0x1e

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_TRANSITIONS_MIN:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 88
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_WINDOW_INSETS"

    const/16 v10, 0x1f

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_INSETS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 90
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_CONTENT_RECORDING"

    const/16 v3, 0x20

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONTENT_RECORDING:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 92
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_WALLPAPER"

    const/16 v10, 0x21

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 93
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "CoreBackPreview"

    const-string v2, "WM_DEBUG_BACK_PREVIEW"

    const/16 v3, 0x22

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_BACK_PREVIEW:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 95
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v13, 0x1

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_DREAM"

    const/16 v10, 0x23

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_DREAM:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 97
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v6, 0x0

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_DIMMER"

    const/16 v3, 0x24

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_DIMMER:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 98
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v13, 0x0

    const-string v14, "WindowManager"

    const-string v9, "WM_DEBUG_TPL"

    const/16 v10, 0x25

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_TPL:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 99
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v7, "WindowManager"

    const-string v2, "WM_DEBUG_EMBEDDED_WINDOWS"

    const/16 v3, 0x26

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_EMBEDDED_WINDOWS:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 101
    new-instance v0, Lcom/android/internal/protolog/ProtoLogGroup;

    const-string v14, "WindowManagerProtoLogTest"

    const-string v9, "TEST_GROUP"

    const/16 v10, 0x27

    move-object v8, v0

    invoke-direct/range {v8 .. v14}, Lcom/android/internal/protolog/ProtoLogGroup;-><init>(Ljava/lang/String;IZZZLjava/lang/String;)V

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->TEST_GROUP:Lcom/android/internal/protolog/ProtoLogGroup;

    .line 29
    invoke-static {}, Lcom/android/internal/protolog/ProtoLogGroup;->$values()[Lcom/android/internal/protolog/ProtoLogGroup;

    move-result-object v0

    sput-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->$VALUES:[Lcom/android/internal/protolog/ProtoLogGroup;

    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;IZZZLjava/lang/String;)V
    .registers 7
    .param p3, "enabled"    # Z
    .param p4, "logToProto"    # Z
    .param p5, "logToLogcat"    # Z
    .param p6, "tag"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x0,
            0x0,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 116
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 117
    iput-boolean p3, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mEnabled:Z

    .line 118
    iput-boolean p4, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToProto:Z

    .line 119
    iput-boolean p5, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToLogcat:Z

    .line 120
    iput-object p6, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mTag:Ljava/lang/String;

    .line 121
    return-void
.end method

.method public static blacklist valueOf(Ljava/lang/String;)Lcom/android/internal/protolog/ProtoLogGroup;
    .registers 2
    .param p0, "name"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8000
        }
        names = {
            null
        }
    .end annotation

    .line 29
    const-class v0, Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/internal/protolog/ProtoLogGroup;

    return-object v0
.end method

.method public static blacklist values()[Lcom/android/internal/protolog/ProtoLogGroup;
    .registers 1

    .line 29
    sget-object v0, Lcom/android/internal/protolog/ProtoLogGroup;->$VALUES:[Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-virtual {v0}, [Lcom/android/internal/protolog/ProtoLogGroup;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/android/internal/protolog/ProtoLogGroup;

    return-object v0
.end method


# virtual methods
.method public blacklist getId()I
    .registers 3

    .line 160
    invoke-static {}, Lcom/android/internal/protolog/ProtoLogGroup$Consts;->-$$Nest$sfgetSTART_ID()I

    move-result v0

    invoke-virtual {p0}, Lcom/android/internal/protolog/ProtoLogGroup;->ordinal()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public blacklist getTag()Ljava/lang/String;
    .registers 2

    .line 145
    iget-object v0, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mTag:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist isEnabled()Z
    .registers 2

    .line 125
    iget-boolean v0, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mEnabled:Z

    return v0
.end method

.method public blacklist isLogToAny()Z
    .registers 2

    .line 140
    iget-boolean v0, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToLogcat:Z

    if-nez v0, :cond_b

    iget-boolean v0, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToProto:Z

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method public blacklist isLogToLogcat()Z
    .registers 2

    .line 135
    iget-boolean v0, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToLogcat:Z

    return v0
.end method

.method public blacklist isLogToProto()Z
    .registers 2

    .line 130
    iget-boolean v0, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToProto:Z

    return v0
.end method

.method public blacklist setLogToLogcat(Z)V
    .registers 2
    .param p1, "logToLogcat"    # Z

    .line 155
    iput-boolean p1, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToLogcat:Z

    .line 156
    return-void
.end method

.method public blacklist setLogToProto(Z)V
    .registers 2
    .param p1, "logToProto"    # Z

    .line 150
    iput-boolean p1, p0, Lcom/android/internal/protolog/ProtoLogGroup;->mLogToProto:Z

    .line 151
    return-void
.end method
