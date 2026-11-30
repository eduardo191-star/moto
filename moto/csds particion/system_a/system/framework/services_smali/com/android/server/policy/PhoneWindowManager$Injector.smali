.class Lcom/android/server/policy/PhoneWindowManager$Injector;
.super Ljava/lang/Object;
.source "PhoneWindowManager.java"


# annotations
.annotation build Lcom/android/internal/annotations/VisibleForTesting;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/policy/PhoneWindowManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Injector"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mPhoneWindowManager:Lcom/android/server/policy/PhoneWindowManager;

.field private final mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;


# direct methods
.method public static synthetic $r8$lambda$b00RGJpCf1JGHPQ5VnktvrvGBgA(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/GlobalActions;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/policy/PhoneWindowManager$Injector;->lambda$getGlobalActionsFactory$0()Lcom/android/server/policy/GlobalActions;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPhoneWindowManager(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/PhoneWindowManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mPhoneWindowManager:Lcom/android/server/policy/PhoneWindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWindowManagerFuncs(Lcom/android/server/policy/PhoneWindowManager$Injector;)Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;Lcom/android/server/policy/PhoneWindowManager;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "funcs"    # Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;
    .param p3, "manager"    # Lcom/android/server/policy/PhoneWindowManager;

    .line 2261
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2262
    iput-object p1, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mContext:Landroid/content/Context;

    .line 2263
    iput-object p2, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    .line 2264
    iput-object p3, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mPhoneWindowManager:Lcom/android/server/policy/PhoneWindowManager;

    .line 2265
    return-void
.end method

.method private synthetic lambda$getGlobalActionsFactory$0()Lcom/android/server/policy/GlobalActions;
    .registers 4

    .line 2285
    new-instance v0, Lcom/android/server/policy/GlobalActions;

    iget-object v1, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    invoke-direct {v0, v1, v2}, Lcom/android/server/policy/GlobalActions;-><init>(Landroid/content/Context;Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;)V

    return-object v0
.end method


# virtual methods
.method getAccessibilityShortcutController(Landroid/content/Context;Landroid/os/Handler;I)Lcom/android/internal/accessibility/AccessibilityShortcutController;
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "initialUserId"    # I

    .line 2281
    new-instance v0, Lcom/android/internal/accessibility/AccessibilityShortcutController;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/accessibility/AccessibilityShortcutController;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    return-object v0
.end method

.method getActivityManagerService()Landroid/app/IActivityManager;
    .registers 2

    .line 2309
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v0

    return-object v0
.end method

.method getButtonOverridePermissionChecker()Lcom/android/server/policy/PhoneWindowManager$ButtonOverridePermissionChecker;
    .registers 2

    .line 2313
    new-instance v0, Lcom/android/server/policy/PhoneWindowManager$ButtonOverridePermissionChecker;

    invoke-direct {v0}, Lcom/android/server/policy/PhoneWindowManager$ButtonOverridePermissionChecker;-><init>()V

    return-object v0
.end method

.method getContext()Landroid/content/Context;
    .registers 2

    .line 2268
    iget-object v0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method getGlobalActionsFactory()Ljava/util/function/Supplier;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/Supplier<",
            "Lcom/android/server/policy/GlobalActions;",
            ">;"
        }
    .end annotation

    .line 2285
    new-instance v0, Lcom/android/server/policy/PhoneWindowManager$Injector$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/policy/PhoneWindowManager$Injector$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/policy/PhoneWindowManager$Injector;)V

    return-object v0
.end method

.method getKeyguardServiceDelegate()Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;
    .registers 4

    .line 2289
    new-instance v0, Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;

    iget-object v1, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/android/server/policy/PhoneWindowManager$Injector$1;

    invoke-direct {v2, p0}, Lcom/android/server/policy/PhoneWindowManager$Injector$1;-><init>(Lcom/android/server/policy/PhoneWindowManager$Injector;)V

    invoke-direct {v0, v1, v2}, Lcom/android/server/policy/keyguard/KeyguardServiceDelegate;-><init>(Landroid/content/Context;Lcom/android/server/policy/keyguard/KeyguardStateMonitor$StateCallback;)V

    return-object v0
.end method

.method getLooper()Landroid/os/Looper;
    .registers 2

    .line 2276
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    return-object v0
.end method

.method getTalkbackShortcutController()Lcom/android/server/policy/TalkbackShortcutController;
    .registers 3

    .line 2317
    new-instance v0, Lcom/android/server/policy/TalkbackShortcutController;

    iget-object v1, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/policy/TalkbackShortcutController;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method getWindowManagerFuncs()Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;
    .registers 2

    .line 2272
    iget-object v0, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mWindowManagerFuncs:Lcom/android/server/policy/WindowManagerPolicy$WindowManagerFuncs;

    return-object v0
.end method

.method getWindowWakeUpPolicy()Lcom/android/server/policy/WindowWakeUpPolicy;
    .registers 3

    .line 2321
    new-instance v0, Lcom/android/server/policy/WindowWakeUpPolicy;

    iget-object v1, p0, Lcom/android/server/policy/PhoneWindowManager$Injector;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/android/server/policy/WindowWakeUpPolicy;-><init>(Landroid/content/Context;)V

    return-object v0
.end method
