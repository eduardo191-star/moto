.class public final Lcom/android/server/inputmethod/InputMethodManagerService;
.super Ljava/lang/Object;
.source "InputMethodManagerService.java"

# interfaces
.implements Lcom/android/server/inputmethod/IInputMethodManagerImpl$Callback;
.implements Lcom/android/server/inputmethod/ZeroJankProxy$Callback;
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;,
        Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;,
        Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;,
        Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer;,
        Lcom/android/server/inputmethod/InputMethodManagerService$ImmsBroadcastReceiverForAllUsers;,
        Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;,
        Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;,
        Lcom/android/server/inputmethod/InputMethodManagerService$ImeDisplayValidator;,
        Lcom/android/server/inputmethod/InputMethodManagerService$InputMethodPrivilegedOperationsImpl;,
        Lcom/android/server/inputmethod/InputMethodManagerService$LocalServiceImpl;,
        Lcom/android/server/inputmethod/InputMethodManagerService$ShellCommandResult;,
        Lcom/android/server/inputmethod/InputMethodManagerService$ShellCommandImpl;,
        Lcom/android/server/inputmethod/InputMethodManagerService$Lifecycle;,
        Lcom/android/server/inputmethod/InputMethodManagerService$MultiUserUnawareField;,
        Lcom/android/server/inputmethod/InputMethodManagerService$SharedByAllUsersField;
    }
.end annotation


# static fields
.field static final DEBUG:Z = false

.field static final FALLBACK_DISPLAY_ID:I = 0x0

.field private static final HANDLER_THREAD_NAME:Ljava/lang/String; = "android.imms"

.field private static final INVALID_SUBTYPE_HASHCODE:I = -0x1

.field private static final MSG_DISPATCH_ON_INPUT_METHOD_LIST_UPDATED:I = 0x1392

.field private static final MSG_FINISH_HANDWRITING:I = 0x456

.field private static final MSG_HARD_KEYBOARD_SWITCH_CHANGED:I = 0xfa0

.field private static final MSG_HIDE_ALL_INPUT_METHODS:I = 0x40b

.field private static final MSG_NOTIFY_IME_UID_TO_AUDIO_SERVICE:I = 0x1b58

.field private static final MSG_PREPARE_HANDWRITING_DELEGATION:I = 0x46a

.field private static final MSG_REMOVE_HANDWRITING_WINDOW:I = 0x460

.field private static final MSG_REMOVE_IME_SURFACE:I = 0x424

.field private static final MSG_REMOVE_IME_SURFACE_FROM_WINDOW:I = 0x425

.field private static final MSG_RESET_HANDWRITING:I = 0x442

.field private static final MSG_SET_INTERACTIVE:I = 0xbd6

.field private static final MSG_SHOW_IM_SUBTYPE_PICKER:I = 0x1

.field private static final MSG_START_HANDWRITING:I = 0x44c

.field private static final MSG_SYSTEM_UNLOCK_USER:I = 0x1388

.field private static final MSG_UPDATE_IME_WINDOW_STATUS:I = 0x42e

.field private static final NOT_A_SUBTYPE_ID:I = -0x1

.field private static final PACKAGE_MONITOR_THREAD_NAME:Ljava/lang/String; = "android.imms2"

.field public static final PROTO_ARG:Ljava/lang/String; = "--proto"

.field static final TAG:Ljava/lang/String; = "InputMethodManagerService"

.field private static final TAG_TRY_SUPPRESSING_IME_SWITCHER:Ljava/lang/String; = "TrySuppressingImeSwitcher"

.field private static final VIRTUAL_STYLUS_ID_FOR_TEST:Ljava/lang/Integer;


# instance fields
.field private final mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

.field private mAudioManagerInternal:Landroid/media/AudioManagerInternal;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mBackDisposition:I

.field mBoundToAccessibility:Z

.field mBoundToMethod:Z

.field private final mClientController:Lcom/android/server/inputmethod/ClientController;

.field final mContext:Landroid/content/Context;

.field private mCurClient:Lcom/android/server/inputmethod/ClientState;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field mCurImeDispatcher:Landroid/window/ImeOnBackInvokedDispatcher;

.field mCurInputConnection:Lcom/android/internal/inputmethod/IRemoteInputConnection;

.field mCurRemoteAccessibilityInputConnection:Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mCurrentUserId:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private final mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

.field mEnabledAccessibilitySessions:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;",
            ">;"
        }
    .end annotation
.end field

.field mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private final mExperimentalConcurrentMultiUserModeEnabled:Z

.field private final mFocusedWindowPerceptible:Ljava/util/WeakHashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/os/IBinder;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandler:Landroid/os/Handler;

.field private mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mHwController:Lcom/android/server/inputmethod/HandwritingModeController;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

.field private mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field mImeDrawsImeNavBarResLazyInitFuture:Ljava/util/concurrent/Future;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field final mImePlatformCompatUtils:Lcom/android/server/inputmethod/ImePlatformCompatUtils;

.field private final mImeTargetWindowMap:Ljava/util/WeakHashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field private final mImeTrackerService:Lcom/android/server/inputmethod/ImeTrackerService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field mImeWindowVis:I

.field mInFullscreenMode:Z

.field final mInputManagerInternal:Lcom/android/server/input/InputManagerInternal;

.field final mInputMethodDeviceConfigs:Lcom/android/server/inputmethod/InputMethodDeviceConfigs;

.field private final mInputMethodListListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mIoHandler:Landroid/os/Handler;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field mIsInteractive:Z

.field mLastImeTargetWindow:Landroid/os/IBinder;

.field private final mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

.field private final mMyPackageMonitor:Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;

.field private final mNonPreemptibleInputMethods:[Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field final mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

.field private final mPreventImeStartupUnlessTextEditor:Z

.field private final mPriorityDumper:Lcom/android/server/utils/PriorityDump$PriorityDumper;

.field final mRes:Landroid/content/res/Resources;

.field final mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

.field private mShowOngoingImeSwitcherForPhones:Z

.field private final mSlotIme:Ljava/lang/String;

.field private final mSoftInputShowHideHistory:Lcom/android/server/inputmethod/SoftInputShowHideHistory;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private final mStartInputHistory:Lcom/android/server/inputmethod/StartInputHistory;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mStylusIds:Landroid/util/IntArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field mSystemReady:Z

.field private mUserDataRepository:Lcom/android/server/inputmethod/UserDataRepository;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private final mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

.field private mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mVirtualDeviceMethodMap:Landroid/util/SparseArray;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field private final mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation
.end field

.field final mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;


# direct methods
.method public static synthetic $r8$lambda$2kpE9DdZ-QZkRLARVZK1-XwPSOk(Lcom/android/server/inputmethod/InputMethodManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$2yaYCGdi-FTFk0U0SqmQylExNO8(Lcom/android/server/inputmethod/InputMethodManagerService;I)Lcom/android/server/inputmethod/InputMethodBindingController;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$new$0(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5ZDHHtccymZM1eNNd6qGK5zVbyo(Ljava/lang/String;Landroid/view/inputmethod/InputMethodInfo;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$setInputMethodWithSubtypeIdLocked$14(Ljava/lang/String;Landroid/view/inputmethod/InputMethodInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6utfa7VHUs4wZJtgIqJpmKMetDk(Landroid/util/Printer;Lcom/android/server/inputmethod/ClientState;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$dumpAsStringNoCheck$16(Landroid/util/Printer;Lcom/android/server/inputmethod/ClientState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8ZQ2nu2-aBxC49RVGN6PZWSEoPg(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/ClientState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$clearClientSessionsLocked$9(Lcom/android/server/inputmethod/ClientState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$8fep-N3qzMWUnGP-RoDGsUvM7ak(Lcom/android/server/inputmethod/InputMethodManagerService;IILcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodInfo;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$getInputMethodListLocked$7(IILcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$BAcMWcxSm7XRWqKBJHKMBOVaMr8(Lcom/android/server/inputmethod/InputMethodManagerService;IILcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodInfo;)Z
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$getEnabledInputMethodListLocked$8(IILcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodInfo;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Bpncme-JinDEG1sSIX8E3b6DTRI(Lcom/android/server/inputmethod/ClientState;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$startImeTrace$12(Lcom/android/server/inputmethod/ClientState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$KrFDfFLY4gr7ocZ24OnQ68i_eoY(Lcom/android/server/inputmethod/InputMethodManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$systemRunning$4(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$MF-Ne8LskS7obiWbaaLGAv-h2gk(Lcom/android/server/inputmethod/ClientState;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$stopImeTrace$13(Lcom/android/server/inputmethod/ClientState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$OfzgwWvv39C5oc9Q53CDQ3rYA3c(Lcom/android/server/inputmethod/InputMethodManagerService;ILcom/android/internal/inputmethod/IInputMethodClient;)Ljava/lang/Integer;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$getInputMethodWindowVisibleHeight$11(ILcom/android/internal/inputmethod/IInputMethodClient;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$RiP22qBKRNfsNzlNiU0kgFlcUmI(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/ClientState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$new$1(Lcom/android/server/inputmethod/ClientState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WS74-x2KZd-vzxV3w7XE1qXFojI(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$registerImeRequestedChangedListener$6(Landroid/os/IBinder;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$WkQQCBf39wlNPnx88d8yFAF_zSk(Ljava/io/PrintWriter;Landroid/view/inputmethod/InputMethodInfo;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$handleShellCommandResetInputMethod$18(Ljava/io/PrintWriter;Landroid/view/inputmethod/InputMethodInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z0GEbqCsSyKUzv3_TdcYMFpN05E(Ljava/util/List;ILcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$handleMessage$15(Ljava/util/List;ILcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hsVeIYQkUODQniVx-p65L3MJFnw(Lcom/android/server/inputmethod/InputMethodManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$systemRunning$5(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$kuV3Trrbp1culr1RpNo_lec908k(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$maybeInitImeNavbarConfigLocked$3(Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rbd0JpS24e-FXJCKE8mOXhDwjH4(Landroid/util/Printer;Lcom/android/server/inputmethod/UserDataRepository$UserData;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$dumpAsStringNoCheck$17(Landroid/util/Printer;Lcom/android/server/inputmethod/UserDataRepository$UserData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vkKAM2AaKGfj9MYGjrdiIa05PD8(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->lambda$reportPerceptibleAsync$10(Landroid/os/IBinder;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmClientController(Lcom/android/server/inputmethod/InputMethodManagerService;)Lcom/android/server/inputmethod/ClientController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurClient(Lcom/android/server/inputmethod/InputMethodManagerService;)Lcom/android/server/inputmethod/ClientState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentUserId(Lcom/android/server/inputmethod/InputMethodManagerService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmExperimentalConcurrentMultiUserModeEnabled(Lcom/android/server/inputmethod/InputMethodManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmFocusedWindowPerceptible(Lcom/android/server/inputmethod/InputMethodManagerService;)Ljava/util/WeakHashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/inputmethod/InputMethodManagerService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHwController(Lcom/android/server/inputmethod/InputMethodManagerService;)Lcom/android/server/inputmethod/HandwritingModeController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInputMethodListListeners(Lcom/android/server/inputmethod/InputMethodManagerService;)Ljava/util/concurrent/CopyOnWriteArrayList;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputMethodListListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMenuController(Lcom/android/server/inputmethod/InputMethodManagerService;)Lcom/android/server/inputmethod/InputMethodMenuController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUserSwitchHandlerTask(Lcom/android/server/inputmethod/InputMethodManagerService;)Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVirtualDeviceMethodMap(Lcom/android/server/inputmethod/InputMethodManagerService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVirtualDeviceMethodMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVisibilityStateComputer(Lcom/android/server/inputmethod/InputMethodManagerService;)Lcom/android/server/inputmethod/ImeVisibilityStateComputer;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmUserSwitchHandlerTask(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    return-void
.end method

.method static bridge synthetic -$$Nest$maddStylusDeviceIdLocked(Lcom/android/server/inputmethod/InputMethodManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->addStylusDeviceIdLocked(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyImeVisibility(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Landroid/os/IBinder;ZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->applyImeVisibility(Landroid/os/IBinder;Landroid/os/IBinder;ZLandroid/view/inputmethod/ImeTracker$Token;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mattachNewAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->attachNewAccessibilityLocked(IZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcalledWithValidTokenLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mchooseNewDefaultIMELocked(Lcom/android/server/inputmethod/InputMethodManagerService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->chooseNewDefaultIMELocked()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcreateAccessibilityInputMethodSessions(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/util/SparseArray;)Landroid/util/SparseArray;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->createAccessibilityInputMethodSessions(Landroid/util/SparseArray;)Landroid/util/SparseArray;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcreateInputContentUriToken(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Landroid/net/Uri;Ljava/lang/String;)Lcom/android/internal/inputmethod/IInputContentUriToken;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->createInputContentUriToken(Landroid/os/IBinder;Landroid/net/Uri;Ljava/lang/String;)Lcom/android/internal/inputmethod/IInputContentUriToken;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdumpAsStringNoCheck(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Z)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->dumpAsStringNoCheck(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdumpDebug(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/util/proto/ProtoOutputStream;J)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishSessionForAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->finishSessionForAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetEnabledInputMethodListLocked(Lcom/android/server/inputmethod/InputMethodManagerService;II)Ljava/util/List;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getEnabledInputMethodListLocked(II)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetInputMethodListLocked(Lcom/android/server/inputmethod/InputMethodManagerService;III)Ljava/util/List;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodListLocked(III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleShellCommandEnableDisableInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/ShellCommand;Z)I
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleShellCommandEnableDisableInputMethod(Landroid/os/ShellCommand;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleShellCommandListInputMethods(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/ShellCommand;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleShellCommandListInputMethods(Landroid/os/ShellCommand;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleShellCommandResetInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/ShellCommand;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleShellCommandResetInputMethod(Landroid/os/ShellCommand;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleShellCommandSetInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/ShellCommand;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleShellCommandSetInputMethod(Landroid/os/ShellCommand;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhandleShellCommandTraceInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/ShellCommand;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleShellCommandTraceInputMethod(Landroid/os/ShellCommand;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhideCurrentInputLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;II)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mhideMySoftInput(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideMySoftInput(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misShowRequestedForCurrentWindow(Lcom/android/server/inputmethod/InputMethodManagerService;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isShowRequestedForCurrentWindow()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mnotifyUserAction(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->notifyUserAction(Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monStylusHandwritingReady(Lcom/android/server/inputmethod/InputMethodManagerService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->onStylusHandwritingReady(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpublishLocalService(Lcom/android/server/inputmethod/InputMethodManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->publishLocalService()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveStylusDeviceIdLocked(Lcom/android/server/inputmethod/InputMethodManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->removeStylusDeviceIdLocked(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportFullscreenMode(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->reportFullscreenMode(Landroid/os/IBinder;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreportStartInput(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->reportStartInput(Landroid/os/IBinder;Landroid/os/IBinder;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetSelectedInputMethodAndSubtypeLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetSelectedInputMethodAndSubtypeLocked(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresetStylusHandwriting(Lcom/android/server/inputmethod/InputMethodManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetStylusHandwriting(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetImeWindowStatus(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;II)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->setImeWindowStatus(Landroid/os/IBinder;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethod(Landroid/os/IBinder;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInputMethodAndSubtype(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Ljava/lang/String;Landroid/view/inputmethod/InputMethodSubtype;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodAndSubtype(Landroid/os/IBinder;Ljava/lang/String;Landroid/view/inputmethod/InputMethodSubtype;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetInputMethodEnabledLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/lang/String;Z)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshouldOfferSwitchingToNextInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->shouldOfferSwitchingToNextInputMethod(Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowCurrentInputLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;II)Z
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->showCurrentInputLocked(Landroid/os/IBinder;II)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowMySoftInput(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->showMySoftInput(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchKeyboardLayoutLocked(Lcom/android/server/inputmethod/InputMethodManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchKeyboardLayoutLocked(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mswitchToInputMethodLocked(Lcom/android/server/inputmethod/InputMethodManagerService;Ljava/lang/String;I)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchToInputMethodLocked(Ljava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mswitchToNextInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Z)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchToNextInputMethod(Landroid/os/IBinder;Z)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mswitchToPreviousInputMethod(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchToPreviousInputMethod(Landroid/os/IBinder;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mswitchUserOnHandlerLocked(Lcom/android/server/inputmethod/InputMethodManagerService;ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchUserOnHandlerLocked(ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStatusIcon(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Ljava/lang/String;I)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateStatusIcon(Landroid/os/IBinder;Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSystemUiLocked(Lcom/android/server/inputmethod/InputMethodManagerService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smgetPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smisStylusDevice(Landroid/view/InputDevice;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isStylusDevice(Landroid/view/InputDevice;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 218
    const v0, 0xf423f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/android/server/inputmethod/InputMethodManagerService;->VIRTUAL_STYLUS_ID_FOR_TEST:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "experimentalConcurrentMultiUserModeEnabled"    # Z

    .line 1231
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/server/inputmethod/InputMethodManagerService;-><init>(Landroid/content/Context;ZLcom/android/server/ServiceThread;Lcom/android/server/ServiceThread;Ljava/util/function/IntFunction;)V

    .line 1232
    return-void
.end method

.method constructor <init>(Landroid/content/Context;ZLcom/android/server/ServiceThread;Lcom/android/server/ServiceThread;Ljava/util/function/IntFunction;)V
    .registers 16
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "experimentalConcurrentMultiUserModeEnabled"    # Z
    .param p3, "serviceThreadForTesting"    # Lcom/android/server/ServiceThread;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "ioThreadForTesting"    # Lcom/android/server/ServiceThread;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5    # Ljava/util/function/IntFunction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Z",
            "Lcom/android/server/ServiceThread;",
            "Lcom/android/server/ServiceThread;",
            "Ljava/util/function/IntFunction<",
            "Lcom/android/server/inputmethod/InputMethodBindingController;",
            ">;)V"
        }
    .end annotation

    .line 1240
    .local p5, "bindingControllerForTesting":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<Lcom/android/server/inputmethod/InputMethodBindingController;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 371
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mAudioManagerInternal:Landroid/media/AudioManagerInternal;

    .line 373
    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    .line 377
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVirtualDeviceMethodMap:Landroid/util/SparseArray;

    .line 410
    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$1;

    invoke-direct {v1, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$1;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    .line 578
    new-instance v1, Ljava/util/WeakHashMap;

    invoke-direct {v1}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    .line 648
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    .line 654
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    .line 657
    const/4 v2, 0x0

    iput v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    .line 684
    new-instance v3, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;

    invoke-direct {v3, p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor-IA;)V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMyPackageMonitor:Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;

    .line 694
    new-instance v3, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputMethodListListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 698
    new-instance v3, Ljava/util/WeakHashMap;

    invoke-direct {v3}, Ljava/util/WeakHashMap;-><init>()V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTargetWindowMap:Ljava/util/WeakHashMap;

    .line 702
    new-instance v3, Lcom/android/server/inputmethod/StartInputHistory;

    invoke-direct {v3}, Lcom/android/server/inputmethod/StartInputHistory;-><init>()V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStartInputHistory:Lcom/android/server/inputmethod/StartInputHistory;

    .line 707
    new-instance v3, Lcom/android/server/inputmethod/SoftInputShowHideHistory;

    invoke-direct {v3}, Lcom/android/server/inputmethod/SoftInputShowHideHistory;-><init>()V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSoftInputShowHideHistory:Lcom/android/server/inputmethod/SoftInputShowHideHistory;

    .line 5999
    new-instance v3, Lcom/android/server/inputmethod/InputMethodManagerService$5;

    invoke-direct {v3, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$5;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPriorityDumper:Lcom/android/server/utils/PriorityDump$PriorityDumper;

    .line 1241
    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 1242
    :try_start_57
    iput-boolean p2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z

    .line 1244
    iput-object p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 1245
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mRes:Landroid/content/res/Resources;

    .line 1246
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->onStart(Landroid/content/Context;)V

    .line 1251
    const/4 v4, -0x2

    if-eqz p3, :cond_6b

    .line 1252
    move-object v5, p3

    goto :goto_72

    .line 1253
    :cond_6b
    new-instance v5, Lcom/android/server/ServiceThread;

    const-string v6, "android.imms"

    invoke-direct {v5, v6, v4, v1}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    :goto_72
    nop

    .line 1257
    .local v5, "thread":Lcom/android/server/ServiceThread;
    invoke-virtual {v5}, Landroid/os/HandlerThread;->start()V

    .line 1258
    invoke-virtual {v5}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-static {v6, p0}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;Landroid/os/Handler$Callback;)Landroid/os/Handler;

    move-result-object v6

    iput-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    .line 1261
    if-eqz p4, :cond_84

    .line 1262
    move-object v6, p4

    goto :goto_8b

    .line 1263
    :cond_84
    new-instance v6, Lcom/android/server/ServiceThread;

    const-string v7, "android.imms2"

    invoke-direct {v6, v7, v4, v1}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    :goto_8b
    move-object v1, v6

    .line 1267
    .local v1, "ioThread":Lcom/android/server/ServiceThread;
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 1268
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-static {v4}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIoHandler:Landroid/os/Handler;

    .line 1270
    .end local v1    # "ioThread":Lcom/android/server/ServiceThread;
    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    invoke-static {p1, v1, v4}, Lcom/android/server/inputmethod/SystemLocaleWrapper;->onStart(Landroid/content/Context;Lcom/android/server/inputmethod/SystemLocaleWrapper$Callback;Landroid/os/Handler;)V

    .line 1271
    new-instance v1, Lcom/android/server/inputmethod/ImeTrackerService;

    if-eqz p3, :cond_af

    .line 1272
    invoke-virtual {p3}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v4

    goto :goto_b3

    .line 1326
    .end local v5    # "thread":Lcom/android/server/ServiceThread;
    :catchall_ac
    move-exception v0

    goto/16 :goto_1cf

    .line 1272
    .restart local v5    # "thread":Lcom/android/server/ServiceThread;
    :cond_af
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    :goto_b3
    invoke-direct {v1, v4}, Lcom/android/server/inputmethod/ImeTrackerService;-><init>(Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTrackerService:Lcom/android/server/inputmethod/ImeTrackerService;

    .line 1274
    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, p0, v4}, Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    .line 1275
    const-class v1, Lcom/android/server/wm/WindowManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WindowManagerInternal;

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    .line 1276
    const-class v1, Landroid/app/ActivityManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManagerInternal;

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    .line 1277
    const-class v1, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/PackageManagerInternal;

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 1278
    const-class v1, Lcom/android/server/input/InputManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/input/InputManagerInternal;

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputManagerInternal:Lcom/android/server/input/InputManagerInternal;

    .line 1279
    new-instance v1, Lcom/android/server/inputmethod/ImePlatformCompatUtils;

    invoke-direct {v1}, Lcom/android/server/inputmethod/ImePlatformCompatUtils;-><init>()V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImePlatformCompatUtils:Lcom/android/server/inputmethod/ImePlatformCompatUtils;

    .line 1280
    new-instance v1, Lcom/android/server/inputmethod/InputMethodDeviceConfigs;

    invoke-direct {v1}, Lcom/android/server/inputmethod/InputMethodDeviceConfigs;-><init>()V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputMethodDeviceConfigs:Lcom/android/server/inputmethod/InputMethodDeviceConfigs;

    .line 1281
    const-class v1, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/pm/UserManagerInternal;

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 1283
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const v4, 0x104098a

    invoke-virtual {v1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSlotIme:Ljava/lang/String;

    .line 1285
    iput-boolean v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mShowOngoingImeSwitcherForPhones:Z

    .line 1288
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-static {v1, v4}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->initialize(Landroid/os/Handler;Landroid/content/Context;)V

    .line 1289
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-static {v1, v4}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->initialize(Landroid/os/Handler;Landroid/content/Context;)V

    .line 1291
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v1}, Landroid/app/ActivityManagerInternal;->getCurrentUserId()I

    move-result v1

    iput v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 1293
    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    .line 1295
    .local v1, "bindingControllerFactory":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<Lcom/android/server/inputmethod/InputMethodBindingController;>;"
    new-instance v4, Lcom/android/server/inputmethod/UserDataRepository;

    iget-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    iget-object v7, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    .line 1296
    if-eqz p5, :cond_133

    move-object v8, p5

    goto :goto_134

    .line 1297
    :cond_133
    move-object v8, v1

    :goto_134
    invoke-direct {v4, v6, v7, v8}, Lcom/android/server/inputmethod/UserDataRepository;-><init>(Landroid/os/Handler;Lcom/android/server/pm/UserManagerInternal;Ljava/util/function/IntFunction;)V

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserDataRepository:Lcom/android/server/inputmethod/UserDataRepository;

    .line 1298
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v4}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v4

    array-length v6, v4

    :goto_140
    if-ge v2, v6, :cond_14b

    aget v7, v4, v2

    .line 1299
    .local v7, "id":I
    invoke-virtual {p0, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->getUserData(I)Lcom/android/server/inputmethod/UserDataRepository$UserData;

    .line 1298
    nop

    .end local v7    # "id":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_140

    .line 1302
    :cond_14b
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v2}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v2

    .line 1304
    .local v2, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    nop

    .line 1306
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v6

    .line 1305
    invoke-static {p1, v4, v6}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->createInstanceLocked(Landroid/content/Context;Lcom/android/server/inputmethod/InputMethodMap;I)Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    .line 1307
    new-instance v4, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    .line 1308
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v6

    .line 1309
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v7

    invoke-direct {v4, v6, v7}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;-><init>(Lcom/android/server/inputmethod/InputMethodMap;I)V

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    .line 1310
    new-instance v4, Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-direct {v4, p0}, Lcom/android/server/inputmethod/InputMethodMenuController;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    .line 1311
    new-instance v4, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-direct {v4, p0}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    .line 1312
    new-instance v4, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    invoke-direct {v4, p0}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    .line 1314
    new-instance v4, Lcom/android/server/inputmethod/ClientController;

    iget-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    invoke-direct {v4, v6}, Lcom/android/server/inputmethod/ClientController;-><init>(Landroid/content/pm/PackageManagerInternal;)V

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    .line 1315
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    new-instance v6, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v6, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    invoke-virtual {v4, v6}, Lcom/android/server/inputmethod/ClientController;->addClientControllerCallback(Lcom/android/server/inputmethod/ClientController$ClientControllerCallback;)V

    .line 1316
    invoke-static {}, Lcom/android/server/inputmethod/ImeBindingState;->newEmptyState()Lcom/android/server/inputmethod/ImeBindingState;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    .line 1318
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mRes:Landroid/content/res/Resources;

    const v6, 0x1110007

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPreventImeStartupUnlessTextEditor:Z

    .line 1320
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mRes:Landroid/content/res/Resources;

    const v6, 0x10700a0

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mNonPreemptibleInputMethods:[Ljava/lang/String;

    .line 1322
    new-instance v4, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v4, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    .line 1323
    .local v4, "discardDelegationTextRunnable":Ljava/lang/Runnable;
    new-instance v6, Lcom/android/server/inputmethod/HandwritingModeController;

    iget-object v7, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v8

    new-instance v9, Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer;

    invoke-direct {v9, p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer-IA;)V

    invoke-direct {v6, v7, v8, v9, v4}, Lcom/android/server/inputmethod/HandwritingModeController;-><init>(Landroid/content/Context;Landroid/os/Looper;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    iput-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    .line 1325
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->registerDeviceListenerAndCheckStylusSupport()V

    .line 1326
    .end local v1    # "bindingControllerFactory":Ljava/util/function/IntFunction;, "Ljava/util/function/IntFunction<Lcom/android/server/inputmethod/InputMethodBindingController;>;"
    .end local v2    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "discardDelegationTextRunnable":Ljava/lang/Runnable;
    .end local v5    # "thread":Lcom/android/server/ServiceThread;
    monitor-exit v3

    .line 1327
    return-void

    .line 1326
    :goto_1cf
    monitor-exit v3
    :try_end_1d0
    .catchall {:try_start_57 .. :try_end_1d0} :catchall_ac

    throw v0
.end method

.method private addStylusDeviceIdLocked(I)V
    .registers 4
    .param p1, "deviceId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4420
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    if-nez v0, :cond_c

    .line 4421
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    goto :goto_16

    .line 4422
    :cond_c
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0, p1}, Landroid/util/IntArray;->indexOf(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_16

    .line 4423
    return-void

    .line 4425
    :cond_16
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "New Stylus deviceId"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " added."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InputMethodManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4426
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0, p1}, Landroid/util/IntArray;->add(I)V

    .line 4429
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 4430
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/HandwritingModeController;->getCurrentRequestId()Ljava/util/OptionalInt;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/OptionalInt;->isPresent()Z

    move-result v1

    if-nez v1, :cond_51

    .line 4431
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsStylusHandwriting()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 4432
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleResetStylusHandwriting()V

    .line 4434
    :cond_51
    return-void
.end method

.method private applyImeVisibility(Landroid/os/IBinder;Landroid/os/IBinder;ZLandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 12
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "windowToken"    # Landroid/os/IBinder;
    .param p3, "setVisible"    # Z
    .param p4, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4672
    const-wide/16 v0, 0x20

    :try_start_2
    const-string v2, "IMMS.applyImeVisibility"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 4673
    const-class v2, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v2
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_41

    .line 4674
    :try_start_a
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v3

    const/16 v4, 0x2f

    if-nez v3, :cond_20

    .line 4675
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    invoke-interface {v3, p4, v4}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4677
    monitor-exit v2
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1e

    .line 4688
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 4677
    return-void

    .line 4686
    :catchall_1e
    move-exception v3

    goto :goto_3f

    .line 4679
    :cond_20
    :try_start_20
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    invoke-interface {v3, p4, v4}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4681
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v3, p2}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getWindowTokenFrom(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v3

    .line 4683
    .local v3, "requestToken":Landroid/os/IBinder;
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    .line 4684
    if-eqz p3, :cond_33

    const/4 v5, 0x1

    goto :goto_34

    .line 4685
    :cond_33
    const/4 v5, 0x0

    :goto_34
    iget v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4683
    invoke-virtual {v4, v3, p4, v5, v6}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->applyImeVisibility(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V

    .line 4686
    .end local v3    # "requestToken":Landroid/os/IBinder;
    monitor-exit v2
    :try_end_3a
    .catchall {:try_start_20 .. :try_end_3a} :catchall_1e

    .line 4688
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 4689
    nop

    .line 4690
    return-void

    .line 4686
    :goto_3f
    :try_start_3f
    monitor-exit v2
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_1e

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "windowToken":Landroid/os/IBinder;
    .end local p3    # "setVisible":Z
    .end local p4    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :try_start_40
    throw v3
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_41

    .line 4688
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "windowToken":Landroid/os/IBinder;
    .restart local p3    # "setVisible":Z
    .restart local p4    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :catchall_41
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 4689
    throw v2
.end method

.method private attachNewAccessibilityLocked(IZ)V
    .registers 7
    .param p1, "startInputReason"    # I
    .param p2, "initial"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2082
    iget-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToAccessibility:Z

    if-nez v0, :cond_e

    .line 2083
    invoke-static {}, Lcom/android/server/AccessibilityManagerInternal;->get()Lcom/android/server/AccessibilityManagerInternal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/AccessibilityManagerInternal;->bindInput()V

    .line 2084
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToAccessibility:Z

    .line 2092
    :cond_e
    const/16 v0, 0xb

    if-eq p1, v0, :cond_26

    .line 2093
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->setEnabledSessionForAccessibilityLocked(Landroid/util/SparseArray;)V

    .line 2094
    invoke-static {}, Lcom/android/server/AccessibilityManagerInternal;->get()Lcom/android/server/AccessibilityManagerInternal;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurRemoteAccessibilityInputConnection:Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;

    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    xor-int/lit8 v3, p2, 0x1

    invoke-virtual {v0, v1, v2, v3}, Lcom/android/server/AccessibilityManagerInternal;->startInput(Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;Landroid/view/inputmethod/EditorInfo;Z)V

    .line 2097
    :cond_26
    return-void
.end method

.method private calledWithValidTokenLocked(Landroid/os/IBinder;)Z
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1598
    if-eqz p1, :cond_3a

    .line 1601
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenLocked()Landroid/os/IBinder;

    move-result-object v0

    if-eq p1, v0, :cond_38

    .line 1602
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Debug;->getCaller()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " due to an invalid token. uid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1603
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " token:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1602
    const-string v1, "InputMethodManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1604
    const/4 v0, 0x0

    return v0

    .line 1606
    :cond_38
    const/4 v0, 0x1

    return v0

    .line 1599
    :cond_3a
    new-instance v0, Ljava/security/InvalidParameterException;

    const-string/jumbo v1, "token must not be null."

    invoke-direct {v0, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private canCallerAccessInputMethod(Ljava/lang/String;IILcom/android/server/inputmethod/InputMethodSettings;)Z
    .registers 9
    .param p1, "targetPkgName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callingUid"    # I
    .param p3, "userId"    # I
    .param p4, "settings"    # Lcom/android/server/inputmethod/InputMethodSettings;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 5618
    invoke-virtual {p4}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v0

    .line 5619
    .local v0, "methodId":Ljava/lang/String;
    if-eqz v0, :cond_b

    .line 5620
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodUtils;->convertIdToComponentName(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    .line 5621
    .local v1, "selectedInputMethod":Landroid/content/ComponentName;
    :goto_c
    const/4 v2, 0x1

    if-eqz v1, :cond_1a

    .line 5622
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1a

    .line 5623
    return v2

    .line 5625
    :cond_1a
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    invoke-virtual {v3, p1, p2, p3}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;II)Z

    move-result v3

    xor-int/2addr v2, v3

    .line 5631
    .local v2, "canAccess":Z
    return v2
.end method

.method private canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z
    .registers 9
    .param p1, "uid"    # I
    .param p2, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p3, "methodName"    # Ljava/lang/String;
    .param p4, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3984
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_14

    if-eqz p2, :cond_14

    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    .line 3985
    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {p2}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    if-eq v0, v1, :cond_47

    .line 3989
    :cond_14
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-interface {p2}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/ClientController;->getClient(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ClientState;

    move-result-object v0

    .line 3990
    .local v0, "cs":Lcom/android/server/inputmethod/ClientState;
    const/4 v1, 0x2

    if-eqz v0, :cond_51

    .line 3994
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v2

    invoke-interface {v2, p4, v1}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3995
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-direct {p0, v1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isImeClientFocused(Landroid/os/IBinder;Lcom/android/server/inputmethod/ClientState;)Z

    move-result v1

    if-nez v1, :cond_47

    .line 3996
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {p3, v1, p2}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "Ignoring %s of uid %d : %s"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "InputMethodManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3997
    const/4 v1, 0x0

    return v1

    .line 4000
    .end local v0    # "cs":Lcom/android/server/inputmethod/ClientState;
    :cond_47
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    const/4 v1, 0x3

    invoke-interface {v0, p4, v1}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4001
    const/4 v0, 0x1

    return v0

    .line 3991
    .restart local v0    # "cs":Lcom/android/server/inputmethod/ClientState;
    :cond_51
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v2

    invoke-interface {v2, p4, v1}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3992
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "unknown client "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p2}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private canShowInputMethodPickerLocked(Lcom/android/internal/inputmethod/IInputMethodClient;)Z
    .registers 8
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4006
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4007
    .local v0, "uid":I
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    const/4 v2, 0x1

    if-eqz v1, :cond_1e

    if-eqz p1, :cond_1e

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    .line 4008
    invoke-virtual {v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {p1}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    if-ne v1, v3, :cond_1e

    .line 4009
    return v2

    .line 4011
    :cond_1e
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    const/4 v4, 0x0

    if-eq v1, v3, :cond_28

    .line 4012
    return v4

    .line 4014
    :cond_28
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurIntent()Landroid/content/Intent;

    move-result-object v1

    .line 4015
    .local v1, "curIntent":Landroid/content/Intent;
    if-eqz v1, :cond_45

    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 4016
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 4015
    invoke-static {v3, v0, v5}, Lcom/android/server/inputmethod/InputMethodUtils;->checkIfPackageBelongsToUid(Landroid/content/pm/PackageManagerInternal;ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_45

    .line 4017
    return v2

    .line 4019
    :cond_45
    return v4
.end method

.method private chooseNewDefaultIMELocked()Z
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5140
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 5141
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    nop

    .line 5142
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v1

    .line 5141
    invoke-static {v1}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getMostApplicableDefaultIME(Ljava/util/List;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v1

    .line 5143
    .local v1, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v1, :cond_1a

    .line 5147
    invoke-virtual {v1}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetSelectedInputMethodAndSubtypeLocked(Ljava/lang/String;)V

    .line 5148
    const/4 v2, 0x1

    return v2

    .line 5151
    :cond_1a
    const/4 v2, 0x0

    return v2
.end method

.method private computeCurrentDeviceMethodIdLocked(ILjava/lang/String;)Ljava/lang/String;
    .registers 11
    .param p1, "userId"    # I
    .param p2, "currentMethodId"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2256
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    if-nez v0, :cond_e

    .line 2257
    const-class v0, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    .line 2259
    :cond_e
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    if-eqz v0, :cond_18

    invoke-static {}, Landroid/companion/virtual/flags/Flags;->vdmCustomIme()Z

    move-result v0

    if-nez v0, :cond_19

    :cond_18
    goto :goto_60

    .line 2263
    :cond_19
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 2264
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    .line 2265
    .local v1, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDeviceIdToShowIme()I

    move-result v2

    .line 2266
    .local v2, "oldDeviceId":I
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDisplayIdToShowIme()I

    move-result v3

    .line 2267
    .local v3, "displayIdToShowIme":I
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    invoke-virtual {v4, v3}, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;->getDeviceIdForDisplayId(I)I

    move-result v4

    .line 2268
    .local v4, "newDeviceId":I
    invoke-virtual {v1, v4}, Lcom/android/server/inputmethod/InputMethodBindingController;->setDeviceIdToShowIme(I)V

    .line 2269
    const/4 v5, 0x0

    if-nez v4, :cond_40

    .line 2270
    if-nez v2, :cond_38

    .line 2271
    return-object p2

    .line 2273
    :cond_38
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedDefaultDeviceInputMethod()Ljava/lang/String;

    move-result-object v6

    .line 2277
    .local v6, "defaultDeviceMethodId":Ljava/lang/String;
    invoke-virtual {v0, v5}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedDefaultDeviceInputMethod(Ljava/lang/String;)V

    .line 2278
    return-object v6

    .line 2281
    .end local v6    # "defaultDeviceMethodId":Ljava/lang/String;
    :cond_40
    iget-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVirtualDeviceMethodMap:Landroid/util/SparseArray;

    invoke-virtual {v6, v4, p2}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 2282
    .local v6, "deviceMethodId":Ljava/lang/String;
    invoke-static {v6, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f

    .line 2283
    return-object p2

    .line 2284
    :cond_4f
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v7

    invoke-virtual {v7, v6}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5a

    .line 2289
    return-object v5

    .line 2292
    :cond_5a
    if-nez v2, :cond_5f

    .line 2296
    invoke-virtual {v0, p2}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedDefaultDeviceInputMethod(Ljava/lang/String;)V

    .line 2303
    :cond_5f
    return-object v6

    .line 2260
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v1    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v2    # "oldDeviceId":I
    .end local v3    # "displayIdToShowIme":I
    .end local v4    # "newDeviceId":I
    .end local v6    # "deviceMethodId":Ljava/lang/String;
    :goto_60
    return-object p2
.end method

.method static computeImeDisplayIdForTarget(ILcom/android/server/inputmethod/InputMethodManagerService$ImeDisplayValidator;)I
    .registers 6
    .param p0, "displayId"    # I
    .param p1, "checker"    # Lcom/android/server/inputmethod/InputMethodManagerService$ImeDisplayValidator;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2402
    const/4 v0, 0x0

    if-eqz p0, :cond_6

    const/4 v1, -0x1

    if-ne p0, v1, :cond_7

    :cond_6
    goto :goto_13

    .line 2408
    :cond_7
    invoke-interface {p1, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$ImeDisplayValidator;->getDisplayImePolicy(I)I

    move-result v2

    .line 2409
    .local v2, "result":I
    if-nez v2, :cond_e

    .line 2410
    return p0

    .line 2411
    :cond_e
    const/4 v3, 0x2

    if-ne v2, v3, :cond_12

    .line 2412
    return v1

    .line 2414
    :cond_12
    return v0

    .line 2403
    .end local v2    # "result":I
    :goto_13
    return v0
.end method

.method private createAccessibilityInputMethodSessions(Landroid/util/SparseArray;)Landroid/util/SparseArray;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;",
            ">;)",
            "Landroid/util/SparseArray<",
            "Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;",
            ">;"
        }
    .end annotation

    .line 2101
    .local p1, "accessibilitySessions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;>;"
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 2103
    .local v0, "accessibilityInputMethodSessions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;>;"
    if-eqz p1, :cond_20

    .line 2104
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_8
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_20

    .line 2105
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 2106
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;

    iget-object v3, v3, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;->mSession:Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;

    .line 2105
    invoke-virtual {v0, v2, v3}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 2104
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 2109
    .end local v1    # "i":I
    :cond_20
    return-object v0
.end method

.method private createInputContentUriToken(Landroid/os/IBinder;Landroid/net/Uri;Ljava/lang/String;)Lcom/android/internal/inputmethod/IInputContentUriToken;
    .registers 16
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "contentUri"    # Landroid/net/Uri;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 5924
    if-eqz p1, :cond_e4

    .line 5927
    if-eqz p3, :cond_db

    .line 5930
    if-eqz p2, :cond_d3

    .line 5933
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    .line 5934
    .local v0, "contentUriScheme":Ljava/lang/String;
    const-string v1, "content"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_cb

    .line 5938
    const-class v1, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v1

    .line 5939
    :try_start_15
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    .line 5940
    .local v4, "uid":I
    invoke-static {v4}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    move v8, v2

    .line 5941
    .local v8, "imeUserId":I
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    const/4 v3, 0x0

    if-eq v8, v2, :cond_48

    .line 5945
    const-string v2, "InputMethodManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring createInputContentUriToken due to user ID mismatch. imeUserId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " mCurrentUserId="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5947
    monitor-exit v1

    return-object v3

    .line 5983
    .end local v4    # "uid":I
    .end local v8    # "imeUserId":I
    :catchall_45
    move-exception v2

    goto/16 :goto_c9

    .line 5949
    .restart local v4    # "uid":I
    .restart local v8    # "imeUserId":I
    :cond_48
    invoke-virtual {p0, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v2

    move-object v9, v2

    .line 5950
    .local v9, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_55

    .line 5951
    monitor-exit v1

    return-object v3

    .line 5953
    :cond_55
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurToken()Landroid/os/IBinder;

    move-result-object v2

    if-eq v2, p1, :cond_7f

    .line 5954
    const-string v2, "InputMethodManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring createInputContentUriToken mCurToken="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5955
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurToken()Landroid/os/IBinder;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " token="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 5954
    invoke-static {v2, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5956
    monitor-exit v1

    return-object v3

    .line 5962
    :cond_7f
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    if-eqz v2, :cond_88

    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    iget-object v2, v2, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    goto :goto_89

    :cond_88
    move-object v2, v3

    :goto_89
    move-object v10, v2

    .line 5963
    .local v10, "curPackageName":Ljava/lang/String;
    invoke-static {v10, p3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b0

    .line 5964
    const-string v2, "InputMethodManagerService"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Ignoring createInputContentUriToken mCurEditorInfo.packageName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " packageName="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5966
    monitor-exit v1

    return-object v3

    .line 5970
    :cond_b0
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget v2, v2, Lcom/android/server/inputmethod/ClientState;->mUid:I

    invoke-static {v2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v7

    .line 5972
    .local v7, "appUserId":I
    invoke-static {p2, v8}, Landroid/content/ContentProvider;->getUserIdFromUri(Landroid/net/Uri;I)I

    move-result v6

    .line 5974
    .local v6, "contentUriOwnerUserId":I
    invoke-static {p2}, Landroid/content/ContentProvider;->getUriWithoutUserId(Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v3

    .line 5981
    .local v3, "contentUriWithoutUserId":Landroid/net/Uri;
    new-instance v11, Lcom/android/server/inputmethod/InputContentUriTokenHandler;

    move-object v2, v11

    move-object v5, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/inputmethod/InputContentUriTokenHandler;-><init>(Landroid/net/Uri;ILjava/lang/String;II)V

    monitor-exit v1

    return-object v11

    .line 5983
    .end local v3    # "contentUriWithoutUserId":Landroid/net/Uri;
    .end local v4    # "uid":I
    .end local v6    # "contentUriOwnerUserId":I
    .end local v7    # "appUserId":I
    .end local v8    # "imeUserId":I
    .end local v9    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v10    # "curPackageName":Ljava/lang/String;
    :goto_c9
    monitor-exit v1
    :try_end_ca
    .catchall {:try_start_15 .. :try_end_ca} :catchall_45

    throw v2

    .line 5935
    :cond_cb
    new-instance v1, Ljava/security/InvalidParameterException;

    const-string v2, "contentUri must have content scheme"

    invoke-direct {v1, v2}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 5931
    .end local v0    # "contentUriScheme":Ljava/lang/String;
    :cond_d3
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "contentUri"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5928
    :cond_db
    new-instance v0, Ljava/lang/NullPointerException;

    const-string/jumbo v1, "packageName"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 5925
    :cond_e4
    new-instance v0, Ljava/lang/NullPointerException;

    const-string/jumbo v1, "token"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createStatsTokenForFocusedClient(ZI)Landroid/view/inputmethod/ImeTracker$Token;
    .registers 11
    .param p1, "show"    # Z
    .param p2, "reason"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 6777
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_d

    .line 6778
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget v0, v0, Lcom/android/server/inputmethod/ClientState;->mUid:I

    goto :goto_e

    .line 6779
    :cond_d
    const/4 v0, -0x1

    :goto_e
    nop

    .line 6780
    .local v0, "uid":I
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowEditorInfo:Landroid/view/inputmethod/EditorInfo;

    if-eqz v1, :cond_1d

    .line 6781
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowEditorInfo:Landroid/view/inputmethod/EditorInfo;

    iget-object v1, v1, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    move-object v2, v1

    goto :goto_35

    .line 6782
    :cond_1d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "uid("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v2, v1

    :goto_35
    nop

    .line 6784
    .local v2, "packageName":Ljava/lang/String;
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    .line 6785
    if-eqz p1, :cond_3f

    const/4 v3, 0x1

    :goto_3d
    move v4, v3

    goto :goto_41

    :cond_3f
    const/4 v3, 0x2

    goto :goto_3d

    .line 6784
    :goto_41
    const/4 v5, 0x6

    const/4 v7, 0x0

    move v3, v0

    move v6, p2

    invoke-interface/range {v1 .. v7}, Landroid/view/inputmethod/ImeTracker;->onStart(Ljava/lang/String;IIIIZ)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v1

    return-object v1
.end method

.method private discardHandwritingDelegationText()V
    .registers 3

    .line 1356
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1357
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v1

    .line 1358
    .local v1, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v1, :cond_f

    .line 1359
    invoke-virtual {v1}, Lcom/android/server/inputmethod/IInputMethodInvoker;->discardHandwritingDelegationText()V

    goto :goto_f

    .line 1361
    .end local v1    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :catchall_d
    move-exception v1

    goto :goto_11

    :cond_f
    :goto_f
    monitor-exit v0

    .line 1362
    return-void

    .line 1361
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_d

    throw v1
.end method

.method private dumpAsStringNoCheck(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;Z)V
    .registers 21
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;
    .param p4, "isCritical"    # Z

    .line 6084
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    new-instance v0, Landroid/util/PrintWriterPrinter;

    invoke-direct {v0, v3}, Landroid/util/PrintWriterPrinter;-><init>(Ljava/io/PrintWriter;)V

    move-object v5, v0

    .line 6086
    .local v5, "p":Landroid/util/Printer;
    const-class v6, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v6

    .line 6087
    :try_start_11
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 6088
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    const-string v7, "Current Input Method Manager state:"

    invoke-interface {v5, v7}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6089
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v7

    .line 6090
    .local v7, "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    .line 6091
    .local v8, "numImes":I
    const-string v9, "  Input Methods:"

    invoke-interface {v5, v9}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6092
    const/4 v9, 0x0

    .local v9, "i":I
    :goto_2a
    if-ge v9, v8, :cond_56

    .line 6093
    invoke-interface {v7, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/inputmethod/InputMethodInfo;

    .line 6094
    .local v10, "info":Landroid/view/inputmethod/InputMethodInfo;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "  InputMethod #"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ":"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6095
    const-string v11, "    "

    invoke-virtual {v10, v5, v11}, Landroid/view/inputmethod/InputMethodInfo;->dump(Landroid/util/Printer;Ljava/lang/String;)V

    .line 6092
    .end local v10    # "info":Landroid/view/inputmethod/InputMethodInfo;
    add-int/lit8 v9, v9, 0x1

    goto :goto_2a

    .line 6168
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v7    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v8    # "numImes":I
    .end local v9    # "i":I
    :catchall_53
    move-exception v0

    goto/16 :goto_31e

    .line 6092
    .restart local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v7    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .restart local v8    # "numImes":I
    .restart local v9    # "i":I
    :cond_56
    nop

    .line 6098
    .end local v9    # "i":I
    const-string v9, "  ClientStates:"

    invoke-interface {v5, v9}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6100
    new-instance v9, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v9, v5}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda18;-><init>(Landroid/util/Printer;)V

    .line 6114
    .local v9, "clientControllerDump":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/inputmethod/ClientState;>;"
    iget-object v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-virtual {v10, v9}, Lcom/android/server/inputmethod/ClientController;->forAllClients(Ljava/util/function/Consumer;)V

    .line 6115
    iget v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v10}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v10

    .line 6116
    .local v10, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "  mCurrentUserId="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6117
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "  mCurMethodId="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v5, v11}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6118
    iget-object v11, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    .line 6119
    .local v11, "client":Lcom/android/server/inputmethod/ClientState;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  mCurClient="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v13, " mCurSeq="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6120
    invoke-virtual {v10}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 6119
    invoke-interface {v5, v12}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6121
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  mFocusedWindowPerceptible="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-interface {v5, v12}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6122
    iget-object v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    const-string v13, "  "

    invoke-virtual {v12, v13, v5}, Lcom/android/server/inputmethod/ImeBindingState;->dump(Ljava/lang/String;Landroid/util/Printer;)V

    .line 6124
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  mCurId="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " mHaveConnection="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6125
    invoke-virtual {v10}, Lcom/android/server/inputmethod/InputMethodBindingController;->hasMainConnection()Z

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, " mBoundToMethod="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v13, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v13, " mVisibleBound="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6127
    invoke-virtual {v10}, Lcom/android/server/inputmethod/InputMethodBindingController;->isVisibleBound()Z

    move-result v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 6124
    invoke-interface {v5, v12}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6129
    const-string v12, "  mUserDataRepository="

    invoke-interface {v5, v12}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6131
    new-instance v12, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v12, v5}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda19;-><init>(Landroid/util/Printer;)V

    .line 6138
    .local v12, "userDataDump":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/inputmethod/UserDataRepository$UserData;>;"
    iget-object v13, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserDataRepository:Lcom/android/server/inputmethod/UserDataRepository;

    invoke-virtual {v13, v12}, Lcom/android/server/inputmethod/UserDataRepository;->forAllUserData(Ljava/util/function/Consumer;)V

    .line 6140
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "  mCurToken="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenLocked()Landroid/os/IBinder;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v5, v13}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6141
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "  mCurTokenDisplayId="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v5, v13}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6142
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "  mCurHostInputToken="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurHostInputToken()Landroid/os/IBinder;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v5, v13}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6143
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "  mCurIntent="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurIntent()Landroid/content/Intent;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v5, v13}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6144
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v13

    .line 6145
    .local v13, "method":Lcom/android/server/inputmethod/IInputMethodInvoker;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mCurMethod="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6146
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mEnabledSession="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6147
    iget-object v14, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    const-string v15, "  "

    invoke-virtual {v14, v3, v15}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 6148
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mInFullscreenMode="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6149
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mSystemReady="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v15, " mInteractive="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6150
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mExperimentalConcurrentMultiUserModeEnabled="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6152
    const-string v14, "  ENABLE_HIDE_IME_CAPTION_BAR=true"

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6154
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mSettingsObserver="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6155
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "  mStylusIds="

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    if-eqz v15, :cond_23b

    .line 6156
    iget-object v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v15}, Landroid/util/IntArray;->toArray()[I

    move-result-object v15

    invoke-static {v15}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v15

    goto :goto_23d

    :cond_23b
    const-string v15, ""

    :goto_23d
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 6155
    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6157
    const-string v14, "  mSwitchingController:"

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6158
    iget-object v14, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    const-string v15, "    "

    invoke-virtual {v14, v5, v15}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->dump(Landroid/util/Printer;Ljava/lang/String;)V

    .line 6160
    const-string v14, "  mStartInputHistory:"

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6161
    iget-object v14, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStartInputHistory:Lcom/android/server/inputmethod/StartInputHistory;

    const-string v15, "    "

    invoke-virtual {v14, v3, v15}, Lcom/android/server/inputmethod/StartInputHistory;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 6163
    const-string v14, "  mSoftInputShowHideHistory:"

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6164
    iget-object v14, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mSoftInputShowHideHistory:Lcom/android/server/inputmethod/SoftInputShowHideHistory;

    const-string v15, "    "

    invoke-virtual {v14, v3, v15}, Lcom/android/server/inputmethod/SoftInputShowHideHistory;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 6166
    const-string v14, "  mImeTrackerService#History:"

    invoke-interface {v5, v14}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6167
    iget-object v14, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTrackerService:Lcom/android/server/inputmethod/ImeTrackerService;

    const-string v15, "    "

    invoke-virtual {v14, v3, v15}, Lcom/android/server/inputmethod/ImeTrackerService;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 6168
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v7    # "methodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v8    # "numImes":I
    .end local v9    # "clientControllerDump":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/inputmethod/ClientState;>;"
    .end local v10    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v12    # "userDataDump":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/inputmethod/UserDataRepository$UserData;>;"
    monitor-exit v6
    :try_end_278
    .catchall {:try_start_11 .. :try_end_278} :catchall_53

    .line 6171
    if-eqz p4, :cond_27b

    .line 6172
    return-void

    .line 6175
    :cond_27b
    const-string v0, " "

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6176
    if-eqz v11, :cond_2a5

    .line 6177
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->flush()V

    .line 6179
    :try_start_285
    iget-object v0, v11, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0, v2, v4}, Lcom/android/internal/os/TransferPipe;->dumpAsync(Landroid/os/IBinder;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_28e
    .catch Ljava/io/IOException; {:try_start_285 .. :try_end_28e} :catch_28f
    .catch Landroid/os/RemoteException; {:try_start_285 .. :try_end_28e} :catch_28f

    .line 6182
    :goto_28e
    goto :goto_2aa

    .line 6180
    :catch_28f
    move-exception v0

    .line 6181
    .local v0, "e":Ljava/lang/Exception;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to dump input method client: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_28e

    .line 6184
    :cond_2a5
    const-string v0, "No input method client."

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6187
    :goto_2aa
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_2f0

    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eq v11, v0, :cond_2f0

    .line 6189
    const-string v0, " "

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6190
    const-string v0, "Warning: Current input method client doesn\'t match the last focused. window."

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6192
    const-string v0, "Dumping input method client in the last focused window just in case."

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6193
    const-string v0, " "

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6194
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->flush()V

    .line 6196
    :try_start_2cd
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    .line 6197
    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 6196
    invoke-static {v0, v2, v4}, Lcom/android/internal/os/TransferPipe;->dumpAsync(Landroid/os/IBinder;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_2da
    .catch Ljava/io/IOException; {:try_start_2cd .. :try_end_2da} :catch_2db
    .catch Landroid/os/RemoteException; {:try_start_2cd .. :try_end_2da} :catch_2db

    .line 6200
    goto :goto_2f0

    .line 6198
    :catch_2db
    move-exception v0

    .line 6199
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to dump input method client in focused window: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6203
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_2f0
    :goto_2f0
    const-string v0, " "

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6204
    if-eqz v13, :cond_318

    .line 6205
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->flush()V

    .line 6207
    :try_start_2fa
    invoke-virtual {v13}, Lcom/android/server/inputmethod/IInputMethodInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0, v2, v4}, Lcom/android/internal/os/TransferPipe;->dumpAsync(Landroid/os/IBinder;Ljava/io/FileDescriptor;[Ljava/lang/String;)V
    :try_end_301
    .catch Ljava/io/IOException; {:try_start_2fa .. :try_end_301} :catch_302
    .catch Landroid/os/RemoteException; {:try_start_2fa .. :try_end_301} :catch_302

    .line 6210
    :goto_301
    goto :goto_31d

    .line 6208
    :catch_302
    move-exception v0

    .line 6209
    .restart local v0    # "e":Ljava/lang/Exception;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Failed to dump input method service: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_301

    .line 6212
    :cond_318
    const-string v0, "No input method service."

    invoke-interface {v5, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6214
    :goto_31d
    return-void

    .line 6168
    .end local v11    # "client":Lcom/android/server/inputmethod/ClientState;
    .end local v13    # "method":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :goto_31e
    :try_start_31e
    monitor-exit v6
    :try_end_31f
    .catchall {:try_start_31e .. :try_end_31f} :catchall_53

    throw v0
.end method

.method private dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V
    .registers 11
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J

    .line 4613
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4614
    :try_start_3
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    .line 4615
    .local v1, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {p1, p2, p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 4616
    .local v2, "token":J
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x10900000001L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4617
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v4

    const-wide v5, 0x10500000002L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 4618
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-static {v4}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x10900000003L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4619
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v4, p1, v5}, Lcom/android/server/inputmethod/ImeBindingState;->dumpDebug(Landroid/util/proto/ProtoOutputStream;Lcom/android/server/wm/WindowManagerInternal;)V

    .line 4620
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    iget-object v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mLastImeTargetWindow:Landroid/os/IBinder;

    .line 4621
    invoke-virtual {v4, v5}, Lcom/android/server/wm/WindowManagerInternal;->getWindowName(Landroid/os/IBinder;)Ljava/lang/String;

    move-result-object v4

    .line 4620
    const-wide v5, 0x10900000005L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4622
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget v4, v4, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowSoftInputMode:I

    invoke-static {v4}, Lcom/android/internal/inputmethod/InputMethodDebug;->softInputModeToString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x10900000006L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4624
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    if-eqz v4, :cond_6c

    .line 4625
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    const-wide v5, 0x10b00000007L

    invoke-virtual {v4, p1, v5, v6}, Landroid/view/inputmethod/EditorInfo;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    goto :goto_6c

    .line 4640
    .end local v1    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v2    # "token":J
    :catchall_69
    move-exception v1

    goto/16 :goto_f4

    .line 4627
    .restart local v1    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .restart local v2    # "token":J
    :cond_6c
    :goto_6c
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x10900000008L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4628
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v4, p1, p2, p3}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 4629
    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    const-wide v5, 0x1080000000dL

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 4630
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenLocked()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x1090000000eL

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4631
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v4

    const-wide v5, 0x1050000000fL

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 4632
    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    const-wide v5, 0x10800000010L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 4633
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->hasMainConnection()Z

    move-result v4

    const-wide v5, 0x10800000012L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 4634
    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    const-wide v5, 0x10800000013L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 4635
    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    const-wide v5, 0x10800000014L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 4636
    iget v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    const-wide v5, 0x10500000015L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 4637
    iget v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    const-wide v5, 0x10500000016L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 4638
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-virtual {v4}, Lcom/android/server/inputmethod/InputMethodMenuController;->getShowImeWithHardKeyboard()Z

    move-result v4

    const-wide v5, 0x10800000017L

    invoke-virtual {p1, v5, v6, v4}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 4639
    invoke-virtual {p1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 4640
    .end local v1    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v2    # "token":J
    monitor-exit v0

    .line 4641
    return-void

    .line 4640
    :goto_f4
    monitor-exit v0
    :try_end_f5
    .catchall {:try_start_3 .. :try_end_f5} :catchall_69

    throw v1
.end method

.method static filterInputMethodServices(Lcom/android/server/inputmethod/AdditionalSubtypeMap;Ljava/util/List;Landroid/content/Context;Ljava/util/List;)Lcom/android/server/inputmethod/InputMethodMap;
    .registers 16
    .param p0, "additionalSubtypeMap"    # Lcom/android/server/inputmethod/AdditionalSubtypeMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userAwareContext"    # Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/inputmethod/AdditionalSubtypeMap;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/content/pm/ResolveInfo;",
            ">;)",
            "Lcom/android/server/inputmethod/InputMethodMap;"
        }
    .end annotation

    .line 5205
    .local p1, "enabledInputMethodList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .local p3, "services":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 5206
    .local v0, "imiPackageCount":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Ljava/lang/Integer;>;"
    new-instance v1, Landroid/util/ArrayMap;

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/ArrayMap;-><init>(I)V

    .line 5208
    .local v1, "methodMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/view/inputmethod/InputMethodInfo;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_f
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_bd

    .line 5209
    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 5210
    .local v3, "ri":Landroid/content/pm/ResolveInfo;
    iget-object v4, v3, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 5211
    .local v4, "si":Landroid/content/pm/ServiceInfo;
    invoke-static {v3}, Landroid/view/inputmethod/InputMethodInfo;->computeId(Landroid/content/pm/ResolveInfo;)Ljava/lang/String;

    move-result-object v5

    .line 5212
    .local v5, "imeId":Ljava/lang/String;
    iget-object v6, v4, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    const-string v7, "android.permission.BIND_INPUT_METHOD"

    invoke-virtual {v7, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v8, "InputMethodManagerService"

    if-nez v6, :cond_4a

    .line 5213
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Skipping input method "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ": it does not require the permission "

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v8, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5216
    goto :goto_b9

    .line 5222
    :cond_4a
    :try_start_4a
    new-instance v6, Landroid/view/inputmethod/InputMethodInfo;

    .line 5223
    invoke-virtual {p0, v5}, Lcom/android/server/inputmethod/AdditionalSubtypeMap;->get(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, p2, v3, v7}, Landroid/view/inputmethod/InputMethodInfo;-><init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;Ljava/util/List;)V

    .line 5224
    .local v6, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->isVrOnly()Z

    move-result v7

    if-eqz v7, :cond_5a

    .line 5225
    goto :goto_b9

    .line 5227
    :cond_5a
    iget-object v7, v4, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 5229
    .local v7, "packageName":Ljava/lang/String;
    iget-object v9, v4, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    invoke-virtual {v9}, Landroid/content/pm/ApplicationInfo;->isSystemApp()Z

    move-result v9

    const/4 v10, 0x0

    if-nez v9, :cond_84

    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-interface {p1, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_84

    .line 5230
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v7, v9}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/16 v11, 0x14

    if-ge v9, v11, :cond_a3

    goto :goto_84

    .line 5242
    .end local v6    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v7    # "packageName":Ljava/lang/String;
    :catch_82
    move-exception v6

    goto :goto_a4

    .line 5232
    .restart local v6    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v7    # "packageName":Ljava/lang/String;
    :cond_84
    :goto_84
    nop

    .line 5233
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v0, v7, v9}, Landroid/util/ArrayMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/lit8 v9, v9, 0x1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    .line 5232
    invoke-virtual {v0, v7, v9}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5235
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_a3} :catch_82

    .line 5244
    .end local v6    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v7    # "packageName":Ljava/lang/String;
    :cond_a3
    goto :goto_b9

    .line 5242
    :goto_a4
    nop

    .line 5243
    .local v6, "e":Ljava/lang/Exception;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Unable to load input method "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v8, v7, v6}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5208
    .end local v3    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v4    # "si":Landroid/content/pm/ServiceInfo;
    .end local v5    # "imeId":Ljava/lang/String;
    .end local v6    # "e":Ljava/lang/Exception;
    :goto_b9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_f

    :cond_bd
    nop

    .line 5246
    .end local v2    # "i":I
    invoke-static {v1}, Lcom/android/server/inputmethod/InputMethodMap;->of(Landroid/util/ArrayMap;)Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v2

    return-object v2
.end method

.method private finishSessionForAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;)V
    .registers 5
    .param p1, "sessionState"    # Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2619
    if-eqz p1, :cond_17

    .line 2620
    iget-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;->mSession:Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;

    if-eqz v0, :cond_17

    .line 2622
    :try_start_6
    iget-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;->mSession:Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;

    invoke-interface {v0}, Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;->finishSession()V
    :try_end_b
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_b} :catch_c

    .line 2625
    goto :goto_14

    .line 2623
    :catch_c
    move-exception v0

    .line 2624
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "InputMethodManagerService"

    const-string v2, "Session failed to close due to remote exception"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2626
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_14
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;->mSession:Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;

    .line 2629
    :cond_17
    return-void
.end method

.method private finishSessionLocked(Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;)V
    .registers 6
    .param p1, "sessionState"    # Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2600
    if-eqz p1, :cond_28

    .line 2601
    iget-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    .line 2603
    :try_start_7
    iget-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    invoke-interface {v0}, Lcom/android/internal/inputmethod/IInputMethodSession;->finishSession()V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    .line 2607
    goto :goto_1b

    .line 2604
    :catch_d
    move-exception v0

    .line 2605
    .local v0, "e":Landroid/os/RemoteException;
    const-string v2, "InputMethodManagerService"

    const-string v3, "Session failed to close due to remote exception"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2606
    const/4 v2, 0x0

    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    invoke-direct {p0, v2, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 2608
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    iput-object v1, p1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    .line 2610
    :cond_1d
    iget-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mChannel:Landroid/view/InputChannel;

    if-eqz v0, :cond_28

    .line 2611
    iget-object v0, p1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mChannel:Landroid/view/InputChannel;

    invoke-virtual {v0}, Landroid/view/InputChannel;->dispose()V

    .line 2612
    iput-object v1, p1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mChannel:Landroid/view/InputChannel;

    .line 2615
    :cond_28
    return-void
.end method

.method private getEnabledInputMethodListLocked(II)Ljava/util/List;
    .registers 6
    .param p1, "userId"    # I
    .param p2, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation

    .line 1786
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 1787
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v1

    .line 1789
    .local v1, "methodList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    new-instance v2, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, p2, p1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;IILcom/android/server/inputmethod/InputMethodSettings;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 1791
    return-object v1
.end method

.method private getEnabledInputMethodSubtypeListLocked(Ljava/lang/String;ZII)Ljava/util/List;
    .registers 8
    .param p1, "imiId"    # Ljava/lang/String;
    .param p2, "allowsImplicitlyEnabledSubtypes"    # Z
    .param p3, "userId"    # I
    .param p4, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZII)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodSubtype;",
            ">;"
        }
    .end annotation

    .line 1828
    invoke-static {p3}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 1829
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v1

    .line 1830
    .local v1, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-nez v1, :cond_13

    .line 1831
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 1833
    :cond_13
    invoke-virtual {v1}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2, p4, p3, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->canCallerAccessInputMethod(Ljava/lang/String;IILcom/android/server/inputmethod/InputMethodSettings;)Z

    move-result v2

    if-nez v2, :cond_22

    .line 1834
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 1836
    :cond_22
    invoke-virtual {v0, v1, p2}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodSubtypeList(Landroid/view/inputmethod/InputMethodInfo;Z)Ljava/util/List;

    move-result-object v2

    return-object v2
.end method

.method private static getExceptionForUnknownImeId(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;
    .registers 4
    .param p0, "imeId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 4063
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown id: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private getInputMethodListLocked(III)Ljava/util/List;
    .registers 7
    .param p1, "userId"    # I
    .param p2, "directBootAwareness"    # I
    .param p3, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation

    .line 1767
    if-nez p2, :cond_7

    .line 1768
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    goto :goto_13

    .line 1770
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_7
    nop

    .line 1771
    invoke-static {p1}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v0

    .line 1772
    .local v0, "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-static {v1, p1, v0, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    move-object v0, v1

    .line 1776
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :goto_13
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1778
    .local v1, "methodList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    new-instance v2, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p3, p1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;IILcom/android/server/inputmethod/InputMethodSettings;)V

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    .line 1780
    return-object v1
.end method

.method private getInputMethodNavButtonFlagsLocked()I
    .registers 8
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2702
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarResLazyInitFuture:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_b

    .line 2704
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarResLazyInitFuture:Ljava/util/concurrent/Future;

    const-string v1, "Waiting for the lazy init of mImeDrawsImeNavBarRes"

    invoke-static {v0, v1}, Lcom/android/internal/util/ConcurrentUtils;->waitForFutureNoInterrupt(Ljava/util/concurrent/Future;Ljava/lang/String;)Ljava/lang/Object;

    .line 2709
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v0

    .line 2710
    .local v0, "tokenDisplayId":I
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    .line 2711
    const/4 v2, -0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_17

    .line 2712
    move v2, v0

    goto :goto_18

    :cond_17
    move v2, v3

    .line 2711
    :goto_18
    invoke-virtual {v1, v2}, Lcom/android/server/wm/WindowManagerInternal;->hasNavigationBar(I)Z

    move-result v1

    .line 2713
    .local v1, "hasNavigationBar":Z
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    const/4 v4, 0x1

    nop

    if-eqz v2, :cond_2e

    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    .line 2714
    invoke-virtual {v2}, Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;->get()Z

    move-result v2

    if-eqz v2, :cond_2e

    if-eqz v1, :cond_2e

    move v2, v4

    goto :goto_2f

    :cond_2e
    move v2, v3

    :goto_2f
    nop

    .line 2715
    .local v2, "canImeDrawsImeNavBar":Z
    const/4 v5, 0x3

    iget v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-direct {p0, v5, v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->shouldShowImeSwitcherLocked(II)Z

    move-result v5

    .line 2718
    .local v5, "shouldShowImeSwitcherWhenImeIsShown":Z
    if-eqz v2, :cond_3a

    goto :goto_3b

    :cond_3a
    move v4, v3

    .line 2719
    :goto_3b
    if-eqz v5, :cond_3f

    .line 2720
    const/4 v3, 0x2

    goto :goto_40

    :cond_3f
    nop

    :goto_40
    or-int/2addr v3, v4

    .line 2718
    return v3
.end method

.method private static getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1419
    invoke-virtual {p0}, Landroid/content/Context;->getUserId()I

    move-result v0

    if-ne v0, p1, :cond_b

    .line 1420
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    goto :goto_19

    .line 1422
    :cond_b
    nop

    .line 1421
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    .line 1422
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 1419
    :goto_19
    return-object v0
.end method

.method private static getStylusInputDeviceIds(Landroid/hardware/input/InputManager;)Landroid/util/IntArray;
    .registers 8
    .param p0, "im"    # Landroid/hardware/input/InputManager;

    .line 4523
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    .line 4524
    .local v0, "stylusIds":Landroid/util/IntArray;
    invoke-virtual {p0}, Landroid/hardware/input/InputManager;->getInputDeviceIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_27

    aget v4, v1, v3

    .line 4525
    .local v4, "id":I
    invoke-virtual {p0, v4}, Landroid/hardware/input/InputManager;->getInputDevice(I)Landroid/view/InputDevice;

    move-result-object v5

    .line 4526
    .local v5, "device":Landroid/view/InputDevice;
    if-eqz v5, :cond_24

    invoke-virtual {v5}, Landroid/view/InputDevice;->isEnabled()Z

    move-result v6

    if-eqz v6, :cond_24

    invoke-static {v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->isStylusDevice(Landroid/view/InputDevice;)Z

    move-result v6

    if-eqz v6, :cond_24

    .line 4527
    invoke-virtual {v0, v4}, Landroid/util/IntArray;->add(I)V

    .line 4524
    .end local v4    # "id":I
    .end local v5    # "device":Landroid/view/InputDevice;
    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 4531
    :cond_27
    return-object v0
.end method

.method private static handleOptionsForCommandsThatOnlyHaveUserOption(Landroid/os/ShellCommand;)I
    .registers 3
    .param p0, "shellCommand"    # Landroid/os/ShellCommand;

    .line 6488
    nop

    :goto_1
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    .line 6489
    .local v0, "nextOption":Ljava/lang/String;
    if-nez v0, :cond_a

    .line 6490
    nop

    .line 6498
    .end local v0    # "nextOption":Ljava/lang/String;
    const/4 v0, -0x2

    return v0

    .line 6492
    .restart local v0    # "nextOption":Ljava/lang/String;
    :cond_a
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_34

    :cond_11
    goto :goto_26

    :sswitch_12
    const-string v1, "--user"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x1

    goto :goto_27

    :sswitch_1c
    const-string v1, "-u"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    const/4 v1, 0x0

    goto :goto_27

    :goto_26
    const/4 v1, -0x1

    :goto_27
    packed-switch v1, :pswitch_data_3e

    .line 6497
    .end local v0    # "nextOption":Ljava/lang/String;
    goto :goto_1

    .line 6495
    .restart local v0    # "nextOption":Ljava/lang/String;
    :pswitch_2b
    invoke-virtual {p0}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v1

    return v1

    :sswitch_data_34
    .sparse-switch
        0x5e8 -> :sswitch_1c
        0x4f7b216b -> :sswitch_12
    .end sparse-switch

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_2b
        :pswitch_2b
    .end packed-switch
.end method

.method private handleSetInteractive(Z)V
    .registers 11
    .param p1, "interactive"    # Z

    .line 5107
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 5108
    :try_start_3
    iput-boolean p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    .line 5109
    if-eqz p1, :cond_c

    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    goto :goto_d

    .line 5135
    :catchall_a
    move-exception v1

    goto :goto_6a

    .line 5109
    :cond_c
    const/4 v1, 0x0

    :goto_d
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    invoke-direct {p0, v1, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 5112
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v1, :cond_1c

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-nez v1, :cond_1d

    :cond_1c
    goto :goto_68

    .line 5116
    :cond_1d
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    .line 5117
    .local v1, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImePlatformCompatUtils:Lcom/android/server/inputmethod/ImePlatformCompatUtils;

    .line 5118
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurMethodUid()I

    move-result v3

    .line 5117
    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/ImePlatformCompatUtils;->shouldUseSetInteractiveProtocol(I)Z

    move-result v2

    if-eqz v2, :cond_5b

    .line 5121
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v3, v3, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-virtual {v2, v3, p1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->onInteractiveChanged(Landroid/os/IBinder;Z)Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;

    move-result-object v2

    .line 5123
    .local v2, "imeVisRes":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;
    if-eqz v2, :cond_4f

    .line 5125
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v4, v4, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    .line 5126
    invoke-virtual {v2}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getState()I

    move-result v6

    invoke-virtual {v2}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getReason()I

    move-result v7

    iget v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5125
    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->applyImeVisibility(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;III)V

    .line 5130
    :cond_4f
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v3, v3, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    iget-boolean v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    invoke-virtual {v3, v4, v5}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setInteractive(ZZ)V

    .line 5131
    .end local v2    # "imeVisRes":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;
    goto :goto_66

    .line 5133
    :cond_5b
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    iget-boolean v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    invoke-virtual {v2, v3, v4}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setActive(ZZ)V

    .line 5135
    .end local v1    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :goto_66
    monitor-exit v0

    .line 5136
    return-void

    .line 5113
    :goto_68
    monitor-exit v0

    return-void

    .line 5135
    :goto_6a
    monitor-exit v0
    :try_end_6b
    .catchall {:try_start_3 .. :try_end_6b} :catchall_a

    throw v1
.end method

.method private handleShellCommandEnableDisableInputMethod(Landroid/os/ShellCommand;Z)I
    .registers 21
    .param p1, "shellCommand"    # Landroid/os/ShellCommand;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "enabled"    # Z

    .line 6452
    move-object/from16 v7, p0

    invoke-static/range {p1 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleOptionsForCommandsThatOnlyHaveUserOption(Landroid/os/ShellCommand;)I

    move-result v8

    .line 6453
    .local v8, "userIdToBeResolved":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v9

    .line 6454
    .local v9, "imeId":Ljava/lang/String;
    const/4 v1, 0x0

    .line 6455
    .local v1, "hasFailed":Z
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v10

    .line 6456
    .local v10, "out":Ljava/io/PrintWriter;
    :try_start_f
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_75

    move-object v11, v0

    .line 6457
    .local v11, "error":Ljava/io/PrintWriter;
    :try_start_14
    const-class v12, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v12
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_67

    .line 6458
    :try_start_17
    iget v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 6459
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v2

    .line 6458
    invoke-static {v8, v0, v2}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v0

    .line 6460
    .local v0, "userIds":[I
    array-length v13, v0
    :try_end_22
    .catchall {:try_start_17 .. :try_end_22} :catchall_64

    const/4 v14, 0x0

    move v15, v1

    move v6, v14

    .end local v1    # "hasFailed":Z
    .local v15, "hasFailed":Z
    :goto_25
    nop

    if-ge v6, v13, :cond_50

    :try_start_28
    aget v1, v0, v6

    move v5, v1

    .line 6461
    .local v5, "userId":I
    move-object/from16 v4, p1

    invoke-direct {v7, v5, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->userHasDebugPriv(ILandroid/os/ShellCommand;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 6462
    move/from16 v17, v6

    goto :goto_4a

    .line 6464
    :cond_36
    move-object/from16 v1, p0

    move v2, v5

    move-object v3, v9

    move/from16 v4, p2

    move/from16 v16, v5

    .end local v5    # "userId":I
    .local v16, "userId":I
    move-object v5, v10

    move/from16 v17, v6

    move-object v6, v11

    invoke-direct/range {v1 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleShellCommandEnableDisableInputMethodInternalLocked(ILjava/lang/String;ZLjava/io/PrintWriter;Ljava/io/PrintWriter;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    or-int/2addr v1, v15

    move v15, v1

    .line 6460
    .end local v16    # "userId":I
    :goto_4a
    add-int/lit8 v6, v17, 0x1

    goto :goto_25

    .line 6467
    .end local v0    # "userIds":[I
    :catchall_4d
    move-exception v0

    move v1, v15

    goto :goto_65

    :cond_50
    monitor-exit v12
    :try_end_51
    .catchall {:try_start_28 .. :try_end_51} :catchall_4d

    .line 6468
    if-eqz v11, :cond_5b

    :try_start_53
    invoke-virtual {v11}, Ljava/io/PrintWriter;->close()V
    :try_end_56
    .catchall {:try_start_53 .. :try_end_56} :catchall_57

    goto :goto_5b

    .line 6455
    .end local v11    # "error":Ljava/io/PrintWriter;
    :catchall_57
    move-exception v0

    move-object v2, v0

    move v1, v15

    goto :goto_79

    .line 6468
    :cond_5b
    :goto_5b
    if-eqz v10, :cond_60

    invoke-virtual {v10}, Ljava/io/PrintWriter;->close()V

    .line 6469
    .end local v10    # "out":Ljava/io/PrintWriter;
    :cond_60
    if-eqz v15, :cond_63

    const/4 v14, -0x1

    :cond_63
    return v14

    .line 6467
    .end local v15    # "hasFailed":Z
    .restart local v1    # "hasFailed":Z
    .restart local v10    # "out":Ljava/io/PrintWriter;
    .restart local v11    # "error":Ljava/io/PrintWriter;
    :catchall_64
    move-exception v0

    :goto_65
    :try_start_65
    monitor-exit v12
    :try_end_66
    .catchall {:try_start_65 .. :try_end_66} :catchall_64

    .end local v1    # "hasFailed":Z
    .end local v8    # "userIdToBeResolved":I
    .end local v9    # "imeId":Ljava/lang/String;
    .end local v10    # "out":Ljava/io/PrintWriter;
    .end local v11    # "error":Ljava/io/PrintWriter;
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "shellCommand":Landroid/os/ShellCommand;
    .end local p2    # "enabled":Z
    :try_start_66
    throw v0
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_67

    .line 6455
    .restart local v1    # "hasFailed":Z
    .restart local v8    # "userIdToBeResolved":I
    .restart local v9    # "imeId":Ljava/lang/String;
    .restart local v10    # "out":Ljava/io/PrintWriter;
    .restart local v11    # "error":Ljava/io/PrintWriter;
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "shellCommand":Landroid/os/ShellCommand;
    .restart local p2    # "enabled":Z
    :catchall_67
    move-exception v0

    move-object v2, v0

    if-eqz v11, :cond_78

    :try_start_6b
    invoke-virtual {v11}, Ljava/io/PrintWriter;->close()V
    :try_end_6e
    .catchall {:try_start_6b .. :try_end_6e} :catchall_6f

    goto :goto_78

    :catchall_6f
    move-exception v0

    move-object v3, v0

    :try_start_71
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_78

    .end local v11    # "error":Ljava/io/PrintWriter;
    :catchall_75
    move-exception v0

    move-object v2, v0

    goto :goto_79

    .end local v1    # "hasFailed":Z
    .end local v8    # "userIdToBeResolved":I
    .end local v9    # "imeId":Ljava/lang/String;
    .end local v10    # "out":Ljava/io/PrintWriter;
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "shellCommand":Landroid/os/ShellCommand;
    .end local p2    # "enabled":Z
    .restart local v11    # "error":Ljava/io/PrintWriter;
    :cond_78
    :goto_78
    throw v2
    :try_end_79
    .catchall {:try_start_71 .. :try_end_79} :catchall_75

    .end local v11    # "error":Ljava/io/PrintWriter;
    .restart local v1    # "hasFailed":Z
    .restart local v8    # "userIdToBeResolved":I
    .restart local v9    # "imeId":Ljava/lang/String;
    .restart local v10    # "out":Ljava/io/PrintWriter;
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "shellCommand":Landroid/os/ShellCommand;
    .restart local p2    # "enabled":Z
    :goto_79
    if-eqz v10, :cond_84

    :try_start_7b
    invoke-virtual {v10}, Ljava/io/PrintWriter;->close()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7f

    goto :goto_84

    :catchall_7f
    move-exception v0

    move-object v3, v0

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_84
    :goto_84
    throw v2
.end method

.method private handleShellCommandEnableDisableInputMethodInternalLocked(ILjava/lang/String;ZLjava/io/PrintWriter;Ljava/io/PrintWriter;)Z
    .registers 11
    .param p1, "userId"    # I
    .param p2, "imeId"    # Ljava/lang/String;
    .param p3, "enabled"    # Z
    .param p4, "out"    # Ljava/io/PrintWriter;
    .param p5, "error"    # Ljava/io/PrintWriter;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 6516
    const/4 v0, 0x0

    .line 6517
    .local v0, "failedToEnableUnknownIme":Z
    const/4 v1, 0x0

    .line 6518
    .local v1, "previouslyEnabled":Z
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v2

    .line 6519
    .local v2, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-ne p1, v3, :cond_1d

    .line 6520
    if-eqz p3, :cond_18

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v3

    invoke-virtual {v3, p2}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_18

    .line 6521
    const/4 v0, 0x1

    goto :goto_4e

    .line 6523
    :cond_18
    invoke-direct {p0, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    move-result v1

    goto :goto_4e

    .line 6526
    :cond_1d
    if-eqz p3, :cond_41

    .line 6527
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v3

    invoke-virtual {v3, p2}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2b

    .line 6528
    const/4 v0, 0x1

    goto :goto_4e

    .line 6530
    :cond_2b
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsStr()Ljava/lang/String;

    move-result-object v3

    .line 6531
    .local v3, "enabledImeIdsStr":Ljava/lang/String;
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/server/inputmethod/InputMethodUtils;->concatEnabledImeIds(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 6533
    .local v4, "newEnabledImeIdsStr":Ljava/lang/String;
    invoke-static {v3, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    .line 6534
    if-nez v1, :cond_40

    .line 6535
    invoke-virtual {v2, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->putEnabledInputMethodsStr(Ljava/lang/String;)V

    .line 6537
    .end local v3    # "enabledImeIdsStr":Ljava/lang/String;
    .end local v4    # "newEnabledImeIdsStr":Ljava/lang/String;
    :cond_40
    goto :goto_4e

    .line 6539
    :cond_41
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 6542
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsAndSubtypeList()Ljava/util/List;

    move-result-object v4

    .line 6540
    invoke-virtual {v2, v3, v4, p2}, Lcom/android/server/inputmethod/InputMethodSettings;->buildAndPutEnabledInputMethodsStrRemovingId(Ljava/lang/StringBuilder;Ljava/util/List;Ljava/lang/String;)Z

    move-result v1

    .line 6545
    :goto_4e
    if-eqz v0, :cond_91

    .line 6546
    const-string v3, "Unknown input method "

    invoke-virtual {p5, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6547
    invoke-virtual {p5, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6548
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, " cannot be enabled for user #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p5, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6550
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\"ime enable "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\" for user #"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " failed due to its unrecognized IME ID."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "InputMethodManagerService"

    invoke-static {v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6552
    const/4 v3, 0x0

    return v3

    .line 6554
    :cond_91
    const-string v3, "Input method "

    invoke-virtual {p4, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6555
    invoke-virtual {p4, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6556
    const-string v3, ": "

    invoke-virtual {p4, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6557
    if-ne p3, v1, :cond_a3

    const-string v3, "already "

    goto :goto_a6

    :cond_a3
    const-string/jumbo v3, "now "

    :goto_a6
    invoke-virtual {p4, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6558
    if-eqz p3, :cond_ae

    const-string v3, "enabled"

    goto :goto_b0

    :cond_ae
    const-string v3, "disabled"

    :goto_b0
    invoke-virtual {p4, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6559
    const-string v3, " for user #"

    invoke-virtual {p4, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6560
    invoke-virtual {p4, p1}, Ljava/io/PrintWriter;->println(I)V

    .line 6561
    const/4 v3, 0x1

    return v3
.end method

.method private handleShellCommandListInputMethods(Landroid/os/ShellCommand;)I
    .registers 18
    .param p1, "shellCommand"    # Landroid/os/ShellCommand;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 6391
    move-object/from16 v1, p0

    const/4 v0, 0x0

    .line 6392
    .local v0, "all":Z
    const/4 v2, 0x0

    .line 6393
    .local v2, "brief":Z
    const/4 v3, -0x2

    move v4, v3

    move v3, v2

    move v2, v0

    .line 6395
    .end local v0    # "all":Z
    .local v2, "all":Z
    .local v3, "brief":Z
    .local v4, "userIdToBeResolved":I
    :goto_8
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextOption()Ljava/lang/String;

    move-result-object v0

    .line 6396
    .local v0, "nextOption":Ljava/lang/String;
    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v0, :cond_9e

    .line 6397
    nop

    .line 6412
    .end local v0    # "nextOption":Ljava/lang/String;
    const-class v7, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v7

    .line 6413
    :try_start_14
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 6414
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v8

    .line 6413
    invoke-static {v4, v0, v8}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v0

    move-object v8, v0

    .line 6415
    .local v8, "userIds":[I
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0
    :try_end_23
    .catchall {:try_start_14 .. :try_end_23} :catchall_8b

    move-object v9, v0

    .line 6416
    .local v9, "pr":Ljava/io/PrintWriter;
    :try_start_24
    array-length v0, v8

    move v10, v6

    :goto_26
    if-ge v10, v0, :cond_85

    aget v11, v8, v10

    .line 6417
    .local v11, "userId":I
    const/16 v12, 0x7d0

    if-eqz v2, :cond_36

    .line 6418
    invoke-direct {v1, v11, v6, v12}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodListLocked(III)Ljava/util/List;

    move-result-object v12

    goto :goto_3a

    .line 6415
    .end local v11    # "userId":I
    :catchall_33
    move-exception v0

    move-object v5, v0

    goto :goto_8f

    .line 6420
    .restart local v11    # "userId":I
    :cond_36
    invoke-direct {v1, v11, v12}, Lcom/android/server/inputmethod/InputMethodManagerService;->getEnabledInputMethodListLocked(II)Ljava/util/List;

    move-result-object v12

    :goto_3a
    nop

    .line 6421
    .local v12, "methods":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    array-length v13, v8

    if-le v13, v5, :cond_4b

    .line 6422
    const-string v13, "User #"

    invoke-virtual {v9, v13}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6423
    invoke-virtual {v9, v11}, Ljava/io/PrintWriter;->print(I)V

    .line 6424
    const-string v13, ":"

    invoke-virtual {v9, v13}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6426
    :cond_4b
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_4f
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_80

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/inputmethod/InputMethodInfo;

    .line 6427
    .local v14, "info":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v3, :cond_65

    .line 6428
    invoke-virtual {v14}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_7e

    .line 6430
    :cond_65
    invoke-virtual {v14}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v9, v15}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6431
    const-string v15, ":"

    invoke-virtual {v9, v15}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6432
    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v15, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v15, v9}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda15;-><init>(Ljava/io/PrintWriter;)V

    const-string v5, "  "

    invoke-virtual {v14, v15, v5}, Landroid/view/inputmethod/InputMethodInfo;->dump(Landroid/util/Printer;Ljava/lang/String;)V
    :try_end_7e
    .catchall {:try_start_24 .. :try_end_7e} :catchall_33

    .line 6434
    .end local v14    # "info":Landroid/view/inputmethod/InputMethodInfo;
    :goto_7e
    const/4 v5, 0x1

    goto :goto_4f

    .line 6426
    :cond_80
    nop

    .line 6416
    .end local v11    # "userId":I
    .end local v12    # "methods":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    add-int/lit8 v10, v10, 0x1

    const/4 v5, 0x1

    goto :goto_26

    .line 6436
    :cond_85
    if-eqz v9, :cond_8d

    :try_start_87
    invoke-virtual {v9}, Ljava/io/PrintWriter;->close()V

    goto :goto_8d

    .line 6437
    .end local v8    # "userIds":[I
    .end local v9    # "pr":Ljava/io/PrintWriter;
    :catchall_8b
    move-exception v0

    goto :goto_9c

    :cond_8d
    :goto_8d
    monitor-exit v7
    :try_end_8e
    .catchall {:try_start_87 .. :try_end_8e} :catchall_8b

    .line 6438
    return v6

    .line 6415
    .restart local v8    # "userIds":[I
    .restart local v9    # "pr":Ljava/io/PrintWriter;
    :goto_8f
    if-eqz v9, :cond_9a

    :try_start_91
    invoke-virtual {v9}, Ljava/io/PrintWriter;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_95

    goto :goto_9a

    :catchall_95
    move-exception v0

    move-object v6, v0

    :try_start_97
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_9a
    :goto_9a
    nop

    .end local v2    # "all":Z
    .end local v3    # "brief":Z
    .end local v4    # "userIdToBeResolved":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "shellCommand":Landroid/os/ShellCommand;
    throw v5

    .line 6437
    .end local v8    # "userIds":[I
    .end local v9    # "pr":Ljava/io/PrintWriter;
    .restart local v2    # "all":Z
    .restart local v3    # "brief":Z
    .restart local v4    # "userIdToBeResolved":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "shellCommand":Landroid/os/ShellCommand;
    :goto_9c
    monitor-exit v7
    :try_end_9d
    .catchall {:try_start_97 .. :try_end_9d} :catchall_8b

    throw v0

    .line 6399
    .restart local v0    # "nextOption":Ljava/lang/String;
    :cond_9e
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v5

    sparse-switch v5, :sswitch_data_e2

    :cond_a5
    goto :goto_ce

    :sswitch_a6
    const-string v5, "--user"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a5

    const/4 v5, 0x3

    goto :goto_cf

    :sswitch_b0
    const-string v5, "-u"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a5

    const/4 v5, 0x2

    goto :goto_cf

    :sswitch_ba
    const-string v5, "-s"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a5

    const/4 v5, 0x1

    goto :goto_cf

    :sswitch_c4
    const-string v5, "-a"

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a5

    move v5, v6

    goto :goto_cf

    :goto_ce
    const/4 v5, -0x1

    :goto_cf
    packed-switch v5, :pswitch_data_f4

    goto :goto_e0

    .line 6408
    :pswitch_d3
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/os/UserHandle;->parseUserArg(Ljava/lang/String;)I

    move-result v4

    goto :goto_e0

    .line 6404
    :pswitch_dc
    const/4 v3, 0x1

    .line 6405
    goto :goto_e0

    .line 6401
    :pswitch_de
    const/4 v2, 0x1

    .line 6402
    nop

    .line 6411
    .end local v0    # "nextOption":Ljava/lang/String;
    :goto_e0
    goto/16 :goto_8

    :sswitch_data_e2
    .sparse-switch
        0x5d4 -> :sswitch_c4
        0x5e6 -> :sswitch_ba
        0x5e8 -> :sswitch_b0
        0x4f7b216b -> :sswitch_a6
    .end sparse-switch

    :pswitch_data_f4
    .packed-switch 0x0
        :pswitch_de
        :pswitch_dc
        :pswitch_d3
        :pswitch_d3
    .end packed-switch
.end method

.method private handleShellCommandResetInputMethod(Landroid/os/ShellCommand;)I
    .registers 21
    .param p1, "shellCommand"    # Landroid/os/ShellCommand;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 6617
    move-object/from16 v1, p0

    invoke-static/range {p1 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleOptionsForCommandsThatOnlyHaveUserOption(Landroid/os/ShellCommand;)I

    move-result v2

    .line 6618
    .local v2, "userIdToBeResolved":I
    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 6619
    :try_start_9
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_190

    move-object v4, v0

    .line 6620
    .local v4, "out":Ljava/io/PrintWriter;
    :try_start_e
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 6621
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    .line 6620
    invoke-static {v2, v0, v5}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v0

    .line 6622
    .local v0, "userIds":[I
    array-length v5, v0

    const/4 v6, 0x0

    move v7, v6

    :goto_1b
    if-ge v7, v5, :cond_174

    aget v8, v0, v7
    :try_end_1f
    .catchall {:try_start_e .. :try_end_1f} :catchall_16f

    .line 6623
    .local v8, "userId":I
    move-object/from16 v9, p1

    :try_start_21
    invoke-direct {v1, v8, v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->userHasDebugPriv(ILandroid/os/ShellCommand;)Z

    move-result v10

    if-nez v10, :cond_2b

    .line 6624
    move-object/from16 v17, v0

    goto/16 :goto_168

    .line 6627
    :cond_2b
    iget-object v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v10, v8}, Lcom/android/server/pm/UserManagerInternal;->getUserInfo(I)Landroid/content/pm/UserInfo;

    move-result-object v10

    .line 6628
    .local v10, "userInfo":Landroid/content/pm/UserInfo;
    if-eqz v10, :cond_45

    const-string v11, "android.os.usertype.system.HEADLESS"

    iget-object v12, v10, Landroid/content/pm/UserInfo;->userType:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_45

    .line 6629
    move-object/from16 v17, v0

    goto/16 :goto_168

    .line 6619
    .end local v0    # "userIds":[I
    .end local v8    # "userId":I
    .end local v10    # "userInfo":Landroid/content/pm/UserInfo;
    :catchall_41
    move-exception v0

    :goto_42
    move-object v5, v0

    goto/16 :goto_183

    .line 6633
    .restart local v0    # "userIds":[I
    .restart local v8    # "userId":I
    .restart local v10    # "userInfo":Landroid/content/pm/UserInfo;
    :cond_45
    invoke-static {v8}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v11

    .line 6634
    .local v11, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    iget v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-ne v8, v12, :cond_f5

    .line 6635
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v12

    if-eqz v12, :cond_6f

    .line 6636
    iget-object v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v12, :cond_78

    iget-object v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v12, v12, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v12, :cond_78

    iget-object v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v12, v12, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v12, v12, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v12, :cond_78

    .line 6639
    iget-object v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v12, v12, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v12, v12, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v12, v6}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    goto :goto_78

    .line 6645
    :cond_6f
    iget-object v12, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v12, v12, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/16 v14, 0xf

    invoke-direct {v1, v12, v6, v14}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 6648
    :cond_78
    :goto_78
    invoke-virtual {v1, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v12

    .line 6649
    .local v12, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v12}, Lcom/android/server/inputmethod/InputMethodBindingController;->unbindCurrentMethod()V

    .line 6652
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v14

    .line 6653
    .local v14, "toDisable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    iget-object v15, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 6654
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v13

    .line 6653
    invoke-static {v15, v13}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getDefaultEnabledImes(Landroid/content/Context;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v13

    .line 6655
    .local v13, "defaultEnabled":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-virtual {v14, v13}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 6656
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_94
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_ae

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/view/inputmethod/InputMethodInfo;

    .line 6657
    .local v16, "info":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual/range {v16 .. v16}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v0

    const/4 v0, 0x0

    .end local v0    # "userIds":[I
    .local v17, "userIds":[I
    invoke-direct {v1, v6, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    .line 6658
    move-object/from16 v0, v17

    const/4 v6, 0x0

    .end local v16    # "info":Landroid/view/inputmethod/InputMethodInfo;
    goto :goto_94

    .line 6659
    .end local v17    # "userIds":[I
    .restart local v0    # "userIds":[I
    :cond_ae
    move-object/from16 v17, v0

    .end local v0    # "userIds":[I
    .restart local v17    # "userIds":[I
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_cd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/inputmethod/InputMethodInfo;

    .line 6660
    .local v6, "info":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v15

    move-object/from16 v18, v0

    const/4 v0, 0x1

    invoke-direct {v1, v15, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    .line 6661
    move-object/from16 v0, v18

    .end local v6    # "info":Landroid/view/inputmethod/InputMethodInfo;
    goto :goto_b4

    .line 6663
    :cond_cd
    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->chooseNewDefaultIMELocked()Z

    move-result v0

    if-nez v0, :cond_d7

    .line 6664
    const/4 v0, 0x0

    invoke-direct {v1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetSelectedInputMethodAndSubtypeLocked(Ljava/lang/String;)V

    .line 6666
    :cond_d7
    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateInputMethodsFromSettingsLocked(Z)V

    .line 6667
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 6668
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v6

    invoke-static {v0, v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 6669
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v6

    .line 6667
    invoke-static {v0, v6}, Lcom/android/server/inputmethod/InputMethodUtils;->setNonSelectedSystemImesDisabledUntilUsed(Landroid/content/pm/PackageManager;Ljava/util/List;)V

    .line 6670
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v0

    .line 6671
    .local v0, "nextIme":Ljava/lang/String;
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v6

    .line 6672
    .end local v12    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v13    # "defaultEnabled":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v14    # "toDisable":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    .local v6, "nextEnabledImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    goto :goto_138

    .line 6673
    .end local v6    # "nextEnabledImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v17    # "userIds":[I
    .local v0, "userIds":[I
    :cond_f5
    move-object/from16 v17, v0

    .end local v0    # "userIds":[I
    .restart local v17    # "userIds":[I
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 6674
    invoke-virtual {v11}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v6

    .line 6673
    invoke-static {v0, v6}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getDefaultEnabledImes(Landroid/content/Context;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    move-object v6, v0

    .line 6675
    .restart local v6    # "nextEnabledImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-static {v6}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getMostApplicableDefaultIME(Ljava/util/List;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v0

    .line 6676
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v0

    .line 6679
    .local v0, "nextIme":Ljava/lang/String;
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v12

    new-array v12, v12, [Ljava/lang/String;

    .line 6680
    .local v12, "nextEnabledImeIds":[Ljava/lang/String;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_111
    array-length v14, v12

    if-ge v13, v14, :cond_123

    .line 6681
    invoke-interface {v6, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/inputmethod/InputMethodInfo;

    invoke-virtual {v14}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v14

    aput-object v14, v12, v13

    .line 6680
    add-int/lit8 v13, v13, 0x1

    goto :goto_111

    :cond_123
    nop

    .line 6683
    .end local v13    # "i":I
    const-string v13, ""

    invoke-static {v13, v12}, Lcom/android/server/inputmethod/InputMethodUtils;->concatEnabledImeIds(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Lcom/android/server/inputmethod/InputMethodSettings;->putEnabledInputMethodsStr(Ljava/lang/String;)V

    .line 6687
    invoke-virtual {v11, v0}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedInputMethod(Ljava/lang/String;)V

    .line 6688
    const/4 v13, 0x0

    invoke-virtual {v11, v13}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedDefaultDeviceInputMethod(Ljava/lang/String;)V

    .line 6689
    const/4 v13, -0x1

    invoke-virtual {v11, v13}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedSubtype(I)V

    .line 6691
    .end local v12    # "nextEnabledImeIds":[Ljava/lang/String;
    :goto_138
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Reset current and enabled IMEs for user #"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6692
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "  Selected: "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v4, v12}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6693
    new-instance v12, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v12, v4}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda12;-><init>(Ljava/io/PrintWriter;)V

    invoke-interface {v6, v12}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V
    :try_end_168
    .catchall {:try_start_21 .. :try_end_168} :catchall_41

    .line 6622
    .end local v0    # "nextIme":Ljava/lang/String;
    .end local v6    # "nextEnabledImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v8    # "userId":I
    .end local v10    # "userInfo":Landroid/content/pm/UserInfo;
    .end local v11    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :goto_168
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v17

    const/4 v6, 0x0

    goto/16 :goto_1b

    .line 6619
    .end local v17    # "userIds":[I
    :catchall_16f
    move-exception v0

    move-object/from16 v9, p1

    goto/16 :goto_42

    .line 6622
    .local v0, "userIds":[I
    :cond_174
    move-object/from16 v9, p1

    move-object/from16 v17, v0

    .line 6695
    .end local v0    # "userIds":[I
    if-eqz v4, :cond_180

    :try_start_17a
    invoke-virtual {v4}, Ljava/io/PrintWriter;->close()V

    goto :goto_180

    .line 6696
    .end local v4    # "out":Ljava/io/PrintWriter;
    :catchall_17e
    move-exception v0

    goto :goto_193

    :cond_180
    :goto_180
    monitor-exit v3
    :try_end_181
    .catchall {:try_start_17a .. :try_end_181} :catchall_17e

    .line 6697
    const/4 v0, 0x0

    return v0

    .line 6619
    .restart local v4    # "out":Ljava/io/PrintWriter;
    :goto_183
    if-eqz v4, :cond_18e

    :try_start_185
    invoke-virtual {v4}, Ljava/io/PrintWriter;->close()V
    :try_end_188
    .catchall {:try_start_185 .. :try_end_188} :catchall_189

    goto :goto_18e

    :catchall_189
    move-exception v0

    move-object v6, v0

    :try_start_18b
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_18e
    :goto_18e
    nop

    .end local v2    # "userIdToBeResolved":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "shellCommand":Landroid/os/ShellCommand;
    throw v5

    .line 6696
    .end local v4    # "out":Ljava/io/PrintWriter;
    .restart local v2    # "userIdToBeResolved":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "shellCommand":Landroid/os/ShellCommand;
    :catchall_190
    move-exception v0

    move-object/from16 v9, p1

    :goto_193
    monitor-exit v3
    :try_end_194
    .catchall {:try_start_18b .. :try_end_194} :catchall_17e

    throw v0
.end method

.method private handleShellCommandSetInputMethod(Landroid/os/ShellCommand;)I
    .registers 18
    .param p1, "shellCommand"    # Landroid/os/ShellCommand;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 6573
    move-object/from16 v1, p0

    invoke-static/range {p1 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleOptionsForCommandsThatOnlyHaveUserOption(Landroid/os/ShellCommand;)I

    move-result v2

    .line 6574
    .local v2, "userIdToBeResolved":I
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v3

    .line 6575
    .local v3, "imeId":Ljava/lang/String;
    const/4 v4, 0x0

    .line 6576
    .local v4, "hasFailed":Z
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v5

    .line 6577
    .local v5, "out":Ljava/io/PrintWriter;
    :try_start_f
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_f .. :try_end_13} :catchall_b2

    move-object v6, v0

    .line 6578
    .local v6, "error":Ljava/io/PrintWriter;
    :try_start_14
    const-class v7, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v7
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_a2

    .line 6579
    :try_start_17
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 6580
    invoke-virtual/range {p1 .. p1}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v8

    .line 6579
    invoke-static {v2, v0, v8}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v0

    .line 6581
    .local v0, "userIds":[I
    array-length v8, v0

    const/4 v10, 0x0

    :goto_23
    if-ge v10, v8, :cond_86

    aget v11, v0, v10
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_82

    .line 6582
    .local v11, "userId":I
    move-object/from16 v12, p1

    :try_start_29
    invoke-direct {v1, v11, v12}, Lcom/android/server/inputmethod/InputMethodManagerService;->userHasDebugPriv(ILandroid/os/ShellCommand;)Z

    move-result v13

    if-nez v13, :cond_30

    .line 6583
    goto :goto_7f

    .line 6585
    :cond_30
    invoke-direct {v1, v3, v11}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchToInputMethodLocked(Ljava/lang/String;I)Z

    move-result v13

    xor-int/lit8 v13, v13, 0x1

    .line 6587
    .local v13, "failedToSelectUnknownIme":Z
    if-eqz v13, :cond_6e

    .line 6588
    const-string v14, "Unknown input method "

    invoke-virtual {v6, v14}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6589
    invoke-virtual {v6, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6590
    const-string v14, " cannot be selected for user #"

    invoke-virtual {v6, v14}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6591
    invoke-virtual {v6, v11}, Ljava/io/PrintWriter;->println(I)V

    .line 6593
    const-string v14, "InputMethodManagerService"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\"ime set "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\" for user #"

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " failed due to its unrecognized IME ID."

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v14, v9}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7e

    .line 6603
    .end local v0    # "userIds":[I
    .end local v11    # "userId":I
    .end local v13    # "failedToSelectUnknownIme":Z
    :catchall_6c
    move-exception v0

    goto :goto_9d

    .line 6596
    .restart local v0    # "userIds":[I
    .restart local v11    # "userId":I
    .restart local v13    # "failedToSelectUnknownIme":Z
    :cond_6e
    const-string v9, "Input method "

    invoke-virtual {v5, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6597
    invoke-virtual {v5, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6598
    const-string v9, " selected for user #"

    invoke-virtual {v5, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 6599
    invoke-virtual {v5, v11}, Ljava/io/PrintWriter;->println(I)V

    .line 6601
    :goto_7e
    or-int/2addr v4, v13

    .line 6581
    .end local v11    # "userId":I
    .end local v13    # "failedToSelectUnknownIme":Z
    :goto_7f
    add-int/lit8 v10, v10, 0x1

    goto :goto_23

    .line 6603
    .end local v0    # "userIds":[I
    :catchall_82
    move-exception v0

    move-object/from16 v12, p1

    goto :goto_9d

    .line 6581
    .restart local v0    # "userIds":[I
    :cond_86
    move-object/from16 v12, p1

    .line 6603
    .end local v0    # "userIds":[I
    monitor-exit v7
    :try_end_89
    .catchall {:try_start_29 .. :try_end_89} :catchall_6c

    .line 6604
    if-eqz v6, :cond_92

    :try_start_8b
    invoke-virtual {v6}, Ljava/io/PrintWriter;->close()V
    :try_end_8e
    .catchall {:try_start_8b .. :try_end_8e} :catchall_8f

    goto :goto_92

    .line 6576
    .end local v6    # "error":Ljava/io/PrintWriter;
    :catchall_8f
    move-exception v0

    :goto_90
    move-object v6, v0

    goto :goto_b6

    .line 6604
    :cond_92
    :goto_92
    if-eqz v5, :cond_97

    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V

    .line 6605
    .end local v5    # "out":Ljava/io/PrintWriter;
    :cond_97
    if-eqz v4, :cond_9b

    const/4 v9, -0x1

    goto :goto_9c

    :cond_9b
    const/4 v9, 0x0

    :goto_9c
    return v9

    .line 6603
    .restart local v5    # "out":Ljava/io/PrintWriter;
    .restart local v6    # "error":Ljava/io/PrintWriter;
    :goto_9d
    :try_start_9d
    monitor-exit v7
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_6c

    .end local v2    # "userIdToBeResolved":I
    .end local v3    # "imeId":Ljava/lang/String;
    .end local v4    # "hasFailed":Z
    .end local v5    # "out":Ljava/io/PrintWriter;
    .end local v6    # "error":Ljava/io/PrintWriter;
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "shellCommand":Landroid/os/ShellCommand;
    :try_start_9e
    throw v0
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_9f

    .line 6576
    .restart local v2    # "userIdToBeResolved":I
    .restart local v3    # "imeId":Ljava/lang/String;
    .restart local v4    # "hasFailed":Z
    .restart local v5    # "out":Ljava/io/PrintWriter;
    .restart local v6    # "error":Ljava/io/PrintWriter;
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "shellCommand":Landroid/os/ShellCommand;
    :catchall_9f
    move-exception v0

    :goto_a0
    move-object v7, v0

    goto :goto_a6

    :catchall_a2
    move-exception v0

    move-object/from16 v12, p1

    goto :goto_a0

    :goto_a6
    if-eqz v6, :cond_b1

    :try_start_a8
    invoke-virtual {v6}, Ljava/io/PrintWriter;->close()V
    :try_end_ab
    .catchall {:try_start_a8 .. :try_end_ab} :catchall_ac

    goto :goto_b1

    :catchall_ac
    move-exception v0

    move-object v8, v0

    :try_start_ae
    invoke-virtual {v7, v8}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "userIdToBeResolved":I
    .end local v3    # "imeId":Ljava/lang/String;
    .end local v4    # "hasFailed":Z
    .end local v5    # "out":Ljava/io/PrintWriter;
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "shellCommand":Landroid/os/ShellCommand;
    :cond_b1
    :goto_b1
    throw v7
    :try_end_b2
    .catchall {:try_start_ae .. :try_end_b2} :catchall_8f

    .end local v6    # "error":Ljava/io/PrintWriter;
    .restart local v2    # "userIdToBeResolved":I
    .restart local v3    # "imeId":Ljava/lang/String;
    .restart local v4    # "hasFailed":Z
    .restart local v5    # "out":Ljava/io/PrintWriter;
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "shellCommand":Landroid/os/ShellCommand;
    :catchall_b2
    move-exception v0

    move-object/from16 v12, p1

    goto :goto_90

    :goto_b6
    if-eqz v5, :cond_c1

    :try_start_b8
    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V
    :try_end_bb
    .catchall {:try_start_b8 .. :try_end_bb} :catchall_bc

    goto :goto_c1

    :catchall_bc
    move-exception v0

    move-object v7, v0

    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_c1
    :goto_c1
    throw v6
.end method

.method private handleShellCommandTraceInputMethod(Landroid/os/ShellCommand;)I
    .registers 8
    .param p1, "shellCommand"    # Landroid/os/ShellCommand;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 6709
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    .line 6710
    .local v0, "cmd":Ljava/lang/String;
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v1

    .line 6711
    .local v1, "pw":Ljava/io/PrintWriter;
    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    const/4 v4, 0x0

    sparse-switch v2, :sswitch_data_aa

    :cond_11
    goto :goto_36

    :sswitch_12
    const-string/jumbo v2, "start"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    move v2, v4

    goto :goto_37

    .line 6710
    :catchall_1d
    move-exception v2

    goto/16 :goto_9f

    .line 6711
    :sswitch_20
    const-string/jumbo v2, "stop"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, 0x1

    goto :goto_37

    :sswitch_2b
    const-string/jumbo v2, "save-for-bugreport"

    invoke-virtual {v0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    const/4 v2, 0x2

    goto :goto_37

    :goto_36
    move v2, v3

    :goto_37
    packed-switch v2, :pswitch_data_b8

    .line 6723
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unknown command: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6724
    const-string v2, "Input method trace options:"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6725
    const-string v2, "  start: Start tracing"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6726
    const-string v2, "  stop: Stop tracing"

    invoke-virtual {v1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_5d
    .catchall {:try_start_8 .. :try_end_5d} :catchall_1d

    .line 6728
    nop

    .line 6730
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 6728
    return v3

    .line 6719
    :pswitch_62
    :try_start_62
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/internal/inputmethod/ImeTracing;->saveForBugreport(Ljava/io/PrintWriter;)V
    :try_end_69
    .catchall {:try_start_62 .. :try_end_69} :catchall_1d

    .line 6721
    nop

    .line 6730
    if-eqz v1, :cond_6f

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 6721
    :cond_6f
    return v4

    .line 6716
    :pswitch_70
    :try_start_70
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/internal/inputmethod/ImeTracing;->stopTrace(Ljava/io/PrintWriter;)V

    .line 6717
    goto :goto_80

    .line 6713
    :pswitch_78
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/internal/inputmethod/ImeTracing;->startTrace(Ljava/io/PrintWriter;)V
    :try_end_7f
    .catchall {:try_start_70 .. :try_end_7f} :catchall_1d

    .line 6714
    nop

    .line 6730
    :goto_80
    if-eqz v1, :cond_85

    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V

    .line 6731
    .end local v1    # "pw":Ljava/io/PrintWriter;
    :cond_85
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/inputmethod/ImeTracing;->isEnabled()Z

    move-result v2

    .line 6732
    .local v2, "isImeTraceEnabled":Z
    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 6734
    :try_start_90
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    new-instance v5, Lcom/android/server/inputmethod/InputMethodManagerService$6;

    invoke-direct {v5, p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService$6;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Z)V

    invoke-virtual {v1, v5}, Lcom/android/server/inputmethod/ClientController;->forAllClients(Ljava/util/function/Consumer;)V

    .line 6742
    monitor-exit v3

    .line 6743
    return v4

    .line 6742
    :catchall_9c
    move-exception v1

    monitor-exit v3
    :try_end_9e
    .catchall {:try_start_90 .. :try_end_9e} :catchall_9c

    throw v1

    .line 6710
    .end local v2    # "isImeTraceEnabled":Z
    .restart local v1    # "pw":Ljava/io/PrintWriter;
    :goto_9f
    if-eqz v1, :cond_a9

    :try_start_a1
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_a4
    .catchall {:try_start_a1 .. :try_end_a4} :catchall_a5

    goto :goto_a9

    :catchall_a5
    move-exception v3

    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a9
    :goto_a9
    throw v2

    :sswitch_data_aa
    .sparse-switch
        -0x174ab7ac -> :sswitch_2b
        0x360802 -> :sswitch_20
        0x68ac462 -> :sswitch_12
    .end sparse-switch

    :pswitch_data_b8
    .packed-switch 0x0
        :pswitch_78
        :pswitch_70
        :pswitch_62
    .end packed-switch
.end method

.method private hasSupportedStylusLocked()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4463
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private hideCurrentInputLocked(Landroid/os/IBinder;II)Z
    .registers 11
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "flags"    # I
    .param p3, "reason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3640
    const/4 v0, 0x0

    invoke-direct {p0, v0, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->createStatsTokenForFocusedClient(ZI)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v0

    .line 3641
    .local v0, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    move v4, p2

    move v6, p3

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)Z

    move-result v1

    return v1
.end method

.method private hideMySoftInput(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V
    .registers 19
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "reason"    # I

    .line 4763
    move-object v7, p0

    move-object/from16 v8, p2

    const-wide/16 v9, 0x20

    :try_start_5
    const-string v0, "IMMS.hideMySoftInput"

    invoke-static {v9, v10, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 4764
    const-class v11, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v11
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_79

    .line 4765
    :try_start_d
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v0

    const/16 v1, 0x2f

    if-nez v0, :cond_23

    .line 4766
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v8, v1}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4768
    monitor-exit v11
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_21

    .line 4791
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 4768
    return-void

    .line 4789
    :catchall_21
    move-exception v0

    goto :goto_77

    .line 4770
    :cond_23
    :try_start_23
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v8, v1}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4772
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_2e
    .catchall {:try_start_23 .. :try_end_2e} :catchall_21

    move-wide v12, v0

    .line 4774
    .local v12, "ident":J
    :try_start_2f
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 4775
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    .line 4777
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v0, :cond_68

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_68

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v0, :cond_68

    .line 4780
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    goto :goto_68

    .line 4787
    :catchall_59
    move-exception v0

    goto :goto_72

    .line 4783
    :cond_5b
    iget-object v2, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mLastImeTargetWindow:Landroid/os/IBinder;

    const/4 v5, 0x0

    move-object v1, p0

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v6, p4

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)Z
    :try_end_68
    .catchall {:try_start_2f .. :try_end_68} :catchall_59

    .line 4787
    :cond_68
    :goto_68
    :try_start_68
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4788
    nop

    .line 4789
    .end local v12    # "ident":J
    monitor-exit v11
    :try_end_6d
    .catchall {:try_start_68 .. :try_end_6d} :catchall_21

    .line 4791
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 4792
    nop

    .line 4793
    return-void

    .line 4787
    .restart local v12    # "ident":J
    :goto_72
    :try_start_72
    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4788
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local p3    # "flags":I
    .end local p4    # "reason":I
    throw v0

    .line 4789
    .end local v12    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p3    # "flags":I
    .restart local p4    # "reason":I
    :goto_77
    monitor-exit v11
    :try_end_78
    .catchall {:try_start_72 .. :try_end_78} :catchall_21

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local p3    # "flags":I
    .end local p4    # "reason":I
    :try_start_78
    throw v0
    :try_end_79
    .catchall {:try_start_78 .. :try_end_79} :catchall_79

    .line 4791
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p3    # "flags":I
    .restart local p4    # "reason":I
    :catchall_79
    move-exception v0

    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 4792
    throw v0
.end method

.method private hideStatusBarIconLocked()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2694
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    if-eqz v0, :cond_c

    .line 2695
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSlotIme:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lcom/android/server/statusbar/StatusBarManagerInternal;->setIconVisibility(Ljava/lang/String;Z)V

    .line 2697
    :cond_c
    return-void
.end method

.method private static isFingerDevice(Landroid/view/InputDevice;)Z
    .registers 2
    .param p0, "inputDevice"    # Landroid/view/InputDevice;

    .line 4458
    const/16 v0, 0x1002

    invoke-virtual {p0, v0}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result v0

    return v0
.end method

.method private isImeClientFocused(Landroid/os/IBinder;Lcom/android/server/inputmethod/ClientState;)Z
    .registers 7
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "cs"    # Lcom/android/server/inputmethod/ClientState;

    .line 3686
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    iget v1, p2, Lcom/android/server/inputmethod/ClientState;->mUid:I

    iget v2, p2, Lcom/android/server/inputmethod/ClientState;->mPid:I

    iget v3, p2, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    invoke-virtual {v0, p1, v1, v2, v3}, Lcom/android/server/wm/WindowManagerInternal;->hasInputMethodClientFocus(Landroid/os/IBinder;III)I

    move-result v0

    .line 3688
    .local v0, "imeClientFocus":I
    if-nez v0, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    :goto_11
    return v1
.end method

.method private isShowRequestedForCurrentWindow()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2001
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getWindowStateOrNull(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;

    move-result-object v0

    .line 2003
    .local v0, "state":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;
    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;->isRequestedImeVisible()Z

    move-result v1

    if-eqz v1, :cond_14

    const/4 v1, 0x1

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    return v1
.end method

.method private static isStylusDevice(Landroid/view/InputDevice;)Z
    .registers 2
    .param p0, "inputDevice"    # Landroid/view/InputDevice;

    .line 4453
    const/16 v0, 0x4002

    invoke-virtual {p0, v0}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result v0

    nop

    if-nez v0, :cond_15

    .line 4454
    const v0, 0xc002

    invoke-virtual {p0, v0}, Landroid/view/InputDevice;->supportsSource(I)Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :cond_15
    :goto_15
    const/4 v0, 0x1

    .line 4453
    :goto_16
    return v0
.end method

.method private isStylusHandwritingEnabled(Landroid/content/Context;I)Z
    .registers 7
    .param p1, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I

    .line 1754
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, p2}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v0

    .line 1755
    .local v0, "profileParentUserId":I
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "stylus_handwriting_enabled"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v0}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    if-nez v1, :cond_16

    .line 1758
    const/4 v1, 0x0

    return v1

    .line 1760
    :cond_16
    return v3
.end method

.method private synthetic lambda$clearClientSessionsLocked$9(Lcom/android/server/inputmethod/ClientState;)V
    .registers 2
    .param p1, "c"    # Lcom/android/server/inputmethod/ClientState;

    .line 2636
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2637
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2638
    return-void
.end method

.method private static synthetic lambda$dumpAsStringNoCheck$16(Landroid/util/Printer;Lcom/android/server/inputmethod/ClientState;)V
    .registers 4
    .param p0, "p"    # Landroid/util/Printer;
    .param p1, "c"    # Lcom/android/server/inputmethod/ClientState;

    .line 6101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    client="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    fallbackInputConnection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mFallbackInputConnection:Lcom/android/internal/inputmethod/IRemoteInputConnection;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6105
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    sessionRequested="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequested:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    sessionRequestedForAccessibility="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequestedForAccessibility:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    curSession="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6110
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    selfReportedDisplayId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6111
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/server/inputmethod/ClientState;->mUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6112
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    pid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/server/inputmethod/ClientState;->mPid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6113
    return-void
.end method

.method private static synthetic lambda$dumpAsStringNoCheck$17(Landroid/util/Printer;Lcom/android/server/inputmethod/UserDataRepository$UserData;)V
    .registers 4
    .param p0, "p"    # Landroid/util/Printer;
    .param p1, "u"    # Lcom/android/server/inputmethod/UserDataRepository$UserData;

    .line 6133
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "    mUserId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/server/inputmethod/UserDataRepository$UserData;->mUserId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6134
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "      hasMainConnection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/inputmethod/UserDataRepository$UserData;->mBindingController:Lcom/android/server/inputmethod/InputMethodBindingController;

    .line 6135
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->hasMainConnection()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6134
    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6136
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "      isVisibleBound="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/inputmethod/UserDataRepository$UserData;->mBindingController:Lcom/android/server/inputmethod/InputMethodBindingController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->isVisibleBound()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/util/Printer;->println(Ljava/lang/String;)V

    .line 6137
    return-void
.end method

.method private synthetic lambda$getEnabledInputMethodListLocked$8(IILcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodInfo;)Z
    .registers 6
    .param p1, "callingUid"    # I
    .param p2, "userId"    # I
    .param p3, "settings"    # Lcom/android/server/inputmethod/InputMethodSettings;
    .param p4, "imi"    # Landroid/view/inputmethod/InputMethodInfo;

    .line 1790
    invoke-virtual {p4}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->canCallerAccessInputMethod(Ljava/lang/String;IILcom/android/server/inputmethod/InputMethodSettings;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private synthetic lambda$getInputMethodListLocked$7(IILcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodInfo;)Z
    .registers 6
    .param p1, "callingUid"    # I
    .param p2, "userId"    # I
    .param p3, "settings"    # Lcom/android/server/inputmethod/InputMethodSettings;
    .param p4, "imi"    # Landroid/view/inputmethod/InputMethodInfo;

    .line 1779
    invoke-virtual {p4}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->canCallerAccessInputMethod(Ljava/lang/String;IILcom/android/server/inputmethod/InputMethodSettings;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private synthetic lambda$getInputMethodWindowVisibleHeight$11(ILcom/android/internal/inputmethod/IInputMethodClient;)Ljava/lang/Integer;
    .registers 6
    .param p1, "callingUid"    # I
    .param p2, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 4342
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4343
    :try_start_3
    const-string v1, "getInputMethodWindowVisibleHeight"

    const/4 v2, 0x0

    invoke-direct {p0, p1, p2, v1, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z

    move-result v1

    if-nez v1, :cond_15

    .line 4345
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 4350
    :catchall_13
    move-exception v1

    goto :goto_25

    .line 4349
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v1

    .line 4350
    .local v1, "curTokenDisplayId":I
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_13

    .line 4351
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/WindowManagerInternal;->getInputMethodWindowVisibleHeight(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    .line 4350
    .end local v1    # "curTokenDisplayId":I
    :goto_25
    :try_start_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_25 .. :try_end_26} :catchall_13

    throw v1
.end method

.method private static synthetic lambda$handleMessage$15(Ljava/util/List;ILcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;)V
    .registers 3
    .param p0, "imes"    # Ljava/util/List;
    .param p1, "userId"    # I
    .param p2, "listener"    # Lcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;

    .line 5017
    invoke-interface {p2, p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;->onInputMethodListUpdated(Ljava/util/List;I)V

    return-void
.end method

.method private static synthetic lambda$handleShellCommandResetInputMethod$18(Ljava/io/PrintWriter;Landroid/view/inputmethod/InputMethodInfo;)V
    .registers 4
    .param p0, "out"    # Ljava/io/PrintWriter;
    .param p1, "ime"    # Landroid/view/inputmethod/InputMethodInfo;

    .line 6693
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "   Enabled: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private synthetic lambda$maybeInitImeNavbarConfigLocked$3(Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;)V
    .registers 4
    .param p1, "resource"    # Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    .line 1407
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1408
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    if-ne p1, v1, :cond_d

    .line 1409
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->sendOnNavButtonFlagsChangedLocked()V

    goto :goto_d

    .line 1411
    :catchall_b
    move-exception v1

    goto :goto_f

    :cond_d
    :goto_d
    monitor-exit v0

    .line 1412
    return-void

    .line 1411
    :goto_f
    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_b

    throw v1
.end method

.method private synthetic lambda$new$0(I)Lcom/android/server/inputmethod/InputMethodBindingController;
    .registers 3
    .param p1, "userId"    # I

    .line 1293
    new-instance v0, Lcom/android/server/inputmethod/InputMethodBindingController;

    invoke-direct {v0, p1, p0}, Lcom/android/server/inputmethod/InputMethodBindingController;-><init>(ILcom/android/server/inputmethod/InputMethodManagerService;)V

    return-object v0
.end method

.method private synthetic lambda$new$1(Lcom/android/server/inputmethod/ClientState;)V
    .registers 2
    .param p1, "c"    # Lcom/android/server/inputmethod/ClientState;

    .line 1315
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->onClientRemoved(Lcom/android/server/inputmethod/ClientState;)V

    return-void
.end method

.method private synthetic lambda$new$2()V
    .registers 1

    .line 1322
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->discardHandwritingDelegationText()V

    return-void
.end method

.method private synthetic lambda$registerImeRequestedChangedListener$6(Landroid/os/IBinder;Z)V
    .registers 4
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "imeVisible"    # Z

    .line 1580
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1581
    if-eqz p2, :cond_c

    .line 1582
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->showSoftInputInternal(Landroid/os/IBinder;)Z

    goto :goto_f

    .line 1584
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideSoftInputInternal(Landroid/os/IBinder;)Z

    .line 1587
    :cond_f
    :goto_f
    return-void
.end method

.method private synthetic lambda$reportPerceptibleAsync$10(Landroid/os/IBinder;Z)V
    .registers 6
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "perceptible"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3488
    const-string/jumbo v0, "windowToken must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3489
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3490
    :try_start_9
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p1}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 3491
    .local v1, "windowPerceptible":Ljava/lang/Boolean;
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    nop

    if-ne v2, p1, :cond_2d

    if-eqz v1, :cond_23

    .line 3492
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-ne v2, p2, :cond_23

    goto :goto_2d

    .line 3497
    .end local v1    # "windowPerceptible":Ljava/lang/Boolean;
    :catchall_21
    move-exception v1

    goto :goto_2f

    .line 3495
    .restart local v1    # "windowPerceptible":Ljava/lang/Boolean;
    :cond_23
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3496
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked()V

    .line 3497
    .end local v1    # "windowPerceptible":Ljava/lang/Boolean;
    monitor-exit v0

    .line 3498
    return-void

    .line 3493
    .restart local v1    # "windowPerceptible":Ljava/lang/Boolean;
    :cond_2d
    :goto_2d
    monitor-exit v0

    return-void

    .line 3497
    .end local v1    # "windowPerceptible":Ljava/lang/Boolean;
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_9 .. :try_end_30} :catchall_21

    throw v1
.end method

.method private static synthetic lambda$setInputMethodWithSubtypeIdLocked$14(Ljava/lang/String;Landroid/view/inputmethod/InputMethodInfo;)Z
    .registers 3
    .param p0, "id"    # Ljava/lang/String;
    .param p1, "info"    # Landroid/view/inputmethod/InputMethodInfo;

    .line 4724
    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$startImeTrace$12(Lcom/android/server/inputmethod/ClientState;)V
    .registers 3
    .param p0, "c"    # Lcom/android/server/inputmethod/ClientState;

    .line 4598
    iget-object v0, p0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeTraceEnabled(Z)V

    return-void
.end method

.method private static synthetic lambda$stopImeTrace$13(Lcom/android/server/inputmethod/ClientState;)V
    .registers 3
    .param p0, "c"    # Lcom/android/server/inputmethod/ClientState;

    .line 4608
    iget-object v0, p0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeTraceEnabled(Z)V

    return-void
.end method

.method private synthetic lambda$systemRunning$4(Z)V
    .registers 5
    .param p1, "available"    # Z

    .line 1517
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    .line 1518
    nop

    .line 1517
    const/16 v1, 0xfa0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 1518
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 1519
    return-void
.end method

.method private synthetic lambda$systemRunning$5(I)V
    .registers 4
    .param p1, "currentUserId"    # I

    .line 1527
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1528
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarResLazyInitFuture:Ljava/util/concurrent/Future;

    .line 1529
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-eq p1, v1, :cond_e

    .line 1533
    monitor-exit v0

    return-void

    .line 1536
    :catchall_c
    move-exception v1

    goto :goto_13

    .line 1535
    :cond_e
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->maybeInitImeNavbarConfigLocked(I)V

    .line 1536
    monitor-exit v0

    .line 1537
    return-void

    .line 1536
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_4 .. :try_end_14} :catchall_c

    throw v1
.end method

.method private maybeInitImeNavbarConfigLocked(I)V
    .registers 7
    .param p1, "targetUserId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1391
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, p1}, Lcom/android/server/pm/UserManagerInternal;->getProfileParentId(I)I

    move-result v0

    .line 1392
    .local v0, "profileParentUserId":I
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    nop

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    .line 1393
    invoke-virtual {v1}, Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;->getUserId()I

    move-result v1

    if-eq v1, v0, :cond_1b

    .line 1394
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;->close()V

    .line 1395
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    .line 1397
    :cond_1b
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    if-nez v1, :cond_45

    .line 1399
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getUserId()I

    move-result v1

    if-ne v1, v0, :cond_2a

    .line 1400
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .local v1, "userContext":Landroid/content/Context;
    goto :goto_35

    .line 1402
    .end local v1    # "userContext":Landroid/content/Context;
    :cond_2a
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v1

    .line 1405
    .restart local v1    # "userContext":Landroid/content/Context;
    :goto_35
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    const v4, 0x11101b1

    invoke-static {v1, v4, v2, v3}, Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;->create(Landroid/content/Context;ILandroid/os/Handler;Ljava/util/function/Consumer;)Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarRes:Lcom/android/server/inputmethod/OverlayableSystemBooleanResourceWrapper;

    .line 1414
    .end local v1    # "userContext":Landroid/content/Context;
    :cond_45
    return-void
.end method

.method private maybeReportToolType()V
    .registers 5
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3561
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputManagerInternal:Lcom/android/server/input/InputManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/input/InputManagerInternal;->getLastUsedInputDeviceId()I

    move-result v0

    .line 3562
    .local v0, "lastDeviceId":I
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-class v2, Landroid/hardware/input/InputManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/input/InputManager;

    .line 3563
    .local v1, "im":Landroid/hardware/input/InputManager;
    if-nez v1, :cond_13

    .line 3564
    return-void

    .line 3566
    :cond_13
    invoke-virtual {v1, v0}, Landroid/hardware/input/InputManager;->getInputDevice(I)Landroid/view/InputDevice;

    move-result-object v2

    .line 3567
    .local v2, "device":Landroid/view/InputDevice;
    if-nez v2, :cond_1a

    .line 3568
    return-void

    .line 3571
    :cond_1a
    invoke-static {v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->isStylusDevice(Landroid/view/InputDevice;)Z

    move-result v3

    if-eqz v3, :cond_22

    .line 3572
    const/4 v3, 0x2

    .local v3, "toolType":I
    goto :goto_2b

    .line 3573
    .end local v3    # "toolType":I
    :cond_22
    invoke-static {v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->isFingerDevice(Landroid/view/InputDevice;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 3574
    const/4 v3, 0x1

    .restart local v3    # "toolType":I
    goto :goto_2b

    .line 3577
    .end local v3    # "toolType":I
    :cond_2a
    const/4 v3, 0x0

    .line 3579
    .restart local v3    # "toolType":I
    :goto_2b
    invoke-direct {p0, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->onUpdateEditorToolType(I)V

    .line 3580
    return-void
.end method

.method private notifyInputMethodSubtypeChangedLocked(ILandroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)V
    .registers 7
    .param p1, "userId"    # I
    .param p2, "imi"    # Landroid/view/inputmethod/InputMethodInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "subtype"    # Landroid/view/inputmethod/InputMethodSubtype;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3072
    const/4 v0, 0x0

    if-eqz p3, :cond_b

    invoke-virtual {p3}, Landroid/view/inputmethod/InputMethodSubtype;->isSuitableForPhysicalKeyboardLayoutMapping()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 3073
    move-object v1, p3

    goto :goto_c

    :cond_b
    move-object v1, v0

    :goto_c
    nop

    .line 3074
    .local v1, "normalizedSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    if-eqz v1, :cond_14

    .line 3075
    invoke-static {p2, v1}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->of(Landroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;

    move-result-object v0

    goto :goto_15

    :cond_14
    nop

    .line 3076
    .local v0, "newSubtypeHandle":Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;
    :goto_15
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputManagerInternal:Lcom/android/server/input/InputManagerInternal;

    invoke-virtual {v2, p1, v0, v1}, Lcom/android/server/input/InputManagerInternal;->onInputMethodSubtypeChangedForKeyboardLayoutMapping(ILcom/android/internal/inputmethod/InputMethodSubtypeHandle;Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 3078
    return-void
.end method

.method private notifyUserAction(Landroid/os/IBinder;)V
    .registers 7
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4648
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4649
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenLocked()Landroid/os/IBinder;

    move-result-object v1

    if-eq v1, p1, :cond_d

    .line 4654
    monitor-exit v0

    return-void

    .line 4665
    :catchall_b
    move-exception v1

    goto :goto_32

    .line 4656
    :cond_d
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4657
    .local v1, "userId":I
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->getUserId()I

    move-result v2

    if-eq v1, v2, :cond_19

    .line 4658
    monitor-exit v0

    return-void

    .line 4660
    :cond_19
    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethod()Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v2

    .line 4661
    .local v2, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v2, :cond_30

    .line 4662
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    .line 4663
    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v4

    .line 4662
    invoke-virtual {v3, v2, v4}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->onUserActionLocked(Landroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 4665
    .end local v1    # "userId":I
    .end local v2    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_30
    monitor-exit v0

    .line 4666
    return-void

    .line 4665
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_b

    throw v1
.end method

.method private onClientRemoved(Lcom/android/server/inputmethod/ClientState;)V
    .registers 5
    .param p1, "client"    # Lcom/android/server/inputmethod/ClientState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1882
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 1883
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 1884
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-ne v0, p1, :cond_3b

    .line 1885
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/16 v1, 0x16

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 1887
    iget-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    if-eqz v0, :cond_2a

    .line 1888
    iput-boolean v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    .line 1889
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    .line 1890
    .local v0, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v0, :cond_2a

    .line 1893
    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodInvoker;->unbindInput()V

    .line 1894
    invoke-static {}, Lcom/android/server/AccessibilityManagerInternal;->get()Lcom/android/server/AccessibilityManagerInternal;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/AccessibilityManagerInternal;->unbindInput()V

    .line 1897
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :cond_2a
    iput-boolean v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToAccessibility:Z

    .line 1898
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    .line 1899
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-ne v0, p1, :cond_3b

    .line 1900
    invoke-static {}, Lcom/android/server/inputmethod/ImeBindingState;->newEmptyState()Lcom/android/server/inputmethod/ImeBindingState;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    .line 1903
    :cond_3b
    return-void
.end method

.method private onStylusHandwritingReady(II)V
    .registers 5
    .param p1, "requestId"    # I
    .param p2, "pid"    # I

    .line 5103
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x44c

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 5104
    return-void
.end method

.method private onUpdateEditorToolType(I)V
    .registers 4
    .param p1, "toolType"    # I

    .line 1347
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1348
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v1

    .line 1349
    .local v1, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v1, :cond_f

    .line 1350
    invoke-virtual {v1, p1}, Lcom/android/server/inputmethod/IInputMethodInvoker;->updateEditorToolType(I)V

    goto :goto_f

    .line 1352
    .end local v1    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :catchall_d
    move-exception v1

    goto :goto_11

    :cond_f
    :goto_f
    monitor-exit v0

    .line 1353
    return-void

    .line 1352
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_d

    throw v1
.end method

.method private prepareClientSwitchLocked(Lcom/android/server/inputmethod/ClientState;)V
    .registers 5
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2336
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->unbindCurrentClientLocked(I)V

    .line 2338
    iget-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    if-eqz v1, :cond_e

    .line 2339
    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setActive(ZZ)V

    .line 2341
    :cond_e
    return-void
.end method

.method private publishLocalService()V
    .registers 3

    .line 5675
    new-instance v0, Lcom/android/server/inputmethod/InputMethodManagerService$LocalServiceImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService$LocalServiceImpl;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$LocalServiceImpl-IA;)V

    const-class v1, Lcom/android/server/inputmethod/InputMethodManagerInternal;

    invoke-static {v1, v0}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 5676
    return-void
.end method

.method private queryDefaultInputMethodForUserIdLocked(I)Landroid/view/inputmethod/InputMethodInfo;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5580
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 5581
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v1

    return-object v1
.end method

.method static queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "userId"    # I
    .param p2, "additionalSubtypeMap"    # Lcom/android/server/inputmethod/AdditionalSubtypeMap;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "directBootAwareness"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 5158
    invoke-virtual {p0}, Landroid/content/Context;->getUserId()I

    move-result v0

    if-ne v0, p1, :cond_8

    .line 5159
    move-object v0, p0

    goto :goto_11

    .line 5160
    :cond_8
    invoke-static {p1}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object v0

    :goto_11
    nop

    .line 5163
    .local v0, "userAwareContext":Landroid/content/Context;
    packed-switch p3, :pswitch_data_60

    .line 5172
    const/high16 v1, 0x10000000

    .line 5173
    .local v1, "directBootAwarenessFlags":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown directBootAwareness="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ". Falling back to DirectBootAwareness.AUTO"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "InputMethodManagerService"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    .line 5165
    .end local v1    # "directBootAwarenessFlags":I
    :pswitch_33
    const/high16 v1, 0xc0000

    .line 5167
    .restart local v1    # "directBootAwarenessFlags":I
    goto :goto_39

    .line 5169
    .end local v1    # "directBootAwarenessFlags":I
    :pswitch_36
    const/high16 v1, 0x10000000

    .line 5170
    .restart local v1    # "directBootAwarenessFlags":I
    nop

    .line 5177
    :goto_39
    const v2, 0x8080

    or-int/2addr v2, v1

    .line 5186
    .local v2, "flags":I
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.view.InputMethod"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    int-to-long v5, v2

    .line 5188
    invoke-static {v5, v6}, Landroid/content/pm/PackageManager$ResolveInfoFlags;->of(J)Landroid/content/pm/PackageManager$ResolveInfoFlags;

    move-result-object v5

    .line 5186
    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;Landroid/content/pm/PackageManager$ResolveInfoFlags;)Ljava/util/List;

    move-result-object v3

    .line 5192
    .local v3, "services":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    nop

    .line 5193
    invoke-static {p0, p1}, Lcom/android/server/inputmethod/InputMethodUtils;->getEnabledInputMethodIdsForFiltering(Landroid/content/Context;I)Ljava/util/List;

    move-result-object v4

    .line 5195
    .local v4, "enabledInputMethodList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-static {p2, v4, v0, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->filterInputMethodServices(Lcom/android/server/inputmethod/AdditionalSubtypeMap;Ljava/util/List;Landroid/content/Context;Ljava/util/List;)Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    .line 5197
    .local v5, "methodMap":Lcom/android/server/inputmethod/InputMethodMap;
    invoke-static {v5, p1}, Lcom/android/server/inputmethod/InputMethodSettings;->create(Lcom/android/server/inputmethod/InputMethodMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v6

    return-object v6

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_36
        :pswitch_33
    .end packed-switch
.end method

.method private registerDeviceListenerAndCheckStylusSupport()V
    .registers 5

    .line 4369
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/hardware/input/InputManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    .line 4370
    .local v0, "im":Landroid/hardware/input/InputManager;
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getStylusInputDeviceIds(Landroid/hardware/input/InputManager;)Landroid/util/IntArray;

    move-result-object v1

    .line 4371
    .local v1, "stylusIds":Landroid/util/IntArray;
    invoke-virtual {v1}, Landroid/util/IntArray;->size()I

    move-result v2

    if-lez v2, :cond_28

    .line 4372
    const-class v2, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v2

    .line 4373
    :try_start_17
    new-instance v3, Landroid/util/IntArray;

    invoke-direct {v3}, Landroid/util/IntArray;-><init>()V

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    .line 4374
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v3, v1}, Landroid/util/IntArray;->addAll(Landroid/util/IntArray;)V

    .line 4375
    monitor-exit v2

    goto :goto_28

    :catchall_25
    move-exception v3

    monitor-exit v2
    :try_end_27
    .catchall {:try_start_17 .. :try_end_27} :catchall_25

    throw v3

    .line 4377
    :cond_28
    :goto_28
    new-instance v2, Lcom/android/server/inputmethod/InputMethodManagerService$4;

    invoke-direct {v2, p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService$4;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/hardware/input/InputManager;)V

    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v3}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 4416
    return-void
.end method

.method private removeStylusDeviceIdLocked(I)V
    .registers 5
    .param p1, "deviceId"    # I

    .line 4437
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    if-nez v0, :cond_d

    :cond_c
    goto :goto_48

    .line 4441
    :cond_d
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0, p1}, Landroid/util/IntArray;->indexOf(I)I

    move-result v0

    move v1, v0

    .local v1, "index":I
    const/4 v2, -0x1

    if-eq v0, v2, :cond_37

    .line 4442
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0, v1}, Landroid/util/IntArray;->remove(I)V

    .line 4443
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Stylus deviceId: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " removed."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "InputMethodManagerService"

    invoke-static {v2, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4445
    :cond_37
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStylusIds:Landroid/util/IntArray;

    invoke-virtual {v0}, Landroid/util/IntArray;->size()I

    move-result v0

    if-nez v0, :cond_47

    .line 4447
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/HandwritingModeController;->reset()V

    .line 4448
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleRemoveStylusHandwritingWindow()V

    .line 4450
    :cond_47
    return-void

    .line 4438
    .end local v1    # "index":I
    :goto_48
    return-void
.end method

.method private removeVirtualStylusIdForTestSessionLocked()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4519
    sget-object v0, Lcom/android/server/inputmethod/InputMethodManagerService;->VIRTUAL_STYLUS_ID_FOR_TEST:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->removeStylusDeviceIdLocked(I)V

    .line 4520
    return-void
.end method

.method private reportFullscreenMode(Landroid/os/IBinder;Z)V
    .registers 5
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fullscreen"    # Z

    .line 5988
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 5989
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 5990
    monitor-exit v0

    return-void

    .line 5996
    :catchall_b
    move-exception v1

    goto :goto_22

    .line 5992
    :cond_d
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v1, :cond_20

    .line 5993
    iput-boolean p2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    .line 5994
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v1, p2}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->reportFullscreenMode(Z)V

    .line 5996
    :cond_20
    monitor-exit v0

    .line 5997
    return-void

    .line 5996
    :goto_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_b

    throw v1
.end method

.method private reportStartInput(Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 6
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "startInputToken"    # Landroid/os/IBinder;

    .line 2838
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 2839
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v1

    if-nez v1, :cond_d

    .line 2840
    monitor-exit v0

    return-void

    .line 2847
    :catchall_b
    move-exception v1

    goto :goto_20

    .line 2842
    :cond_d
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTargetWindowMap:Ljava/util/WeakHashMap;

    invoke-virtual {v1, p2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 2843
    .local v1, "targetWindow":Landroid/os/IBinder;
    if-eqz v1, :cond_1c

    .line 2844
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v2, p1, v1}, Lcom/android/server/wm/WindowManagerInternal;->updateInputMethodTargetWindow(Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 2846
    :cond_1c
    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mLastImeTargetWindow:Landroid/os/IBinder;

    .line 2847
    .end local v1    # "targetWindow":Landroid/os/IBinder;
    monitor-exit v0

    .line 2848
    return-void

    .line 2847
    :goto_20
    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_b

    throw v1
.end method

.method private resetDefaultImeLocked(Landroid/content/Context;)V
    .registers 8
    .param p1, "context"    # Landroid/content/Context;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1367
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v0

    .line 1368
    .local v0, "selectedMethodId":Ljava/lang/String;
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 1369
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    if-eqz v0, :cond_1b

    .line 1370
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/inputmethod/InputMethodInfo;->isSystem()Z

    move-result v2

    if-nez v2, :cond_1b

    .line 1371
    return-void

    .line 1373
    :cond_1b
    nop

    .line 1374
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v2

    .line 1373
    invoke-static {p1, v2}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getDefaultEnabledImes(Landroid/content/Context;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    .line 1375
    .local v2, "suitableImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_32

    .line 1376
    const-string v3, "InputMethodManagerService"

    const-string v4, "No default found"

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1377
    return-void

    .line 1379
    :cond_32
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/inputmethod/InputMethodInfo;

    .line 1383
    .local v4, "defIm":Landroid/view/inputmethod/InputMethodInfo;
    const/4 v5, -0x1

    invoke-direct {p0, v4, v5, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->setSelectedInputMethodAndSubtypeLocked(Landroid/view/inputmethod/InputMethodInfo;IZ)V

    .line 1384
    return-void
.end method

.method private resetSelectedInputMethodAndSubtypeLocked(Ljava/lang/String;)V
    .registers 11
    .param p1, "newDefaultIme"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5488
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 5489
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->setDisplayIdToShowIme(I)V

    .line 5490
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->setDeviceIdToShowIme(I)V

    .line 5492
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v2}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v2

    .line 5493
    .local v2, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedDefaultDeviceInputMethod(Ljava/lang/String;)V

    .line 5495
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v3

    invoke-virtual {v3, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v3

    .line 5496
    .local v3, "imi":Landroid/view/inputmethod/InputMethodInfo;
    const/4 v4, -0x1

    .line 5498
    .local v4, "lastSubtypeId":I
    if-eqz v3, :cond_51

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_51

    .line 5499
    invoke-virtual {v2, p1}, Lcom/android/server/inputmethod/InputMethodSettings;->getLastSubtypeForInputMethod(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 5500
    .local v5, "subtypeHashCode":Ljava/lang/String;
    if-eqz v5, :cond_51

    .line 5502
    nop

    .line 5503
    :try_start_30
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 5502
    invoke-static {v3, v6}, Lcom/android/server/inputmethod/SubtypeUtils;->getSubtypeIdFromHashCode(Landroid/view/inputmethod/InputMethodInfo;I)I

    move-result v6
    :try_end_38
    .catch Ljava/lang/NumberFormatException; {:try_start_30 .. :try_end_38} :catch_3a

    move v4, v6

    .line 5506
    goto :goto_51

    .line 5504
    :catch_3a
    move-exception v6

    .line 5505
    .local v6, "e":Ljava/lang/NumberFormatException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "HashCode for subtype looks broken: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "InputMethodManagerService"

    invoke-static {v8, v7, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 5509
    .end local v5    # "subtypeHashCode":Ljava/lang/String;
    .end local v6    # "e":Ljava/lang/NumberFormatException;
    :cond_51
    :goto_51
    invoke-direct {p0, v3, v4, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->setSelectedInputMethodAndSubtypeLocked(Landroid/view/inputmethod/InputMethodInfo;IZ)V

    .line 5510
    return-void
.end method

.method private resetStylusHandwriting(I)V
    .registers 7
    .param p1, "requestId"    # I

    .line 4694
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4695
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/HandwritingModeController;->getCurrentRequestId()Ljava/util/OptionalInt;

    move-result-object v1

    .line 4696
    .local v1, "curRequest":Ljava/util/OptionalInt;
    invoke-virtual {v1}, Ljava/util/OptionalInt;->isPresent()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {v1}, Ljava/util/OptionalInt;->getAsInt()I

    move-result v2

    if-eq v2, p1, :cond_2e

    :cond_15
    goto :goto_18

    .line 4702
    .end local v1    # "curRequest":Ljava/util/OptionalInt;
    :catchall_16
    move-exception v1

    goto :goto_36

    .line 4697
    .restart local v1    # "curRequest":Ljava/util/OptionalInt;
    :goto_18
    const-string v2, "InputMethodManagerService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IME requested to finish handwriting with a mismatched requestId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4700
    :cond_2e
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->removeVirtualStylusIdForTestSessionLocked()V

    .line 4701
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleResetStylusHandwriting()V

    .line 4702
    .end local v1    # "curRequest":Ljava/util/OptionalInt;
    monitor-exit v0

    .line 4703
    return-void

    .line 4702
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_16

    throw v1
.end method

.method private setImeWindowStatus(Landroid/os/IBinder;II)V
    .registers 7
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "vis"    # I
    .param p3, "backDisposition"    # I

    .line 2801
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerInternal;->getTopFocusedDisplayId()I

    move-result v0

    .line 2803
    .local v0, "topFocusedDisplayId":I
    const-class v1, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v1

    .line 2804
    :try_start_9
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v2

    if-nez v2, :cond_13

    .line 2805
    monitor-exit v1

    return-void

    .line 2818
    :catchall_11
    move-exception v2

    goto :goto_3a

    .line 2811
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v2

    .line 2812
    .local v2, "tokenDisplayId":I
    if-eq v2, v0, :cond_1d

    if-eqz v2, :cond_1d

    .line 2813
    monitor-exit v1

    return-void

    .line 2815
    :cond_1d
    iput p2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    .line 2816
    iput p3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    .line 2817
    invoke-direct {p0, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 2818
    .end local v2    # "tokenDisplayId":I
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_9 .. :try_end_25} :catchall_11

    .line 2821
    packed-switch p3, :pswitch_data_3c

    .line 2830
    and-int/lit8 v1, p2, 0x2

    if-eqz v1, :cond_2e

    const/4 v1, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v1, 0x0

    .local v1, "dismissImeOnBackKeyPressed":Z
    :goto_2f
    goto :goto_34

    .line 2823
    .end local v1    # "dismissImeOnBackKeyPressed":Z
    :pswitch_30
    const/4 v1, 0x1

    .line 2824
    .restart local v1    # "dismissImeOnBackKeyPressed":Z
    goto :goto_34

    .line 2826
    .end local v1    # "dismissImeOnBackKeyPressed":Z
    :pswitch_32
    const/4 v1, 0x0

    .line 2827
    .restart local v1    # "dismissImeOnBackKeyPressed":Z
    nop

    .line 2833
    :goto_34
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v2, v1}, Lcom/android/server/wm/WindowManagerInternal;->setDismissImeOnBackKeyPressed(Z)V

    .line 2834
    return-void

    .line 2818
    .end local v1    # "dismissImeOnBackKeyPressed":Z
    :goto_3a
    :try_start_3a
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_11

    throw v2

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_32
        :pswitch_30
    .end packed-switch
.end method

.method private setInputMethod(Landroid/os/IBinder;Ljava/lang/String;)V
    .registers 9
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "id"    # Ljava/lang/String;

    .line 4068
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4069
    .local v0, "callingUid":I
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 4070
    .local v1, "userId":I
    const-class v2, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v2

    .line 4071
    :try_start_b
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 4072
    monitor-exit v2

    return-void

    .line 4081
    :catchall_13
    move-exception v3

    goto :goto_3a

    .line 4074
    :cond_15
    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v3}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v3

    .line 4075
    .local v3, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v4

    .line 4076
    .local v4, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v4, :cond_35

    .line 4077
    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 4076
    invoke-direct {p0, v5, v0, v1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->canCallerAccessInputMethod(Ljava/lang/String;IILcom/android/server/inputmethod/InputMethodSettings;)Z

    move-result v5

    if-eqz v5, :cond_35

    .line 4080
    const/4 v5, -0x1

    invoke-direct {p0, p1, p2, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodWithSubtypeIdLocked(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 4081
    .end local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    monitor-exit v2

    .line 4082
    return-void

    .line 4078
    .restart local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_35
    invoke-static {p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getExceptionForUnknownImeId(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v5

    .end local v0    # "callingUid":I
    .end local v1    # "userId":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "id":Ljava/lang/String;
    throw v5

    .line 4081
    .end local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v0    # "callingUid":I
    .restart local v1    # "userId":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "id":Ljava/lang/String;
    :goto_3a
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_b .. :try_end_3b} :catchall_13

    throw v3
.end method

.method private setInputMethodAndSubtype(Landroid/os/IBinder;Ljava/lang/String;Landroid/view/inputmethod/InputMethodSubtype;)V
    .registers 10
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "subtype"    # Landroid/view/inputmethod/InputMethodSubtype;

    .line 4087
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4088
    .local v0, "callingUid":I
    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 4089
    .local v1, "userId":I
    const-class v2, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v2

    .line 4090
    :try_start_b
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v3

    if-nez v3, :cond_15

    .line 4091
    monitor-exit v2

    return-void

    .line 4105
    :catchall_13
    move-exception v3

    goto :goto_48

    .line 4093
    :cond_15
    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v3}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v3

    .line 4094
    .local v3, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v4

    .line 4095
    .local v4, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v4, :cond_43

    .line 4096
    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    .line 4095
    invoke-direct {p0, v5, v0, v1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->canCallerAccessInputMethod(Ljava/lang/String;IILcom/android/server/inputmethod/InputMethodSettings;)Z

    move-result v5

    if-eqz v5, :cond_43

    .line 4099
    if-eqz p3, :cond_3e

    .line 4100
    nop

    .line 4101
    invoke-virtual {p3}, Landroid/view/inputmethod/InputMethodSubtype;->hashCode()I

    move-result v5

    invoke-static {v4, v5}, Lcom/android/server/inputmethod/SubtypeUtils;->getSubtypeIdFromHashCode(Landroid/view/inputmethod/InputMethodInfo;I)I

    move-result v5

    .line 4100
    invoke-direct {p0, p1, p2, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodWithSubtypeIdLocked(Landroid/os/IBinder;Ljava/lang/String;I)V

    goto :goto_41

    .line 4103
    :cond_3e
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethod(Landroid/os/IBinder;Ljava/lang/String;)V

    .line 4105
    .end local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :goto_41
    monitor-exit v2

    .line 4106
    return-void

    .line 4097
    .restart local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_43
    invoke-static {p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getExceptionForUnknownImeId(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v5

    .end local v0    # "callingUid":I
    .end local v1    # "userId":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "id":Ljava/lang/String;
    .end local p3    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    throw v5

    .line 4105
    .end local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v0    # "callingUid":I
    .restart local v1    # "userId":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "id":Ljava/lang/String;
    .restart local p3    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_48
    monitor-exit v2
    :try_end_49
    .catchall {:try_start_b .. :try_end_49} :catchall_13

    throw v3
.end method

.method private setInputMethodEnabledLocked(Ljava/lang/String;Z)Z
    .registers 12
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5401
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5402
    .local v0, "userId":I
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 5403
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p2, :cond_21

    .line 5404
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsStr()Ljava/lang/String;

    move-result-object v4

    .line 5405
    .local v4, "enabledImeIdsStr":Ljava/lang/String;
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/android/server/inputmethod/InputMethodUtils;->concatEnabledImeIds(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 5407
    .local v5, "newEnabledImeIdsStr":Ljava/lang/String;
    invoke-static {v4, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_1d

    .line 5410
    return v3

    .line 5412
    :cond_1d
    invoke-virtual {v1, v5}, Lcom/android/server/inputmethod/InputMethodSettings;->putEnabledInputMethodsStr(Ljava/lang/String;)V

    .line 5414
    return v2

    .line 5416
    .end local v4    # "enabledImeIdsStr":Ljava/lang/String;
    .end local v5    # "newEnabledImeIdsStr":Ljava/lang/String;
    :cond_21
    nop

    .line 5417
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsAndSubtypeList()Ljava/util/List;

    move-result-object v4

    .line 5418
    .local v4, "enabledInputMethodsList":Ljava/util/List;, "Ljava/util/List<Landroid/util/Pair<Ljava/lang/String;Ljava/util/ArrayList<Ljava/lang/String;>;>;>;"
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 5419
    .local v5, "builder":Ljava/lang/StringBuilder;
    invoke-virtual {v1, v5, v4, p1}, Lcom/android/server/inputmethod/InputMethodSettings;->buildAndPutEnabledInputMethodsStrRemovingId(Ljava/lang/StringBuilder;Ljava/util/List;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_78

    .line 5421
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v2

    .line 5422
    .local v2, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDeviceIdToShowIme()I

    move-result v6

    if-nez v6, :cond_58

    .line 5424
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v6

    .line 5425
    .local v6, "selId":Ljava/lang/String;
    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_57

    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->chooseNewDefaultIMELocked()Z

    move-result v7

    if-nez v7, :cond_57

    .line 5426
    const-string v7, "InputMethodManagerService"

    const-string v8, "Can\'t find new IME, unsetting the current input method."

    invoke-static {v7, v8}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5427
    const-string v7, ""

    invoke-direct {p0, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetSelectedInputMethodAndSubtypeLocked(Ljava/lang/String;)V

    .line 5429
    .end local v6    # "selId":Ljava/lang/String;
    :cond_57
    goto :goto_77

    :cond_58
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedDefaultDeviceInputMethod()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_57

    .line 5432
    nop

    .line 5434
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v6

    .line 5433
    invoke-static {v6}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getMostApplicableDefaultIME(Ljava/util/List;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v6

    .line 5435
    .local v6, "newDefaultIme":Landroid/view/inputmethod/InputMethodInfo;
    nop

    .line 5436
    if-nez v6, :cond_70

    const/4 v7, 0x0

    goto :goto_74

    :cond_70
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v7

    .line 5435
    :goto_74
    invoke-virtual {v1, v7}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedDefaultDeviceInputMethod(Ljava/lang/String;)V

    .line 5439
    .end local v6    # "newDefaultIme":Landroid/view/inputmethod/InputMethodInfo;
    :goto_77
    return v3

    .line 5443
    .end local v2    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :cond_78
    return v2
.end method

.method private setInputMethodWithSubtypeIdLocked(Landroid/os/IBinder;Ljava/lang/String;I)V
    .registers 8
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "subtypeId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4707
    if-nez p1, :cond_15

    .line 4708
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_d

    goto :goto_76

    .line 4711
    :cond_d
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Using null token requires permission android.permission.WRITE_SECURE_SETTINGS"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 4715
    :cond_15
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenLocked()Landroid/os/IBinder;

    move-result-object v0

    if-eq v0, p1, :cond_3e

    .line 4716
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Ignoring setInputMethod of uid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " token: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "InputMethodManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4718
    return-void

    .line 4721
    :cond_3e
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 4722
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v1

    nop

    if-eqz v1, :cond_76

    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    .line 4723
    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodListWithFilter(Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object v1

    .line 4724
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5f

    goto :goto_76

    .line 4725
    :cond_5f
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Requested IME is not enabled: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 4729
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_76
    :goto_76
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 4731
    .local v0, "ident":J
    :try_start_7a
    invoke-virtual {p0, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;I)V
    :try_end_7d
    .catchall {:try_start_7a .. :try_end_7d} :catchall_82

    .line 4733
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4734
    nop

    .line 4735
    return-void

    .line 4733
    :catchall_82
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4734
    throw v2
.end method

.method private setSelectedInputMethodAndSubtypeLocked(Landroid/view/inputmethod/InputMethodInfo;IZ)V
    .registers 10
    .param p1, "imi"    # Landroid/view/inputmethod/InputMethodInfo;
    .param p2, "subtypeId"    # I
    .param p3, "setSubtypeOnly"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5451
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5452
    .local v0, "userId":I
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 5453
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v2

    .line 5454
    .local v2, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v3

    .line 5455
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v4

    .line 5454
    invoke-virtual {v1, v3, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->saveCurrentInputMethodAndSubtypeToHistory(Ljava/lang/String;Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 5460
    if-eqz p1, :cond_19

    if-gez p2, :cond_1a

    :cond_19
    goto :goto_30

    .line 5464
    :cond_1a
    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeCount()I

    move-result v3

    if-ge p2, v3, :cond_2a

    .line 5465
    invoke-virtual {p1, p2}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeAt(I)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v3

    .line 5466
    .local v3, "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodSubtype;->hashCode()I

    move-result v4

    .line 5467
    .local v4, "newSubtypeHashcode":I
    nop

    .line 5468
    .local v3, "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    goto :goto_32

    .line 5470
    .end local v3    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .end local v4    # "newSubtypeHashcode":I
    :cond_2a
    const/4 v4, -0x1

    .line 5473
    .restart local v4    # "newSubtypeHashcode":I
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurrentInputMethodSubtypeLocked()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v3

    .restart local v3    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    goto :goto_32

    .line 5461
    .end local v3    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .end local v4    # "newSubtypeHashcode":I
    :goto_30
    const/4 v4, -0x1

    .line 5462
    .restart local v4    # "newSubtypeHashcode":I
    const/4 v3, 0x0

    .line 5476
    .restart local v3    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_32
    invoke-virtual {v1, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedSubtype(I)V

    .line 5477
    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->setCurrentSubtype(Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 5478
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v5

    invoke-direct {p0, v5, p1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->notifyInputMethodSubtypeChangedLocked(ILandroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 5480
    if-nez p3, :cond_4d

    .line 5482
    if-eqz p1, :cond_48

    invoke-virtual {p1}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v5

    goto :goto_4a

    :cond_48
    const-string v5, ""

    :goto_4a
    invoke-virtual {v1, v5}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedInputMethod(Ljava/lang/String;)V

    .line 5484
    :cond_4d
    return-void
.end method

.method static shouldEnableExperimentalConcurrentMultiUserMode(Landroid/content/Context;)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 319
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.type.automotive"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 320
    invoke-static {}, Landroid/os/UserManager;->isVisibleBackgroundUsersEnabled()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 321
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x1110004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 322
    invoke-static {}, Landroid/view/inputmethod/Flags;->concurrentInputMethods()Z

    move-result v0

    if-eqz v0, :cond_27

    const/4 v0, 0x1

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    .line 319
    :goto_28
    return v0
.end method

.method private shouldOfferSwitchingToNextInputMethod(Landroid/os/IBinder;)Z
    .registers 9
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4216
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4217
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 4218
    monitor-exit v0

    return v2

    .line 4226
    :catchall_c
    move-exception v1

    goto :goto_27

    .line 4220
    :cond_e
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4221
    .local v1, "userId":I
    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v3

    .line 4222
    .local v3, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethod()Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v4

    .line 4223
    .local v4, "currentImi":Landroid/view/inputmethod/InputMethodInfo;
    iget-object v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    .line 4224
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v6

    .line 4223
    invoke-virtual {v5, v2, v4, v6}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->getNextInputMethodLocked(ZLandroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;

    move-result-object v5

    .line 4225
    .local v5, "nextSubtype":Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;
    if-eqz v5, :cond_25

    const/4 v2, 0x1

    :cond_25
    monitor-exit v0

    return v2

    .line 4226
    .end local v1    # "userId":I
    .end local v3    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v4    # "currentImi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v5    # "nextSubtype":Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_c

    throw v1
.end method

.method private shouldPreventImeStartupLocked(Ljava/lang/String;II)Z
    .registers 8
    .param p1, "selectedMethodId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "startInputFlags"    # I
    .param p3, "unverifiedTargetSdkVersion"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2312
    iget-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPreventImeStartupUnlessTextEditor:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    .line 2313
    return v1

    .line 2315
    :cond_6
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isShowRequestedForCurrentWindow()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 2316
    return v1

    .line 2318
    :cond_d
    invoke-static {p3, p2}, Lcom/android/server/inputmethod/InputMethodUtils;->isSoftInputModeStateVisibleAllowed(II)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 2319
    return v1

    .line 2321
    :cond_14
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 2322
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v0

    .line 2323
    .local v0, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-nez v0, :cond_25

    .line 2324
    return v1

    .line 2326
    :cond_25
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mNonPreemptibleInputMethods:[Ljava/lang/String;

    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/internal/util/ArrayUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 2327
    return v1

    .line 2329
    :cond_32
    const/4 v1, 0x1

    return v1
.end method

.method private shouldShowImeSwitcherLocked(II)Z
    .registers 22
    .param p1, "visibility"    # I
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2725
    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-boolean v2, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mShowOngoingImeSwitcherForPhones:Z

    const/4 v3, 0x0

    if-nez v2, :cond_a

    return v3

    .line 2728
    :cond_a
    iget-object v2, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodMenuController;->getSwitchingDialogLocked()Landroid/app/AlertDialog;

    move-result-object v2

    if-eqz v2, :cond_13

    return v3

    .line 2730
    :cond_13
    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v2

    .line 2731
    .local v2, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v4

    .line 2732
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v5

    .line 2731
    invoke-static {v4, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_26

    .line 2733
    return v3

    .line 2735
    :cond_26
    iget-object v4, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v4}, Lcom/android/server/wm/WindowManagerInternal;->isKeyguardShowingAndNotOccluded()Z

    move-result v4

    nop

    if-eqz v4, :cond_38

    iget-object v4, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    .line 2736
    invoke-virtual {v4, v1}, Lcom/android/server/wm/WindowManagerInternal;->isKeyguardSecure(I)Z

    move-result v4

    if-eqz v4, :cond_38

    .line 2737
    return v3

    .line 2739
    :cond_38
    and-int/lit8 v4, p1, 0x1

    if-eqz v4, :cond_40

    and-int/lit8 v4, p1, 0x4

    if-eqz v4, :cond_42

    :cond_40
    goto/16 :goto_dd

    .line 2743
    :cond_42
    iget-object v4, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v4}, Lcom/android/server/wm/WindowManagerInternal;->isHardKeyboardAvailable()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_4c

    .line 2748
    return v5

    .line 2749
    :cond_4c
    and-int/lit8 v4, p1, 0x2

    if-nez v4, :cond_51

    .line 2750
    return v3

    .line 2753
    :cond_51
    invoke-static/range {p2 .. p2}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v4

    .line 2754
    .local v4, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    new-instance v6, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v6}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v4, v6}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodListWithFilter(Ljava/util/function/Predicate;)Ljava/util/ArrayList;

    move-result-object v6

    .line 2756
    .local v6, "imes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 2757
    .local v7, "numImes":I
    const/4 v8, 0x2

    if-le v7, v8, :cond_66

    return v5

    .line 2758
    :cond_66
    if-ge v7, v5, :cond_69

    return v3

    .line 2759
    :cond_69
    const/4 v8, 0x0

    .line 2760
    .local v8, "nonAuxCount":I
    const/4 v9, 0x0

    .line 2761
    .local v9, "auxCount":I
    const/4 v10, 0x0

    .line 2762
    .local v10, "nonAuxSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    const/4 v11, 0x0

    .line 2763
    .local v11, "auxSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_6e
    if-ge v12, v7, :cond_a6

    .line 2764
    invoke-interface {v6, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/inputmethod/InputMethodInfo;

    .line 2765
    .local v13, "imi":Landroid/view/inputmethod/InputMethodInfo;
    nop

    .line 2766
    invoke-virtual {v4, v13, v5}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodSubtypeList(Landroid/view/inputmethod/InputMethodInfo;Z)Ljava/util/List;

    move-result-object v14

    .line 2767
    .local v14, "subtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    .line 2768
    .local v15, "subtypeCount":I
    if-nez v15, :cond_84

    .line 2769
    add-int/lit8 v8, v8, 0x1

    goto :goto_a2

    .line 2771
    :cond_84
    const/16 v16, 0x0

    move/from16 v3, v16

    .local v3, "j":I
    :goto_88
    if-ge v3, v15, :cond_a2

    .line 2772
    invoke-interface {v14, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/view/inputmethod/InputMethodSubtype;

    .line 2773
    .local v17, "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    invoke-virtual/range {v17 .. v17}, Landroid/view/inputmethod/InputMethodSubtype;->isAuxiliary()Z

    move-result v18

    if-nez v18, :cond_9b

    .line 2774
    add-int/lit8 v8, v8, 0x1

    .line 2775
    move-object/from16 v10, v17

    goto :goto_9f

    .line 2777
    :cond_9b
    add-int/lit8 v9, v9, 0x1

    .line 2778
    move-object/from16 v11, v17

    .line 2771
    .end local v17    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_9f
    add-int/lit8 v3, v3, 0x1

    goto :goto_88

    .line 2763
    .end local v3    # "j":I
    .end local v13    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v14    # "subtypes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local v15    # "subtypeCount":I
    :cond_a2
    :goto_a2
    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x0

    goto :goto_6e

    :cond_a6
    nop

    .line 2783
    .end local v12    # "i":I
    if-gt v8, v5, :cond_ab

    if-le v9, v5, :cond_ac

    :cond_ab
    goto :goto_dc

    .line 2785
    :cond_ac
    if-ne v8, v5, :cond_da

    if-ne v9, v5, :cond_da

    .line 2786
    if-eqz v10, :cond_d9

    if-eqz v11, :cond_d9

    .line 2787
    invoke-virtual {v10}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_ce

    .line 2788
    invoke-virtual {v11}, Landroid/view/inputmethod/InputMethodSubtype;->overridesImplicitlyEnabledSubtype()Z

    move-result v3

    if-nez v3, :cond_ce

    .line 2789
    invoke-virtual {v10}, Landroid/view/inputmethod/InputMethodSubtype;->overridesImplicitlyEnabledSubtype()Z

    move-result v3

    if-eqz v3, :cond_d9

    :cond_ce
    nop

    .line 2790
    const-string v3, "TrySuppressingImeSwitcher"

    invoke-virtual {v10, v3}, Landroid/view/inputmethod/InputMethodSubtype;->containsExtraValueKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d9

    .line 2791
    const/4 v3, 0x0

    return v3

    .line 2793
    :cond_d9
    return v5

    .line 2795
    :cond_da
    const/4 v3, 0x0

    return v3

    .line 2784
    :goto_dc
    return v5

    .line 2741
    .end local v4    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v6    # "imes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v7    # "numImes":I
    .end local v8    # "nonAuxCount":I
    .end local v9    # "auxCount":I
    .end local v10    # "nonAuxSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .end local v11    # "auxSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_dd
    return v3
.end method

.method private showCurrentInputLocked(Landroid/os/IBinder;II)Z
    .registers 12
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "flags"    # I
    .param p3, "reason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3504
    const/4 v0, 0x1

    invoke-direct {p0, v0, p3}, Lcom/android/server/inputmethod/InputMethodManagerService;->createStatsTokenForFocusedClient(ZI)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v0

    .line 3505
    .local v0, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, v0

    move v4, p2

    move v7, p3

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->showCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z

    move-result v1

    return v1
.end method

.method private showMySoftInput(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V
    .registers 20
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "reason"    # I

    .line 4799
    move-object v8, p0

    move-object/from16 v9, p2

    const-wide/16 v10, 0x20

    :try_start_5
    const-string v0, "IMMS.showMySoftInput"

    invoke-static {v10, v11, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 4800
    const-class v12, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v12
    :try_end_d
    .catchall {:try_start_5 .. :try_end_d} :catchall_7b

    .line 4801
    :try_start_d
    invoke-direct/range {p0 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v0

    const/16 v1, 0x2f

    if-nez v0, :cond_23

    .line 4802
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v9, v1}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4804
    monitor-exit v12
    :try_end_1d
    .catchall {:try_start_d .. :try_end_1d} :catchall_21

    .line 4827
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 4804
    return-void

    .line 4825
    :catchall_21
    move-exception v0

    goto :goto_79

    .line 4806
    :cond_23
    :try_start_23
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v9, v1}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 4808
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_2e
    .catchall {:try_start_23 .. :try_end_2e} :catchall_21

    move-wide v13, v0

    .line 4810
    .local v13, "ident":J
    :try_start_2f
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_5c

    .line 4811
    iget-object v0, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    .line 4813
    iget-object v0, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v0, :cond_6a

    iget-object v0, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_6a

    iget-object v0, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v0, :cond_6a

    .line 4816
    iget-object v0, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    goto :goto_6a

    .line 4823
    :catchall_5a
    move-exception v0

    goto :goto_74

    .line 4819
    :cond_5c
    iget-object v2, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mLastImeTargetWindow:Landroid/os/IBinder;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v3, p2

    move/from16 v4, p3

    move/from16 v7, p4

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->showCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z
    :try_end_6a
    .catchall {:try_start_2f .. :try_end_6a} :catchall_5a

    .line 4823
    :cond_6a
    :goto_6a
    :try_start_6a
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4824
    nop

    .line 4825
    .end local v13    # "ident":J
    monitor-exit v12
    :try_end_6f
    .catchall {:try_start_6a .. :try_end_6f} :catchall_21

    .line 4827
    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 4828
    nop

    .line 4829
    return-void

    .line 4823
    .restart local v13    # "ident":J
    :goto_74
    :try_start_74
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4824
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local p3    # "flags":I
    .end local p4    # "reason":I
    throw v0

    .line 4825
    .end local v13    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p3    # "flags":I
    .restart local p4    # "reason":I
    :goto_79
    monitor-exit v12
    :try_end_7a
    .catchall {:try_start_74 .. :try_end_7a} :catchall_21

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local p3    # "flags":I
    .end local p4    # "reason":I
    :try_start_7a
    throw v0
    :try_end_7b
    .catchall {:try_start_7a .. :try_end_7b} :catchall_7b

    .line 4827
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p3    # "flags":I
    .restart local p4    # "reason":I
    :catchall_7b
    move-exception v0

    invoke-static {v10, v11}, Landroid/os/Trace;->traceEnd(J)V

    .line 4828
    throw v0
.end method

.method private startInputOrWindowGainedFocusInternalLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/IBinder;IIILandroid/view/inputmethod/EditorInfo;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;ILcom/android/server/inputmethod/InputMethodBindingController;Landroid/window/ImeOnBackInvokedDispatcher;Lcom/android/server/inputmethod/ClientState;)Lcom/android/internal/inputmethod/InputBindResult;
    .registers 37
    .param p1, "startInputReason"    # I
    .param p2, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p3, "windowToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "startInputFlags"    # I
    .param p5, "softInputMode"    # I
    .param p6, "windowFlags"    # I
    .param p7, "editorInfo"    # Landroid/view/inputmethod/EditorInfo;
    .param p8, "inputContext"    # Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .param p9, "remoteAccessibilityInputConnection"    # Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p10, "unverifiedTargetSdkVersion"    # I
    .param p11, "bindingController"    # Lcom/android/server/inputmethod/InputMethodBindingController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p12, "imeDispatcher"    # Landroid/window/ImeOnBackInvokedDispatcher;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p13, "cs"    # Lcom/android/server/inputmethod/ClientState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3891
    move-object/from16 v10, p0

    move-object/from16 v11, p3

    move/from16 v12, p4

    move-object/from16 v13, p11

    iget-object v0, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/4 v1, 0x0

    const/4 v6, 0x1

    if-ne v0, v11, :cond_12

    move v0, v6

    goto :goto_13

    :cond_12
    move v0, v1

    :goto_13
    move v14, v0

    .line 3892
    .local v14, "sameWindowFocused":Z
    and-int/lit8 v0, v12, 0x2

    if-eqz v0, :cond_1a

    move v0, v6

    goto :goto_1b

    :cond_1a
    move v0, v1

    :goto_1b
    move/from16 v22, v0

    .line 3893
    .local v22, "isTextEditor":Z
    and-int/lit8 v0, v12, 0x8

    if-eqz v0, :cond_24

    move/from16 v20, v6

    goto :goto_26

    :cond_24
    move/from16 v20, v1

    .line 3895
    .local v20, "startInputByWinGainedFocus":Z
    :goto_26
    if-eqz p7, :cond_2f

    .line 3896
    invoke-virtual/range {p7 .. p7}, Landroid/view/inputmethod/EditorInfo;->getInitialToolType()I

    move-result v0

    move/from16 v21, v0

    goto :goto_31

    :cond_2f
    move/from16 v21, v1

    .line 3900
    .local v21, "toolType":I
    :goto_31
    new-instance v0, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;

    if-nez v14, :cond_38

    move/from16 v18, v6

    goto :goto_3a

    :cond_38
    move/from16 v18, v1

    :goto_3a
    move-object v15, v0

    move/from16 v16, p5

    move/from16 v17, p6

    move/from16 v19, v22

    invoke-direct/range {v15 .. v21}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;-><init>(IIZZZI)V

    .line 3903
    .local v15, "windowState":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;
    iget-object v0, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v0, v11, v15}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->setWindowState(Landroid/os/IBinder;Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;)V

    .line 3905
    if-eqz v14, :cond_76

    if-eqz v22, :cond_76

    .line 3912
    if-eqz p7, :cond_68

    .line 3913
    move-object/from16 v0, p0

    move-object/from16 v1, p13

    move-object/from16 v2, p8

    move-object/from16 v3, p9

    move-object/from16 v4, p7

    move/from16 v5, p4

    move/from16 v6, p1

    move/from16 v7, p10

    move-object/from16 v8, p12

    move-object/from16 v9, p11

    invoke-direct/range {v0 .. v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->startInputUncheckedLocked(Lcom/android/server/inputmethod/ClientState;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;Landroid/view/inputmethod/EditorInfo;IIILandroid/window/ImeOnBackInvokedDispatcher;Lcom/android/server/inputmethod/InputMethodBindingController;)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v0

    return-object v0

    .line 3918
    :cond_68
    new-instance v0, Lcom/android/internal/inputmethod/InputBindResult;

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/internal/inputmethod/InputBindResult;-><init>(ILcom/android/internal/inputmethod/IInputMethodSession;Landroid/util/SparseArray;Landroid/view/InputChannel;Ljava/lang/String;IZ)V

    return-object v0

    .line 3923
    :cond_76
    new-instance v7, Lcom/android/server/inputmethod/ImeBindingState;

    iget v1, v13, Lcom/android/server/inputmethod/InputMethodBindingController;->mUserId:I

    move-object v0, v7

    move-object/from16 v2, p3

    move/from16 v3, p5

    move-object/from16 v4, p13

    move-object/from16 v5, p7

    invoke-direct/range {v0 .. v5}, Lcom/android/server/inputmethod/ImeBindingState;-><init>(ILandroid/os/IBinder;ILcom/android/server/inputmethod/ClientState;Landroid/view/inputmethod/EditorInfo;)V

    iput-object v7, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    .line 3925
    iget-object v0, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v11, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3931
    const/16 v16, 0x0

    .line 3932
    .local v16, "didStart":Z
    const/16 v17, 0x0

    .line 3934
    .local v17, "res":Lcom/android/internal/inputmethod/InputBindResult;
    iget-object v0, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    .line 3935
    move/from16 v9, p10

    invoke-static {v9, v12}, Lcom/android/server/inputmethod/InputMethodUtils;->isSoftInputModeStateVisibleAllowed(II)Z

    move-result v1

    .line 3934
    invoke-virtual {v0, v15, v1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->computeState(Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;Z)Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;

    move-result-object v18

    .line 3936
    .local v18, "imeVisRes":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;
    if-eqz v18, :cond_104

    .line 3937
    const/4 v0, 0x0

    .line 3938
    .local v0, "isShow":Z
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getReason()I

    move-result v1

    sparse-switch v1, :sswitch_data_126

    goto :goto_cf

    .line 3943
    :sswitch_ac
    const/16 v19, 0x1

    .line 3945
    .end local v0    # "isShow":Z
    .local v19, "isShow":Z
    if-eqz p7, :cond_cd

    .line 3946
    move-object/from16 v0, p0

    move-object/from16 v1, p13

    move-object/from16 v2, p8

    move-object/from16 v3, p9

    move-object/from16 v4, p7

    move/from16 v5, p4

    move/from16 v6, p1

    move/from16 v7, p10

    move-object/from16 v8, p12

    move-object/from16 v9, p11

    invoke-direct/range {v0 .. v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->startInputUncheckedLocked(Lcom/android/server/inputmethod/ClientState;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;Landroid/view/inputmethod/EditorInfo;IIILandroid/window/ImeOnBackInvokedDispatcher;Lcom/android/server/inputmethod/InputMethodBindingController;)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v17

    .line 3950
    const/16 v16, 0x1

    move/from16 v0, v19

    goto :goto_cf

    .line 3945
    :cond_cd
    move/from16 v0, v19

    .line 3954
    .end local v19    # "isShow":Z
    .restart local v0    # "isShow":Z
    :goto_cf
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getReason()I

    move-result v1

    invoke-direct {v10, v0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->createStatsTokenForFocusedClient(ZI)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v1

    .line 3955
    .local v1, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    iget-object v2, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    iget-object v3, v10, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v3, v3, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    .line 3956
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getState()I

    move-result v5

    invoke-virtual/range {v18 .. v18}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getReason()I

    move-result v6

    iget v7, v13, Lcom/android/server/inputmethod/InputMethodBindingController;->mUserId:I

    .line 3955
    move-object v4, v1

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->applyImeVisibility(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;III)V

    .line 3957
    invoke-virtual/range {v18 .. v18}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getReason()I

    move-result v2

    const/16 v3, 0xc

    if-ne v2, v3, :cond_101

    .line 3963
    move-object/from16 v9, p13

    iget v2, v9, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v3

    if-eq v2, v3, :cond_106

    .line 3964
    invoke-virtual/range {p11 .. p11}, Lcom/android/server/inputmethod/InputMethodBindingController;->unbindCurrentMethod()V

    goto :goto_106

    .line 3957
    :cond_101
    move-object/from16 v9, p13

    goto :goto_106

    .line 3936
    .end local v0    # "isShow":Z
    .end local v1    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :cond_104
    move-object/from16 v9, p13

    .line 3968
    :cond_106
    :goto_106
    if-nez v16, :cond_125

    .line 3969
    if-eqz p7, :cond_123

    .line 3970
    move-object/from16 v0, p0

    move-object/from16 v1, p13

    move-object/from16 v2, p8

    move-object/from16 v3, p9

    move-object/from16 v4, p7

    move/from16 v5, p4

    move/from16 v6, p1

    move/from16 v7, p10

    move-object/from16 v8, p12

    move-object/from16 v9, p11

    invoke-direct/range {v0 .. v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->startInputUncheckedLocked(Lcom/android/server/inputmethod/ClientState;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;Landroid/view/inputmethod/EditorInfo;IIILandroid/window/ImeOnBackInvokedDispatcher;Lcom/android/server/inputmethod/InputMethodBindingController;)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v17

    goto :goto_125

    .line 3975
    :cond_123
    sget-object v17, Lcom/android/internal/inputmethod/InputBindResult;->NULL_EDITOR_INFO:Lcom/android/internal/inputmethod/InputBindResult;

    .line 3978
    :cond_125
    :goto_125
    return-object v17

    :sswitch_data_126
    .sparse-switch
        0x6 -> :sswitch_ac
        0x7 -> :sswitch_ac
        0x8 -> :sswitch_ac
        0x17 -> :sswitch_ac
    .end sparse-switch
.end method

.method private startInputUncheckedLocked(Lcom/android/server/inputmethod/ClientState;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;Landroid/view/inputmethod/EditorInfo;IIILandroid/window/ImeOnBackInvokedDispatcher;Lcom/android/server/inputmethod/InputMethodBindingController;)Lcom/android/internal/inputmethod/InputBindResult;
    .registers 30
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "inputConnection"    # Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .param p3, "remoteAccessibilityInputConnection"    # Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "editorInfo"    # Landroid/view/inputmethod/EditorInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "startInputFlags"    # I
    .param p6, "startInputReason"    # I
    .param p7, "unverifiedTargetSdkVersion"    # I
    .param p8, "imeDispatcher"    # Landroid/window/ImeOnBackInvokedDispatcher;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p9, "bindingController"    # Lcom/android/server/inputmethod/InputMethodBindingController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2133
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move-object/from16 v5, p9

    iget-object v6, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    iget-object v7, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v7, v7, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-virtual {v6, v7}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getWindowStateOrNull(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;

    move-result-object v6

    .line 2135
    .local v6, "winState":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;
    if-nez v6, :cond_1b

    .line 2136
    sget-object v7, Lcom/android/internal/inputmethod/InputBindResult;->NOT_IME_TARGET_WINDOW:Lcom/android/internal/inputmethod/InputBindResult;

    return-object v7

    .line 2138
    :cond_1b
    iget v7, v1, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    .line 2139
    .local v7, "csDisplayId":I
    iget-object v8, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    .line 2140
    invoke-virtual {v8, v6, v7}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->computeImeDisplayId(Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;I)I

    move-result v8

    .line 2139
    invoke-virtual {v5, v8}, Lcom/android/server/inputmethod/InputMethodBindingController;->setDisplayIdToShowIme(I)V

    .line 2144
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v8

    .line 2145
    .local v8, "selectedMethodId":Ljava/lang/String;
    iget v9, v5, Lcom/android/server/inputmethod/InputMethodBindingController;->mUserId:I

    invoke-direct {v0, v9, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->computeCurrentDeviceMethodIdLocked(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 2147
    .local v9, "deviceMethodId":Ljava/lang/String;
    const/4 v10, 0x1

    if-nez v9, :cond_3d

    .line 2148
    iget-object v11, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v11}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getImePolicy()Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityPolicy;

    move-result-object v11

    invoke-virtual {v11, v10}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityPolicy;->setImeHiddenByDisplayPolicy(Z)V

    goto :goto_4d

    .line 2149
    :cond_3d
    invoke-static {v9, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_4d

    .line 2150
    nop

    .line 2151
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDeviceIdToShowIme()I

    move-result v11

    .line 2150
    const/4 v12, -0x1

    invoke-virtual {v0, v9, v12, v11}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;II)V

    .line 2152
    move-object v8, v9

    .line 2155
    :cond_4d
    :goto_4d
    iget-object v11, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v11}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getImePolicy()Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityPolicy;

    move-result-object v11

    invoke-virtual {v11}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityPolicy;->isImeHiddenByDisplayPolicy()Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_66

    .line 2156
    iget-object v10, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v10, v10, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/16 v11, 0x1b

    invoke-direct {v0, v10, v12, v11}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 2158
    sget-object v10, Lcom/android/internal/inputmethod/InputBindResult;->NO_IME:Lcom/android/internal/inputmethod/InputBindResult;

    return-object v10

    .line 2162
    :cond_66
    if-nez v8, :cond_6b

    .line 2163
    sget-object v10, Lcom/android/internal/inputmethod/InputBindResult;->NO_IME:Lcom/android/internal/inputmethod/InputBindResult;

    return-object v10

    .line 2166
    :cond_6b
    iget-object v11, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eq v11, v1, :cond_72

    .line 2167
    invoke-direct/range {p0 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->prepareClientSwitchLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2170
    :cond_72
    iget-object v11, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurInputConnection:Lcom/android/internal/inputmethod/IRemoteInputConnection;

    if-eqz v11, :cond_78

    move v11, v10

    goto :goto_79

    :cond_78
    move v11, v12

    .line 2173
    .local v11, "connectionWasActive":Z
    :goto_79
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->advanceSequenceNumber()V

    .line 2175
    iput-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    .line 2176
    move-object/from16 v13, p2

    iput-object v13, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurInputConnection:Lcom/android/internal/inputmethod/IRemoteInputConnection;

    .line 2177
    move-object/from16 v14, p3

    iput-object v14, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurRemoteAccessibilityInputConnection:Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;

    .line 2178
    move-object/from16 v15, p8

    iput-object v15, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurImeDispatcher:Landroid/window/ImeOnBackInvokedDispatcher;

    .line 2180
    iget-object v10, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    if-nez v10, :cond_98

    .line 2181
    const-class v10, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    invoke-static {v10}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    iput-object v10, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    .line 2183
    :cond_98
    iget-object v10, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    if-eqz v10, :cond_ac

    iget-object v10, v2, Landroid/view/inputmethod/EditorInfo;->hintLocales:Landroid/os/LocaleList;

    if-nez v10, :cond_ac

    .line 2184
    iget-object v10, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVdmInternal:Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;

    iget v12, v1, Lcom/android/server/inputmethod/ClientState;->mUid:I

    invoke-virtual {v10, v12}, Lcom/android/server/companion/virtual/VirtualDeviceManagerInternal;->getPreferredLocaleListForUid(I)Landroid/os/LocaleList;

    move-result-object v10

    .line 2185
    .local v10, "hintsFromVirtualDevice":Landroid/os/LocaleList;
    if-eqz v10, :cond_ac

    .line 2186
    iput-object v10, v2, Landroid/view/inputmethod/EditorInfo;->hintLocales:Landroid/os/LocaleList;

    .line 2189
    .end local v10    # "hintsFromVirtualDevice":Landroid/os/LocaleList;
    :cond_ac
    iput-object v2, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    .line 2192
    iget-object v10, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurInputConnection:Lcom/android/internal/inputmethod/IRemoteInputConnection;

    if-eqz v10, :cond_b4

    const/4 v10, 0x1

    goto :goto_b5

    :cond_b4
    const/4 v10, 0x0

    .line 2193
    .local v10, "connectionIsActive":Z
    :goto_b5
    if-eq v10, v11, :cond_bc

    .line 2194
    iget-object v12, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputManagerInternal:Lcom/android/server/input/InputManagerInternal;

    invoke-virtual {v12, v10}, Lcom/android/server/input/InputManagerInternal;->notifyInputMethodConnectionActive(Z)V

    .line 2198
    :cond_bc
    move/from16 v12, p7

    invoke-direct {v0, v8, v3, v12}, Lcom/android/server/inputmethod/InputMethodManagerService;->shouldPreventImeStartupLocked(Ljava/lang/String;II)Z

    move-result v18

    if-eqz v18, :cond_cd

    .line 2203
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->invalidateAutofillSession()V

    .line 2204
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->unbindCurrentMethod()V

    .line 2205
    sget-object v16, Lcom/android/internal/inputmethod/InputBindResult;->NO_EDITOR:Lcom/android/internal/inputmethod/InputBindResult;

    return-object v16

    .line 2211
    :cond_cd
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v2

    .line 2212
    .local v2, "curId":Ljava/lang/String;
    move-object/from16 v18, v6

    .end local v6    # "winState":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;
    .local v18, "winState":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDisplayIdToShowIme()I

    move-result v6

    .line 2213
    .local v6, "displayIdToShowIme":I
    if-eqz v2, :cond_110

    move/from16 v19, v7

    .end local v7    # "csDisplayId":I
    .local v19, "csDisplayId":I
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_112

    .line 2214
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v7

    if-ne v6, v7, :cond_112

    .line 2215
    iget-object v7, v1, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eqz v7, :cond_109

    .line 2223
    const/4 v7, 0x0

    iput-boolean v7, v1, Lcom/android/server/inputmethod/ClientState;->mSessionRequestedForAccessibility:Z

    .line 2224
    invoke-virtual/range {p0 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->requestClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2227
    and-int/lit8 v17, v3, 0x4

    if-eqz v17, :cond_fa

    const/4 v7, 0x1

    :cond_fa
    invoke-direct {v0, v4, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->attachNewAccessibilityLocked(IZ)V

    .line 2229
    and-int/lit8 v7, v3, 0x4

    if-eqz v7, :cond_103

    const/4 v7, 0x1

    goto :goto_104

    :cond_103
    const/4 v7, 0x0

    :goto_104
    invoke-virtual {v0, v4, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->attachNewInputLocked(IZ)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v7

    return-object v7

    .line 2233
    :cond_109
    invoke-direct {v0, v5, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->tryReuseConnectionLocked(Lcom/android/server/inputmethod/InputMethodBindingController;Lcom/android/server/inputmethod/ClientState;)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v7

    .line 2234
    .local v7, "bindResult":Lcom/android/internal/inputmethod/InputBindResult;
    if-eqz v7, :cond_112

    .line 2235
    return-object v7

    .line 2213
    .end local v19    # "csDisplayId":I
    .local v7, "csDisplayId":I
    :cond_110
    move/from16 v19, v7

    .line 2239
    .end local v7    # "csDisplayId":I
    .restart local v19    # "csDisplayId":I
    :cond_112
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->unbindCurrentMethod()V

    .line 2240
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/inputmethod/InputMethodBindingController;->bindCurrentMethod()Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v7

    return-object v7
.end method

.method private startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;Z)V
    .registers 9
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "acceptingDelegation"    # Z

    .line 3317
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;ZLcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;Landroid/view/inputmethod/CursorAnchorInfo;Z)Z

    .line 3318
    return-void
.end method

.method private startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;ZLcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;Landroid/view/inputmethod/CursorAnchorInfo;Z)Z
    .registers 21
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "acceptingDelegation"    # Z
    .param p3, "connectionlessCallback"    # Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .param p4, "cursorAnchorInfo"    # Landroid/view/inputmethod/CursorAnchorInfo;
    .param p5, "isConnectionlessForDelegation"    # Z

    .line 3323
    move-object v1, p0

    const-string v0, "IMMS.startStylusHandwriting"

    const-wide/16 v2, 0x20

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3325
    :try_start_8
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const-string v4, "InputMethodManagerService#startStylusHandwriting"

    iget-object v5, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    invoke-virtual {v0, v4, v5}, Lcom/android/internal/inputmethod/ImeTracing;->triggerManagerServiceDump(Ljava/lang/String;Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;)V

    .line 3327
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    move v4, v0

    .line 3328
    .local v4, "uid":I
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_103

    .line 3329
    if-nez p2, :cond_2e

    .line 3330
    :try_start_1d
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/HandwritingModeController;->clearPendingHandwritingDelegation()V

    goto :goto_2e

    .line 3378
    :catchall_23
    move-exception v0

    move-object/from16 v7, p1

    :goto_26
    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p5

    goto/16 :goto_ff

    .line 3332
    :cond_2e
    :goto_2e
    const-string/jumbo v0, "startStylusHandwriting"
    :try_end_31
    .catchall {:try_start_1d .. :try_end_31} :catchall_23

    const/4 v6, 0x0

    move-object/from16 v7, p1

    :try_start_34
    invoke-direct {p0, v4, v7, v0, v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z

    move-result v0

    const/4 v6, 0x0

    if-nez v0, :cond_42

    .line 3334
    monitor-exit v5
    :try_end_3c
    .catchall {:try_start_34 .. :try_end_3c} :catchall_40

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3334
    return v6

    .line 3378
    :catchall_40
    move-exception v0

    goto :goto_26

    .line 3336
    :cond_42
    :try_start_42
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hasSupportedStylusLocked()Z

    move-result v0

    if-nez v0, :cond_54

    .line 3337
    const-string v0, "InputMethodManagerService"

    const-string v8, "No supported Stylus hardware found on device. Ignoring startStylusHandwriting()"

    invoke-static {v0, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3339
    monitor-exit v5
    :try_end_50
    .catchall {:try_start_42 .. :try_end_50} :catchall_40

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3339
    return v6

    .line 3341
    :cond_54
    :try_start_54
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v8
    :try_end_58
    .catchall {:try_start_54 .. :try_end_58} :catchall_40

    .line 3343
    .local v8, "ident":J
    :try_start_58
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 3344
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsStylusHandwriting()Z

    move-result v10

    if-nez v10, :cond_7d

    .line 3345
    const-string v10, "InputMethodManagerService"

    const-string v11, "Stylus HW unsupported by IME. Ignoring startStylusHandwriting()"

    invoke-static {v10, v11}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6b
    .catchall {:try_start_58 .. :try_end_6b} :catchall_74

    .line 3347
    nop

    .line 3376
    :try_start_6c
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v5
    :try_end_70
    .catchall {:try_start_6c .. :try_end_70} :catchall_40

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3347
    return v6

    .line 3376
    .end local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :catchall_74
    move-exception v0

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p5

    goto/16 :goto_fa

    .line 3350
    .restart local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :cond_7d
    :try_start_7d
    iget-object v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v10}, Lcom/android/server/inputmethod/HandwritingModeController;->getCurrentRequestId()Ljava/util/OptionalInt;

    move-result-object v10

    .line 3351
    .local v10, "requestId":Ljava/util/OptionalInt;
    invoke-virtual {v10}, Ljava/util/OptionalInt;->isPresent()Z

    move-result v11

    if-nez v11, :cond_99

    .line 3352
    const-string v11, "InputMethodManagerService"

    const-string v12, "Stylus handwriting was not initialized."

    invoke-static {v11, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_90
    .catchall {:try_start_7d .. :try_end_90} :catchall_74

    .line 3353
    nop

    .line 3376
    :try_start_91
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v5
    :try_end_95
    .catchall {:try_start_91 .. :try_end_95} :catchall_40

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3353
    return v6

    .line 3355
    :cond_99
    :try_start_99
    iget-object v11, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v11}, Lcom/android/server/inputmethod/HandwritingModeController;->isStylusGestureOngoing()Z

    move-result v11

    if-nez v11, :cond_b1

    .line 3356
    const-string v11, "InputMethodManagerService"

    const-string v12, "There is no ongoing stylus gesture to start stylus handwriting."

    invoke-static {v11, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a8
    .catchall {:try_start_99 .. :try_end_a8} :catchall_74

    .line 3358
    nop

    .line 3376
    :try_start_a9
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v5
    :try_end_ad
    .catchall {:try_start_a9 .. :try_end_ad} :catchall_40

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3358
    return v6

    .line 3360
    :cond_b1
    :try_start_b1
    iget-object v11, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v11}, Lcom/android/server/inputmethod/HandwritingModeController;->hasOngoingStylusHandwritingSession()Z

    move-result v11

    if-eqz v11, :cond_c9

    .line 3362
    const-string v11, "InputMethodManagerService"

    const-string v12, "Stylus handwriting session is already ongoing. Ignoring startStylusHandwriting()."

    invoke-static {v11, v12}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c0
    .catchall {:try_start_b1 .. :try_end_c0} :catchall_74

    .line 3365
    nop

    .line 3376
    :try_start_c1
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v5
    :try_end_c5
    .catchall {:try_start_c1 .. :try_end_c5} :catchall_40

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3365
    return v6

    .line 3368
    :cond_c9
    :try_start_c9
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v11

    .line 3369
    .local v11, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v11, :cond_ea

    .line 3370
    invoke-virtual {v10}, Ljava/util/OptionalInt;->getAsInt()I

    move-result v6
    :try_end_d3
    .catchall {:try_start_c9 .. :try_end_d3} :catchall_74

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p5

    :try_start_d9
    invoke-virtual {v11, v6, v12, v13, v14}, Lcom/android/server/inputmethod/IInputMethodInvoker;->canStartStylusHandwriting(ILcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;Landroid/view/inputmethod/CursorAnchorInfo;Z)V
    :try_end_dc
    .catchall {:try_start_d9 .. :try_end_dc} :catchall_e8

    .line 3373
    nop

    .line 3376
    :try_start_dd
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v5
    :try_end_e1
    .catchall {:try_start_dd .. :try_end_e1} :catchall_e6

    .line 3380
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3373
    const/4 v2, 0x1

    return v2

    .line 3378
    .end local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v8    # "ident":J
    .end local v10    # "requestId":Ljava/util/OptionalInt;
    .end local v11    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :catchall_e6
    move-exception v0

    goto :goto_ff

    .line 3376
    .restart local v8    # "ident":J
    :catchall_e8
    move-exception v0

    goto :goto_fa

    .line 3369
    .restart local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .restart local v10    # "requestId":Ljava/util/OptionalInt;
    .restart local v11    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :cond_ea
    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p5

    .line 3376
    .end local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v10    # "requestId":Ljava/util/OptionalInt;
    .end local v11    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :try_start_f0
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3377
    nop

    .line 3378
    .end local v8    # "ident":J
    monitor-exit v5
    :try_end_f5
    .catchall {:try_start_f0 .. :try_end_f5} :catchall_e6

    .line 3380
    .end local v4    # "uid":I
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3381
    nop

    .line 3382
    return v6

    .line 3376
    .restart local v4    # "uid":I
    .restart local v8    # "ident":J
    :goto_fa
    :try_start_fa
    invoke-static {v8, v9}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3377
    nop

    .end local v4    # "uid":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "acceptingDelegation":Z
    .end local p3    # "connectionlessCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .end local p4    # "cursorAnchorInfo":Landroid/view/inputmethod/CursorAnchorInfo;
    .end local p5    # "isConnectionlessForDelegation":Z
    throw v0

    .line 3378
    .end local v8    # "ident":J
    .restart local v4    # "uid":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "acceptingDelegation":Z
    .restart local p3    # "connectionlessCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .restart local p4    # "cursorAnchorInfo":Landroid/view/inputmethod/CursorAnchorInfo;
    .restart local p5    # "isConnectionlessForDelegation":Z
    :goto_ff
    monitor-exit v5
    :try_end_100
    .catchall {:try_start_fa .. :try_end_100} :catchall_e6

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "acceptingDelegation":Z
    .end local p3    # "connectionlessCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .end local p4    # "cursorAnchorInfo":Landroid/view/inputmethod/CursorAnchorInfo;
    .end local p5    # "isConnectionlessForDelegation":Z
    :try_start_100
    throw v0
    :try_end_101
    .catchall {:try_start_100 .. :try_end_101} :catchall_101

    .line 3380
    .end local v4    # "uid":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "acceptingDelegation":Z
    .restart local p3    # "connectionlessCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .restart local p4    # "cursorAnchorInfo":Landroid/view/inputmethod/CursorAnchorInfo;
    .restart local p5    # "isConnectionlessForDelegation":Z
    :catchall_101
    move-exception v0

    goto :goto_10c

    :catchall_103
    move-exception v0

    move-object/from16 v7, p1

    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p5

    :goto_10c
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 3381
    throw v0
.end method

.method private switchKeyboardLayoutLocked(I)V
    .registers 12
    .param p1, "direction"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5636
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5637
    .local v0, "userId":I
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 5639
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v2

    .line 5640
    .local v2, "currentImi":Landroid/view/inputmethod/InputMethodInfo;
    if-nez v2, :cond_15

    .line 5641
    return-void

    .line 5643
    :cond_15
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v3

    .line 5644
    .local v3, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    nop

    .line 5645
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->of(Landroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;

    move-result-object v4

    .line 5646
    .local v4, "currentSubtypeHandle":Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;
    iget-object v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    if-lez p1, :cond_28

    const/4 v6, 0x1

    goto :goto_29

    :cond_28
    const/4 v6, 0x0

    .line 5647
    :goto_29
    invoke-virtual {v5, v4, v6}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;->onSubtypeSwitch(Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;Z)Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;

    move-result-object v5

    .line 5649
    .local v5, "nextSubtypeHandle":Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;
    if-nez v5, :cond_30

    .line 5650
    return-void

    .line 5652
    :cond_30
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v6

    invoke-virtual {v5}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->getImeId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v6

    .line 5653
    .local v6, "nextImi":Landroid/view/inputmethod/InputMethodInfo;
    if-nez v6, :cond_3f

    .line 5654
    return-void

    .line 5657
    :cond_3f
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeCount()I

    move-result v7

    .line 5658
    .local v7, "subtypeCount":I
    if-nez v7, :cond_59

    .line 5659
    const/4 v8, 0x0

    invoke-static {v6, v8}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->of(Landroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;

    move-result-object v8

    invoke-virtual {v5, v8}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_58

    .line 5660
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v8

    const/4 v9, -0x1

    invoke-virtual {p0, v8, v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;I)V

    .line 5662
    :cond_58
    return-void

    .line 5665
    :cond_59
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_5a
    if-ge v8, v7, :cond_76

    .line 5666
    nop

    .line 5667
    invoke-virtual {v6, v8}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeAt(I)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v9

    invoke-static {v6, v9}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->of(Landroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;

    move-result-object v9

    .line 5666
    invoke-virtual {v5, v9}, Lcom/android/internal/inputmethod/InputMethodSubtypeHandle;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_73

    .line 5668
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;I)V

    .line 5669
    return-void

    .line 5665
    :cond_73
    add-int/lit8 v8, v8, 0x1

    goto :goto_5a

    :cond_76
    nop

    .line 5672
    .end local v8    # "i":I
    return-void
.end method

.method private switchToInputMethodLocked(Ljava/lang/String;I)Z
    .registers 9
    .param p1, "imeId"    # Ljava/lang/String;
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5586
    invoke-static {p2}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 5587
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-ne p2, v1, :cond_2d

    .line 5588
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 5589
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v1

    .line 5590
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    goto :goto_2c

    .line 5593
    :cond_28
    invoke-virtual {p0, p1, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;I)V

    .line 5594
    return v3

    .line 5591
    :cond_2c
    :goto_2c
    return v2

    .line 5596
    :cond_2d
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_51

    .line 5597
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v1

    .line 5598
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v5

    .line 5597
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_51

    .line 5601
    :cond_4a
    invoke-virtual {v0, p1}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedInputMethod(Ljava/lang/String;)V

    .line 5602
    invoke-virtual {v0, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedSubtype(I)V

    .line 5603
    return v3

    .line 5599
    :cond_51
    :goto_51
    return v2
.end method

.method private switchToNextInputMethod(Landroid/os/IBinder;Z)Z
    .registers 5
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "onlyCurrentIme"    # Z

    .line 4191
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4192
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v1

    if-nez v1, :cond_e

    .line 4193
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 4196
    :catchall_c
    move-exception v1

    goto :goto_14

    .line 4195
    :cond_e
    invoke-direct {p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->switchToNextInputMethodLocked(Landroid/os/IBinder;Z)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 4196
    :goto_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    throw v1
.end method

.method private switchToNextInputMethodLocked(Landroid/os/IBinder;Z)Z
    .registers 9
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "onlyCurrentIme"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4201
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4202
    .local v0, "userId":I
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    .line 4203
    .local v1, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethod()Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v2

    .line 4204
    .local v2, "currentImi":Landroid/view/inputmethod/InputMethodInfo;
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    .line 4205
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v4

    .line 4204
    invoke-virtual {v3, p2, v2, v4}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->getNextInputMethodLocked(ZLandroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;

    move-result-object v3

    .line 4206
    .local v3, "nextSubtype":Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;
    if-nez v3, :cond_18

    .line 4207
    const/4 v4, 0x0

    return v4

    .line 4209
    :cond_18
    iget-object v4, v3, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;->mImi:Landroid/view/inputmethod/InputMethodInfo;

    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v4

    iget v5, v3, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;->mSubtypeId:I

    invoke-direct {p0, p1, v4, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodWithSubtypeIdLocked(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 4211
    const/4 v4, 0x1

    return v4
.end method

.method private switchToPreviousInputMethod(Landroid/os/IBinder;)Z
    .registers 21
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4110
    move-object/from16 v1, p0

    const-class v2, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v2

    .line 4111
    :try_start_5
    invoke-direct/range {p0 .. p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v0

    const/4 v3, 0x0

    if-nez v0, :cond_13

    .line 4112
    monitor-exit v2

    return v3

    .line 4186
    :catchall_e
    move-exception v0

    move-object/from16 v3, p1

    goto/16 :goto_10b

    .line 4114
    :cond_13
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4115
    .local v0, "userId":I
    invoke-virtual {v1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v4

    .line 4116
    .local v4, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v5

    .line 4117
    .local v5, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v5}, Lcom/android/server/inputmethod/InputMethodSettings;->getLastInputMethodAndSubtype()Landroid/util/Pair;

    move-result-object v6

    .line 4119
    .local v6, "lastIme":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v6, :cond_30

    .line 4120
    invoke-virtual {v5}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v7

    iget-object v8, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v7

    .local v7, "lastImi":Landroid/view/inputmethod/InputMethodInfo;
    goto :goto_31

    .line 4122
    .end local v7    # "lastImi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_30
    const/4 v7, 0x0

    .line 4124
    .restart local v7    # "lastImi":Landroid/view/inputmethod/InputMethodInfo;
    :goto_31
    invoke-virtual {v4}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v8

    .line 4125
    .local v8, "currentSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    const/4 v9, 0x0

    .line 4126
    .local v9, "targetLastImiId":Ljava/lang/String;
    const/4 v10, -0x1

    .line 4127
    .local v10, "subtypeId":I
    if-eqz v6, :cond_66

    if-eqz v7, :cond_66

    .line 4128
    invoke-virtual {v7}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v11

    .line 4129
    invoke-virtual {v4}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v12

    .line 4128
    invoke-virtual {v11, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    .line 4130
    .local v11, "imiIdIsSame":Z
    iget-object v12, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    .line 4131
    .local v12, "lastSubtypeHash":I
    if-nez v8, :cond_53

    const/4 v13, -0x1

    goto :goto_57

    .line 4132
    :cond_53
    invoke-virtual {v8}, Landroid/view/inputmethod/InputMethodSubtype;->hashCode()I

    move-result v13

    :goto_57
    nop

    .line 4135
    .local v13, "currentSubtypeHash":I
    if-eqz v11, :cond_5c

    if-eq v12, v13, :cond_66

    .line 4136
    :cond_5c
    iget-object v14, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v14, Ljava/lang/String;

    move-object v9, v14

    .line 4137
    invoke-static {v7, v12}, Lcom/android/server/inputmethod/SubtypeUtils;->getSubtypeIdFromHashCode(Landroid/view/inputmethod/InputMethodInfo;I)I

    move-result v14

    move v10, v14

    .line 4141
    .end local v11    # "imiIdIsSame":Z
    .end local v12    # "lastSubtypeHash":I
    .end local v13    # "currentSubtypeHash":I
    :cond_66
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_f4

    .line 4142
    invoke-static {v8}, Lcom/android/server/inputmethod/InputMethodUtils;->canAddToLastInputMethod(Landroid/view/inputmethod/InputMethodSubtype;)Z

    move-result v11

    if-nez v11, :cond_f1

    .line 4146
    invoke-virtual {v5}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v11

    .line 4147
    .local v11, "enabled":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    if-eqz v11, :cond_ee

    .line 4148
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v13

    .line 4150
    .local v13, "enabledCount":I
    if-eqz v8, :cond_8d

    .line 4151
    invoke-virtual {v8}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_8d

    .line 4152
    invoke-virtual {v8}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v14

    .local v14, "locale":Ljava/lang/String;
    goto :goto_99

    .line 4154
    .end local v14    # "locale":Ljava/lang/String;
    :cond_8d
    invoke-static {v0}, Lcom/android/server/inputmethod/SystemLocaleWrapper;->get(I)Landroid/os/LocaleList;

    move-result-object v14

    invoke-virtual {v14, v3}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v14

    .line 4156
    .restart local v14    # "locale":Ljava/lang/String;
    :goto_99
    const/4 v15, 0x0

    .local v15, "i":I
    :goto_9a
    if-ge v15, v13, :cond_eb

    .line 4157
    invoke-interface {v11, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/view/inputmethod/InputMethodInfo;

    move-object/from16 v17, v16

    .line 4158
    .local v17, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual/range {v17 .. v17}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeCount()I

    move-result v16

    if-lez v16, :cond_e1

    invoke-virtual/range {v17 .. v17}, Landroid/view/inputmethod/InputMethodInfo;->isSystem()Z

    move-result v16

    if-eqz v16, :cond_e1

    .line 4159
    nop

    .line 4161
    invoke-static/range {v17 .. v17}, Lcom/android/server/inputmethod/SubtypeUtils;->getSubtypes(Landroid/view/inputmethod/InputMethodInfo;)Ljava/util/ArrayList;

    move-result-object v3

    const-string/jumbo v12, "keyboard"

    .line 4160
    move/from16 v18, v0

    const/4 v0, 0x1

    .end local v0    # "userId":I
    .local v18, "userId":I
    invoke-static {v3, v12, v14, v0}, Lcom/android/server/inputmethod/SubtypeUtils;->findLastResortApplicableSubtype(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v3

    move-object v0, v3

    .line 4163
    .local v0, "keyboardSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    if-eqz v0, :cond_de

    .line 4164
    invoke-virtual/range {v17 .. v17}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v3

    move-object v9, v3

    .line 4165
    nop

    .line 4166
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->hashCode()I

    move-result v3

    .line 4165
    move-object/from16 v12, v17

    .end local v17    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .local v12, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-static {v12, v3}, Lcom/android/server/inputmethod/SubtypeUtils;->getSubtypeIdFromHashCode(Landroid/view/inputmethod/InputMethodInfo;I)I

    move-result v3

    move v10, v3

    .line 4167
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e5

    .line 4168
    goto :goto_f6

    .line 4163
    .end local v12    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v17    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_de
    move-object/from16 v12, v17

    .end local v17    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v12    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    goto :goto_e5

    .line 4158
    .end local v12    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v18    # "userId":I
    .local v0, "userId":I
    .restart local v17    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_e1
    move/from16 v18, v0

    move-object/from16 v12, v17

    .line 4156
    .end local v0    # "userId":I
    .end local v17    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v18    # "userId":I
    :cond_e5
    :goto_e5
    add-int/lit8 v15, v15, 0x1

    move/from16 v0, v18

    const/4 v3, 0x0

    goto :goto_9a

    .end local v18    # "userId":I
    .restart local v0    # "userId":I
    :cond_eb
    move/from16 v18, v0

    .end local v0    # "userId":I
    .restart local v18    # "userId":I
    goto :goto_f6

    .line 4147
    .end local v13    # "enabledCount":I
    .end local v14    # "locale":Ljava/lang/String;
    .end local v15    # "i":I
    .end local v18    # "userId":I
    .restart local v0    # "userId":I
    :cond_ee
    move/from16 v18, v0

    .end local v0    # "userId":I
    .restart local v18    # "userId":I
    goto :goto_f6

    .line 4142
    .end local v11    # "enabled":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v18    # "userId":I
    .restart local v0    # "userId":I
    :cond_f1
    move/from16 v18, v0

    .end local v0    # "userId":I
    .restart local v18    # "userId":I
    goto :goto_f6

    .line 4141
    .end local v18    # "userId":I
    .restart local v0    # "userId":I
    :cond_f4
    move/from16 v18, v0

    .line 4176
    .end local v0    # "userId":I
    .restart local v18    # "userId":I
    :goto_f6
    invoke-static {v9}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0
    :try_end_fa
    .catchall {:try_start_5 .. :try_end_fa} :catchall_e

    if-nez v0, :cond_106

    .line 4181
    move-object/from16 v3, p1

    :try_start_fe
    invoke-direct {v1, v3, v9, v10}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodWithSubtypeIdLocked(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 4182
    monitor-exit v2

    const/4 v0, 0x1

    return v0

    .line 4186
    .end local v4    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v5    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v6    # "lastIme":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v7    # "lastImi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v8    # "currentSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .end local v9    # "targetLastImiId":Ljava/lang/String;
    .end local v10    # "subtypeId":I
    .end local v18    # "userId":I
    :catchall_104
    move-exception v0

    goto :goto_10b

    .line 4184
    .restart local v4    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .restart local v5    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .restart local v6    # "lastIme":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .restart local v7    # "lastImi":Landroid/view/inputmethod/InputMethodInfo;
    .restart local v8    # "currentSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .restart local v9    # "targetLastImiId":Ljava/lang/String;
    .restart local v10    # "subtypeId":I
    .restart local v18    # "userId":I
    :cond_106
    move-object/from16 v3, p1

    monitor-exit v2

    const/4 v0, 0x0

    return v0

    .line 4186
    .end local v4    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v5    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v6    # "lastIme":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v7    # "lastImi":Landroid/view/inputmethod/InputMethodInfo;
    .end local v8    # "currentSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .end local v9    # "targetLastImiId":Ljava/lang/String;
    .end local v10    # "subtypeId":I
    .end local v18    # "userId":I
    :goto_10b
    monitor-exit v2
    :try_end_10c
    .catchall {:try_start_fe .. :try_end_10c} :catchall_104

    throw v0
.end method

.method private switchUserOnHandlerLocked(ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V
    .registers 10
    .param p1, "newUserId"    # I
    .param p2, "clientToBeReset"    # Lcom/android/server/inputmethod/IInputMethodClientInvoker;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1436
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->onUnbindCurrentMethodByReset()V

    .line 1440
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 1441
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->unbindCurrentMethod()V

    .line 1443
    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->unbindCurrentClientLocked(I)V

    .line 1447
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->maybeInitImeNavbarConfigLocked(I)V

    .line 1450
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    invoke-virtual {v1, p1}, Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;->registerContentObserverLocked(I)V

    .line 1452
    iput p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 1453
    const-string v1, "default_input_method"

    const/4 v2, 0x0

    invoke-static {v1, v2, p1}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->getString(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    .line 1466
    .local v1, "defaultImiId":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    .line 1468
    .local v2, "initialUserSwitch":Z
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v3

    .line 1469
    .local v3, "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->postInputMethodSettingUpdatedLocked(Z)V

    .line 1470
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3b

    .line 1473
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetDefaultImeLocked(Landroid/content/Context;)V

    .line 1475
    :cond_3b
    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateFromSettingsLocked(Z)V

    .line 1477
    if-eqz v2, :cond_4e

    .line 1478
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 1479
    invoke-static {v4, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 1480
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v5

    .line 1478
    invoke-static {v4, v5}, Lcom/android/server/inputmethod/InputMethodUtils;->setNonSelectedSystemImesDisabledUntilUsed(Landroid/content/pm/PackageManager;Ljava/util/List;)V

    .line 1488
    :cond_4e
    iget-boolean v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIsInteractive:Z

    if-eqz v4, :cond_68

    if-eqz p2, :cond_68

    .line 1489
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-virtual {p2}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/inputmethod/ClientController;->getClient(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ClientState;

    move-result-object v4

    .line 1490
    .local v4, "cs":Lcom/android/server/inputmethod/ClientState;
    if-nez v4, :cond_61

    .line 1492
    return-void

    .line 1494
    :cond_61
    iget-object v5, v4, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    iget-boolean v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    invoke-virtual {v5, v6}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->scheduleStartInputIfNecessary(Z)V

    .line 1496
    .end local v4    # "cs":Lcom/android/server/inputmethod/ClientState;
    :cond_68
    return-void
.end method

.method private tryReuseConnectionLocked(Lcom/android/server/inputmethod/InputMethodBindingController;Lcom/android/server/inputmethod/ClientState;)Lcom/android/internal/inputmethod/InputBindResult;
    .registers 16
    .param p1, "bindingController"    # Lcom/android/server/inputmethod/InputMethodBindingController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "cs"    # Lcom/android/server/inputmethod/ClientState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2347
    invoke-virtual {p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->hasMainConnection()Z

    move-result v0

    if-eqz v0, :cond_66

    .line 2348
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    if-eqz v0, :cond_2c

    .line 2349
    invoke-static {}, Landroid/view/inputmethod/Flags;->useZeroJankProxy()Z

    move-result v0

    if-nez v0, :cond_18

    .line 2352
    invoke-virtual {p0, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->requestClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2353
    invoke-virtual {p0, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->requestClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2355
    :cond_18
    new-instance v0, Lcom/android/internal/inputmethod/InputBindResult;

    .line 2358
    invoke-virtual {p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v6

    .line 2359
    invoke-virtual {p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v7

    const/4 v8, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/internal/inputmethod/InputBindResult;-><init>(ILcom/android/internal/inputmethod/IInputMethodSession;Landroid/util/SparseArray;Landroid/view/InputChannel;Ljava/lang/String;IZ)V

    .line 2355
    return-object v0

    .line 2361
    :cond_2c
    invoke-virtual {p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getLastBindTime()J

    move-result-wide v0

    .line 2362
    .local v0, "lastBindTime":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 2363
    .local v2, "bindingDuration":J
    const-wide/16 v4, 0xbb8

    cmp-long v4, v2, v4

    if-gez v4, :cond_4f

    .line 2371
    new-instance v4, Lcom/android/internal/inputmethod/InputBindResult;

    .line 2374
    invoke-virtual {p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v10

    .line 2375
    invoke-virtual {p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v11

    const/4 v12, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v12}, Lcom/android/internal/inputmethod/InputBindResult;-><init>(ILcom/android/internal/inputmethod/IInputMethodSession;Landroid/util/SparseArray;Landroid/view/InputChannel;Ljava/lang/String;IZ)V

    .line 2371
    return-object v4

    .line 2377
    :cond_4f
    nop

    .line 2378
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 2377
    const/16 v5, 0x7d00

    invoke-static {v5, v4}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2382
    .end local v0    # "lastBindTime":J
    .end local v2    # "bindingDuration":J
    :cond_66
    const/4 v0, 0x0

    return-object v0
.end method

.method private updateDefaultVoiceImeIfNeededLocked()V
    .registers 7
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5359
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 5360
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 5361
    const v2, 0x104002e

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 5362
    .local v1, "systemSpeechRecognizer":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getDefaultVoiceInputMethod()Ljava/lang/String;

    move-result-object v2

    .line 5363
    .local v2, "currentDefaultVoiceImeId":Ljava/lang/String;
    nop

    .line 5364
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v3

    .line 5363
    invoke-static {v3, v1, v2}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->chooseSystemVoiceIme(Lcom/android/server/inputmethod/InputMethodMap;Ljava/lang/String;Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v3

    .line 5365
    .local v3, "newSystemVoiceIme":Landroid/view/inputmethod/InputMethodInfo;
    if-nez v3, :cond_2a

    .line 5372
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_29

    .line 5373
    const-string v4, ""

    invoke-virtual {v0, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->putDefaultVoiceInputMethod(Ljava/lang/String;)V

    .line 5377
    :cond_29
    return-void

    .line 5379
    :cond_2a
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_35

    .line 5380
    return-void

    .line 5385
    :cond_35
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    .line 5386
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->putDefaultVoiceInputMethod(Ljava/lang/String;)V

    .line 5387
    return-void
.end method

.method private updateImeWindowStatus(Z)V
    .registers 5
    .param p1, "disableImeIcon"    # Z

    .line 2851
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 2852
    if-eqz p1, :cond_e

    .line 2853
    :try_start_5
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    const/4 v2, 0x0

    invoke-direct {p0, v2, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    goto :goto_11

    .line 2857
    :catchall_c
    move-exception v1

    goto :goto_13

    .line 2855
    :cond_e
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked()V

    .line 2857
    :goto_11
    monitor-exit v0

    .line 2858
    return-void

    .line 2857
    :goto_13
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_5 .. :try_end_14} :catchall_c

    throw v1
.end method

.method private updateStatusIcon(Landroid/os/IBinder;Ljava/lang/String;I)V
    .registers 18
    .param p1, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "packageName"    # Ljava/lang/String;
    .param p3, "iconId"    # I

    .line 2657
    move-object v1, p0

    move-object/from16 v8, p2

    const-class v9, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v9

    .line 2658
    :try_start_6
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->calledWithValidTokenLocked(Landroid/os/IBinder;)Z

    move-result v0

    if-nez v0, :cond_11

    .line 2659
    monitor-exit v9

    return-void

    .line 2689
    :catchall_e
    move-exception v0

    goto/16 :goto_73

    .line 2661
    :cond_11
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_15
    .catchall {:try_start_6 .. :try_end_15} :catchall_e

    move-wide v10, v2

    .line 2663
    .local v10, "ident":J
    if-nez p3, :cond_1e

    .line 2665
    :try_start_18
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideStatusBarIconLocked()V

    goto :goto_6d

    .line 2687
    :catchall_1c
    move-exception v0

    goto :goto_68

    .line 2666
    :cond_1e
    if-eqz v8, :cond_6d

    .line 2668
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    iget v2, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 2669
    invoke-static {v0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object v0
    :try_end_28
    .catchall {:try_start_18 .. :try_end_28} :catchall_1c

    move-object v12, v0

    .line 2670
    .local v12, "userAwarePackageManager":Landroid/content/pm/PackageManager;
    const/4 v2, 0x0

    .line 2672
    .local v2, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 2673
    const-wide/16 v3, 0x0

    :try_start_2d
    invoke-static {v3, v4}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v0

    .line 2672
    invoke-virtual {v12, v8, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object v0
    :try_end_35
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2d .. :try_end_35} :catch_38
    .catchall {:try_start_2d .. :try_end_35} :catchall_1c

    move-object v2, v0

    .line 2675
    move-object v0, v2

    goto :goto_3a

    .line 2674
    :catch_38
    move-exception v0

    move-object v0, v2

    .line 2676
    .end local v2    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    .local v0, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    :goto_3a
    const/4 v2, 0x0

    if-eqz v0, :cond_42

    .line 2677
    :try_start_3d
    invoke-virtual {v12, v0}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v3

    goto :goto_43

    .line 2678
    :cond_42
    move-object v3, v2

    :goto_43
    move-object v13, v3

    .line 2679
    .local v13, "contentDescription":Ljava/lang/CharSequence;
    iget-object v3, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    if-eqz v3, :cond_6d

    .line 2680
    iget-object v3, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    iget-object v4, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mSlotIme:Ljava/lang/String;

    .line 2681
    if-eqz v13, :cond_54

    .line 2682
    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_52
    move-object v7, v2

    goto :goto_55

    :cond_54
    goto :goto_52

    .line 2680
    :goto_55
    const/4 v6, 0x0

    move-object v2, v3

    move-object v3, v4

    move-object/from16 v4, p2

    move/from16 v5, p3

    invoke-interface/range {v2 .. v7}, Lcom/android/server/statusbar/StatusBarManagerInternal;->setIcon(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    .line 2683
    iget-object v2, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    iget-object v3, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mSlotIme:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-interface {v2, v3, v4}, Lcom/android/server/statusbar/StatusBarManagerInternal;->setIconVisibility(Ljava/lang/String;Z)V
    :try_end_67
    .catchall {:try_start_3d .. :try_end_67} :catchall_1c

    goto :goto_6d

    .line 2687
    .end local v0    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    .end local v12    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .end local v13    # "contentDescription":Ljava/lang/CharSequence;
    :goto_68
    :try_start_68
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2688
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "token":Landroid/os/IBinder;
    .end local p2    # "packageName":Ljava/lang/String;
    .end local p3    # "iconId":I
    throw v0

    .line 2687
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "token":Landroid/os/IBinder;
    .restart local p2    # "packageName":Ljava/lang/String;
    .restart local p3    # "iconId":I
    :cond_6d
    :goto_6d
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2688
    nop

    .line 2689
    .end local v10    # "ident":J
    monitor-exit v9

    .line 2690
    return-void

    .line 2689
    :goto_73
    monitor-exit v9
    :try_end_74
    .catchall {:try_start_68 .. :try_end_74} :catchall_e

    throw v0
.end method

.method private updateSystemUiLocked(II)V
    .registers 4
    .param p1, "vis"    # I
    .param p2, "backDisposition"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2868
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(III)V

    .line 2869
    return-void
.end method

.method private updateSystemUiLocked(III)V
    .registers 22
    .param p1, "vis"    # I
    .param p2, "backDisposition"    # I
    .param p3, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2873
    move-object/from16 v1, p0

    move/from16 v2, p3

    invoke-virtual {v1, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v3

    .line 2874
    .local v3, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurToken()Landroid/os/IBinder;

    move-result-object v10

    .line 2875
    .local v10, "curToken":Landroid/os/IBinder;
    if-nez v10, :cond_f

    .line 2876
    return-void

    .line 2878
    :cond_f
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurTokenDisplayId()I

    move-result v11

    .line 2885
    .local v11, "curTokenDisplayId":I
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    const/4 v4, 0x0

    if-eqz v0, :cond_1d

    .line 2886
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    goto :goto_1e

    :cond_1d
    move-object v0, v4

    :goto_1e
    move-object v12, v0

    .line 2887
    .local v12, "focusedWindowToken":Landroid/os/IBinder;
    if-eqz v12, :cond_2b

    .line 2888
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mFocusedWindowPerceptible:Ljava/util/WeakHashMap;

    invoke-virtual {v0, v12}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_2c

    :cond_2b
    nop

    :goto_2c
    move-object v13, v4

    .line 2892
    .local v13, "windowPerceptible":Ljava/lang/Boolean;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v14

    .line 2894
    .local v14, "ident":J
    if-eqz v13, :cond_4c

    :try_start_33
    invoke-virtual {v13}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_37
    .catchall {:try_start_33 .. :try_end_37} :catchall_46

    if-nez v0, :cond_4c

    .line 2895
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_43

    .line 2896
    and-int/lit8 v0, p1, -0x3

    .line 2897
    .end local p1    # "vis":I
    .local v0, "vis":I
    or-int/lit8 v0, v0, 0x8

    move v8, v0

    goto :goto_4f

    .line 2895
    .end local v0    # "vis":I
    .restart local p1    # "vis":I
    :cond_43
    move/from16 v8, p1

    goto :goto_4f

    .line 2916
    :catchall_46
    move-exception v0

    move/from16 v17, p1

    move/from16 v16, p2

    goto :goto_99

    .line 2900
    :cond_4c
    and-int/lit8 v0, p1, -0x9

    .end local p1    # "vis":I
    .restart local v0    # "vis":I
    move v8, v0

    .line 2902
    .end local v0    # "vis":I
    .local v8, "vis":I
    :goto_4f
    :try_start_4f
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v0

    .line 2904
    .local v0, "curId":Ljava/lang/String;
    iget-object v4, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-virtual {v4}, Lcom/android/server/inputmethod/InputMethodMenuController;->getSwitchingDialogLocked()Landroid/app/AlertDialog;

    move-result-object v4
    :try_end_59
    .catchall {:try_start_4f .. :try_end_59} :catchall_94

    if-nez v4, :cond_6f

    .line 2905
    :try_start_5b
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4
    :try_end_63
    .catchall {:try_start_5b .. :try_end_63} :catchall_69

    if-nez v4, :cond_66

    goto :goto_6f

    :cond_66
    move/from16 v16, p2

    goto :goto_72

    .line 2916
    .end local v0    # "curId":Ljava/lang/String;
    :catchall_69
    move-exception v0

    move/from16 v16, p2

    move/from16 v17, v8

    goto :goto_99

    .line 2908
    .restart local v0    # "curId":Ljava/lang/String;
    :cond_6f
    :goto_6f
    const/4 v4, 0x3

    .end local p2    # "backDisposition":I
    .local v4, "backDisposition":I
    move/from16 v16, v4

    .line 2910
    .end local v4    # "backDisposition":I
    .local v16, "backDisposition":I
    :goto_72
    :try_start_72
    invoke-direct {v1, v8, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->shouldShowImeSwitcherLocked(II)Z

    move-result v9

    .line 2911
    .local v9, "needsToShowImeSwitcher":Z
    iget-object v4, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    if-eqz v4, :cond_8d

    .line 2912
    iget-object v4, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;
    :try_end_7c
    .catchall {:try_start_72 .. :try_end_7c} :catchall_89

    move v5, v11

    move-object v6, v10

    move v7, v8

    move/from16 v17, v8

    .end local v8    # "vis":I
    .local v17, "vis":I
    move/from16 v8, v16

    :try_start_83
    invoke-interface/range {v4 .. v9}, Lcom/android/server/statusbar/StatusBarManagerInternal;->setImeWindowStatus(ILandroid/os/IBinder;IIZ)V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_87

    goto :goto_8f

    .line 2916
    .end local v0    # "curId":Ljava/lang/String;
    .end local v9    # "needsToShowImeSwitcher":Z
    :catchall_87
    move-exception v0

    goto :goto_99

    .end local v17    # "vis":I
    .restart local v8    # "vis":I
    :catchall_89
    move-exception v0

    move/from16 v17, v8

    .end local v8    # "vis":I
    .restart local v17    # "vis":I
    goto :goto_99

    .line 2911
    .end local v17    # "vis":I
    .restart local v0    # "curId":Ljava/lang/String;
    .restart local v8    # "vis":I
    .restart local v9    # "needsToShowImeSwitcher":Z
    :cond_8d
    move/from16 v17, v8

    .line 2916
    .end local v0    # "curId":Ljava/lang/String;
    .end local v8    # "vis":I
    .end local v9    # "needsToShowImeSwitcher":Z
    .restart local v17    # "vis":I
    :goto_8f
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2917
    nop

    .line 2918
    return-void

    .line 2916
    .end local v16    # "backDisposition":I
    .end local v17    # "vis":I
    .restart local v8    # "vis":I
    .restart local p2    # "backDisposition":I
    :catchall_94
    move-exception v0

    move/from16 v17, v8

    move/from16 v16, p2

    .end local v8    # "vis":I
    .end local p2    # "backDisposition":I
    .restart local v16    # "backDisposition":I
    .restart local v17    # "vis":I
    :goto_99
    invoke-static {v14, v15}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2917
    throw v0
.end method

.method private userHasDebugPriv(ILandroid/os/ShellCommand;)Z
    .registers 6
    .param p1, "userId"    # I
    .param p2, "shellCommand"    # Landroid/os/ShellCommand;

    .line 6753
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    const-string/jumbo v1, "no_debugging_features"

    invoke-virtual {v0, v1, p1}, Lcom/android/server/pm/UserManagerInternal;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 6755
    invoke-virtual {p2}, Landroid/os/ShellCommand;->getErrPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is restricted with DISALLOW_DEBUGGING_FEATURES."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 6757
    const/4 v0, 0x0

    return v0

    .line 6759
    :cond_2a
    const/4 v0, 0x1

    return v0
.end method

.method private verifyDelegator(Lcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Ljava/lang/String;I)Z
    .registers 10
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "delegatePackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "delegatorPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "flags"    # I

    .line 3459
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3460
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-virtual {v1, p1, p2}, Lcom/android/server/inputmethod/ClientController;->verifyClientAndPackageMatch(Lcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_17

    .line 3461
    const-string v1, "InputMethodManagerService"

    const-string v3, "Delegate package does not belong to the same user. Ignoring startStylusHandwriting"

    invoke-static {v1, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3463
    monitor-exit v0

    return v2

    .line 3480
    :catchall_15
    move-exception v1

    goto :goto_57

    .line 3465
    :cond_17
    and-int/lit8 v1, p4, 0x1

    const/4 v3, 0x1

    if-eqz v1, :cond_1e

    move v1, v3

    goto :goto_1f

    :cond_1e
    move v1, v2

    .line 3468
    .local v1, "homeDelegatorAllowed":Z
    :goto_1f
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v4}, Lcom/android/server/inputmethod/HandwritingModeController;->getDelegatorPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    nop

    if-nez v4, :cond_3f

    if-eqz v1, :cond_36

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    .line 3470
    invoke-virtual {v4}, Lcom/android/server/inputmethod/HandwritingModeController;->isDelegatorFromDefaultHomePackage()Z

    move-result v4

    if-nez v4, :cond_3f

    .line 3471
    :cond_36
    const-string v3, "InputMethodManagerService"

    const-string v4, "Delegator package does not match. Ignoring startStylusHandwriting"

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3473
    monitor-exit v0

    return v2

    .line 3475
    :cond_3f
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v4}, Lcom/android/server/inputmethod/HandwritingModeController;->getDelegatePackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_54

    .line 3476
    const-string v3, "InputMethodManagerService"

    const-string v4, "Delegate package does not match. Ignoring startStylusHandwriting"

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3478
    monitor-exit v0

    return v2

    .line 3475
    :cond_54
    nop

    .line 3480
    .end local v1    # "homeDelegatorAllowed":Z
    monitor-exit v0

    .line 3481
    return v3

    .line 3480
    :goto_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_3 .. :try_end_58} :catchall_15

    throw v1
.end method


# virtual methods
.method public acceptStylusHandwritingDelegation(Lcom/android/internal/inputmethod/IInputMethodClient;ILjava/lang/String;Ljava/lang/String;I)Z
    .registers 10
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "delegatePackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "delegatorPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "flags"    # I

    .line 3431
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->isStylusHandwritingEnabled(Landroid/content/Context;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_20

    .line 3432
    const-string v0, "InputMethodManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can not accept stylus handwriting delegation. Stylus handwriting pref is disabled for user: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3434
    return v1

    .line 3436
    :cond_20
    invoke-direct {p0, p1, p3, p4, p5}, Lcom/android/server/inputmethod/InputMethodManagerService;->verifyDelegator(Lcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_27

    .line 3437
    return v1

    .line 3439
    :cond_27
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3440
    :try_start_2a
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/HandwritingModeController;->isDelegationUsingConnectionlessFlow()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_46

    .line 3441
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v2

    .line 3442
    .local v2, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-nez v2, :cond_3d

    .line 3443
    monitor-exit v0

    return v1

    .line 3450
    .end local v2    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :catchall_3b
    move-exception v1

    goto :goto_4b

    .line 3445
    .restart local v2    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :cond_3d
    invoke-virtual {v2}, Lcom/android/server/inputmethod/IInputMethodInvoker;->commitHandwritingDelegationTextIfAvailable()V

    .line 3446
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/HandwritingModeController;->clearPendingHandwritingDelegation()V

    .line 3447
    .end local v2    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    goto :goto_49

    .line 3448
    :cond_46
    invoke-direct {p0, p1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;Z)V

    .line 3450
    :goto_49
    monitor-exit v0

    .line 3451
    return v3

    .line 3450
    :goto_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_2a .. :try_end_4c} :catchall_3b

    throw v1
.end method

.method public acceptStylusHandwritingDelegationAsync(Lcom/android/internal/inputmethod/IInputMethodClient;ILjava/lang/String;Ljava/lang/String;ILcom/android/internal/inputmethod/IBooleanListener;)V
    .registers 11
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "delegatePackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "delegatorPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "flags"    # I
    .param p6, "callback"    # Lcom/android/internal/inputmethod/IBooleanListener;

    .line 3414
    invoke-virtual/range {p0 .. p5}, Lcom/android/server/inputmethod/InputMethodManagerService;->acceptStylusHandwritingDelegation(Lcom/android/internal/inputmethod/IInputMethodClient;ILjava/lang/String;Ljava/lang/String;I)Z

    move-result v0

    .line 3417
    .local v0, "result":Z
    :try_start_4
    invoke-interface {p6, v0}, Lcom/android/internal/inputmethod/IBooleanListener;->onResult(Z)V
    :try_end_7
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_7} :catch_8

    .line 3421
    goto :goto_22

    .line 3418
    :catch_8
    move-exception v1

    .line 3419
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to report result="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "InputMethodManagerService"

    invoke-static {v3, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3420
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 3422
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_22
    return-void
.end method

.method public addClient(Lcom/android/internal/inputmethod/IInputMethodClient;Lcom/android/internal/inputmethod/IRemoteInputConnection;I)V
    .registers 14
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "inputConnection"    # Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .param p3, "selfReportedDisplayId"    # I

    .line 1866
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 1867
    .local v6, "callerUid":I
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v7

    .line 1868
    .local v7, "callerPid":I
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    .line 1869
    invoke-static {p1, v0}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->create(Lcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/Handler;)Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    move-result-object v8

    .line 1870
    .local v8, "clientInvoker":Lcom/android/server/inputmethod/IInputMethodClientInvoker;
    const-class v9, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v9

    .line 1871
    :try_start_11
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    move-object v1, v8

    move-object v2, p2

    move v3, p3

    move v4, v6

    move v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/inputmethod/ClientController;->addClient(Lcom/android/server/inputmethod/IInputMethodClientInvoker;Lcom/android/internal/inputmethod/IRemoteInputConnection;III)Lcom/android/server/inputmethod/ClientState;

    .line 1873
    monitor-exit v9

    .line 1874
    return-void

    .line 1873
    :catchall_1d
    move-exception v0

    monitor-exit v9
    :try_end_1f
    .catchall {:try_start_11 .. :try_end_1f} :catchall_1d

    throw v0
.end method

.method public addVirtualStylusIdForTestSession(Lcom/android/internal/inputmethod/IInputMethodClient;)V
    .registers 7
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;

    .line 4474
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4475
    .local v0, "uid":I
    const-class v1, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v1

    .line 4476
    :try_start_7
    const-string v2, "addVirtualStylusIdForTestSession"

    const/4 v3, 0x0

    invoke-direct {p0, v0, p1, v2, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 4478
    monitor-exit v1

    return-void

    .line 4487
    :catchall_12
    move-exception v2

    goto :goto_2d

    .line 4480
    :cond_14
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_12

    .line 4483
    .local v2, "ident":J
    :try_start_18
    sget-object v4, Lcom/android/server/inputmethod/InputMethodManagerService;->VIRTUAL_STYLUS_ID_FOR_TEST:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-direct {p0, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->addStylusDeviceIdLocked(I)V
    :try_end_21
    .catchall {:try_start_18 .. :try_end_21} :catchall_27

    .line 4485
    :try_start_21
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4486
    nop

    .line 4487
    .end local v2    # "ident":J
    monitor-exit v1

    .line 4488
    return-void

    .line 4485
    .restart local v2    # "ident":J
    :catchall_27
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4486
    nop

    .end local v0    # "uid":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    throw v4

    .line 4487
    .end local v2    # "ident":J
    .restart local v0    # "uid":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    :goto_2d
    monitor-exit v1
    :try_end_2e
    .catchall {:try_start_21 .. :try_end_2e} :catchall_12

    throw v2
.end method

.method attachNewInputLocked(IZ)Lcom/android/internal/inputmethod/InputBindResult;
    .registers 29
    .param p1, "startInputReason"    # I
    .param p2, "initial"    # Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2009
    move-object/from16 v7, p0

    iget v8, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 2010
    .local v8, "userId":I
    invoke-virtual {v7, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v9

    .line 2011
    .local v9, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    iget-boolean v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    const/4 v10, 0x1

    if-nez v0, :cond_1a

    .line 2012
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurMethod()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    iget-object v1, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ClientState;->mBinding:Landroid/view/inputmethod/InputBinding;

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/IInputMethodInvoker;->bindInput(Landroid/view/inputmethod/InputBinding;)V

    .line 2013
    iput-boolean v10, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    .line 2016
    :cond_1a
    xor-int/lit8 v17, p2, 0x1

    .line 2017
    .local v17, "restarting":Z
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    move-object v6, v0

    .line 2018
    .local v6, "startInputToken":Landroid/os/Binder;
    new-instance v0, Lcom/android/server/inputmethod/StartInputInfo;

    iget v12, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 2019
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurToken()Landroid/os/IBinder;

    move-result-object v13

    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurTokenDisplayId()I

    move-result v14

    .line 2020
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v15

    iget-object v1, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget v1, v1, Lcom/android/server/inputmethod/ClientState;->mUid:I

    .line 2021
    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v18

    iget-object v1, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget v1, v1, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    iget-object v2, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    iget-object v3, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    iget-object v4, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget v4, v4, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowSoftInputMode:I

    .line 2024
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v23

    move-object v11, v0

    move/from16 v16, p1

    move/from16 v19, v1

    move-object/from16 v20, v2

    move-object/from16 v21, v3

    move/from16 v22, v4

    invoke-direct/range {v11 .. v23}, Lcom/android/server/inputmethod/StartInputInfo;-><init>(ILandroid/os/IBinder;ILjava/lang/String;IZIILandroid/os/IBinder;Landroid/view/inputmethod/EditorInfo;II)V

    .line 2025
    .local v11, "info":Lcom/android/server/inputmethod/StartInputInfo;
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTargetWindowMap:Ljava/util/WeakHashMap;

    iget-object v1, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-virtual {v0, v6, v1}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2026
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mStartInputHistory:Lcom/android/server/inputmethod/StartInputHistory;

    invoke-virtual {v0, v11}, Lcom/android/server/inputmethod/StartInputHistory;->addEntry(Lcom/android/server/inputmethod/StartInputInfo;)V

    .line 2033
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget v0, v0, Lcom/android/server/inputmethod/ClientState;->mUid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    if-ne v8, v0, :cond_86

    .line 2034
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 2035
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurMethodUid()I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    iget-object v1, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget v4, v1, Lcom/android/server/inputmethod/ClientState;->mUid:I

    .line 2034
    const/4 v2, 0x0

    const/4 v5, 0x1

    move v1, v8

    invoke-virtual/range {v0 .. v5}, Landroid/content/pm/PackageManagerInternal;->grantImplicitAccess(ILandroid/content/Intent;IIZ)V

    .line 2039
    :cond_86
    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodNavButtonFlagsLocked()I

    move-result v12

    .line 2040
    .local v12, "navButtonFlags":I
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v13, v0, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    .line 2041
    .local v13, "session":Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;
    invoke-virtual {v7, v13}, Lcom/android/server/inputmethod/InputMethodManagerService;->setEnabledSessionLocked(Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;)V

    .line 2042
    iget-object v0, v13, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mMethod:Lcom/android/server/inputmethod/IInputMethodInvoker;

    iget-object v1, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurInputConnection:Lcom/android/internal/inputmethod/IRemoteInputConnection;

    iget-object v2, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurEditorInfo:Landroid/view/inputmethod/EditorInfo;

    iget-object v3, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurImeDispatcher:Landroid/window/ImeOnBackInvokedDispatcher;

    move-object/from16 v18, v0

    move-object/from16 v19, v6

    move-object/from16 v20, v1

    move-object/from16 v21, v2

    move/from16 v22, v17

    move/from16 v23, v12

    move-object/from16 v24, v3

    invoke-virtual/range {v18 .. v24}, Lcom/android/server/inputmethod/IInputMethodInvoker;->startInput(Landroid/os/IBinder;Lcom/android/internal/inputmethod/IRemoteInputConnection;Landroid/view/inputmethod/EditorInfo;ZILandroid/window/ImeOnBackInvokedDispatcher;)V

    .line 2044
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    const/4 v14, 0x0

    if-eqz v0, :cond_ce

    .line 2045
    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isShowRequestedForCurrentWindow()Z

    move-result v0

    if-eqz v0, :cond_cb

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v0, :cond_cb

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    if-eqz v0, :cond_cb

    .line 2047
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-virtual {v7, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->showSoftInputInternal(Landroid/os/IBinder;)Z

    move-object/from16 v16, v6

    goto :goto_fd

    .line 2045
    :cond_cb
    move-object/from16 v16, v6

    goto :goto_fd

    .line 2050
    :cond_ce
    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isShowRequestedForCurrentWindow()Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 2053
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    if-eqz v0, :cond_dc

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    move-object v2, v0

    goto :goto_e2

    .line 2054
    :cond_dc
    const/4 v0, 0x2

    invoke-direct {v7, v10, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->createStatsTokenForFocusedClient(ZI)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v0

    move-object v2, v0

    :goto_e2
    nop

    .line 2056
    .local v2, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    iput-object v14, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    .line 2057
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    .line 2058
    invoke-virtual {v0}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getShowFlags()I

    move-result v3

    .line 2057
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v15, 0x2

    move-object/from16 v0, p0

    move-object/from16 v16, v6

    .end local v6    # "startInputToken":Landroid/os/Binder;
    .local v16, "startInputToken":Landroid/os/Binder;
    move v6, v15

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->showCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z

    goto :goto_fd

    .line 2050
    .end local v2    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local v16    # "startInputToken":Landroid/os/Binder;
    .restart local v6    # "startInputToken":Landroid/os/Binder;
    :cond_fb
    move-object/from16 v16, v6

    .line 2063
    .end local v6    # "startInputToken":Landroid/os/Binder;
    .restart local v16    # "startInputToken":Landroid/os/Binder;
    :goto_fd
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurId()Ljava/lang/String;

    move-result-object v0

    .line 2064
    .local v0, "curId":Ljava/lang/String;
    invoke-static {v8}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 2065
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v1

    .line 2066
    .local v1, "curInputMethodInfo":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v1, :cond_118

    .line 2067
    invoke-virtual {v1}, Landroid/view/inputmethod/InputMethodInfo;->suppressesSpellChecker()Z

    move-result v2

    if-eqz v2, :cond_118

    :goto_115
    move/from16 v25, v10

    goto :goto_11a

    :cond_118
    const/4 v10, 0x0

    goto :goto_115

    :goto_11a
    nop

    .line 2068
    .local v25, "suppressesSpellChecker":Z
    iget-object v2, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    .line 2069
    invoke-direct {v7, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->createAccessibilityInputMethodSessions(Landroid/util/SparseArray;)Landroid/util/SparseArray;

    move-result-object v2

    .line 2070
    .local v2, "accessibilityInputMethodSessions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;>;"
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsStylusHandwriting()Z

    move-result v3

    if-eqz v3, :cond_139

    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hasSupportedStylusLocked()Z

    move-result v3

    if-eqz v3, :cond_139

    .line 2071
    iget-object v3, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    new-instance v4, Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer;

    invoke-direct {v4, v7, v14}, Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$InkWindowInitializer-IA;)V

    invoke-virtual {v3, v4}, Lcom/android/server/inputmethod/HandwritingModeController;->setInkWindowInitializer(Ljava/lang/Runnable;)V

    .line 2073
    :cond_139
    new-instance v3, Lcom/android/internal/inputmethod/InputBindResult;

    iget-object v4, v13, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    .line 2075
    iget-object v5, v13, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mChannel:Landroid/view/InputChannel;

    if-eqz v5, :cond_147

    iget-object v5, v13, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mChannel:Landroid/view/InputChannel;

    invoke-virtual {v5}, Landroid/view/InputChannel;->dup()Landroid/view/InputChannel;

    move-result-object v14

    :cond_147
    move-object/from16 v22, v14

    .line 2076
    invoke-virtual {v9}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v24

    const/16 v19, 0x0

    move-object/from16 v18, v3

    move-object/from16 v20, v4

    move-object/from16 v21, v2

    move-object/from16 v23, v0

    invoke-direct/range {v18 .. v25}, Lcom/android/internal/inputmethod/InputBindResult;-><init>(ILcom/android/internal/inputmethod/IInputMethodSession;Landroid/util/SparseArray;Landroid/view/InputChannel;Ljava/lang/String;IZ)V

    .line 2073
    return-object v3
.end method

.method clearClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V
    .registers 4
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2582
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 2583
    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;

    invoke-direct {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->finishSessionForAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;)V

    .line 2582
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_17
    nop

    .line 2585
    .end local v0    # "i":I
    iget-object v0, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 2586
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequestedForAccessibility:Z

    .line 2587
    return-void
.end method

.method clearClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;I)V
    .registers 5
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
    .param p2, "id"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2591
    iget-object v0, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;

    .line 2592
    .local v0, "session":Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;
    if-eqz v0, :cond_12

    .line 2593
    invoke-direct {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->finishSessionForAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;)V

    .line 2594
    iget-object v1, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->remove(I)V

    .line 2596
    :cond_12
    return-void
.end method

.method clearClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V
    .registers 3
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2575
    iget-object v0, p1, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    invoke-direct {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->finishSessionLocked(Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;)V

    .line 2576
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    .line 2577
    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequested:Z

    .line 2578
    return-void
.end method

.method clearClientSessionsLocked()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2633
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 2635
    new-instance v0, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    .line 2639
    .local v0, "clearClientSession":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/inputmethod/ClientState;>;"
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-virtual {v1, v0}, Lcom/android/server/inputmethod/ClientController;->forAllClients(Ljava/util/function/Consumer;)V

    .line 2641
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    invoke-direct {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->finishSessionLocked(Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;)V

    .line 2642
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_16
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_2c

    .line 2643
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;

    invoke-direct {p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->finishSessionForAccessibilityLocked(Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;)V

    .line 2642
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    :cond_2c
    nop

    .line 2645
    .end local v1    # "i":I
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    .line 2646
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 2647
    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleNotifyImeUidToAudioService(I)V

    .line 2649
    .end local v0    # "clearClientSession":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/inputmethod/ClientState;>;"
    :cond_39
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideStatusBarIconLocked()V

    .line 2650
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    .line 2651
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/WindowManagerInternal;->setDismissImeOnBackKeyPressed(Z)V

    .line 2652
    return-void
.end method

.method clearInputShownLocked()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1990
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->setInputShown(Z)V

    .line 1991
    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 6072
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "InputMethodManagerService"

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 6074
    :cond_b
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPriorityDumper:Lcom/android/server/utils/PriorityDump$PriorityDumper;

    invoke-static {v0, p1, p2, p3}, Lcom/android/server/utils/PriorityDump;->dump(Lcom/android/server/utils/PriorityDump$PriorityDumper;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 6075
    return-void
.end method

.method experimentalInitializeVisibleBackgroundUserLocked(I)V
    .registers 7
    .param p1, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2950
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 2954
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsStr()Ljava/lang/String;

    move-result-object v1

    .line 2955
    .local v1, "enabledImeIdsStr":Ljava/lang/String;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/inputmethod/InputMethodInfo;

    .line 2956
    .local v3, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->isSystem()Z

    move-result v4

    if-nez v4, :cond_23

    .line 2957
    return-void

    .line 2959
    :cond_23
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/android/server/inputmethod/InputMethodUtils;->concatEnabledImeIds(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2960
    .end local v3    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    goto :goto_10

    .line 2961
    :cond_30
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsStr()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3d

    .line 2962
    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/InputMethodSettings;->putEnabledInputMethodsStr(Ljava/lang/String;)V

    .line 2966
    :cond_3d
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v2

    .line 2967
    .local v2, "id":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5a

    .line 2968
    nop

    .line 2969
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v3

    .line 2968
    invoke-static {v3}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getMostApplicableDefaultIME(Ljava/util/List;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v3

    .line 2970
    .restart local v3    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-nez v3, :cond_53

    .line 2971
    return-void

    .line 2973
    :cond_53
    invoke-virtual {v3}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v2

    .line 2974
    invoke-virtual {v0, v2}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedInputMethod(Ljava/lang/String;)V

    .line 2976
    .end local v3    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_5a
    return-void
.end method

.method public getClientStateLocked(Lcom/android/internal/inputmethod/IInputMethodClient;)Lcom/android/server/inputmethod/ClientState;
    .registers 4
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1909
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-interface {p1}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/ClientController;->getClient(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ClientState;

    move-result-object v0

    return-object v0
.end method

.method getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 627
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurMethod()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    return-object v0
.end method

.method getCurTokenDisplayIdLocked()I
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 611
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurTokenDisplayId()I

    move-result v0

    return v0
.end method

.method getCurTokenLocked()Landroid/os/IBinder;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 603
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurToken()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method getCurrentImeUserIdLocked()I
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1332
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    return v0
.end method

.method public getCurrentInputMethodInfoAsUser(I)Landroid/view/inputmethod/InputMethodInfo;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1613
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p1, :cond_e

    .line 1614
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1617
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1618
    :try_start_11
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryDefaultInputMethodForUserIdLocked(I)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1619
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_17

    throw v1
.end method

.method public getCurrentInputMethodSubtype(I)Landroid/view/inputmethod/InputMethodSubtype;
    .registers 5
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 5521
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p1, :cond_e

    .line 5522
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 5525
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 5526
    :try_start_11
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-ne v1, p1, :cond_1d

    .line 5528
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurrentInputMethodSubtypeLocked()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 5533
    :catchall_1b
    move-exception v1

    goto :goto_27

    .line 5531
    :cond_1d
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 5532
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getCurrentInputMethodSubtypeForNonCurrentUsers()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v1

    monitor-exit v0

    .line 5531
    return-object v1

    .line 5533
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_11 .. :try_end_28} :catchall_1b

    throw v1
.end method

.method getCurrentInputMethodSubtypeLocked()Landroid/view/inputmethod/InputMethodSubtype;
    .registers 7
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5556
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5557
    .local v0, "userId":I
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v1

    .line 5558
    .local v1, "selectedMethodId":Ljava/lang/String;
    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 5559
    return-object v2

    .line 5561
    :cond_e
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v3

    .line 5562
    .local v3, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v4

    .line 5563
    .local v4, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v4, :cond_22

    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeCount()I

    move-result v5

    if-nez v5, :cond_23

    :cond_22
    goto :goto_34

    .line 5566
    :cond_23
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v2

    .line 5567
    .local v2, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    nop

    .line 5568
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v5

    .line 5567
    invoke-static {v4, v3, v5}, Lcom/android/server/inputmethod/SubtypeUtils;->getCurrentInputMethodSubtype(Landroid/view/inputmethod/InputMethodInfo;Lcom/android/server/inputmethod/InputMethodSettings;Landroid/view/inputmethod/InputMethodSubtype;)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v5

    .line 5569
    .local v5, "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    invoke-virtual {v2, v5}, Lcom/android/server/inputmethod/InputMethodBindingController;->setCurrentSubtype(Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 5570
    return-object v5

    .line 5564
    .end local v2    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v5    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_34
    return-object v2
.end method

.method public getEnabledInputMethodList(I)Lcom/android/internal/inputmethod/InputMethodInfoSafeList;
    .registers 8
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1652
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_e

    .line 1653
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1656
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1657
    :try_start_11
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {p1, v2, v1}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v2

    .line 1659
    .local v2, "resolvedUserIds":[I
    array-length v3, v2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_23

    .line 1660
    invoke-static {v1}, Lcom/android/internal/inputmethod/InputMethodInfoSafeList;->create(Ljava/util/List;)Lcom/android/internal/inputmethod/InputMethodInfoSafeList;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1670
    .end local v2    # "resolvedUserIds":[I
    :catchall_21
    move-exception v1

    goto :goto_41

    .line 1662
    .restart local v2    # "resolvedUserIds":[I
    :cond_23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1663
    .local v1, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_21

    .line 1665
    .local v3, "ident":J
    const/4 v5, 0x0

    :try_start_2c
    aget v5, v2, v5

    .line 1666
    invoke-direct {p0, v5, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getEnabledInputMethodListLocked(II)Ljava/util/List;

    move-result-object v5

    .line 1665
    invoke-static {v5}, Lcom/android/internal/inputmethod/InputMethodInfoSafeList;->create(Ljava/util/List;)Lcom/android/internal/inputmethod/InputMethodInfoSafeList;

    move-result-object v5
    :try_end_36
    .catchall {:try_start_2c .. :try_end_36} :catchall_3b

    .line 1668
    :try_start_36
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v0

    .line 1665
    return-object v5

    .line 1668
    :catchall_3b
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1669
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "userId":I
    throw v5

    .line 1670
    .end local v1    # "callingUid":I
    .end local v2    # "resolvedUserIds":[I
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "userId":I
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_36 .. :try_end_42} :catchall_21

    throw v1
.end method

.method public getEnabledInputMethodListLegacy(I)Ljava/util/List;
    .registers 8
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation

    .line 1703
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_e

    .line 1704
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1707
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1708
    :try_start_11
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {p1, v2, v1}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v1

    .line 1710
    .local v1, "resolvedUserIds":[I
    array-length v2, v1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_23

    .line 1711
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 1720
    .end local v1    # "resolvedUserIds":[I
    :catchall_21
    move-exception v1

    goto :goto_3d

    .line 1713
    .restart local v1    # "resolvedUserIds":[I
    :cond_23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1714
    .local v2, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_21

    .line 1716
    .local v3, "ident":J
    const/4 v5, 0x0

    :try_start_2c
    aget v5, v1, v5

    invoke-direct {p0, v5, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getEnabledInputMethodListLocked(II)Ljava/util/List;

    move-result-object v5
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_37

    .line 1718
    :try_start_32
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v0

    .line 1716
    return-object v5

    .line 1718
    :catchall_37
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1719
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "userId":I
    throw v5

    .line 1720
    .end local v1    # "resolvedUserIds":[I
    .end local v2    # "callingUid":I
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "userId":I
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_32 .. :try_end_3e} :catchall_21

    throw v1
.end method

.method public getEnabledInputMethodSubtypeList(Ljava/lang/String;ZI)Lcom/android/internal/inputmethod/InputMethodSubtypeSafeList;
    .registers 9
    .param p1, "imiId"    # Ljava/lang/String;
    .param p2, "allowsImplicitlyEnabledSubtypes"    # Z
    .param p3, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1807
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p3, :cond_e

    .line 1808
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1812
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1813
    :try_start_11
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1814
    .local v1, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_19
    .catchall {:try_start_11 .. :try_end_19} :catchall_27

    .line 1816
    .local v2, "ident":J
    nop

    .line 1817
    :try_start_1a
    invoke-direct {p0, p1, p2, p3, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getEnabledInputMethodSubtypeListLocked(Ljava/lang/String;ZII)Ljava/util/List;

    move-result-object v4

    .line 1816
    invoke-static {v4}, Lcom/android/internal/inputmethod/InputMethodSubtypeSafeList;->create(Ljava/util/List;)Lcom/android/internal/inputmethod/InputMethodSubtypeSafeList;

    move-result-object v4
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_29

    .line 1820
    :try_start_22
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v0

    .line 1816
    return-object v4

    .line 1822
    .end local v1    # "callingUid":I
    .end local v2    # "ident":J
    :catchall_27
    move-exception v1

    goto :goto_2f

    .line 1820
    .restart local v1    # "callingUid":I
    .restart local v2    # "ident":J
    :catchall_29
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1821
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "imiId":Ljava/lang/String;
    .end local p2    # "allowsImplicitlyEnabledSubtypes":Z
    .end local p3    # "userId":I
    throw v4

    .line 1822
    .end local v1    # "callingUid":I
    .end local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "imiId":Ljava/lang/String;
    .restart local p2    # "allowsImplicitlyEnabledSubtypes":Z
    .restart local p3    # "userId":I
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_22 .. :try_end_30} :catchall_27

    throw v1
.end method

.method public getImeTrackerService()Lcom/android/internal/inputmethod/IImeTracker;
    .registers 2

    .line 6765
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTrackerService:Lcom/android/server/inputmethod/ImeTrackerService;

    return-object v0
.end method

.method getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;
    .registers 3
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 501
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getUserData(I)Lcom/android/server/inputmethod/UserDataRepository$UserData;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/inputmethod/UserDataRepository$UserData;->mBindingController:Lcom/android/server/inputmethod/InputMethodBindingController;

    return-object v0
.end method

.method public getInputMethodList(II)Lcom/android/internal/inputmethod/InputMethodInfoSafeList;
    .registers 9
    .param p1, "userId"    # I
    .param p2, "directBootAwareness"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1627
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_e

    .line 1628
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1631
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1632
    :try_start_11
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {p1, v2, v1}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v2

    .line 1634
    .local v2, "resolvedUserIds":[I
    array-length v3, v2

    const/4 v4, 0x1

    if-eq v3, v4, :cond_23

    .line 1635
    invoke-static {v1}, Lcom/android/internal/inputmethod/InputMethodInfoSafeList;->create(Ljava/util/List;)Lcom/android/internal/inputmethod/InputMethodInfoSafeList;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 1645
    .end local v2    # "resolvedUserIds":[I
    :catchall_21
    move-exception v1

    goto :goto_41

    .line 1637
    .restart local v2    # "resolvedUserIds":[I
    :cond_23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1638
    .local v1, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_21

    .line 1640
    .local v3, "ident":J
    const/4 v5, 0x0

    :try_start_2c
    aget v5, v2, v5

    invoke-direct {p0, v5, p2, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodListLocked(III)Ljava/util/List;

    move-result-object v5

    invoke-static {v5}, Lcom/android/internal/inputmethod/InputMethodInfoSafeList;->create(Ljava/util/List;)Lcom/android/internal/inputmethod/InputMethodInfoSafeList;

    move-result-object v5
    :try_end_36
    .catchall {:try_start_2c .. :try_end_36} :catchall_3b

    .line 1643
    :try_start_36
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v0

    .line 1640
    return-object v5

    .line 1643
    :catchall_3b
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1644
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "userId":I
    .end local p2    # "directBootAwareness":I
    throw v5

    .line 1645
    .end local v1    # "callingUid":I
    .end local v2    # "resolvedUserIds":[I
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "directBootAwareness":I
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_36 .. :try_end_42} :catchall_21

    throw v1
.end method

.method public getInputMethodListLegacy(II)Ljava/util/List;
    .registers 9
    .param p1, "userId"    # I
    .param p2, "directBootAwareness"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation

    .line 1678
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_e

    .line 1679
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1682
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1683
    :try_start_11
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {p1, v2, v1}, Lcom/android/server/inputmethod/InputMethodUtils;->resolveUserId(IILjava/io/PrintWriter;)[I

    move-result-object v1

    .line 1685
    .local v1, "resolvedUserIds":[I
    array-length v2, v1

    const/4 v3, 0x1

    if-eq v2, v3, :cond_23

    .line 1686
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v2

    monitor-exit v0

    return-object v2

    .line 1696
    .end local v1    # "resolvedUserIds":[I
    :catchall_21
    move-exception v1

    goto :goto_3d

    .line 1688
    .restart local v1    # "resolvedUserIds":[I
    :cond_23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    .line 1689
    .local v2, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_2b
    .catchall {:try_start_11 .. :try_end_2b} :catchall_21

    .line 1691
    .local v3, "ident":J
    const/4 v5, 0x0

    :try_start_2c
    aget v5, v1, v5

    invoke-direct {p0, v5, p2, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodListLocked(III)Ljava/util/List;

    move-result-object v5
    :try_end_32
    .catchall {:try_start_2c .. :try_end_32} :catchall_37

    .line 1694
    :try_start_32
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v0

    .line 1691
    return-object v5

    .line 1694
    :catchall_37
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1695
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "userId":I
    .end local p2    # "directBootAwareness":I
    throw v5

    .line 1696
    .end local v1    # "resolvedUserIds":[I
    .end local v2    # "callingUid":I
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "directBootAwareness":I
    :goto_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_32 .. :try_end_3e} :catchall_21

    throw v1
.end method

.method public getInputMethodWindowVisibleHeight(Lcom/android/internal/inputmethod/IInputMethodClient;)I
    .registers 4
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 4339
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4340
    .local v0, "callingUid":I
    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, v0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;ILcom/android/internal/inputmethod/IInputMethodClient;)V

    invoke-static {v1}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public getLastInputMethodSubtype(I)Landroid/view/inputmethod/InputMethodSubtype;
    .registers 5
    .param p1, "userId"    # I

    .line 4231
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p1, :cond_e

    .line 4232
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4235
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4236
    :try_start_11
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getLastInputMethodSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 4237
    :catchall_1b
    move-exception v1

    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_1b

    throw v1
.end method

.method getSelectedMethodIdLocked()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 521
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getUserData(I)Lcom/android/server/inputmethod/UserDataRepository$UserData;
    .registers 3
    .param p1, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 495
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserDataRepository:Lcom/android/server/inputmethod/UserDataRepository;

    invoke-virtual {v0, p1}, Lcom/android/server/inputmethod/UserDataRepository;->getOrCreate(I)Lcom/android/server/inputmethod/UserDataRepository$UserData;

    move-result-object v0

    return-object v0
.end method

.method getVisibilityApplier()Lcom/android/server/inputmethod/ImeVisibilityApplier;
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 4833
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4834
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    monitor-exit v0

    return-object v1

    .line 4835
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public handleMessage(Landroid/os/Message;)Z
    .registers 20
    .param p1, "msg"    # Landroid/os/Message;

    .line 4899
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget v0, v2, Landroid/os/Message;->what:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_292

    .line 5098
    return v3

    .line 5023
    :sswitch_c
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mAudioManagerInternal:Landroid/media/AudioManagerInternal;

    if-nez v0, :cond_1a

    .line 5024
    const-class v0, Landroid/media/AudioManagerInternal;

    invoke-static {v0}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManagerInternal;

    iput-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mAudioManagerInternal:Landroid/media/AudioManagerInternal;

    .line 5026
    :cond_1a
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mAudioManagerInternal:Landroid/media/AudioManagerInternal;

    if-eqz v0, :cond_25

    .line 5027
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mAudioManagerInternal:Landroid/media/AudioManagerInternal;

    iget v3, v2, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v3}, Landroid/media/AudioManagerInternal;->setInputMethodServiceUid(I)V

    .line 5029
    :cond_25
    return v4

    .line 5014
    :sswitch_26
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5015
    .local v0, "userId":I
    iget-object v3, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    .line 5016
    .local v3, "imes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    iget-object v5, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mInputMethodListListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v6, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v6, v3, v0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda9;-><init>(Ljava/util/List;I)V

    invoke-virtual {v5, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 5018
    return v4

    .line 5009
    .end local v0    # "userId":I
    .end local v3    # "imes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    :sswitch_37
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5010
    .restart local v0    # "userId":I
    invoke-virtual {v1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->onUnlockUser(I)V

    .line 5011
    return v4

    .line 5003
    .end local v0    # "userId":I
    :sswitch_3d
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    iget v5, v2, Landroid/os/Message;->arg1:I

    if-ne v5, v4, :cond_44

    move v3, v4

    :cond_44
    invoke-virtual {v0, v3}, Lcom/android/server/inputmethod/InputMethodMenuController;->handleHardKeyboardStatusChange(Z)V

    .line 5004
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 5005
    :try_start_4a
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->sendOnNavButtonFlagsChangedLocked()V

    .line 5006
    monitor-exit v5

    .line 5007
    return v4

    .line 5006
    :catchall_4f
    move-exception v0

    monitor-exit v5
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_4f

    throw v0

    .line 4998
    :sswitch_52
    iget v0, v2, Landroid/os/Message;->arg1:I

    if-eqz v0, :cond_57

    move v3, v4

    :cond_57
    invoke-direct {v1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->handleSetInteractive(Z)V

    .line 4999
    return v4

    .line 5046
    :sswitch_5b
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 5047
    :try_start_5e
    iget v0, v2, Landroid/os/Message;->arg1:I

    .line 5048
    .restart local v0    # "userId":I
    iget-object v6, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v6, Landroid/util/Pair;

    iget-object v6, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .line 5049
    .local v6, "delegate":Ljava/lang/String;
    iget-object v7, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    .line 5050
    .local v7, "delegator":Ljava/lang/String;
    iget-object v8, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v8, v0, v6, v7, v3}, Lcom/android/server/inputmethod/HandwritingModeController;->prepareStylusHandwritingDelegation(ILjava/lang/String;Ljava/lang/String;Z)V

    .line 5052
    .end local v0    # "userId":I
    .end local v6    # "delegate":Ljava/lang/String;
    .end local v7    # "delegator":Ljava/lang/String;
    monitor-exit v5

    .line 5053
    return v4

    .line 5052
    :catchall_77
    move-exception v0

    monitor-exit v5
    :try_end_79
    .catchall {:try_start_5e .. :try_end_79} :catchall_77

    throw v0

    .line 5090
    :sswitch_7a
    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 5091
    :try_start_7d
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    .line 5092
    .local v0, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v0, :cond_89

    .line 5093
    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodInvoker;->removeStylusHandwritingWindow()V

    goto :goto_89

    .line 5095
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :catchall_87
    move-exception v0

    goto :goto_8b

    :cond_89
    :goto_89
    monitor-exit v3

    .line 5096
    return v4

    .line 5095
    :goto_8b
    monitor-exit v3
    :try_end_8c
    .catchall {:try_start_7d .. :try_end_8c} :catchall_87

    throw v0

    .line 5082
    :sswitch_8d
    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 5083
    :try_start_90
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    .line 5084
    .restart local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v0, :cond_a8

    iget-object v5, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v5}, Lcom/android/server/inputmethod/HandwritingModeController;->getCurrentRequestId()Ljava/util/OptionalInt;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/OptionalInt;->isPresent()Z

    move-result v5

    if-eqz v5, :cond_a8

    .line 5085
    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodInvoker;->finishStylusHandwriting()V

    goto :goto_a8

    .line 5087
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :catchall_a6
    move-exception v0

    goto :goto_aa

    :cond_a8
    :goto_a8
    monitor-exit v3

    .line 5088
    return v4

    .line 5087
    :goto_aa
    monitor-exit v3
    :try_end_ab
    .catchall {:try_start_90 .. :try_end_ab} :catchall_a6

    throw v0

    .line 5055
    :sswitch_ac
    const-class v3, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v3

    .line 5056
    :try_start_af
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    .line 5057
    .restart local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v0, :cond_bb

    iget-object v5, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v5, v5, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    if-nez v5, :cond_bc

    :cond_bb
    goto :goto_110

    .line 5060
    :cond_bc
    iget v5, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v5

    .line 5061
    .local v5, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    iget-object v6, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    iget v7, v2, Landroid/os/Message;->arg1:I

    iget v8, v2, Landroid/os/Message;->arg2:I

    .line 5065
    invoke-virtual {v5}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurMethodUid()I

    move-result v9

    iget-object v10, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v10, v10, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    .line 5062
    invoke-virtual {v6, v7, v8, v9, v10}, Lcom/android/server/inputmethod/HandwritingModeController;->startHandwritingSession(IIILandroid/os/IBinder;)Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;

    move-result-object v6

    .line 5067
    .local v6, "session":Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;
    if-nez v6, :cond_f2

    .line 5068
    const-string v7, "InputMethodManagerService"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to start handwriting session for requestId: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v9, v2, Landroid/os/Message;->arg1:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5070
    monitor-exit v3

    return v4

    .line 5079
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .end local v5    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v6    # "session":Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;
    :catchall_f0
    move-exception v0

    goto :goto_112

    .line 5073
    .restart local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .restart local v5    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .restart local v6    # "session":Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;
    :cond_f2
    invoke-virtual {v6}, Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;->getRequestId()I

    move-result v7

    .line 5074
    invoke-virtual {v6}, Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;->getHandwritingChannel()Landroid/view/InputChannel;

    move-result-object v8

    invoke-virtual {v6}, Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;->getRecordedEvents()Ljava/util/List;

    move-result-object v9

    .line 5073
    invoke-virtual {v0, v7, v8, v9}, Lcom/android/server/inputmethod/IInputMethodInvoker;->startStylusHandwriting(ILandroid/view/InputChannel;Ljava/util/List;)Z

    move-result v7

    if-nez v7, :cond_10e

    .line 5076
    const-string v7, "InputMethodManagerService"

    const-string v8, "Resetting handwriting mode."

    invoke-static {v7, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5077
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleResetStylusHandwriting()V

    .line 5079
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .end local v5    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v6    # "session":Lcom/android/server/inputmethod/HandwritingModeController$HandwritingSession;
    :cond_10e
    monitor-exit v3

    .line 5080
    return v4

    .line 5058
    .restart local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :goto_110
    monitor-exit v3

    return v4

    .line 5079
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :goto_112
    monitor-exit v3
    :try_end_113
    .catchall {:try_start_af .. :try_end_113} :catchall_f0

    throw v0

    .line 5033
    :sswitch_114
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 5034
    :try_start_117
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 5035
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsStylusHandwriting()Z

    move-result v3

    if-eqz v3, :cond_142

    .line 5036
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v3

    if-eqz v3, :cond_142

    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hasSupportedStylusLocked()Z

    move-result v3

    if-eqz v3, :cond_142

    .line 5037
    const-string v3, "InputMethodManagerService"

    const-string v6, "Initializing Handwriting Spy"

    invoke-static {v3, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5038
    iget-object v3, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v6

    invoke-virtual {v3, v6}, Lcom/android/server/inputmethod/HandwritingModeController;->initializeHandwritingSpy(I)V

    goto :goto_147

    .line 5042
    .end local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :catchall_140
    move-exception v0

    goto :goto_149

    .line 5040
    .restart local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :cond_142
    iget-object v3, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mHwController:Lcom/android/server/inputmethod/HandwritingModeController;

    invoke-virtual {v3}, Lcom/android/server/inputmethod/HandwritingModeController;->reset()V

    .line 5042
    .end local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :goto_147
    monitor-exit v5

    .line 5043
    return v4

    .line 5042
    :goto_149
    monitor-exit v5
    :try_end_14a
    .catchall {:try_start_117 .. :try_end_14a} :catchall_140

    throw v0

    .line 4991
    :sswitch_14b
    iget v0, v2, Landroid/os/Message;->arg1:I

    if-ne v0, v4, :cond_150

    move v3, v4

    :cond_150
    invoke-direct {v1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateImeWindowStatus(Z)V

    .line 4992
    return v4

    .line 4978
    :sswitch_154
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Landroid/os/IBinder;

    .line 4979
    .local v3, "windowToken":Landroid/os/IBinder;
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 4981
    :try_start_15c
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    if-ne v3, v0, :cond_178

    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eqz v0, :cond_178

    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    if-eqz v0, :cond_178

    .line 4983
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    invoke-interface {v0}, Lcom/android/internal/inputmethod/IInputMethodSession;->removeImeSurface()V
    :try_end_173
    .catch Landroid/os/RemoteException; {:try_start_15c .. :try_end_173} :catch_176
    .catchall {:try_start_15c .. :try_end_173} :catchall_174

    goto :goto_178

    .line 4987
    :catchall_174
    move-exception v0

    goto :goto_17b

    .line 4985
    :catch_176
    move-exception v0

    goto :goto_179

    .line 4986
    :cond_178
    :goto_178
    nop

    .line 4987
    :goto_179
    :try_start_179
    monitor-exit v5

    .line 4988
    return v4

    .line 4987
    :goto_17b
    monitor-exit v5
    :try_end_17c
    .catchall {:try_start_179 .. :try_end_17c} :catchall_174

    throw v0

    .line 4966
    .end local v3    # "windowToken":Landroid/os/IBinder;
    :sswitch_17d
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 4968
    :try_start_180
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eqz v0, :cond_19c

    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    if-eqz v0, :cond_19c

    .line 4969
    invoke-direct/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isShowRequestedForCurrentWindow()Z

    move-result v0

    if-nez v0, :cond_19c

    .line 4970
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    invoke-interface {v0}, Lcom/android/internal/inputmethod/IInputMethodSession;->removeImeSurface()V
    :try_end_197
    .catch Landroid/os/RemoteException; {:try_start_180 .. :try_end_197} :catch_19a
    .catchall {:try_start_180 .. :try_end_197} :catchall_198

    goto :goto_19c

    .line 4974
    :catchall_198
    move-exception v0

    goto :goto_19f

    .line 4972
    :catch_19a
    move-exception v0

    goto :goto_19d

    .line 4973
    :cond_19c
    :goto_19c
    nop

    .line 4974
    :goto_19d
    :try_start_19d
    monitor-exit v5

    .line 4975
    return v4

    .line 4974
    :goto_19f
    monitor-exit v5
    :try_end_1a0
    .catchall {:try_start_19d .. :try_end_1a0} :catchall_198

    throw v0

    .line 4951
    :sswitch_1a1
    const-class v5, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v5

    .line 4952
    :try_start_1a4
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_1c8

    .line 4953
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v0, :cond_1d7

    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_1d7

    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v0, :cond_1d7

    .line 4956
    iget-object v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v0, v3}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    goto :goto_1d7

    .line 4963
    :catchall_1c6
    move-exception v0

    goto :goto_1d9

    .line 4959
    :cond_1c8
    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 4960
    .local v0, "reason":I
    iget-object v6, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v6, v6, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-direct {v1, v6, v3, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 4963
    .end local v0    # "reason":I
    :cond_1d7
    :goto_1d7
    monitor-exit v5

    .line 4964
    return v4

    .line 4963
    :goto_1d9
    monitor-exit v5
    :try_end_1da
    .catchall {:try_start_1a4 .. :try_end_1da} :catchall_1c6

    throw v0

    .line 4902
    :sswitch_1db
    iget v5, v2, Landroid/os/Message;->arg2:I

    .line 4903
    .local v5, "displayId":I
    iget v0, v2, Landroid/os/Message;->arg1:I

    packed-switch v0, :pswitch_data_2d0

    .line 4919
    const-string v0, "InputMethodManagerService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown subtype picker mode = "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v6, v2, Landroid/os/Message;->arg1:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4920
    return v3

    .line 4916
    :pswitch_1fb
    const/4 v0, 0x0

    .line 4917
    .local v0, "showAuxSubtypes":Z
    move v9, v0

    goto :goto_20a

    .line 4913
    .end local v0    # "showAuxSubtypes":Z
    :pswitch_1fe
    const/4 v0, 0x1

    .line 4914
    .restart local v0    # "showAuxSubtypes":Z
    move v9, v0

    goto :goto_20a

    .line 4908
    .end local v0    # "showAuxSubtypes":Z
    :pswitch_201
    const-class v6, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v6

    .line 4909
    :try_start_204
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isInputShownLocked()Z

    move-result v0

    .line 4910
    .restart local v0    # "showAuxSubtypes":Z
    monitor-exit v6
    :try_end_209
    .catchall {:try_start_204 .. :try_end_209} :catchall_28e

    .line 4911
    move v9, v0

    .line 4922
    .end local v0    # "showAuxSubtypes":Z
    .local v9, "showAuxSubtypes":Z
    :goto_20a
    const-class v17, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v17

    .line 4923
    :try_start_20d
    iget v0, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4924
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    .line 4925
    .local v0, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    iget-object v6, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-virtual {v6}, Lcom/android/server/wm/WindowManagerInternal;->isKeyguardLocked()Z

    move-result v6
    :try_end_219
    .catchall {:try_start_20d .. :try_end_219} :catchall_28a

    if-eqz v6, :cond_22c

    :try_start_21b
    iget-object v6, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    .line 4926
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v7

    invoke-virtual {v6, v7}, Lcom/android/server/wm/WindowManagerInternal;->isKeyguardSecure(I)Z

    move-result v6
    :try_end_225
    .catchall {:try_start_21b .. :try_end_225} :catchall_229

    if-eqz v6, :cond_22c

    move v6, v4

    goto :goto_22d

    .line 4945
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :catchall_229
    move-exception v0

    move v13, v9

    goto :goto_28c

    .line 4926
    .restart local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_22c
    move v6, v3

    :goto_22d
    move v8, v6

    .line 4927
    .local v8, "isScreenLocked":Z
    :try_start_22e
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v6

    move-object v7, v6

    .line 4928
    .local v7, "lastInputMethodId":Ljava/lang/String;
    nop

    .line 4929
    invoke-virtual {v0, v7}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethodSubtypeId(Ljava/lang/String;)I

    move-result v10

    .line 4931
    .local v10, "lastInputMethodSubtypeId":I
    iget-object v14, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 4934
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v15

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v16

    .line 4932
    const/4 v13, 0x1

    move v11, v9

    move v12, v8

    invoke-static/range {v11 .. v16}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->getSortedInputMethodAndSubtypeList(ZZZLandroid/content/Context;Lcom/android/server/inputmethod/InputMethodMap;I)Ljava/util/List;

    move-result-object v11

    .line 4935
    .local v11, "imList":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;>;"
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v6
    :try_end_24d
    .catchall {:try_start_22e .. :try_end_24d} :catchall_28a

    if-eqz v6, :cond_27b

    .line 4936
    :try_start_24f
    const-string v4, "InputMethodManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Show switching menu failed, imList is empty, showAuxSubtypes: "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " isScreenLocked: "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " userId: "

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4939
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getUserId()I

    move-result v12

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4936
    invoke-static {v4, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4940
    monitor-exit v17
    :try_end_27a
    .catchall {:try_start_24f .. :try_end_27a} :catchall_229

    return v3

    .line 4943
    :cond_27b
    :try_start_27b
    iget-object v6, v1, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;
    :try_end_27d
    .catchall {:try_start_27b .. :try_end_27d} :catchall_28a

    move-object v3, v7

    .end local v7    # "lastInputMethodId":Ljava/lang/String;
    .local v3, "lastInputMethodId":Ljava/lang/String;
    move v7, v9

    move v12, v8

    .end local v8    # "isScreenLocked":Z
    .local v12, "isScreenLocked":Z
    move v8, v5

    move v13, v9

    .end local v9    # "showAuxSubtypes":Z
    .local v13, "showAuxSubtypes":Z
    move-object v9, v3

    :try_start_283
    invoke-virtual/range {v6 .. v11}, Lcom/android/server/inputmethod/InputMethodMenuController;->showInputMethodMenuLocked(ZILjava/lang/String;ILjava/util/List;)V

    .line 4945
    .end local v0    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v3    # "lastInputMethodId":Ljava/lang/String;
    .end local v10    # "lastInputMethodSubtypeId":I
    .end local v11    # "imList":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController$ImeSubtypeListItem;>;"
    .end local v12    # "isScreenLocked":Z
    monitor-exit v17

    .line 4946
    return v4

    .line 4945
    :catchall_288
    move-exception v0

    goto :goto_28c

    .end local v13    # "showAuxSubtypes":Z
    .restart local v9    # "showAuxSubtypes":Z
    :catchall_28a
    move-exception v0

    move v13, v9

    .end local v9    # "showAuxSubtypes":Z
    .restart local v13    # "showAuxSubtypes":Z
    :goto_28c
    monitor-exit v17
    :try_end_28d
    .catchall {:try_start_283 .. :try_end_28d} :catchall_288

    throw v0

    .line 4910
    .end local v13    # "showAuxSubtypes":Z
    :catchall_28e
    move-exception v0

    :try_start_28f
    monitor-exit v6
    :try_end_290
    .catchall {:try_start_28f .. :try_end_290} :catchall_28e

    throw v0

    nop

    :sswitch_data_292
    .sparse-switch
        0x1 -> :sswitch_1db
        0x40b -> :sswitch_1a1
        0x424 -> :sswitch_17d
        0x425 -> :sswitch_154
        0x42e -> :sswitch_14b
        0x442 -> :sswitch_114
        0x44c -> :sswitch_ac
        0x456 -> :sswitch_8d
        0x460 -> :sswitch_7a
        0x46a -> :sswitch_5b
        0xbd6 -> :sswitch_52
        0xfa0 -> :sswitch_3d
        0x1388 -> :sswitch_37
        0x1392 -> :sswitch_26
        0x1b58 -> :sswitch_c
    .end sparse-switch

    :pswitch_data_2d0
    .packed-switch 0x0
        :pswitch_201
        :pswitch_1fe
        :pswitch_1fb
    .end packed-switch
.end method

.method hasAttachedClient()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1978
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method hideCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)Z
    .registers 12
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "resultReceiver"    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "reason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3649
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v0, p2, p3}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->canHideIme(Landroid/view/inputmethod/ImeTracker$Token;I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 3650
    return v1

    .line 3661
    :cond_a
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    .line 3662
    .local v0, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v0, :cond_1d

    .line 3663
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isInputShownLocked()Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_1c

    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    and-int/2addr v2, v3

    if-eqz v2, :cond_1d

    :cond_1c
    goto :goto_1e

    :cond_1d
    move v3, v1

    :goto_1e
    move v2, v3

    .line 3665
    .local v2, "shouldHideSoftInput":Z
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v3, p1, v1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->requestImeVisibility(Landroid/os/IBinder;Z)V

    .line 3666
    const/16 v1, 0xa

    if-eqz v2, :cond_35

    .line 3671
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    invoke-interface {v3, p2, v1}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3672
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    invoke-virtual {v1, p1, p2, p4, p5}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->performHideIme(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;Landroid/os/ResultReceiver;I)V

    goto :goto_3c

    .line 3674
    :cond_35
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    invoke-interface {v3, p2, v1}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3676
    :goto_3c
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    .line 3677
    .local v1, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->setCurrentMethodNotVisible()V

    .line 3678
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v3}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->clearImeShowFlags()V

    .line 3680
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    const/16 v5, 0x8

    invoke-interface {v3, v4, v5}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3681
    const/4 v3, 0x0

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    .line 3682
    return v2
.end method

.method public hideSoftInput(Lcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)Z
    .registers 24
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "windowToken"    # Landroid/os/IBinder;
    .param p3, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "flags"    # I
    .param p5, "resultReceiver"    # Landroid/os/ResultReceiver;
    .param p6, "reason"    # I

    .line 3586
    move-object/from16 v7, p0

    move-object/from16 v8, p3

    move-object/from16 v9, p5

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v10

    .line 3587
    .local v10, "uid":I
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const-string v1, "InputMethodManagerService#hideSoftInput"

    iget-object v2, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/inputmethod/ImeTracing;->triggerManagerServiceDump(Ljava/lang/String;Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;)V

    .line 3589
    const-class v11, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v11

    .line 3590
    :try_start_18
    const-string/jumbo v0, "hideSoftInput"
    :try_end_1b
    .catchall {:try_start_18 .. :try_end_1b} :catchall_b4

    move-object/from16 v12, p1

    :try_start_1d
    invoke-direct {v7, v10, v12, v0, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-nez v0, :cond_3f

    .line 3591
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isInputShownLocked()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 3592
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v8, v2}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    goto :goto_3d

    .line 3625
    :catchall_33
    move-exception v0

    goto/16 :goto_b7

    .line 3595
    :cond_36
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    invoke-interface {v0, v8, v2}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3598
    :goto_3d
    monitor-exit v11

    return v1

    .line 3600
    :cond_3f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_43
    .catchall {:try_start_1d .. :try_end_43} :catchall_33

    move-wide v13, v3

    .line 3602
    .local v13, "ident":J
    const-wide/16 v5, 0x20

    :try_start_46
    const-string v0, "IMMS.hideSoftInput"

    invoke-static {v5, v6, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3604
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_92

    .line 3605
    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v0, :cond_89

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_89

    iget-object v0, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v0, :cond_89

    .line 3607
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isInputShownLocked()Z

    move-result v0

    .line 3609
    .local v0, "wasVisible":Z
    iget-object v3, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v3, v3, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v3, v3, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v3, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    .line 3610
    const/4 v1, 0x1

    if-eqz v9, :cond_80

    .line 3611
    if-eqz v0, :cond_76

    goto :goto_77

    .line 3612
    :cond_76
    move v2, v1

    :goto_77
    nop

    .line 3611
    const/4 v3, 0x0

    invoke-virtual {v9, v2, v3}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V
    :try_end_7c
    .catchall {:try_start_46 .. :try_end_7c} :catchall_7d

    goto :goto_80

    .line 3622
    .end local v0    # "wasVisible":Z
    :catchall_7d
    move-exception v0

    move-wide v15, v5

    goto :goto_ac

    .line 3614
    .restart local v0    # "wasVisible":Z
    :cond_80
    :goto_80
    nop

    .line 3622
    :try_start_81
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3623
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v11

    .line 3614
    return v1

    .line 3616
    .end local v0    # "wasVisible":Z
    :cond_89
    nop

    .line 3622
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3623
    invoke-static {v5, v6}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v11
    :try_end_91
    .catchall {:try_start_81 .. :try_end_91} :catchall_33

    .line 3616
    return v1

    .line 3618
    :cond_92
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-wide v15, v5

    move-object/from16 v5, p5

    move/from16 v6, p6

    :try_start_9f
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)Z

    move-result v0
    :try_end_a3
    .catchall {:try_start_9f .. :try_end_a3} :catchall_ab

    .line 3622
    :try_start_a3
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3623
    invoke-static/range {v15 .. v16}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v11

    .line 3618
    return v0

    .line 3622
    :catchall_ab
    move-exception v0

    :goto_ac
    invoke-static {v13, v14}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3623
    invoke-static/range {v15 .. v16}, Landroid/os/Trace;->traceEnd(J)V

    .line 3624
    nop

    .end local v10    # "uid":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "windowToken":Landroid/os/IBinder;
    .end local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local p4    # "flags":I
    .end local p5    # "resultReceiver":Landroid/os/ResultReceiver;
    .end local p6    # "reason":I
    throw v0

    .line 3625
    .end local v13    # "ident":J
    .restart local v10    # "uid":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "windowToken":Landroid/os/IBinder;
    .restart local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p4    # "flags":I
    .restart local p5    # "resultReceiver":Landroid/os/ResultReceiver;
    .restart local p6    # "reason":I
    :catchall_b4
    move-exception v0

    move-object/from16 v12, p1

    :goto_b7
    monitor-exit v11
    :try_end_b8
    .catchall {:try_start_a3 .. :try_end_b8} :catchall_33

    throw v0
.end method

.method public hideSoftInputFromServerForTest()V
    .registers 5

    .line 3631
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3632
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x4

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 3634
    monitor-exit v0

    .line 3635
    return-void

    .line 3634
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method hideSoftInputInternal(Landroid/os/IBinder;)Z
    .registers 13
    .param p1, "windowToken"    # Landroid/os/IBinder;

    .line 3230
    const-string v0, "IMMS.hideSoftInputInternal"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3231
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const-string v3, "InputMethodManagerService#hideSoftInput"

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    invoke-virtual {v0, v3, v4}, Lcom/android/internal/inputmethod/ImeTracing;->triggerManagerServiceDump(Ljava/lang/String;Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;)V

    .line 3233
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3234
    :try_start_15
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_2b

    .line 3237
    .local v3, "ident":J
    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v5, p0

    move-object v6, p1

    :try_start_1f
    invoke-virtual/range {v5 .. v10}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)Z

    move-result v5
    :try_end_23
    .catchall {:try_start_1f .. :try_end_23} :catchall_2d

    .line 3240
    :try_start_23
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3241
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v0

    .line 3237
    return v5

    .line 3243
    .end local v3    # "ident":J
    :catchall_2b
    move-exception v1

    goto :goto_36

    .line 3240
    .restart local v3    # "ident":J
    :catchall_2d
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3241
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 3242
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "windowToken":Landroid/os/IBinder;
    throw v5

    .line 3243
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "windowToken":Landroid/os/IBinder;
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_23 .. :try_end_37} :catchall_2b

    throw v1
.end method

.method initializeImeLocked(Lcom/android/server/inputmethod/IInputMethodInvoker;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "inputMethod"    # Lcom/android/server/inputmethod/IInputMethodInvoker;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "token"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2424
    new-instance v0, Lcom/android/server/inputmethod/InputMethodManagerService$InputMethodPrivilegedOperationsImpl;

    invoke-direct {v0, p0, p2}, Lcom/android/server/inputmethod/InputMethodManagerService$InputMethodPrivilegedOperationsImpl;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;)V

    .line 2425
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodNavButtonFlagsLocked()I

    move-result v1

    .line 2424
    invoke-virtual {p1, p2, v0, v1}, Lcom/android/server/inputmethod/IInputMethodInvoker;->initializeInternal(Landroid/os/IBinder;Lcom/android/internal/inputmethod/IInputMethodPrivilegedOperations;I)V

    .line 2426
    return-void
.end method

.method public isImeTraceEnabled()Z
    .registers 2

    .line 4589
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/inputmethod/ImeTracing;->isEnabled()Z

    move-result v0

    return v0
.end method

.method public isInputMethodPickerShownForTest()Z
    .registers 3

    .line 4055
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4056
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodMenuController;->isisInputMethodPickerShownForTestLocked()Z

    move-result v1

    monitor-exit v0

    return v1

    .line 4057
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public isInputShownLocked()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1996
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->isInputShown()Z

    move-result v0

    return v0
.end method

.method public isStylusHandwritingAvailableAsUser(IZ)Z
    .registers 9
    .param p1, "userId"    # I
    .param p2, "connectionless"    # Z

    .line 1726
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p1, :cond_e

    .line 1727
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1731
    :cond_e
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1732
    :try_start_11
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v1, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->isStylusHandwritingEnabled(Landroid/content/Context;I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_1e

    .line 1733
    monitor-exit v0

    return v2

    .line 1748
    :catchall_1c
    move-exception v1

    goto :goto_60

    .line 1737
    :cond_1e
    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    const/4 v3, 0x1

    if-ne p1, v1, :cond_3b

    .line 1738
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v1

    .line 1739
    .local v1, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsStylusHandwriting()Z

    move-result v4

    nop

    if-eqz v4, :cond_38

    if-eqz p2, :cond_36

    .line 1741
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsConnectionlessStylusHandwriting()Z

    move-result v4

    if-eqz v4, :cond_38

    :cond_36
    move v2, v3

    goto :goto_39

    :cond_38
    nop

    :goto_39
    monitor-exit v0

    .line 1739
    return v2

    .line 1743
    .end local v1    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :cond_3b
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 1744
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    .line 1745
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v5

    .line 1744
    invoke-virtual {v4, v5}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v4

    .line 1746
    .local v4, "imi":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v4, :cond_5d

    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->supportsStylusHandwriting()Z

    move-result v5

    if-eqz v5, :cond_5d

    if-eqz p2, :cond_5b

    .line 1747
    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodInfo;->supportsConnectionlessStylusHandwriting()Z

    move-result v5

    if-eqz v5, :cond_5d

    :cond_5b
    move v2, v3

    goto :goto_5e

    :cond_5d
    nop

    :goto_5e
    monitor-exit v0

    .line 1746
    return v2

    .line 1748
    .end local v1    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :goto_60
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_11 .. :try_end_61} :catchall_1c

    throw v1
.end method

.method onActionLocaleChanged(Landroid/os/LocaleList;Landroid/os/LocaleList;)V
    .registers 11
    .param p1, "prevLocales"    # Landroid/os/LocaleList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "newLocales"    # Landroid/os/LocaleList;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 847
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 848
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    if-nez v1, :cond_b

    .line 849
    monitor-exit v0

    return-void

    .line 863
    :catchall_9
    move-exception v1

    goto :goto_36

    .line 851
    :cond_b
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v1}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_14
    if-ge v4, v2, :cond_28

    aget v5, v1, v4

    .line 852
    .local v5, "userId":I
    iget-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 855
    invoke-static {v5}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v7

    .line 852
    invoke-static {v6, v5, v7, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v6

    .line 857
    .local v6, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-static {v5, v6}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->put(ILcom/android/server/inputmethod/InputMethodSettings;)V

    .line 851
    .end local v5    # "userId":I
    .end local v6    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    add-int/lit8 v4, v4, 0x1

    goto :goto_14

    .line 859
    :cond_28
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->postInputMethodSettingUpdatedLocked(Z)V

    .line 861
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetDefaultImeLocked(Landroid/content/Context;)V

    .line 862
    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateFromSettingsLocked(Z)V

    .line 863
    monitor-exit v0

    .line 864
    return-void

    .line 863
    :goto_36
    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_9

    throw v1
.end method

.method onApplyImeVisibilityFromComputer(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;)V
    .registers 11
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "result"    # Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 4840
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4841
    :try_start_3
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    invoke-virtual {p3}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getState()I

    move-result v4

    .line 4842
    invoke-virtual {p3}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeVisibilityResult;->getReason()I

    move-result v5

    iget v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 4841
    move-object v2, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->applyImeVisibility(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;III)V

    .line 4843
    monitor-exit v0

    .line 4844
    return-void

    .line 4843
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw v1
.end method

.method onSessionCreated(Lcom/android/server/inputmethod/IInputMethodInvoker;Lcom/android/internal/inputmethod/IInputMethodSession;Landroid/view/InputChannel;)V
    .registers 11
    .param p1, "method"    # Lcom/android/server/inputmethod/IInputMethodInvoker;
    .param p2, "session"    # Lcom/android/internal/inputmethod/IInputMethodSession;
    .param p3, "channel"    # Landroid/view/InputChannel;

    .line 2456
    const-string v0, "IMMS.onSessionCreated"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2458
    :try_start_7
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_61

    .line 2459
    :try_start_a
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    if-eqz v3, :cond_18

    .line 2462
    invoke-virtual {p3}, Landroid/view/InputChannel;->dispose()V

    .line 2463
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 2486
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2463
    return-void

    .line 2481
    :catchall_16
    move-exception v3

    goto :goto_63

    .line 2465
    :cond_18
    :try_start_18
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v3

    .line 2466
    .local v3, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v3, :cond_58

    if-eqz p1, :cond_58

    .line 2467
    invoke-virtual {v3}, Lcom/android/server/inputmethod/IInputMethodInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/android/server/inputmethod/IInputMethodInvoker;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    if-ne v4, v5, :cond_58

    .line 2468
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v4, :cond_58

    .line 2469
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-virtual {p0, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2470
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    new-instance v5, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-direct {v5, v6, p1, p2, p3}, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;-><init>(Lcom/android/server/inputmethod/ClientState;Lcom/android/server/inputmethod/IInputMethodInvoker;Lcom/android/internal/inputmethod/IInputMethodSession;Landroid/view/InputChannel;)V

    iput-object v5, v4, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    .line 2472
    const/4 v4, 0x1

    const/16 v5, 0xa

    invoke-virtual {p0, v5, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->attachNewInputLocked(IZ)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v6

    .line 2474
    .local v6, "res":Lcom/android/internal/inputmethod/InputBindResult;
    invoke-direct {p0, v5, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->attachNewAccessibilityLocked(IZ)V

    .line 2475
    iget-object v4, v6, Lcom/android/internal/inputmethod/InputBindResult;->method:Lcom/android/internal/inputmethod/IInputMethodSession;

    if-eqz v4, :cond_53

    .line 2476
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v4, v4, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v4, v6}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->onBindMethod(Lcom/android/internal/inputmethod/InputBindResult;)V

    .line 2478
    :cond_53
    monitor-exit v0
    :try_end_54
    .catchall {:try_start_18 .. :try_end_54} :catchall_16

    .line 2486
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2478
    return-void

    .line 2481
    .end local v3    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .end local v6    # "res":Lcom/android/internal/inputmethod/InputBindResult;
    :cond_58
    :try_start_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_16

    .line 2484
    :try_start_59
    invoke-virtual {p3}, Landroid/view/InputChannel;->dispose()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_61

    .line 2486
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2487
    nop

    .line 2488
    return-void

    .line 2486
    :catchall_61
    move-exception v0

    goto :goto_65

    .line 2481
    :goto_63
    :try_start_63
    monitor-exit v0
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_16

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "method":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .end local p2    # "session":Lcom/android/internal/inputmethod/IInputMethodSession;
    .end local p3    # "channel":Landroid/view/InputChannel;
    :try_start_64
    throw v3
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_61

    .line 2486
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "method":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .restart local p2    # "session":Lcom/android/internal/inputmethod/IInputMethodSession;
    .restart local p3    # "channel":Landroid/view/InputChannel;
    :goto_65
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2487
    throw v0
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;Landroid/os/Binder;)V
    .registers 19
    .param p1, "in"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "out"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "err"    # Ljava/io/FileDescriptor;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "args"    # [Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "callback"    # Landroid/os/ShellCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p7, "self"    # Landroid/os/Binder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 6222
    move-object/from16 v8, p6

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    .line 6224
    .local v9, "callingUid":I
    if-eqz v9, :cond_42

    const/16 v0, 0x7d0

    if-eq v9, v0, :cond_42

    .line 6228
    if-eqz v8, :cond_13

    .line 6229
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {v8, v0, v1}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V

    .line 6231
    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "InputMethodManagerService does not support shell commands from non-shell users. callingUid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " args="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6233
    invoke-static {p4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6234
    .local v0, "errorMsg":Ljava/lang/String;
    invoke-static {v9}, Landroid/os/Process;->isCoreUid(I)Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 6236
    const-string v1, "InputMethodManagerService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6237
    return-void

    .line 6239
    :cond_3c
    new-instance v1, Ljava/lang/SecurityException;

    invoke-direct {v1, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 6241
    .end local v0    # "errorMsg":Ljava/lang/String;
    :cond_42
    new-instance v0, Lcom/android/server/inputmethod/InputMethodManagerService$ShellCommandImpl;

    move-object v10, p0

    invoke-direct {v0, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$ShellCommandImpl;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    move-object/from16 v1, p7

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    .line 6243
    return-void
.end method

.method onShowHideSoftInputRequested(ZLandroid/os/IBinder;ILandroid/view/inputmethod/ImeTracker$Token;)V
    .registers 25
    .param p1, "show"    # Z
    .param p2, "requestImeToken"    # Landroid/os/IBinder;
    .param p3, "reason"    # I
    .param p4, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4743
    move-object/from16 v0, p0

    move-object/from16 v1, p4

    iget-object v2, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    move-object/from16 v3, p2

    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getWindowTokenFrom(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v2

    .line 4744
    .local v2, "requestToken":Landroid/os/IBinder;
    iget-object v4, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    iget-object v5, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v5, v5, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    .line 4747
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurTokenDisplayIdLocked()I

    move-result v6

    .line 4745
    move/from16 v7, p1

    invoke-virtual {v4, v7, v5, v2, v6}, Lcom/android/server/wm/WindowManagerInternal;->onToggleImeRequested(ZLandroid/os/IBinder;Landroid/os/IBinder;I)Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;

    move-result-object v4

    .line 4748
    .local v4, "info":Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;
    iget-object v5, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSoftInputShowHideHistory:Lcom/android/server/inputmethod/SoftInputShowHideHistory;

    new-instance v6, Lcom/android/server/inputmethod/SoftInputShowHideHistory$Entry;

    iget-object v8, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v9, v8, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v8, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v10, v8, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowEditorInfo:Landroid/view/inputmethod/EditorInfo;

    iget-object v11, v4, Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;->focusedWindowName:Ljava/lang/String;

    iget-object v8, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget v12, v8, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowSoftInputMode:I

    iget-boolean v14, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mInFullscreenMode:Z

    iget-object v15, v4, Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;->requestWindowName:Ljava/lang/String;

    iget-object v13, v4, Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;->imeControlTargetName:Ljava/lang/String;

    iget-object v8, v4, Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;->imeLayerTargetName:Ljava/lang/String;

    move-object/from16 v19, v2

    .end local v2    # "requestToken":Landroid/os/IBinder;
    .local v19, "requestToken":Landroid/os/IBinder;
    iget-object v2, v4, Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;->imeSurfaceParentName:Ljava/lang/String;

    move-object/from16 v17, v8

    move-object v8, v6

    move-object/from16 v16, v13

    move/from16 v13, p3

    move-object/from16 v18, v2

    invoke-direct/range {v8 .. v18}, Lcom/android/server/inputmethod/SoftInputShowHideHistory$Entry;-><init>(Lcom/android/server/inputmethod/ClientState;Landroid/view/inputmethod/EditorInfo;Ljava/lang/String;IIZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Lcom/android/server/inputmethod/SoftInputShowHideHistory;->addEntry(Lcom/android/server/inputmethod/SoftInputShowHideHistory$Entry;)V

    .line 4754
    if-eqz v1, :cond_52

    .line 4755
    iget-object v2, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeTrackerService:Lcom/android/server/inputmethod/ImeTrackerService;

    iget-object v5, v4, Lcom/android/server/wm/WindowManagerInternal$ImeTargetInfo;->requestWindowName:Ljava/lang/String;

    invoke-virtual {v2, v1, v5}, Lcom/android/server/inputmethod/ImeTrackerService;->onImmsUpdate(Landroid/view/inputmethod/ImeTracker$Token;Ljava/lang/String;)V

    .line 4757
    :cond_52
    return-void
.end method

.method onUnbindCurrentMethodByReset()V
    .registers 7
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1954
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getWindowStateOrNull(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;

    move-result-object v0

    .line 1956
    .local v0, "winState":Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;
    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer$ImeTargetWindowState;->isRequestedImeVisible()Z

    move-result v1

    if-nez v1, :cond_2c

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    .line 1957
    invoke-virtual {v1}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->isInputShown()Z

    move-result v1

    if-nez v1, :cond_2c

    .line 1965
    const/16 v1, 0x32

    const/4 v2, 0x0

    invoke-direct {p0, v2, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->createStatsTokenForFocusedClient(ZI)Landroid/view/inputmethod/ImeTracker$Token;

    move-result-object v1

    .line 1967
    .local v1, "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v4, v4, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    iget v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v3, v4, v1, v2, v5}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->applyImeVisibility(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;II)V

    .line 1970
    .end local v1    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    :cond_2c
    return-void
.end method

.method onUnlockUser(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 1189
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1193
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    if-nez v1, :cond_b

    .line 1194
    monitor-exit v0

    return-void

    .line 1206
    :catchall_9
    move-exception v1

    goto :goto_2e

    .line 1196
    :cond_b
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 1197
    invoke-static {p1}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v2

    .line 1196
    const/4 v3, 0x0

    invoke-static {v1, p1, v2, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 1198
    .local v1, "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-static {p1, v1}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->put(ILcom/android/server/inputmethod/InputMethodSettings;)V

    .line 1199
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-ne v2, p1, :cond_25

    .line 1201
    invoke-virtual {p0, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->postInputMethodSettingUpdatedLocked(Z)V

    .line 1202
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateInputMethodsFromSettingsLocked(Z)V

    goto :goto_2c

    .line 1203
    :cond_25
    iget-boolean v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z

    if-eqz v2, :cond_2c

    .line 1204
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->experimentalInitializeVisibleBackgroundUserLocked(I)V

    .line 1206
    .end local v1    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_2c
    :goto_2c
    monitor-exit v0

    .line 1207
    return-void

    .line 1206
    :goto_2e
    monitor-exit v0
    :try_end_2f
    .catchall {:try_start_3 .. :try_end_2f} :catchall_9

    throw v1
.end method

.method postInputMethodSettingUpdatedLocked(Z)V
    .registers 14
    .param p1, "resetDefaultEnabledIme"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5255
    iget-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    const-string v1, "InputMethodManagerService"

    if-nez v0, :cond_c

    .line 5256
    const-string v0, "buildInputMethodListLocked is not allowed until system is ready"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5257
    return-void

    .line 5260
    :cond_c
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5261
    .local v0, "userId":I
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v2

    .line 5263
    .local v2, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    const/4 v3, 0x0

    .line 5265
    .local v3, "reenableMinimumNonAuxSystemImes":Z
    if-nez p1, :cond_4e

    .line 5266
    const/4 v4, 0x0

    .line 5267
    .local v4, "enabledImeFound":Z
    const/4 v5, 0x0

    .line 5268
    .local v5, "enabledNonAuxImeFound":Z
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v6

    .line 5269
    .local v6, "enabledImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    .line 5270
    .local v7, "numImes":I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_20
    if-ge v8, v7, :cond_42

    .line 5271
    invoke-interface {v6, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/inputmethod/InputMethodInfo;

    .line 5272
    .local v9, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v10

    invoke-virtual {v9}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_3f

    .line 5273
    const/4 v4, 0x1

    .line 5274
    invoke-virtual {v9}, Landroid/view/inputmethod/InputMethodInfo;->isAuxiliaryIme()Z

    move-result v10

    if-nez v10, :cond_3f

    .line 5275
    const/4 v5, 0x1

    .line 5276
    goto :goto_42

    .line 5270
    .end local v9    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    :cond_3f
    add-int/lit8 v8, v8, 0x1

    goto :goto_20

    .line 5280
    .end local v8    # "i":I
    :cond_42
    :goto_42
    if-nez v4, :cond_4b

    .line 5284
    const/4 p1, 0x1

    .line 5285
    const-string v8, ""

    invoke-direct {p0, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetSelectedInputMethodAndSubtypeLocked(Ljava/lang/String;)V

    goto :goto_4e

    .line 5286
    :cond_4b
    if-nez v5, :cond_4e

    .line 5290
    const/4 v3, 0x1

    .line 5294
    .end local v4    # "enabledImeFound":Z
    .end local v5    # "enabledNonAuxImeFound":Z
    .end local v6    # "enabledImes":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v7    # "numImes":I
    :cond_4e
    :goto_4e
    const/4 v4, 0x1

    if-nez p1, :cond_53

    if-eqz v3, :cond_74

    .line 5295
    :cond_53
    iget-object v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 5296
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v6

    invoke-static {v5, v6, v3}, Lcom/android/server/inputmethod/InputMethodInfoUtils;->getDefaultEnabledImes(Landroid/content/Context;Ljava/util/List;Z)Ljava/util/ArrayList;

    move-result-object v5

    .line 5298
    .local v5, "defaultEnabledIme":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    .line 5299
    .local v6, "numImes":I
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_62
    if-ge v7, v6, :cond_74

    .line 5300
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/inputmethod/InputMethodInfo;

    .line 5304
    .local v8, "imi":Landroid/view/inputmethod/InputMethodInfo;
    invoke-virtual {v8}, Landroid/view/inputmethod/InputMethodInfo;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    .line 5299
    .end local v8    # "imi":Landroid/view/inputmethod/InputMethodInfo;
    add-int/lit8 v7, v7, 0x1

    goto :goto_62

    .line 5308
    .end local v5    # "defaultEnabledIme":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v6    # "numImes":I
    .end local v7    # "i":I
    :cond_74
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v5

    .line 5309
    .local v5, "defaultImiId":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9a

    .line 5310
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v6

    invoke-virtual {v6, v5}, Lcom/android/server/inputmethod/InputMethodMap;->containsKey(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_97

    .line 5311
    const-string v6, "Default IME is uninstalled. Choose new default IME."

    invoke-static {v1, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5312
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->chooseNewDefaultIMELocked()Z

    move-result v1

    if-eqz v1, :cond_9a

    .line 5313
    invoke-virtual {p0, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateInputMethodsFromSettingsLocked(Z)V

    goto :goto_9a

    .line 5317
    :cond_97
    invoke-direct {p0, v5, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodEnabledLocked(Ljava/lang/String;Z)Z

    .line 5321
    :cond_9a
    :goto_9a
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateDefaultVoiceImeIfNeededLocked()V

    .line 5324
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->getUserId()I

    move-result v1

    if-ne v0, v1, :cond_af

    .line 5325
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->resetCircularListLocked(Lcom/android/server/inputmethod/InputMethodMap;)V

    goto :goto_bd

    .line 5327
    :cond_af
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 5328
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    iget v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 5327
    invoke-static {v1, v4, v6}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->createInstanceLocked(Landroid/content/Context;Lcom/android/server/inputmethod/InputMethodMap;I)Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    .line 5331
    :goto_bd
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;->getUserId()I

    move-result v1

    if-ne v0, v1, :cond_cf

    .line 5332
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;->reset(Lcom/android/server/inputmethod/InputMethodMap;)V

    goto :goto_da

    .line 5334
    :cond_cf
    new-instance v1, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    .line 5335
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v4

    invoke-direct {v1, v4, v0}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;-><init>(Lcom/android/server/inputmethod/InputMethodMap;I)V

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    .line 5338
    :goto_da
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->sendOnNavButtonFlagsChangedLocked()V

    .line 5341
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodList()Ljava/util/List;

    move-result-object v1

    .line 5342
    .local v1, "inputMethodList":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v6, 0x1392

    const/4 v7, 0x0

    invoke-virtual {v4, v6, v0, v7, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 5343
    invoke-virtual {v4}, Landroid/os/Message;->sendToTarget()V

    .line 5344
    return-void
.end method

.method public prepareStylusHandwritingDelegation(Lcom/android/internal/inputmethod/IInputMethodClient;ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "userId"    # I
    .param p3, "delegatePackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "delegatorPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3391
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0, p2}, Lcom/android/server/inputmethod/InputMethodManagerService;->isStylusHandwritingEnabled(Landroid/content/Context;I)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 3392
    const-string v0, "InputMethodManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can not prepare stylus handwriting delegation. Stylus handwriting pref is disabled for user: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3394
    return-void

    .line 3396
    :cond_1f
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3397
    :try_start_22
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-virtual {v1, p1, p4}, Lcom/android/server/inputmethod/ClientController;->verifyClientAndPackageMatch(Lcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 3402
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_22 .. :try_end_2b} :catchall_2f

    .line 3403
    invoke-virtual {p0, p2, p3, p4}, Lcom/android/server/inputmethod/InputMethodManagerService;->schedulePrepareStylusHandwritingDelegation(ILjava/lang/String;Ljava/lang/String;)V

    .line 3405
    return-void

    .line 3402
    :catchall_2f
    move-exception v1

    goto :goto_41

    .line 3399
    :cond_31
    :try_start_31
    const-string v1, "InputMethodManagerService"

    const-string/jumbo v2, "prepareStylusHandwritingDelegation() fail"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3400
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Delegator doesn\'t match Uid"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "userId":I
    .end local p3    # "delegatePackageName":Ljava/lang/String;
    .end local p4    # "delegatorPackageName":Ljava/lang/String;
    throw v1

    .line 3402
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "userId":I
    .restart local p3    # "delegatePackageName":Ljava/lang/String;
    .restart local p4    # "delegatorPackageName":Ljava/lang/String;
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_31 .. :try_end_42} :catchall_2f

    throw v1
.end method

.method queryInputMethodForCurrentUserLocked(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;
    .registers 3
    .param p1, "imeId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 527
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v0

    return-object v0
.end method

.method reRequestCurrentClientSessionLocked()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2512
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_18

    .line 2513
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2514
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->clearClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2515
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->requestClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2516
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->requestClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V

    .line 2518
    :cond_18
    return-void
.end method

.method registerImeRequestedChangedListener()V
    .registers 3

    .line 1578
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wm/WindowManagerInternal;->setOnImeRequestedChangedListener(Lcom/android/server/wm/WindowManagerInternal$OnImeRequestedChangedListener;)V

    .line 1588
    return-void
.end method

.method public removeImeSurface()V
    .registers 3

    .line 4358
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x424

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 4359
    return-void
.end method

.method public removeImeSurfaceFromWindowAsync(Landroid/os/IBinder;)V
    .registers 4
    .param p1, "windowToken"    # Landroid/os/IBinder;

    .line 4365
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x425

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 4366
    return-void
.end method

.method public reportPerceptibleAsync(Landroid/os/IBinder;Z)V
    .registers 4
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "perceptible"    # Z

    .line 3487
    new-instance v0, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Landroid/os/IBinder;Z)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 3499
    return-void
.end method

.method requestClientSessionForAccessibilityLocked(Lcom/android/server/inputmethod/ClientState;)V
    .registers 5
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2562
    iget-boolean v0, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequestedForAccessibility:Z

    if-nez v0, :cond_2d

    .line 2564
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequestedForAccessibility:Z

    .line 2565
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 2566
    .local v0, "ignoreSet":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_d
    iget-object v2, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_25

    .line 2567
    iget-object v2, p1, Lcom/android/server/inputmethod/ClientState;->mAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2566
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_25
    nop

    .line 2569
    .end local v1    # "i":I
    invoke-static {}, Lcom/android/server/AccessibilityManagerInternal;->get()Lcom/android/server/AccessibilityManagerInternal;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/AccessibilityManagerInternal;->createImeSession(Landroid/util/ArraySet;)V

    .line 2571
    .end local v0    # "ignoreSet":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Ljava/lang/Integer;>;"
    :cond_2d
    return-void
.end method

.method requestClientSessionLocked(Lcom/android/server/inputmethod/ClientState;)V
    .registers 7
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2522
    iget-boolean v0, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequested:Z

    if-nez v0, :cond_2d

    .line 2527
    invoke-virtual {p1}, Lcom/android/server/inputmethod/ClientState;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/view/InputChannel;->openInputChannelPair(Ljava/lang/String;)[Landroid/view/InputChannel;

    move-result-object v0

    .line 2528
    .local v0, "channels":[Landroid/view/InputChannel;
    const/4 v1, 0x0

    aget-object v1, v0, v1

    .line 2529
    .local v1, "serverChannel":Landroid/view/InputChannel;
    const/4 v2, 0x1

    aget-object v0, v0, v2

    .line 2532
    .local v0, "clientChannel":Landroid/view/InputChannel;
    iput-boolean v2, p1, Lcom/android/server/inputmethod/ClientState;->mSessionRequested:Z

    .line 2534
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v2

    .line 2535
    .local v2, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    new-instance v3, Lcom/android/server/inputmethod/InputMethodManagerService$2;

    invoke-direct {v3, p0, v2, v1}, Lcom/android/server/inputmethod/InputMethodManagerService$2;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/IInputMethodInvoker;Landroid/view/InputChannel;)V

    .line 2549
    .local v3, "callback":Lcom/android/internal/inputmethod/IInputMethodSessionCallback$Stub;
    :try_start_1d
    invoke-virtual {v2, v0, v3}, Lcom/android/server/inputmethod/IInputMethodInvoker;->createSession(Landroid/view/InputChannel;Lcom/android/internal/inputmethod/IInputMethodSessionCallback;)V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_26

    .line 2553
    if-eqz v0, :cond_2d

    .line 2554
    invoke-virtual {v0}, Landroid/view/InputChannel;->dispose()V

    goto :goto_2d

    .line 2553
    :catchall_26
    move-exception v4

    if-eqz v0, :cond_2c

    .line 2554
    invoke-virtual {v0}, Landroid/view/InputChannel;->dispose()V

    .line 2556
    :cond_2c
    throw v4

    .line 2558
    .end local v0    # "clientChannel":Landroid/view/InputChannel;
    .end local v1    # "serverChannel":Landroid/view/InputChannel;
    .end local v2    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .end local v3    # "callback":Lcom/android/internal/inputmethod/IInputMethodSessionCallback$Stub;
    :cond_2d
    :goto_2d
    return-void
.end method

.method resetCurrentMethodAndClientLocked(I)V
    .registers 4
    .param p1, "unbindClientReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2500
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 2501
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/InputMethodBindingController;->setSelectedMethodId(Ljava/lang/String;)V

    .line 2505
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->onUnbindCurrentMethodByReset()V

    .line 2506
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->unbindCurrentMethod()V

    .line 2507
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->unbindCurrentClientLocked(I)V

    .line 2508
    return-void
.end method

.method resetSystemUiLocked()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2493
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    .line 2494
    iput v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    .line 2495
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 2496
    return-void
.end method

.method scheduleNotifyImeUidToAudioService(I)V
    .registers 5
    .param p1, "uid"    # I

    .line 2448
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x1b58

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2449
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 2450
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2451
    return-void
.end method

.method schedulePrepareStylusHandwritingDelegation(ILjava/lang/String;Ljava/lang/String;)V
    .registers 8
    .param p1, "userId"    # I
    .param p2, "delegatePackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "delegatorPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2436
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v2, 0x46a

    const/4 v3, 0x0

    invoke-virtual {v0, v2, p1, v3, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 2438
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2439
    return-void
.end method

.method scheduleRemoveStylusHandwritingWindow()V
    .registers 3

    .line 2443
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x460

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2444
    return-void
.end method

.method scheduleResetStylusHandwriting()V
    .registers 3

    .line 2430
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x442

    invoke-virtual {v0, v1}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 2431
    return-void
.end method

.method scheduleSwitchUserTaskLocked(ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V
    .registers 6
    .param p1, "userId"    # I
    .param p2, "clientToBeReset"    # Lcom/android/server/inputmethod/IInputMethodClientInvoker;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1212
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    if-eqz v0, :cond_16

    .line 1213
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    iget v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;->mToUserId:I

    if-ne v0, p1, :cond_f

    .line 1214
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    iput-object p2, v0, Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;->mClientToBeReset:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    .line 1215
    return-void

    .line 1217
    :cond_f
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1221
    :cond_16
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/4 v1, 0x0

    const/16 v2, 0xa

    invoke-direct {p0, v0, v1, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 1223
    new-instance v0, Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V

    .line 1225
    .local v0, "task":Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;
    iput-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    .line 1226
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1227
    return-void
.end method

.method sendOnNavButtonFlagsChangedLocked()V
    .registers 4
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 5348
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 5349
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurMethod()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v1

    .line 5350
    .local v1, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-nez v1, :cond_d

    .line 5352
    return-void

    .line 5354
    :cond_d
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodNavButtonFlagsLocked()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/inputmethod/IInputMethodInvoker;->onNavButtonFlagsChanged(I)V

    .line 5355
    return-void
.end method

.method public setAdditionalInputMethodSubtypes(Ljava/lang/String;[Landroid/view/inputmethod/InputMethodSubtype;I)V
    .registers 16
    .param p1, "imiId"    # Ljava/lang/String;
    .param p2, "subtypes"    # [Landroid/view/inputmethod/InputMethodSubtype;
    .param p3, "userId"    # I

    .line 4243
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, p3, :cond_e

    .line 4244
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4247
    :cond_e
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4251
    .local v0, "callingUid":I
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1a

    if-nez p2, :cond_1c

    :cond_1a
    goto/16 :goto_b1

    .line 4252
    :cond_1c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 4253
    .local v1, "toBeAdded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    array-length v2, p2

    const/4 v9, 0x0

    move v3, v9

    :goto_24
    if-ge v3, v2, :cond_5b

    aget-object v4, p2, v3

    .line 4254
    .local v4, "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_32

    .line 4255
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_58

    .line 4257
    :cond_32
    const-string v5, "InputMethodManagerService"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Duplicated subtype definition found: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4258
    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodSubtype;->getLocale()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Landroid/view/inputmethod/InputMethodSubtype;->getMode()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 4257
    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4253
    .end local v4    # "subtype":Landroid/view/inputmethod/InputMethodSubtype;
    :goto_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 4261
    :cond_5b
    const-class v2, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v2

    .line 4262
    :try_start_5e
    iget-boolean v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    if-nez v3, :cond_66

    .line 4263
    monitor-exit v2

    return-void

    .line 4287
    :catchall_64
    move-exception v3

    goto :goto_af

    .line 4266
    :cond_66
    invoke-static {p3}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v3

    move-object v10, v3

    .line 4267
    .local v10, "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-ne v3, p3, :cond_71

    const/4 v3, 0x1

    goto :goto_72

    :cond_71
    move v3, v9

    :goto_72
    move v11, v3

    .line 4268
    .local v11, "isCurrentUser":Z
    invoke-static {p3}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v3

    .line 4269
    .local v3, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    iget-object v7, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    move-object v4, p1

    move-object v5, v1

    move-object v6, v10

    move v8, v0

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/inputmethod/InputMethodSettings;->getNewAdditionalSubtypeMap(Ljava/lang/String;Ljava/util/ArrayList;Lcom/android/server/inputmethod/AdditionalSubtypeMap;Landroid/content/pm/PackageManagerInternal;I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v4

    .line 4271
    .local v4, "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    if-eq v10, v4, :cond_ad

    .line 4272
    nop

    .line 4273
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    .line 4272
    invoke-static {p3, v4, v5}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->putAndSave(ILcom/android/server/inputmethod/AdditionalSubtypeMap;Lcom/android/server/inputmethod/InputMethodMap;)V

    .line 4274
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5
    :try_end_8f
    .catchall {:try_start_5e .. :try_end_8f} :catchall_64

    .line 4276
    .local v5, "ident":J
    :try_start_8f
    iget-object v7, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 4277
    invoke-static {p3}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v8

    .line 4276
    invoke-static {v7, p3, v8, v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v7

    .line 4279
    .local v7, "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-static {p3, v7}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->put(ILcom/android/server/inputmethod/InputMethodSettings;)V

    .line 4280
    if-eqz v11, :cond_a4

    .line 4281
    invoke-virtual {p0, v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->postInputMethodSettingUpdatedLocked(Z)V
    :try_end_a1
    .catchall {:try_start_8f .. :try_end_a1} :catchall_a2

    goto :goto_a4

    .line 4284
    .end local v7    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    :catchall_a2
    move-exception v7

    goto :goto_a8

    :cond_a4
    :goto_a4
    :try_start_a4
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4285
    goto :goto_ad

    .line 4284
    :goto_a8
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4285
    nop

    .end local v0    # "callingUid":I
    .end local v1    # "toBeAdded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "imiId":Ljava/lang/String;
    .end local p2    # "subtypes":[Landroid/view/inputmethod/InputMethodSubtype;
    .end local p3    # "userId":I
    throw v7

    .line 4287
    .end local v3    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    .end local v4    # "newAdditionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v5    # "ident":J
    .end local v10    # "additionalSubtypeMap":Lcom/android/server/inputmethod/AdditionalSubtypeMap;
    .end local v11    # "isCurrentUser":Z
    .restart local v0    # "callingUid":I
    .restart local v1    # "toBeAdded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "imiId":Ljava/lang/String;
    .restart local p2    # "subtypes":[Landroid/view/inputmethod/InputMethodSubtype;
    .restart local p3    # "userId":I
    :cond_ad
    :goto_ad
    monitor-exit v2

    .line 4288
    return-void

    .line 4287
    :goto_af
    monitor-exit v2
    :try_end_b0
    .catchall {:try_start_a4 .. :try_end_b0} :catchall_64

    throw v3

    .line 4251
    .end local v1    # "toBeAdded":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/inputmethod/InputMethodSubtype;>;"
    :goto_b1
    return-void
.end method

.method setAttachedClientForTesting(Lcom/android/server/inputmethod/ClientState;)V
    .registers 4
    .param p1, "cs"    # Lcom/android/server/inputmethod/ClientState;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1983
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1984
    :try_start_3
    iput-object p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    .line 1985
    monitor-exit v0

    .line 1986
    return-void

    .line 1985
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method setEnabledSessionForAccessibilityLocked(Landroid/util/SparseArray;)V
    .registers 8
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;",
            ">;)V"
        }
    .end annotation

    .line 4865
    .local p1, "accessibilitySessions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;>;"
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 4866
    .local v0, "disabledSessions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_32

    .line 4867
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->contains(I)Z

    move-result v2

    if-nez v2, :cond_2f

    .line 4868
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;

    .line 4869
    .local v2, "sessionState":Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;
    if-eqz v2, :cond_2f

    .line 4870
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v3

    iget-object v4, v2, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;->mSession:Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;

    invoke-virtual {v0, v3, v4}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 4866
    .end local v2    # "sessionState":Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;
    :cond_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_32
    nop

    .line 4875
    .end local v1    # "i":I
    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-lez v1, :cond_41

    .line 4876
    invoke-static {}, Lcom/android/server/AccessibilityManagerInternal;->get()Lcom/android/server/AccessibilityManagerInternal;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lcom/android/server/AccessibilityManagerInternal;->setImeSessionEnabled(Landroid/util/SparseArray;Z)V

    .line 4879
    :cond_41
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1}, Landroid/util/SparseArray;-><init>()V

    .line 4880
    .local v1, "enabledSessions":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_47
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_6d

    .line 4881
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->contains(I)Z

    move-result v3

    if-nez v3, :cond_6a

    .line 4882
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;

    .line 4883
    .local v3, "sessionState":Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;
    if-eqz v3, :cond_6a

    .line 4884
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    iget-object v5, v3, Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;->mSession:Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;

    invoke-virtual {v1, v4, v5}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    .line 4880
    .end local v3    # "sessionState":Lcom/android/server/inputmethod/InputMethodManagerService$AccessibilitySessionState;
    :cond_6a
    add-int/lit8 v2, v2, 0x1

    goto :goto_47

    :cond_6d
    nop

    .line 4888
    .end local v2    # "i":I
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-lez v2, :cond_7c

    .line 4889
    invoke-static {}, Lcom/android/server/AccessibilityManagerInternal;->get()Lcom/android/server/AccessibilityManagerInternal;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/android/server/AccessibilityManagerInternal;->setImeSessionEnabled(Landroid/util/SparseArray;Z)V

    .line 4892
    :cond_7c
    iput-object p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledAccessibilitySessions:Landroid/util/SparseArray;

    .line 4893
    return-void
.end method

.method setEnabledSessionLocked(Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;)V
    .registers 5
    .param p1, "session"    # Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 4848
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eq v0, p1, :cond_32

    .line 4849
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    if-eqz v0, :cond_1a

    .line 4851
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mMethod:Lcom/android/server/inputmethod/IInputMethodInvoker;

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v1, v1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/server/inputmethod/IInputMethodInvoker;->setSessionEnabled(Lcom/android/internal/inputmethod/IInputMethodSession;Z)V

    .line 4853
    :cond_1a
    iput-object p1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    .line 4854
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eqz v0, :cond_32

    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    if-eqz v0, :cond_32

    .line 4856
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mMethod:Lcom/android/server/inputmethod/IInputMethodInvoker;

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mEnabledSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    iget-object v1, v1, Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;->mSession:Lcom/android/internal/inputmethod/IInputMethodSession;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/inputmethod/IInputMethodInvoker;->setSessionEnabled(Lcom/android/internal/inputmethod/IInputMethodSession;Z)V

    .line 4859
    :cond_32
    return-void
.end method

.method public setExplicitlyEnabledInputMethodSubtypes(Ljava/lang/String;[II)V
    .registers 14
    .param p1, "imeId"    # Ljava/lang/String;
    .param p2, "subtypeHashCodes"    # [I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "userId"    # I

    .line 4293
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p3, :cond_e

    .line 4294
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v2, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 4297
    :cond_e
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4299
    .local v0, "callingUid":I
    if-eqz p1, :cond_18

    invoke-static {p1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    .line 4300
    .local v1, "imeComponentName":Landroid/content/ComponentName;
    :cond_18
    if-eqz v1, :cond_6a

    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 4301
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 4300
    invoke-static {v2, v0, v3}, Lcom/android/server/inputmethod/InputMethodUtils;->checkIfPackageBelongsToUid(Landroid/content/pm/PackageManagerInternal;ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 4305
    const-string/jumbo v2, "subtypeHashCodes must not be null"

    invoke-static {p2, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 4307
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 4309
    .local v2, "ident":J
    :try_start_30
    const-class v4, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v4
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_65

    .line 4310
    :try_start_33
    iget v5, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    const/4 v6, 0x0

    if-ne v5, p3, :cond_3a

    const/4 v5, 0x1

    goto :goto_3b

    :cond_3a
    move v5, v6

    .line 4311
    .local v5, "currentUser":Z
    :goto_3b
    invoke-static {p3}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v7

    .line 4312
    .local v7, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v7, p1, p2}, Lcom/android/server/inputmethod/InputMethodSettings;->setEnabledInputMethodSubtypes(Ljava/lang/String;[I)Z

    move-result v8

    if-nez v8, :cond_4c

    .line 4313
    monitor-exit v4
    :try_end_46
    .catchall {:try_start_33 .. :try_end_46} :catchall_4a

    .line 4324
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4313
    return-void

    .line 4322
    .end local v5    # "currentUser":Z
    .end local v7    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :catchall_4a
    move-exception v5

    goto :goto_63

    .line 4315
    .restart local v5    # "currentUser":Z
    .restart local v7    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_4c
    if-eqz v5, :cond_5d

    .line 4317
    :try_start_4e
    iget-object v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    if-eqz v8, :cond_5a

    .line 4318
    iget-object v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    invoke-virtual {v7}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodsStr()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;->mLastEnabled:Ljava/lang/String;

    .line 4320
    :cond_5a
    invoke-virtual {p0, v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateInputMethodsFromSettingsLocked(Z)V

    .line 4322
    .end local v5    # "currentUser":Z
    .end local v7    # "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_5d
    monitor-exit v4
    :try_end_5e
    .catchall {:try_start_4e .. :try_end_5e} :catchall_4a

    .line 4324
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4325
    nop

    .line 4326
    return-void

    .line 4322
    :goto_63
    :try_start_63
    monitor-exit v4
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_4a

    .end local v0    # "callingUid":I
    .end local v1    # "imeComponentName":Landroid/content/ComponentName;
    .end local v2    # "ident":J
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "imeId":Ljava/lang/String;
    .end local p2    # "subtypeHashCodes":[I
    .end local p3    # "userId":I
    :try_start_64
    throw v5
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_65

    .line 4324
    .restart local v0    # "callingUid":I
    .restart local v1    # "imeComponentName":Landroid/content/ComponentName;
    .restart local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "imeId":Ljava/lang/String;
    .restart local p2    # "subtypeHashCodes":[I
    .restart local p3    # "userId":I
    :catchall_65
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4325
    throw v4

    .line 4302
    .end local v2    # "ident":J
    :cond_6a
    new-instance v2, Ljava/lang/SecurityException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Calling UID="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " does not belong to imeId="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method setInputMethodLocked(Ljava/lang/String;I)V
    .registers 4
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "subtypeId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3082
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;II)V

    .line 3083
    return-void
.end method

.method setInputMethodLocked(Ljava/lang/String;II)V
    .registers 14
    .param p1, "id"    # Ljava/lang/String;
    .param p2, "subtypeId"    # I
    .param p3, "deviceId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3087
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 3088
    .local v0, "userId":I
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 3089
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/server/inputmethod/InputMethodMap;->get(Ljava/lang/String;)Landroid/view/inputmethod/InputMethodInfo;

    move-result-object v2

    .line 3090
    .local v2, "info":Landroid/view/inputmethod/InputMethodInfo;
    if-eqz v2, :cond_bb

    .line 3094
    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v3

    .line 3096
    .local v3, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSelectedMethodId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6a

    .line 3097
    invoke-virtual {v2}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeCount()I

    move-result v4

    .line 3098
    .local v4, "subtypeCount":I
    if-gtz v4, :cond_29

    .line 3099
    const/4 v5, 0x0

    invoke-direct {p0, v0, v2, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->notifyInputMethodSubtypeChangedLocked(ILandroid/view/inputmethod/InputMethodInfo;Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 3100
    return-void

    .line 3102
    :cond_29
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getCurrentSubtype()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v5

    .line 3104
    .local v5, "oldSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    if-ltz p2, :cond_36

    if-ge p2, v4, :cond_36

    .line 3105
    invoke-virtual {v2, p2}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeAt(I)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v6

    .local v6, "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    goto :goto_4f

    .line 3109
    .end local v6    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    :cond_36
    const/4 p2, -0x1

    .line 3111
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurrentInputMethodSubtypeLocked()Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v6

    .line 3112
    .restart local v6    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    if-eqz v6, :cond_4f

    .line 3113
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_3e
    if-ge v7, v4, :cond_4f

    .line 3114
    invoke-virtual {v2, v7}, Landroid/view/inputmethod/InputMethodInfo;->getSubtypeAt(I)Landroid/view/inputmethod/InputMethodSubtype;

    move-result-object v8

    invoke-static {v6, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4c

    .line 3115
    move p2, v7

    .line 3116
    goto :goto_4f

    .line 3113
    :cond_4c
    add-int/lit8 v7, v7, 0x1

    goto :goto_3e

    .line 3121
    .end local v7    # "i":I
    :cond_4f
    :goto_4f
    invoke-static {v6, v5}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_69

    .line 3122
    const/4 v7, 0x1

    invoke-direct {p0, v2, p2, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->setSelectedInputMethodAndSubtypeLocked(Landroid/view/inputmethod/InputMethodInfo;IZ)V

    .line 3123
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v7

    .line 3124
    .local v7, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v7, :cond_69

    .line 3125
    iget v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    iget v9, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    invoke-direct {p0, v8, v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 3126
    invoke-virtual {v7, v6}, Lcom/android/server/inputmethod/IInputMethodInvoker;->changeInputMethodSubtype(Landroid/view/inputmethod/InputMethodSubtype;)V

    .line 3129
    .end local v7    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :cond_69
    return-void

    .line 3133
    .end local v4    # "subtypeCount":I
    .end local v5    # "oldSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    .end local v6    # "newSubtype":Landroid/view/inputmethod/InputMethodSubtype;
    :cond_6a
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDeviceIdToShowIme()I

    move-result v4

    if-eqz v4, :cond_76

    if-nez p3, :cond_76

    .line 3139
    invoke-virtual {v1, p1}, Lcom/android/server/inputmethod/InputMethodSettings;->putSelectedDefaultDeviceInputMethod(Ljava/lang/String;)V

    .line 3140
    return-void

    .line 3142
    :cond_76
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v4

    .line 3143
    .local v4, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v4, :cond_7f

    .line 3144
    invoke-virtual {v4}, Lcom/android/server/inputmethod/IInputMethodInvoker;->removeStylusHandwritingWindow()V

    .line 3146
    :cond_7f
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 3150
    .local v5, "ident":J
    const/4 v7, 0x0

    :try_start_84
    invoke-direct {p0, v2, p2, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->setSelectedInputMethodAndSubtypeLocked(Landroid/view/inputmethod/InputMethodInfo;IZ)V

    .line 3154
    invoke-virtual {v3, p1}, Lcom/android/server/inputmethod/InputMethodBindingController;->setSelectedMethodId(Ljava/lang/String;)V

    .line 3156
    iget-object v7, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v7}, Landroid/app/ActivityManagerInternal;->isSystemReady()Z

    move-result v7

    if-eqz v7, :cond_ae

    .line 3157
    new-instance v7, Landroid/content/Intent;

    const-string v8, "android.intent.action.INPUT_METHOD_CHANGED"

    invoke-direct {v7, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3158
    .local v7, "intent":Landroid/content/Intent;
    const/high16 v8, 0x20000000

    invoke-virtual {v7, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 3159
    const-string/jumbo v8, "input_method_id"

    invoke-virtual {v7, v8, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3160
    iget-object v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    sget-object v9, Landroid/os/UserHandle;->CURRENT:Landroid/os/UserHandle;

    invoke-virtual {v8, v7, v9}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto :goto_ae

    .line 3164
    .end local v7    # "intent":Landroid/content/Intent;
    :catchall_ac
    move-exception v7

    goto :goto_b7

    .line 3162
    :cond_ae
    :goto_ae
    const/4 v7, 0x2

    invoke-virtual {p0, v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->unbindCurrentClientLocked(I)V
    :try_end_b2
    .catchall {:try_start_84 .. :try_end_b2} :catchall_ac

    .line 3164
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3165
    nop

    .line 3166
    return-void

    .line 3164
    :goto_b7
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3165
    throw v7

    .line 3091
    .end local v3    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v4    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    .end local v5    # "ident":J
    :cond_bb
    invoke-static {p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getExceptionForUnknownImeId(Ljava/lang/String;)Ljava/lang/IllegalArgumentException;

    move-result-object v3

    throw v3
.end method

.method public setStylusWindowIdleTimeoutForTest(Lcom/android/internal/inputmethod/IInputMethodClient;J)V
    .registers 9
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "timeout"    # J

    .line 4501
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 4502
    .local v0, "uid":I
    const-class v1, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v1

    .line 4503
    :try_start_7
    const-string/jumbo v2, "setStylusWindowIdleTimeoutForTest"

    const/4 v3, 0x0

    invoke-direct {p0, v0, p1, v2, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z

    move-result v2

    if-nez v2, :cond_15

    .line 4505
    monitor-exit v1

    return-void

    .line 4514
    :catchall_13
    move-exception v2

    goto :goto_2c

    .line 4507
    :cond_15
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_19
    .catchall {:try_start_7 .. :try_end_19} :catchall_13

    .line 4510
    .local v2, "ident":J
    :try_start_19
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v4

    invoke-virtual {v4, p2, p3}, Lcom/android/server/inputmethod/IInputMethodInvoker;->setStylusWindowIdleTimeoutForTest(J)V
    :try_end_20
    .catchall {:try_start_19 .. :try_end_20} :catchall_26

    .line 4512
    :try_start_20
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4513
    nop

    .line 4514
    .end local v2    # "ident":J
    monitor-exit v1

    .line 4515
    return-void

    .line 4512
    .restart local v2    # "ident":J
    :catchall_26
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 4513
    nop

    .end local v0    # "uid":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "timeout":J
    throw v4

    .line 4514
    .end local v2    # "ident":J
    .restart local v0    # "uid":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "timeout":J
    :goto_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_20 .. :try_end_2d} :catchall_13

    throw v2
.end method

.method showCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z
    .registers 22
    .param p1, "windowToken"    # Landroid/os/IBinder;
    .param p2, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "flags"    # I
    .param p4, "lastClickToolType"    # I
    .param p5, "resultReceiver"    # Landroid/os/ResultReceiver;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "reason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 3514
    move-object v0, p0

    move-object/from16 v7, p2

    move/from16 v8, p4

    iget-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    move/from16 v9, p3

    invoke-virtual {v1, v7, v9}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->onImeShowFlags(Landroid/view/inputmethod/ImeTracker$Token;I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    .line 3515
    return v2

    .line 3518
    :cond_11
    iget-boolean v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    const/4 v3, 0x5

    if-nez v1, :cond_1e

    .line 3519
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {v1, v7, v3}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3520
    return v2

    .line 3522
    :cond_1e
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {v1, v7, v3}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3524
    iget-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    const/4 v10, 0x1

    move-object/from16 v11, p1

    invoke-virtual {v1, v11, v10}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->requestImeVisibility(Landroid/os/IBinder;Z)V

    .line 3527
    iget v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v12

    .line 3528
    .local v12, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v12}, Lcom/android/server/inputmethod/InputMethodBindingController;->setCurrentMethodVisible()V

    .line 3529
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v13

    .line 3530
    .local v13, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    iget-object v3, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    const/16 v4, 0x8

    invoke-interface {v1, v3, v4}, Landroid/view/inputmethod/ImeTracker;->onCancelled(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3532
    invoke-static {}, Landroid/view/inputmethod/Flags;->deferShowSoftInputUntilSessionCreation()Z

    move-result v1

    if-eqz v1, :cond_5c

    .line 3533
    if-eqz v13, :cond_59

    iget-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v1, :cond_59

    iget-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v1, v1, Lcom/android/server/inputmethod/ClientState;->mCurSession:Lcom/android/server/inputmethod/InputMethodManagerService$SessionState;

    if-eqz v1, :cond_59

    move v1, v10

    goto :goto_5a

    :cond_59
    move v1, v2

    :goto_5a
    move v14, v1

    .local v1, "readyToDispatchToIme":Z
    goto :goto_62

    .line 3536
    .end local v1    # "readyToDispatchToIme":Z
    :cond_5c
    if-eqz v13, :cond_60

    move v1, v10

    goto :goto_61

    :cond_60
    move v1, v2

    :goto_61
    move v14, v1

    .line 3538
    .local v14, "readyToDispatchToIme":Z
    :goto_62
    if-eqz v14, :cond_98

    .line 3539
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    const/16 v2, 0x9

    invoke-interface {v1, v7, v2}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3540
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    .line 3542
    invoke-static {}, Landroid/view/inputmethod/Flags;->useHandwritingListenerForTooltype()Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 3543
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->maybeReportToolType()V

    goto :goto_7f

    .line 3544
    :cond_7a
    if-eqz v8, :cond_7f

    .line 3545
    invoke-direct {p0, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->onUpdateEditorToolType(I)V

    .line 3547
    :cond_7f
    :goto_7f
    iget-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityApplier:Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;

    iget-object v2, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    .line 3548
    invoke-virtual {v2}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->getShowFlagsForInputMethodServiceOnly()I

    move-result v4

    .line 3547
    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v5, p5

    move/from16 v6, p6

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/inputmethod/DefaultImeVisibilityApplier;->performShowIme(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;ILandroid/os/ResultReceiver;I)V

    .line 3550
    iget-object v1, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    invoke-virtual {v1, v10}, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->setInputShown(Z)V

    .line 3551
    return v10

    .line 3553
    :cond_98
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v1

    invoke-interface {v1, v7, v4}, Landroid/view/inputmethod/ImeTracker;->onProgress(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3554
    iput-object v7, v0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    .line 3556
    return v2
.end method

.method public showInputMethodPickerFromClient(Lcom/android/internal/inputmethod/IInputMethodClient;I)V
    .registers 7
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "auxiliarySubtypeMode"    # I

    .line 4025
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4026
    :try_start_3
    invoke-direct {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->canShowInputMethodPickerLocked(Lcom/android/internal/inputmethod/IInputMethodClient;)Z

    move-result v1

    if-nez v1, :cond_2f

    .line 4027
    const-string v1, "InputMethodManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Ignoring showInputMethodPickerFromClient of uid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4028
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 4027
    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 4029
    monitor-exit v0

    return-void

    .line 4038
    :catchall_2d
    move-exception v1

    goto :goto_45

    .line 4035
    :cond_2f
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v1, :cond_38

    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget v1, v1, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    goto :goto_39

    :cond_38
    const/4 v1, 0x0

    .line 4036
    .local v1, "displayId":I
    :goto_39
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x1

    invoke-virtual {v2, v3, p2, v1}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v2

    .line 4037
    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 4038
    .end local v1    # "displayId":I
    monitor-exit v0

    .line 4039
    return-void

    .line 4038
    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_3 .. :try_end_46} :catchall_2d

    throw v1
.end method

.method public showInputMethodPickerFromSystem(II)V
    .registers 5
    .param p1, "auxiliarySubtypeMode"    # I
    .param p2, "displayId"    # I

    .line 4046
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 4047
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 4048
    return-void
.end method

.method public showSoftInput(Lcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z
    .registers 26
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "windowToken"    # Landroid/os/IBinder;
    .param p3, "statsToken"    # Landroid/view/inputmethod/ImeTracker$Token;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "flags"    # I
    .param p5, "lastClickToolType"    # I
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;
    .param p7, "reason"    # I

    .line 3173
    move-object/from16 v8, p0

    move-object/from16 v9, p3

    move-object/from16 v10, p6

    const-string v0, "IMMS.showSoftInput"

    const-wide/16 v11, 0x20

    invoke-static {v11, v12, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3174
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    .line 3175
    .local v13, "uid":I
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const-string v1, "InputMethodManagerService#showSoftInput"

    iget-object v2, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/inputmethod/ImeTracing;->triggerManagerServiceDump(Ljava/lang/String;Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;)V

    .line 3177
    const-class v14, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v14

    .line 3178
    :try_start_1f
    const-string/jumbo v0, "showSoftInput"
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_aa

    move-object/from16 v15, p1

    :try_start_24
    invoke-direct {v8, v13, v15, v0, v9}, Lcom/android/server/inputmethod/InputMethodManagerService;->canInteractWithImeLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;Landroid/view/inputmethod/ImeTracker$Token;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3b

    .line 3179
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v0

    const/4 v2, 0x3

    invoke-interface {v0, v9, v2}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 3181
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 3182
    monitor-exit v14

    return v1

    .line 3208
    :catchall_38
    move-exception v0

    goto/16 :goto_ad

    .line 3184
    :cond_3b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2
    :try_end_3f
    .catchall {:try_start_24 .. :try_end_3f} :catchall_38

    move-wide/from16 v16, v2

    .line 3187
    .local v16, "ident":J
    :try_start_41
    invoke-static {}, Landroid/view/inputmethod/Flags;->refactorInsetsController()Z

    move-result v0

    if-eqz v0, :cond_88

    .line 3188
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->isInputShownLocked()Z

    move-result v0

    .line 3189
    .local v0, "wasVisible":Z
    iget-object v2, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    if-eqz v2, :cond_7f

    iget-object v2, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v2, :cond_7f

    iget-object v2, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    if-eqz v2, :cond_7f

    .line 3191
    iget-object v2, v8, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindowClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setImeVisibility(Z)V

    .line 3192
    if-eqz v10, :cond_76

    .line 3193
    nop

    .line 3194
    if-eqz v0, :cond_6d

    goto :goto_6e

    .line 3195
    :cond_6d
    const/4 v1, 0x2

    :goto_6e
    nop

    .line 3193
    const/4 v2, 0x0

    invoke-virtual {v10, v1, v2}, Landroid/os/ResultReceiver;->send(ILandroid/os/Bundle;)V
    :try_end_73
    .catchall {:try_start_41 .. :try_end_73} :catchall_74

    goto :goto_76

    .line 3205
    .end local v0    # "wasVisible":Z
    :catchall_74
    move-exception v0

    goto :goto_a2

    .line 3197
    .restart local v0    # "wasVisible":Z
    :cond_76
    :goto_76
    nop

    .line 3205
    :try_start_77
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3206
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v14

    .line 3197
    return v3

    .line 3199
    :cond_7f
    nop

    .line 3205
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3206
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v14
    :try_end_87
    .catchall {:try_start_77 .. :try_end_87} :catchall_38

    .line 3199
    return v1

    .line 3201
    .end local v0    # "wasVisible":Z
    :cond_88
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    :try_start_96
    invoke-virtual/range {v1 .. v7}, Lcom/android/server/inputmethod/InputMethodManagerService;->showCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z

    move-result v0
    :try_end_9a
    .catchall {:try_start_96 .. :try_end_9a} :catchall_74

    .line 3205
    :try_start_9a
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3206
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v14

    .line 3201
    return v0

    .line 3205
    :goto_a2
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3206
    invoke-static {v11, v12}, Landroid/os/Trace;->traceEnd(J)V

    .line 3207
    nop

    .end local v13    # "uid":I
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "windowToken":Landroid/os/IBinder;
    .end local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .end local p4    # "flags":I
    .end local p5    # "lastClickToolType":I
    .end local p6    # "resultReceiver":Landroid/os/ResultReceiver;
    .end local p7    # "reason":I
    throw v0

    .line 3208
    .end local v16    # "ident":J
    .restart local v13    # "uid":I
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "windowToken":Landroid/os/IBinder;
    .restart local p3    # "statsToken":Landroid/view/inputmethod/ImeTracker$Token;
    .restart local p4    # "flags":I
    .restart local p5    # "lastClickToolType":I
    .restart local p6    # "resultReceiver":Landroid/os/ResultReceiver;
    .restart local p7    # "reason":I
    :catchall_aa
    move-exception v0

    move-object/from16 v15, p1

    :goto_ad
    monitor-exit v14
    :try_end_ae
    .catchall {:try_start_9a .. :try_end_ae} :catchall_38

    throw v0
.end method

.method showSoftInputInternal(Landroid/os/IBinder;)Z
    .registers 14
    .param p1, "windowToken"    # Landroid/os/IBinder;

    .line 3212
    const-string v0, "IMMS.showSoftInputInternal"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3213
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const-string v3, "InputMethodManagerService#showSoftInput"

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    invoke-virtual {v0, v3, v4}, Lcom/android/internal/inputmethod/ImeTracing;->triggerManagerServiceDump(Ljava/lang/String;Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;)V

    .line 3215
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 3216
    :try_start_15
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_19
    .catchall {:try_start_15 .. :try_end_19} :catchall_2c

    .line 3219
    .local v3, "ident":J
    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v5, p0

    move-object v6, p1

    :try_start_20
    invoke-virtual/range {v5 .. v11}, Lcom/android/server/inputmethod/InputMethodManagerService;->showCurrentInputLocked(Landroid/os/IBinder;Landroid/view/inputmethod/ImeTracker$Token;IILandroid/os/ResultReceiver;I)Z

    move-result v5
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_2e

    .line 3223
    :try_start_24
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3224
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    monitor-exit v0

    .line 3219
    return v5

    .line 3226
    .end local v3    # "ident":J
    :catchall_2c
    move-exception v1

    goto :goto_37

    .line 3223
    .restart local v3    # "ident":J
    :catchall_2e
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3224
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 3225
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "windowToken":Landroid/os/IBinder;
    throw v5

    .line 3226
    .end local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "windowToken":Landroid/os/IBinder;
    :goto_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_24 .. :try_end_38} :catchall_2c

    throw v1
.end method

.method public startConnectionlessStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;ILandroid/view/inputmethod/CursorAnchorInfo;Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;)V
    .registers 22
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p2, "userId"    # I
    .param p3, "cursorAnchorInfo"    # Landroid/view/inputmethod/CursorAnchorInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "delegatePackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "delegatorPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "callback"    # Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 3258
    move-object v7, p0

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    const-class v1, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v1

    .line 3259
    move/from16 v10, p2

    :try_start_a
    invoke-virtual {p0, v10}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    move-object v2, v0

    .line 3260
    .local v2, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodBindingController;->supportsConnectionlessStylusHandwriting()Z

    move-result v0

    const/4 v3, 0x1

    if-nez v0, :cond_35

    .line 3261
    const-string v0, "InputMethodManagerService"

    const-string v4, "Connectionless stylus handwriting mode unsupported by IME."

    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1d
    .catchall {:try_start_a .. :try_end_1d} :catchall_21

    .line 3263
    :try_start_1d
    invoke-interface {v9, v3}, Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;->onError(I)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_1d .. :try_end_20} :catch_26
    .catchall {:try_start_1d .. :try_end_20} :catchall_21

    .line 3267
    goto :goto_33

    .line 3270
    .end local v2    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :catchall_21
    move-exception v0

    move-object/from16 v13, p1

    goto/16 :goto_ac

    .line 3264
    .restart local v2    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :catch_26
    move-exception v0

    move-object v3, v0

    move-object v0, v3

    .line 3265
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_29
    const-string v3, "InputMethodManagerService"

    const-string v4, "Failed to report CONNECTIONLESS_HANDWRITING_ERROR_UNSUPPORTED"

    invoke-static {v3, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3266
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 3268
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_33
    monitor-exit v1

    return-void

    .line 3260
    :cond_35
    nop

    .line 3270
    .end local v2    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_29 .. :try_end_37} :catchall_21

    .line 3272
    move-object/from16 v11, p6

    .line 3273
    .local v11, "immsCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    if-eqz p4, :cond_3e

    if-eqz v8, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 v3, 0x0

    :goto_3f
    move v12, v3

    .line 3274
    .local v12, "isForDelegation":Z
    const/4 v0, 0x2

    if-eqz v12, :cond_8a

    .line 3275
    const-class v1, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v1

    .line 3276
    :try_start_46
    iget-object v2, v7, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;
    :try_end_48
    .catchall {:try_start_46 .. :try_end_48} :catchall_85

    move-object/from16 v13, p1

    :try_start_4a
    invoke-virtual {v2, v13, v8}, Lcom/android/server/inputmethod/ClientController;->verifyClientAndPackageMatch(Lcom/android/internal/inputmethod/IInputMethodClient;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_64

    .line 3286
    monitor-exit v1
    :try_end_51
    .catchall {:try_start_4a .. :try_end_51} :catchall_62

    .line 3287
    new-instance v14, Lcom/android/server/inputmethod/InputMethodManagerService$3;

    move-object v1, v14

    move-object v2, p0

    move/from16 v3, p2

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService$3;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;ILjava/lang/String;Ljava/lang/String;Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;)V

    move-object v11, v14

    goto :goto_8c

    .line 3286
    :catchall_62
    move-exception v0

    goto :goto_88

    .line 3277
    :cond_64
    :try_start_64
    const-string v2, "InputMethodManagerService"

    const-string/jumbo v3, "startConnectionlessStylusHandwriting() fail"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6c
    .catchall {:try_start_64 .. :try_end_6c} :catchall_62

    .line 3279
    :try_start_6c
    invoke-interface {v9, v0}, Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;->onError(I)V
    :try_end_6f
    .catch Landroid/os/RemoteException; {:try_start_6c .. :try_end_6f} :catch_70
    .catchall {:try_start_6c .. :try_end_6f} :catchall_62

    .line 3283
    goto :goto_7d

    .line 3280
    :catch_70
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 3281
    .restart local v0    # "e":Landroid/os/RemoteException;
    :try_start_73
    const-string v2, "InputMethodManagerService"

    const-string v3, "Failed to report CONNECTIONLESS_HANDWRITING_ERROR_OTHER"

    invoke-static {v2, v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3282
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 3284
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_7d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Delegator doesn\'t match UID"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v11    # "immsCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .end local v12    # "isForDelegation":Z
    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p2    # "userId":I
    .end local p3    # "cursorAnchorInfo":Landroid/view/inputmethod/CursorAnchorInfo;
    .end local p4    # "delegatePackageName":Ljava/lang/String;
    .end local p5    # "delegatorPackageName":Ljava/lang/String;
    .end local p6    # "callback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    throw v0

    .line 3286
    .restart local v11    # "immsCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .restart local v12    # "isForDelegation":Z
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p2    # "userId":I
    .restart local p3    # "cursorAnchorInfo":Landroid/view/inputmethod/CursorAnchorInfo;
    .restart local p4    # "delegatePackageName":Ljava/lang/String;
    .restart local p5    # "delegatorPackageName":Ljava/lang/String;
    .restart local p6    # "callback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    :catchall_85
    move-exception v0

    move-object/from16 v13, p1

    :goto_88
    monitor-exit v1
    :try_end_89
    .catchall {:try_start_73 .. :try_end_89} :catchall_62

    throw v0

    .line 3274
    :cond_8a
    move-object/from16 v13, p1

    .line 3305
    :goto_8c
    const/4 v3, 0x0

    move-object v1, p0

    move-object/from16 v2, p1

    move-object v4, v11

    move-object/from16 v5, p3

    move v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;ZLcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;Landroid/view/inputmethod/CursorAnchorInfo;Z)Z

    move-result v1

    if-nez v1, :cond_ab

    .line 3308
    :try_start_9a
    invoke-interface {v9, v0}, Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;->onError(I)V
    :try_end_9d
    .catch Landroid/os/RemoteException; {:try_start_9a .. :try_end_9d} :catch_9e

    .line 3312
    goto :goto_ab

    .line 3309
    :catch_9e
    move-exception v0

    move-object v1, v0

    move-object v0, v1

    .line 3310
    .restart local v0    # "e":Landroid/os/RemoteException;
    const-string v1, "InputMethodManagerService"

    const-string v2, "Failed to report CONNECTIONLESS_HANDWRITING_ERROR_OTHER"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3311
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 3314
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_ab
    :goto_ab
    return-void

    .line 3270
    .end local v11    # "immsCallback":Lcom/android/internal/inputmethod/IConnectionlessHandwritingCallback;
    .end local v12    # "isForDelegation":Z
    :goto_ac
    :try_start_ac
    monitor-exit v1
    :try_end_ad
    .catchall {:try_start_ac .. :try_end_ad} :catchall_ae

    throw v0

    :catchall_ae
    move-exception v0

    goto :goto_ac
.end method

.method public startImeTrace()V
    .registers 4

    .line 4596
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/inputmethod/ImeTracing;->startTrace(Ljava/io/PrintWriter;)V

    .line 4597
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4598
    :try_start_b
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    new-instance v2, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v2}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda16;-><init>()V

    invoke-virtual {v1, v2}, Lcom/android/server/inputmethod/ClientController;->forAllClients(Ljava/util/function/Consumer;)V

    .line 4599
    monitor-exit v0

    .line 4600
    return-void

    .line 4599
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_17

    throw v1
.end method

.method public startInputOrWindowGainedFocus(ILcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/IBinder;IIILandroid/view/inputmethod/EditorInfo;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;IILandroid/window/ImeOnBackInvokedDispatcher;)Lcom/android/internal/inputmethod/InputBindResult;
    .registers 37
    .param p1, "startInputReason"    # I
    .param p2, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p3, "windowToken"    # Landroid/os/IBinder;
    .param p4, "startInputFlags"    # I
    .param p5, "softInputMode"    # I
    .param p6, "windowFlags"    # I
    .param p7, "editorInfo"    # Landroid/view/inputmethod/EditorInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8, "inputConnection"    # Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .param p9, "remoteAccessibilityInputConnection"    # Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .param p10, "unverifiedTargetSdkVersion"    # I
    .param p11, "userId"    # I
    .param p12, "imeDispatcher"    # Landroid/window/ImeOnBackInvokedDispatcher;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 3715
    move-object/from16 v15, p0

    move-object/from16 v14, p3

    move-object/from16 v13, p7

    move/from16 v11, p11

    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    if-eq v0, v11, :cond_2d

    .line 3716
    iget-object v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 3719
    if-eqz v13, :cond_25

    iget-object v0, v13, Landroid/view/inputmethod/EditorInfo;->targetInputMethodUser:Landroid/os/UserHandle;

    if-eqz v0, :cond_25

    iget-object v0, v13, Landroid/view/inputmethod/EditorInfo;->targetInputMethodUser:Landroid/os/UserHandle;

    .line 3720
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    if-ne v0, v11, :cond_25

    goto :goto_2d

    .line 3721
    :cond_25
    new-instance v0, Ljava/security/InvalidParameterException;

    const-string v1, "EditorInfo#targetInputMethodUser must also be specified for cross-user startInputOrWindowGainedFocus()"

    invoke-direct {v0, v1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3725
    :cond_2d
    :goto_2d
    if-nez v14, :cond_3a

    .line 3726
    const-string v0, "InputMethodManagerService"

    const-string/jumbo v1, "windowToken cannot be null."

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3727
    sget-object v0, Lcom/android/internal/inputmethod/InputBindResult;->NULL:Lcom/android/internal/inputmethod/InputBindResult;

    return-object v0

    .line 3730
    :cond_3a
    iget-object v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v0, v11}, Lcom/android/server/pm/UserManagerInternal;->isUserRunning(I)Z

    move-result v0

    if-nez v0, :cond_60

    .line 3735
    const-string v0, "InputMethodManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User #"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is not running."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3736
    sget-object v0, Lcom/android/internal/inputmethod/InputBindResult;->INVALID_USER:Lcom/android/internal/inputmethod/InputBindResult;

    return-object v0

    .line 3739
    :cond_60
    const-wide/16 v9, 0x20

    :try_start_62
    const-string v0, "IMMS.startInputOrWindowGainedFocus"

    invoke-static {v9, v10, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 3741
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const-string v1, "InputMethodManagerService#startInputOrWindowGainedFocus"

    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mDumper:Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/inputmethod/ImeTracing;->triggerManagerServiceDump(Ljava/lang/String;Lcom/android/internal/inputmethod/ImeTracing$ServiceDumper;)V

    .line 3744
    const-class v16, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v16
    :try_end_75
    .catchall {:try_start_62 .. :try_end_75} :catchall_27b

    .line 3745
    :try_start_75
    invoke-virtual {v15, v11}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v12

    .line 3747
    .local v12, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    iget-boolean v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    if-nez v0, :cond_9c

    .line 3748
    new-instance v0, Lcom/android/internal/inputmethod/InputBindResult;

    .line 3751
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getSelectedMethodIdLocked()Ljava/lang/String;

    move-result-object v6

    .line 3752
    invoke-virtual {v12}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v7

    const/4 v8, 0x0

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v8}, Lcom/android/internal/inputmethod/InputBindResult;-><init>(ILcom/android/internal/inputmethod/IInputMethodSession;Landroid/util/SparseArray;Landroid/view/InputChannel;Ljava/lang/String;IZ)V

    monitor-exit v16
    :try_end_92
    .catchall {:try_start_75 .. :try_end_92} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3748
    return-object v0

    .line 3849
    .end local v12    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :catchall_96
    move-exception v0

    move-wide/from16 v22, v9

    move-object v15, v13

    goto/16 :goto_279

    .line 3755
    .restart local v12    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :cond_9c
    :try_start_9c
    iget-object v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    invoke-interface/range {p2 .. p2}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/inputmethod/ClientController;->getClient(Landroid/os/IBinder;)Lcom/android/server/inputmethod/ClientState;

    move-result-object v0

    move-object v8, v0

    .line 3756
    .local v8, "cs":Lcom/android/server/inputmethod/ClientState;
    if-eqz v8, :cond_259

    .line 3759
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_ad
    .catchall {:try_start_9c .. :try_end_ad} :catchall_96

    move-wide/from16 v17, v0

    .line 3762
    .local v17, "ident":J
    :try_start_af
    iget-boolean v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z
    :try_end_b1
    .catchall {:try_start_af .. :try_end_b1} :catchall_218

    const/4 v1, 0x0

    if-nez v0, :cond_101

    :try_start_b4
    iget-object v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    if-eqz v0, :cond_101

    .line 3765
    iget-object v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserSwitchHandlerTask:Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;

    iget v0, v0, Lcom/android/server/inputmethod/InputMethodManagerService$UserSwitchHandlerTask;->mToUserId:I

    .line 3766
    .local v0, "nextUserId":I
    if-ne v11, v0, :cond_d5

    .line 3767
    iget-object v1, v8, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v15, v11, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleSwitchUserTaskLocked(ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V

    .line 3768
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->USER_SWITCHING:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_c5
    .catchall {:try_start_b4 .. :try_end_c5} :catchall_cd

    .line 3847
    :try_start_c5
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_c9
    .catchall {:try_start_c5 .. :try_end_c9} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3768
    return-object v1

    .line 3847
    .end local v0    # "nextUserId":I
    :catchall_cd
    move-exception v0

    move-object/from16 v21, v8

    move-wide/from16 v22, v9

    move-object v15, v13

    goto/16 :goto_254

    .line 3770
    .restart local v0    # "nextUserId":I
    :cond_d5
    :try_start_d5
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    iget v3, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {v2, v3, v1}, Lcom/android/server/pm/UserManagerInternal;->getProfileIds(IZ)[I

    move-result-object v2

    .line 3772
    .local v2, "profileIdsWithDisabled":[I
    array-length v3, v2

    :goto_de
    if-ge v1, v3, :cond_f7

    aget v4, v2, v1

    .line 3773
    .local v4, "profileId":I
    if-ne v4, v11, :cond_f3

    .line 3774
    iget-object v1, v8, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v15, v11, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleSwitchUserTaskLocked(ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V

    .line 3775
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->USER_SWITCHING:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_eb
    .catchall {:try_start_d5 .. :try_end_eb} :catchall_cd

    .line 3847
    :try_start_eb
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_ef
    .catchall {:try_start_eb .. :try_end_ef} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3775
    return-object v1

    .line 3773
    :cond_f3
    nop

    .line 3772
    .end local v4    # "profileId":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_de

    .line 3778
    :cond_f7
    :try_start_f7
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->INVALID_USER:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_f9
    .catchall {:try_start_f7 .. :try_end_f9} :catchall_cd

    .line 3847
    :try_start_f9
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_fd
    .catchall {:try_start_f9 .. :try_end_fd} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3778
    return-object v1

    .line 3783
    .end local v0    # "nextUserId":I
    .end local v2    # "profileIdsWithDisabled":[I
    :cond_101
    :try_start_101
    iget-object v0, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    iget v2, v8, Lcom/android/server/inputmethod/ClientState;->mUid:I

    iget v3, v8, Lcom/android/server/inputmethod/ClientState;->mPid:I

    iget v4, v8, Lcom/android/server/inputmethod/ClientState;->mSelfReportedDisplayId:I

    invoke-virtual {v0, v14, v2, v3, v4}, Lcom/android/server/wm/WindowManagerInternal;->hasInputMethodClientFocus(Landroid/os/IBinder;III)I

    move-result v0

    .line 3785
    .local v0, "imeClientFocus":I
    packed-switch v0, :pswitch_data_284

    .line 3808
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mImePlatformCompatUtils:Lcom/android/server/inputmethod/ImePlatformCompatUtils;

    iget v3, v8, Lcom/android/server/inputmethod/ClientState;->mUid:I

    .line 3809
    invoke-virtual {v2, v3}, Lcom/android/server/inputmethod/ImePlatformCompatUtils;->shouldClearShowForcedFlag(I)Z

    move-result v2

    move/from16 v19, v2

    .line 3810
    .local v19, "shouldClearFlag":Z
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    iget-boolean v2, v2, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->mShowForced:Z

    move/from16 v20, v2

    .line 3811
    .local v20, "showForced":Z
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;
    :try_end_124
    .catchall {:try_start_101 .. :try_end_124} :catchall_218

    if-eq v2, v14, :cond_12e

    if-eqz v20, :cond_12e

    if-eqz v19, :cond_12e

    .line 3813
    :try_start_12a
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mVisibilityStateComputer:Lcom/android/server/inputmethod/ImeVisibilityStateComputer;

    iput-boolean v1, v2, Lcom/android/server/inputmethod/ImeVisibilityStateComputer;->mShowForced:Z
    :try_end_12e
    .catchall {:try_start_12a .. :try_end_12e} :catchall_cd

    .line 3817
    :cond_12e
    :try_start_12e
    iget-boolean v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z
    :try_end_130
    .catchall {:try_start_12e .. :try_end_130} :catchall_218

    if-nez v2, :cond_174

    :try_start_132
    iget v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-eq v11, v2, :cond_174

    .line 3818
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    iget v3, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 3819
    invoke-virtual {v2, v3, v1}, Lcom/android/server/pm/UserManagerInternal;->getProfileIds(IZ)[I

    move-result-object v2

    .line 3818
    invoke-static {v2, v11}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v2

    if-eqz v2, :cond_153

    .line 3823
    iget-object v1, v8, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v15, v11, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->scheduleSwitchUserTaskLocked(ILcom/android/server/inputmethod/IInputMethodClientInvoker;)V

    .line 3824
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->USER_SWITCHING:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_14b
    .catchall {:try_start_132 .. :try_end_14b} :catchall_cd

    .line 3847
    :try_start_14b
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_14f
    .catchall {:try_start_14b .. :try_end_14f} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3824
    return-object v1

    .line 3826
    :cond_153
    :try_start_153
    const-string v2, "InputMethodManagerService"

    const-string v3, "A background user is requesting window. Hiding IME."

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3827
    const-string v2, "InputMethodManagerService"

    const-string v3, "If you need to impersonate a foreground user/profile from a background user, use EditorInfo.targetInputMethodUser with INTERACT_ACROSS_USERS_FULL permission."

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3830
    iget-object v2, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeBindingState:Lcom/android/server/inputmethod/ImeBindingState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ImeBindingState;->mFocusedWindow:Landroid/os/IBinder;

    const/16 v3, 0xb

    invoke-direct {v15, v2, v1, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideCurrentInputLocked(Landroid/os/IBinder;II)Z

    .line 3832
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->INVALID_USER:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_16c
    .catchall {:try_start_153 .. :try_end_16c} :catchall_cd

    .line 3847
    :try_start_16c
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_170
    .catchall {:try_start_16c .. :try_end_170} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3832
    return-object v1

    .line 3835
    :cond_174
    if-eqz v13, :cond_1ae

    :try_start_176
    iget-object v1, v15, Lcom/android/server/inputmethod/InputMethodManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    iget v2, v8, Lcom/android/server/inputmethod/ClientState;->mUid:I

    iget-object v3, v13, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcom/android/server/inputmethod/InputMethodUtils;->checkIfPackageBelongsToUid(Landroid/content/pm/PackageManagerInternal;ILjava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1ae

    .line 3837
    const-string v1, "InputMethodManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Rejecting this client as it reported an invalid package name. uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v8, Lcom/android/server/inputmethod/ClientState;->mUid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " package="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v13, Landroid/view/inputmethod/EditorInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3839
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->INVALID_PACKAGE_NAME:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_1a6
    .catchall {:try_start_176 .. :try_end_1a6} :catchall_cd

    .line 3847
    :try_start_1a6
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_1aa
    .catchall {:try_start_1a6 .. :try_end_1aa} :catchall_96

    .line 3861
    invoke-static {v9, v10}, Landroid/os/Trace;->traceEnd(J)V

    .line 3839
    return-object v1

    .line 3842
    :cond_1ae
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move-object/from16 v21, v8

    .end local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .local v21, "cs":Lcom/android/server/inputmethod/ClientState;
    move-object/from16 v8, p7

    move-wide/from16 v22, v9

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move/from16 v11, p10

    move-object v15, v13

    move-object/from16 v13, p12

    move-object/from16 v14, v21

    :try_start_1cd
    invoke-direct/range {v1 .. v14}, Lcom/android/server/inputmethod/InputMethodManagerService;->startInputOrWindowGainedFocusInternalLocked(ILcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/IBinder;IIILandroid/view/inputmethod/EditorInfo;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;ILcom/android/server/inputmethod/InputMethodBindingController;Landroid/window/ImeOnBackInvokedDispatcher;Lcom/android/server/inputmethod/ClientState;)Lcom/android/internal/inputmethod/InputBindResult;

    move-result-object v1
    :try_end_1d1
    .catchall {:try_start_1cd .. :try_end_1d1} :catchall_216

    .line 3847
    .end local v0    # "imeClientFocus":I
    .end local v19    # "shouldClearFlag":Z
    .end local v20    # "showForced":Z
    .local v1, "result":Lcom/android/internal/inputmethod/InputBindResult;
    :try_start_1d1
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3848
    nop

    .line 3849
    .end local v12    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v17    # "ident":J
    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    monitor-exit v16
    :try_end_1d6
    .catchall {:try_start_1d1 .. :try_end_1d6} :catchall_214

    .line 3850
    if-nez v1, :cond_20f

    .line 3852
    :try_start_1d8
    const-string v0, "InputMethodManagerService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "InputBindResult is @NonNull. startInputReason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3853
    invoke-static/range {p1 .. p1}, Lcom/android/internal/inputmethod/InputMethodDebug;->startInputReasonToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " windowFlags=#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3854
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " editorInfo="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3852
    invoke-static {v0, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 3856
    sget-object v0, Lcom/android/internal/inputmethod/InputBindResult;->NULL:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_208
    .catchall {:try_start_1d8 .. :try_end_208} :catchall_20c

    .line 3861
    invoke-static/range {v22 .. v23}, Landroid/os/Trace;->traceEnd(J)V

    .line 3856
    return-object v0

    .line 3861
    .end local v1    # "result":Lcom/android/internal/inputmethod/InputBindResult;
    :catchall_20c
    move-exception v0

    goto/16 :goto_27f

    .line 3859
    .restart local v1    # "result":Lcom/android/internal/inputmethod/InputBindResult;
    :cond_20f
    nop

    .line 3861
    invoke-static/range {v22 .. v23}, Landroid/os/Trace;->traceEnd(J)V

    .line 3859
    return-object v1

    .line 3849
    .end local v1    # "result":Lcom/android/internal/inputmethod/InputBindResult;
    :catchall_214
    move-exception v0

    goto :goto_279

    .line 3847
    .restart local v12    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .restart local v17    # "ident":J
    .restart local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    :catchall_216
    move-exception v0

    goto :goto_254

    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    :catchall_218
    move-exception v0

    move-object/from16 v21, v8

    move-wide/from16 v22, v9

    move-object v15, v13

    .end local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    goto :goto_254

    .line 3800
    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v0    # "imeClientFocus":I
    .restart local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    :pswitch_21f
    move-object/from16 v21, v8

    move-wide/from16 v22, v9

    move-object v15, v13

    .end local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    :try_start_224
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->NOT_IME_TARGET_WINDOW:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_226
    .catchall {:try_start_224 .. :try_end_226} :catchall_216

    .line 3847
    :try_start_226
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_22a
    .catchall {:try_start_226 .. :try_end_22a} :catchall_214

    .line 3861
    invoke-static/range {v22 .. v23}, Landroid/os/Trace;->traceEnd(J)V

    .line 3800
    return-object v1

    .line 3787
    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    :pswitch_22e
    move-object/from16 v21, v8

    move-wide/from16 v22, v9

    move-object v15, v13

    .end local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    :try_start_233
    const-string v1, "InputMethodManagerService"

    const-string/jumbo v2, "startInputOrWindowGainedFocusInternal: display ID mismatch."

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3789
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->DISPLAY_ID_MISMATCH:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_23d
    .catchall {:try_start_233 .. :try_end_23d} :catchall_216

    .line 3847
    :try_start_23d
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_241
    .catchall {:try_start_23d .. :try_end_241} :catchall_214

    .line 3861
    invoke-static/range {v22 .. v23}, Landroid/os/Trace;->traceEnd(J)V

    .line 3789
    return-object v1

    .line 3802
    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    :pswitch_245
    move-object/from16 v21, v8

    move-wide/from16 v22, v9

    move-object v15, v13

    .end local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    :try_start_24a
    sget-object v1, Lcom/android/internal/inputmethod/InputBindResult;->INVALID_DISPLAY_ID:Lcom/android/internal/inputmethod/InputBindResult;
    :try_end_24c
    .catchall {:try_start_24a .. :try_end_24c} :catchall_216

    .line 3847
    :try_start_24c
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v16
    :try_end_250
    .catchall {:try_start_24c .. :try_end_250} :catchall_214

    .line 3861
    invoke-static/range {v22 .. v23}, Landroid/os/Trace;->traceEnd(J)V

    .line 3802
    return-object v1

    .line 3847
    .end local v0    # "imeClientFocus":I
    :goto_254
    :try_start_254
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3848
    nop

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "startInputReason":I
    .end local p2    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p3    # "windowToken":Landroid/os/IBinder;
    .end local p4    # "startInputFlags":I
    .end local p5    # "softInputMode":I
    .end local p6    # "windowFlags":I
    .end local p7    # "editorInfo":Landroid/view/inputmethod/EditorInfo;
    .end local p8    # "inputConnection":Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .end local p9    # "remoteAccessibilityInputConnection":Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .end local p10    # "unverifiedTargetSdkVersion":I
    .end local p11    # "userId":I
    .end local p12    # "imeDispatcher":Landroid/window/ImeOnBackInvokedDispatcher;
    throw v0

    .line 3757
    .end local v17    # "ident":J
    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "startInputReason":I
    .restart local p2    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p3    # "windowToken":Landroid/os/IBinder;
    .restart local p4    # "startInputFlags":I
    .restart local p5    # "softInputMode":I
    .restart local p6    # "windowFlags":I
    .restart local p7    # "editorInfo":Landroid/view/inputmethod/EditorInfo;
    .restart local p8    # "inputConnection":Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .restart local p9    # "remoteAccessibilityInputConnection":Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .restart local p10    # "unverifiedTargetSdkVersion":I
    .restart local p11    # "userId":I
    .restart local p12    # "imeDispatcher":Landroid/window/ImeOnBackInvokedDispatcher;
    :cond_259
    move-object/from16 v21, v8

    move-wide/from16 v22, v9

    move-object v15, v13

    .end local v8    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unknown client "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface/range {p2 .. p2}, Lcom/android/internal/inputmethod/IInputMethodClient;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "startInputReason":I
    .end local p2    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p3    # "windowToken":Landroid/os/IBinder;
    .end local p4    # "startInputFlags":I
    .end local p5    # "softInputMode":I
    .end local p6    # "windowFlags":I
    .end local p7    # "editorInfo":Landroid/view/inputmethod/EditorInfo;
    .end local p8    # "inputConnection":Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .end local p9    # "remoteAccessibilityInputConnection":Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .end local p10    # "unverifiedTargetSdkVersion":I
    .end local p11    # "userId":I
    .end local p12    # "imeDispatcher":Landroid/window/ImeOnBackInvokedDispatcher;
    throw v0

    .line 3849
    .end local v12    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    .end local v21    # "cs":Lcom/android/server/inputmethod/ClientState;
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "startInputReason":I
    .restart local p2    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p3    # "windowToken":Landroid/os/IBinder;
    .restart local p4    # "startInputFlags":I
    .restart local p5    # "softInputMode":I
    .restart local p6    # "windowFlags":I
    .restart local p7    # "editorInfo":Landroid/view/inputmethod/EditorInfo;
    .restart local p8    # "inputConnection":Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .restart local p9    # "remoteAccessibilityInputConnection":Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .restart local p10    # "unverifiedTargetSdkVersion":I
    .restart local p11    # "userId":I
    .restart local p12    # "imeDispatcher":Landroid/window/ImeOnBackInvokedDispatcher;
    :goto_279
    monitor-exit v16
    :try_end_27a
    .catchall {:try_start_254 .. :try_end_27a} :catchall_214

    .end local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .end local p1    # "startInputReason":I
    .end local p2    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .end local p3    # "windowToken":Landroid/os/IBinder;
    .end local p4    # "startInputFlags":I
    .end local p5    # "softInputMode":I
    .end local p6    # "windowFlags":I
    .end local p7    # "editorInfo":Landroid/view/inputmethod/EditorInfo;
    .end local p8    # "inputConnection":Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .end local p9    # "remoteAccessibilityInputConnection":Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .end local p10    # "unverifiedTargetSdkVersion":I
    .end local p11    # "userId":I
    .end local p12    # "imeDispatcher":Landroid/window/ImeOnBackInvokedDispatcher;
    :try_start_27a
    throw v0
    :try_end_27b
    .catchall {:try_start_27a .. :try_end_27b} :catchall_20c

    .line 3861
    .restart local p0    # "this":Lcom/android/server/inputmethod/InputMethodManagerService;
    .restart local p1    # "startInputReason":I
    .restart local p2    # "client":Lcom/android/internal/inputmethod/IInputMethodClient;
    .restart local p3    # "windowToken":Landroid/os/IBinder;
    .restart local p4    # "startInputFlags":I
    .restart local p5    # "softInputMode":I
    .restart local p6    # "windowFlags":I
    .restart local p7    # "editorInfo":Landroid/view/inputmethod/EditorInfo;
    .restart local p8    # "inputConnection":Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .restart local p9    # "remoteAccessibilityInputConnection":Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .restart local p10    # "unverifiedTargetSdkVersion":I
    .restart local p11    # "userId":I
    .restart local p12    # "imeDispatcher":Landroid/window/ImeOnBackInvokedDispatcher;
    :catchall_27b
    move-exception v0

    move-wide/from16 v22, v9

    move-object v15, v13

    :goto_27f
    invoke-static/range {v22 .. v23}, Landroid/os/Trace;->traceEnd(J)V

    .line 3862
    throw v0

    nop

    :pswitch_data_284
    .packed-switch -0x3
        :pswitch_245
        :pswitch_22e
        :pswitch_21f
    .end packed-switch
.end method

.method public startInputOrWindowGainedFocusAsync(ILcom/android/internal/inputmethod/IInputMethodClient;Landroid/os/IBinder;IIILandroid/view/inputmethod/EditorInfo;Lcom/android/internal/inputmethod/IRemoteInputConnection;Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;IILandroid/window/ImeOnBackInvokedDispatcher;I)V
    .registers 14
    .param p1, "startInputReason"    # I
    .param p2, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;
    .param p3, "windowToken"    # Landroid/os/IBinder;
    .param p4, "startInputFlags"    # I
    .param p5, "softInputMode"    # I
    .param p6, "windowFlags"    # I
    .param p7, "editorInfo"    # Landroid/view/inputmethod/EditorInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8, "inputConnection"    # Lcom/android/internal/inputmethod/IRemoteInputConnection;
    .param p9, "remoteAccessibilityInputConnection"    # Lcom/android/internal/inputmethod/IRemoteAccessibilityInputConnection;
    .param p10, "unverifiedTargetSdkVersion"    # I
    .param p11, "userId"    # I
    .param p12, "imeDispatcher"    # Landroid/window/ImeOnBackInvokedDispatcher;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p13, "startInputSeq"    # I

    .line 3703
    return-void
.end method

.method public startProtoDump([BILjava/lang/String;)V
    .registers 16
    .param p1, "protoDump"    # [B
    .param p2, "source"    # I
    .param p3, "where"    # Ljava/lang/String;

    .line 4542
    if-nez p1, :cond_6

    const/4 v0, 0x2

    if-eq p2, v0, :cond_6

    .line 4544
    return-void

    .line 4546
    :cond_6
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    .line 4547
    .local v0, "tracingInstance":Lcom/android/internal/inputmethod/ImeTracing;
    invoke-virtual {v0}, Lcom/android/internal/inputmethod/ImeTracing;->isAvailable()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {v0}, Lcom/android/internal/inputmethod/ImeTracing;->isEnabled()Z

    move-result v1

    if-nez v1, :cond_17

    :cond_16
    goto :goto_7b

    .line 4551
    :cond_17
    new-instance v1, Landroid/util/proto/ProtoOutputStream;

    invoke-direct {v1}, Landroid/util/proto/ProtoOutputStream;-><init>()V

    .line 4552
    .local v1, "proto":Landroid/util/proto/ProtoOutputStream;
    const-wide v2, 0x10b00000003L

    const-wide v4, 0x10900000002L

    const-wide v6, 0x10600000001L

    const-wide v8, 0x20b00000002L

    packed-switch p2, :pswitch_data_7c

    .line 4581
    return-void

    .line 4570
    :pswitch_34
    nop

    .line 4571
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v8

    .line 4572
    .local v8, "managerservice_token":J
    nop

    .line 4573
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 4572
    invoke-virtual {v1, v6, v7, v10, v11}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 4574
    invoke-virtual {v1, v4, v5, p3}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4575
    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 4577
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 4578
    goto :goto_77

    .line 4562
    .end local v8    # "managerservice_token":J
    :pswitch_4b
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v8

    .line 4563
    .local v8, "service_token":J
    nop

    .line 4564
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 4563
    invoke-virtual {v1, v6, v7, v10, v11}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 4565
    invoke-virtual {v1, v4, v5, p3}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4566
    invoke-virtual {v1, v2, v3, p1}, Landroid/util/proto/ProtoOutputStream;->write(J[B)V

    .line 4567
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 4568
    goto :goto_77

    .line 4554
    .end local v8    # "service_token":J
    :pswitch_61
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v8

    .line 4555
    .local v8, "client_token":J
    nop

    .line 4556
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v10

    .line 4555
    invoke-virtual {v1, v6, v7, v10, v11}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 4557
    invoke-virtual {v1, v4, v5, p3}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 4558
    invoke-virtual {v1, v2, v3, p1}, Landroid/util/proto/ProtoOutputStream;->write(J[B)V

    .line 4559
    invoke-virtual {v1, v8, v9}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 4560
    nop

    .line 4583
    .end local v8    # "client_token":J
    :goto_77
    invoke-virtual {v0, v1, p2}, Lcom/android/internal/inputmethod/ImeTracing;->addToBuffer(Landroid/util/proto/ProtoOutputStream;I)V

    .line 4584
    return-void

    .line 4548
    .end local v1    # "proto":Landroid/util/proto/ProtoOutputStream;
    :goto_7b
    return-void

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_61
        :pswitch_4b
        :pswitch_34
    .end packed-switch
.end method

.method public startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;)V
    .registers 3
    .param p1, "client"    # Lcom/android/internal/inputmethod/IInputMethodClient;

    .line 3249
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->startStylusHandwriting(Lcom/android/internal/inputmethod/IInputMethodClient;Z)V

    .line 3250
    return-void
.end method

.method public stopImeTrace()V
    .registers 4

    .line 4606
    invoke-static {}, Lcom/android/internal/inputmethod/ImeTracing;->getInstance()Lcom/android/internal/inputmethod/ImeTracing;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/inputmethod/ImeTracing;->stopTrace(Ljava/io/PrintWriter;)V

    .line 4607
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 4608
    :try_start_b
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mClientController:Lcom/android/server/inputmethod/ClientController;

    new-instance v2, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v2}, Lcom/android/server/inputmethod/ClientController;->forAllClients(Ljava/util/function/Consumer;)V

    .line 4609
    monitor-exit v0

    .line 4610
    return-void

    .line 4609
    :catchall_17
    move-exception v1

    monitor-exit v0
    :try_end_19
    .catchall {:try_start_b .. :try_end_19} :catchall_17

    throw v1
.end method

.method public systemRunning()V
    .registers 13

    .line 1502
    const-class v0, Lcom/android/server/inputmethod/ImfLock;

    monitor-enter v0

    .line 1506
    :try_start_3
    iget-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    if-nez v1, :cond_ce

    .line 1507
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSystemReady:Z

    .line 1508
    iget v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 1509
    .local v2, "currentUserId":I
    const-class v3, Lcom/android/server/statusbar/StatusBarManagerInternal;

    .line 1510
    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/statusbar/StatusBarManagerInternal;

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mStatusBarManagerInternal:Lcom/android/server/statusbar/StatusBarManagerInternal;

    .line 1511
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->hideStatusBarIconLocked()V

    .line 1512
    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    iget v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    invoke-direct {p0, v3, v4}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 1513
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mRes:Landroid/content/res/Resources;

    const v4, 0x11102ad

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    iput-boolean v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mShowOngoingImeSwitcherForPhones:Z

    .line 1515
    iget-boolean v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mShowOngoingImeSwitcherForPhones:Z

    if-eqz v3, :cond_3d

    .line 1516
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    new-instance v4, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;)V

    invoke-virtual {v3, v4}, Lcom/android/server/wm/WindowManagerInternal;->setOnHardKeyboardStatusChangeListener(Lcom/android/server/wm/WindowManagerInternal$OnHardKeyboardStatusChangeListener;)V

    goto :goto_3d

    .line 1574
    .end local v2    # "currentUserId":I
    :catchall_3a
    move-exception v1

    goto/16 :goto_d0

    .line 1523
    .restart local v2    # "currentUserId":I
    :cond_3d
    :goto_3d
    new-instance v3, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;I)V

    const-string v4, "Lazily initialize IMMS#mImeDrawsImeNavBarRes"

    invoke-static {v3, v4}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeDrawsImeNavBarResLazyInitFuture:Ljava/util/concurrent/Future;

    .line 1539
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMyPackageMonitor:Lcom/android/server/inputmethod/InputMethodManagerService$MyPackageMonitor;

    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    sget-object v5, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    iget-object v6, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mIoHandler:Landroid/os/Handler;

    invoke-virtual {v3, v4, v5, v6}, Lcom/android/internal/content/PackageMonitor;->register(Landroid/content/Context;Landroid/os/UserHandle;Landroid/os/Handler;)V

    .line 1540
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSettingsObserver:Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;

    invoke-virtual {v3, v2}, Lcom/android/server/inputmethod/InputMethodManagerService$SettingsObserver;->registerContentObserverLocked(I)V

    .line 1542
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 1543
    .local v3, "broadcastFilterForAllUsers":Landroid/content/IntentFilter;
    const-string v4, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1544
    iget-object v4, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    new-instance v5, Lcom/android/server/inputmethod/InputMethodManagerService$ImmsBroadcastReceiverForAllUsers;

    const/4 v11, 0x0

    invoke-direct {v5, p0, v11}, Lcom/android/server/inputmethod/InputMethodManagerService$ImmsBroadcastReceiverForAllUsers;-><init>(Lcom/android/server/inputmethod/InputMethodManagerService;Lcom/android/server/inputmethod/InputMethodManagerService$ImmsBroadcastReceiverForAllUsers-IA;)V

    sget-object v6, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v8, 0x0

    move-object v7, v3

    invoke-virtual/range {v4 .. v10}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 1548
    const-string v4, "default_input_method"

    invoke-static {v4, v11, v2}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->getString(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    .line 1550
    .local v4, "defaultImiId":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_84

    move v5, v1

    goto :goto_85

    :cond_84
    move v5, v6

    .line 1551
    .local v5, "imeSelectedOnBoot":Z
    :goto_85
    iget-object v7, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 1552
    invoke-static {v2}, Lcom/android/server/inputmethod/AdditionalSubtypeMapRepository;->get(I)Lcom/android/server/inputmethod/AdditionalSubtypeMap;

    move-result-object v8

    .line 1551
    invoke-static {v7, v2, v8, v6}, Lcom/android/server/inputmethod/InputMethodManagerService;->queryInputMethodServicesInternal(Landroid/content/Context;ILcom/android/server/inputmethod/AdditionalSubtypeMap;I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v7

    .line 1554
    .local v7, "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    invoke-static {v2, v7}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->put(ILcom/android/server/inputmethod/InputMethodSettings;)V

    .line 1555
    if-nez v5, :cond_96

    move v8, v1

    goto :goto_97

    :cond_96
    move v8, v6

    :goto_97
    invoke-virtual {p0, v8}, Lcom/android/server/inputmethod/InputMethodManagerService;->postInputMethodSettingUpdatedLocked(Z)V

    .line 1557
    invoke-virtual {p0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateFromSettingsLocked(Z)V

    .line 1558
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 1559
    invoke-static {v1, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1560
    invoke-virtual {v7}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v8

    .line 1558
    invoke-static {v1, v8}, Lcom/android/server/inputmethod/InputMethodUtils;->setNonSelectedSystemImesDisabledUntilUsed(Landroid/content/pm/PackageManager;Ljava/util/List;)V

    .line 1562
    new-instance v1, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v1}, Lcom/android/server/inputmethod/InputMethodManagerService$$ExternalSyntheticLambda8;-><init>()V

    const-string v8, "Start AdditionalSubtypeMapRepository\'s writer thread"

    invoke-static {v1, v8}, Lcom/android/server/SystemServerInitThreadPool;->submit(Ljava/lang/Runnable;Ljava/lang/String;)Ljava/util/concurrent/Future;

    move-result-object v1

    .line 1566
    .local v1, "unused":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    iget-boolean v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mExperimentalConcurrentMultiUserModeEnabled:Z

    if-eqz v8, :cond_ce

    .line 1567
    iget-object v8, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mUserManagerInternal:Lcom/android/server/pm/UserManagerInternal;

    invoke-virtual {v8}, Lcom/android/server/pm/UserManagerInternal;->getUserIds()[I

    move-result-object v8

    array-length v9, v8

    :goto_c0
    if-ge v6, v9, :cond_ce

    aget v10, v8, v6

    .line 1568
    .local v10, "userId":I
    iget v11, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    if-eq v10, v11, :cond_cb

    .line 1569
    invoke-virtual {p0, v10}, Lcom/android/server/inputmethod/InputMethodManagerService;->experimentalInitializeVisibleBackgroundUserLocked(I)V

    .line 1567
    .end local v10    # "userId":I
    :cond_cb
    add-int/lit8 v6, v6, 0x1

    goto :goto_c0

    .line 1574
    .end local v1    # "unused":Ljava/util/concurrent/Future;, "Ljava/util/concurrent/Future<*>;"
    .end local v2    # "currentUserId":I
    .end local v3    # "broadcastFilterForAllUsers":Landroid/content/IntentFilter;
    .end local v4    # "defaultImiId":Ljava/lang/String;
    .end local v5    # "imeSelectedOnBoot":Z
    .end local v7    # "newSettings":Lcom/android/server/inputmethod/InputMethodSettings;
    :cond_ce
    monitor-exit v0

    .line 1575
    return-void

    .line 1574
    :goto_d0
    monitor-exit v0
    :try_end_d1
    .catchall {:try_start_3 .. :try_end_d1} :catchall_3a

    throw v1
.end method

.method unbindCurrentClientLocked(I)V
    .registers 7
    .param p1, "unbindClientReason"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 1914
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    if-eqz v0, :cond_4b

    .line 1918
    iget-boolean v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 1919
    iput-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToMethod:Z

    .line 1920
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getCurMethodLocked()Lcom/android/server/inputmethod/IInputMethodInvoker;

    move-result-object v0

    .line 1921
    .local v0, "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    if-eqz v0, :cond_14

    .line 1922
    invoke-virtual {v0}, Lcom/android/server/inputmethod/IInputMethodInvoker;->unbindInput()V

    .line 1925
    .end local v0    # "curMethod":Lcom/android/server/inputmethod/IInputMethodInvoker;
    :cond_14
    iput-boolean v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBoundToAccessibility:Z

    .line 1930
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v0, v0, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v0, v1, v1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->setActive(ZZ)V

    .line 1935
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v0

    .line 1936
    .local v0, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iget-object v2, v2, Lcom/android/server/inputmethod/ClientState;->mClient:Lcom/android/server/inputmethod/IInputMethodClientInvoker;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodBindingController;->getSequenceNumber()I

    move-result v3

    invoke-virtual {v2, v3, p1}, Lcom/android/server/inputmethod/IInputMethodClientInvoker;->onUnbindMethod(II)V

    .line 1938
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iput-boolean v1, v2, Lcom/android/server/inputmethod/ClientState;->mSessionRequested:Z

    .line 1939
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    iput-boolean v1, v2, Lcom/android/server/inputmethod/ClientState;->mSessionRequestedForAccessibility:Z

    .line 1940
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurClient:Lcom/android/server/inputmethod/ClientState;

    .line 1941
    invoke-static {}, Landroid/view/inputmethod/ImeTracker;->forLogging()Landroid/view/inputmethod/ImeTracker;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    const/16 v4, 0x8

    invoke-interface {v2, v3, v4}, Landroid/view/inputmethod/ImeTracker;->onFailed(Landroid/view/inputmethod/ImeTracker$Token;I)V

    .line 1942
    iput-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurStatsToken:Landroid/view/inputmethod/ImeTracker$Token;

    .line 1943
    iget-object v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodMenuController;->hideInputMethodMenuLocked()V

    .line 1945
    .end local v0    # "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    :cond_4b
    return-void
.end method

.method updateFromSettingsLocked(Z)V
    .registers 3
    .param p1, "enabledMayChange"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2922
    invoke-virtual {p0, p1}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateInputMethodsFromSettingsLocked(Z)V

    .line 2923
    iget-object v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mMenuController:Lcom/android/server/inputmethod/InputMethodMenuController;

    invoke-virtual {v0}, Lcom/android/server/inputmethod/InputMethodMenuController;->updateKeyboardFromSettingsLocked()V

    .line 2924
    return-void
.end method

.method updateInputMethodsFromSettingsLocked(Z)V
    .registers 13
    .param p1, "enabledMayChange"    # Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2980
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    .line 2981
    .local v0, "userId":I
    invoke-static {v0}, Lcom/android/server/inputmethod/InputMethodSettingsRepository;->get(I)Lcom/android/server/inputmethod/InputMethodSettings;

    move-result-object v1

    .line 2982
    .local v1, "settings":Lcom/android/server/inputmethod/InputMethodSettings;
    const/4 v2, 0x4

    if-eqz p1, :cond_45

    .line 2983
    iget-object v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    invoke-static {v3, v0}, Lcom/android/server/inputmethod/InputMethodManagerService;->getPackageManagerForUser(Landroid/content/Context;I)Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 2986
    .local v3, "userAwarePackageManager":Landroid/content/pm/PackageManager;
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getEnabledInputMethodList()Ljava/util/ArrayList;

    move-result-object v4

    .line 2987
    .local v4, "enabled":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_14
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_45

    .line 2990
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/inputmethod/InputMethodInfo;

    .line 2991
    .local v6, "imm":Landroid/view/inputmethod/InputMethodInfo;
    const/4 v7, 0x0

    .line 2993
    .local v7, "ai":Landroid/content/pm/ApplicationInfo;
    :try_start_21
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 2994
    const-wide/32 v9, 0x8000

    invoke-static {v9, v10}, Landroid/content/pm/PackageManager$ApplicationInfoFlags;->of(J)Landroid/content/pm/PackageManager$ApplicationInfoFlags;

    move-result-object v9

    .line 2993
    invoke-virtual {v3, v8, v9}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;Landroid/content/pm/PackageManager$ApplicationInfoFlags;)Landroid/content/pm/ApplicationInfo;

    move-result-object v8
    :try_end_30
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_21 .. :try_end_30} :catch_32

    move-object v7, v8

    .line 2997
    goto :goto_33

    .line 2996
    :catch_32
    move-exception v8

    .line 2998
    :goto_33
    if-eqz v7, :cond_42

    iget v8, v7, Landroid/content/pm/ApplicationInfo;->enabledSetting:I

    if-ne v8, v2, :cond_42

    .line 3004
    invoke-virtual {v6}, Landroid/view/inputmethod/InputMethodInfo;->getPackageName()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x1

    invoke-virtual {v3, v8, v9, v10}, Landroid/content/pm/PackageManager;->setApplicationEnabledSetting(Ljava/lang/String;II)V

    .line 2987
    .end local v6    # "imm":Landroid/view/inputmethod/InputMethodInfo;
    .end local v7    # "ai":Landroid/content/pm/ApplicationInfo;
    :cond_42
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    .line 3011
    .end local v3    # "userAwarePackageManager":Landroid/content/pm/PackageManager;
    .end local v4    # "enabled":Ljava/util/List;, "Ljava/util/List<Landroid/view/inputmethod/InputMethodInfo;>;"
    .end local v5    # "i":I
    :cond_45
    iget v3, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mCurrentUserId:I

    invoke-virtual {p0, v3}, Lcom/android/server/inputmethod/InputMethodManagerService;->getInputMethodBindingController(I)Lcom/android/server/inputmethod/InputMethodBindingController;

    move-result-object v3

    .line 3012
    .local v3, "bindingController":Lcom/android/server/inputmethod/InputMethodBindingController;
    invoke-virtual {v3}, Lcom/android/server/inputmethod/InputMethodBindingController;->getDeviceIdToShowIme()I

    move-result v4

    if-nez v4, :cond_6c

    .line 3013
    const-string v4, "default_input_method"

    const/4 v5, 0x0

    invoke-static {v4, v5, v0}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->getString(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 3015
    .local v6, "ime":Ljava/lang/String;
    const-string v7, "default_device_input_method"

    invoke-static {v7, v5, v0}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->getString(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 3017
    .local v8, "defaultDeviceIme":Ljava/lang/String;
    if-eqz v8, :cond_6c

    invoke-static {v6, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_6c

    .line 3023
    invoke-static {v4, v8, v0}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->putString(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3025
    invoke-static {v7, v5, v0}, Lcom/android/server/inputmethod/SecureSettingsWrapper;->putString(Ljava/lang/String;Ljava/lang/String;I)V

    .line 3034
    .end local v6    # "ime":Ljava/lang/String;
    .end local v8    # "defaultDeviceIme":Ljava/lang/String;
    :cond_6c
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v4

    .line 3036
    .local v4, "id":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_80

    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->chooseNewDefaultIMELocked()Z

    move-result v5

    if-eqz v5, :cond_80

    .line 3037
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethod()Ljava/lang/String;

    move-result-object v4

    .line 3039
    :cond_80
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_aa

    .line 3041
    :try_start_86
    invoke-virtual {v1, v4}, Lcom/android/server/inputmethod/InputMethodSettings;->getSelectedInputMethodSubtypeId(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v4, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->setInputMethodLocked(Ljava/lang/String;I)V
    :try_end_8d
    .catch Ljava/lang/IllegalArgumentException; {:try_start_86 .. :try_end_8d} :catch_8e

    .line 3045
    :goto_8d
    goto :goto_ad

    .line 3042
    :catch_8e
    move-exception v2

    .line 3043
    .local v2, "e":Ljava/lang/IllegalArgumentException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unknown input method from prefs: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "InputMethodManagerService"

    invoke-static {v6, v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3044
    const/4 v5, 0x5

    invoke-virtual {p0, v5}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetCurrentMethodAndClientLocked(I)V

    .end local v2    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_8d

    .line 3048
    :cond_aa
    invoke-virtual {p0, v2}, Lcom/android/server/inputmethod/InputMethodManagerService;->resetCurrentMethodAndClientLocked(I)V

    .line 3052
    :goto_ad
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->getUserId()I

    move-result v2

    if-ne v0, v2, :cond_bf

    .line 3053
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->resetCircularListLocked(Lcom/android/server/inputmethod/InputMethodMap;)V

    goto :goto_cb

    .line 3055
    :cond_bf
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mContext:Landroid/content/Context;

    .line 3056
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    .line 3055
    invoke-static {v2, v5, v0}, Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;->createInstanceLocked(Landroid/content/Context;Lcom/android/server/inputmethod/InputMethodMap;I)Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mSwitchingController:Lcom/android/server/inputmethod/InputMethodSubtypeSwitchingController;

    .line 3059
    :goto_cb
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    invoke-virtual {v2}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;->getUserId()I

    move-result v2

    if-ne v0, v2, :cond_dd

    .line 3060
    iget-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;->reset(Lcom/android/server/inputmethod/InputMethodMap;)V

    goto :goto_e8

    .line 3062
    :cond_dd
    new-instance v2, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    .line 3063
    invoke-virtual {v1}, Lcom/android/server/inputmethod/InputMethodSettings;->getMethodMap()Lcom/android/server/inputmethod/InputMethodMap;

    move-result-object v5

    invoke-direct {v2, v5, v0}, Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;-><init>(Lcom/android/server/inputmethod/InputMethodMap;I)V

    iput-object v2, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mHardwareKeyboardShortcutController:Lcom/android/server/inputmethod/HardwareKeyboardShortcutController;

    .line 3065
    :goto_e8
    invoke-virtual {p0}, Lcom/android/server/inputmethod/InputMethodManagerService;->sendOnNavButtonFlagsChangedLocked()V

    .line 3066
    return-void
.end method

.method updateSystemUiLocked()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "ImfLock.class"
        }
    .end annotation

    .line 2862
    iget v0, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mImeWindowVis:I

    iget v1, p0, Lcom/android/server/inputmethod/InputMethodManagerService;->mBackDisposition:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/inputmethod/InputMethodManagerService;->updateSystemUiLocked(II)V

    .line 2863
    return-void
.end method
