.class Lcom/android/server/inputmethod/InputMethodManagerInternal$1;
.super Lcom/android/server/inputmethod/InputMethodManagerInternal;
.source "InputMethodManagerInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/inputmethod/InputMethodManagerInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 263
    invoke-direct {p0}, Lcom/android/server/inputmethod/InputMethodManagerInternal;-><init>()V

    return-void
.end method


# virtual methods
.method public getEnabledInputMethodListAsUser(I)Ljava/util/List;
    .registers 3
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation

    .line 283
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getInputMethodListAsUser(I)Ljava/util/List;
    .registers 3
    .param p1, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/view/inputmethod/InputMethodInfo;",
            ">;"
        }
    .end annotation

    .line 277
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public hideAllInputMethods(II)V
    .registers 3
    .param p1, "reason"    # I
    .param p2, "originatingDisplayId"    # I

    .line 273
    return-void
.end method

.method public maybeFinishStylusHandwriting()V
    .registers 1

    .line 350
    return-void
.end method

.method public onCreateInlineSuggestionsRequest(ILcom/android/internal/inputmethod/InlineSuggestionsRequestInfo;Lcom/android/internal/inputmethod/InlineSuggestionsRequestCallback;)V
    .registers 4
    .param p1, "userId"    # I
    .param p2, "requestInfo"    # Lcom/android/internal/inputmethod/InlineSuggestionsRequestInfo;
    .param p3, "cb"    # Lcom/android/internal/inputmethod/InlineSuggestionsRequestCallback;

    .line 290
    return-void
.end method

.method public onImeParentChanged(I)V
    .registers 2
    .param p1, "displayId"    # I

    .line 325
    return-void
.end method

.method public onSessionForAccessibilityCreated(ILcom/android/internal/inputmethod/IAccessibilityInputMethodSession;I)V
    .registers 4
    .param p1, "accessibilityConnectionId"    # I
    .param p2, "session"    # Lcom/android/internal/inputmethod/IAccessibilityInputMethodSession;
    .param p3, "userId"    # I

    .line 340
    return-void
.end method

.method public onSwitchKeyboardLayoutShortcut(IILandroid/os/IBinder;)V
    .registers 4
    .param p1, "direction"    # I
    .param p2, "displayId"    # I
    .param p3, "targetWindowToken"    # Landroid/os/IBinder;

    .line 355
    return-void
.end method

.method public registerInputMethodListListener(Lcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;)V
    .registers 2
    .param p1, "listener"    # Lcom/android/server/inputmethod/InputMethodManagerInternal$InputMethodListListener;

    .line 311
    return-void
.end method

.method public removeImeSurface(I)V
    .registers 2
    .param p1, "displayId"    # I

    .line 330
    return-void
.end method

.method public reportImeControl(Landroid/os/IBinder;)V
    .registers 2
    .param p1, "windowToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 321
    return-void
.end method

.method public setInputMethodEnabled(Ljava/lang/String;ZI)Z
    .registers 5
    .param p1, "imeId"    # Ljava/lang/String;
    .param p2, "enabled"    # Z
    .param p3, "userId"    # I

    .line 300
    const/4 v0, 0x0

    return v0
.end method

.method public setInteractive(Z)V
    .registers 2
    .param p1, "interactive"    # Z

    .line 267
    return-void
.end method

.method public setVirtualDeviceInputMethodForAllUsers(ILjava/lang/String;)V
    .registers 3
    .param p1, "deviceId"    # I
    .param p2, "imeId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 306
    return-void
.end method

.method public switchToInputMethod(Ljava/lang/String;I)Z
    .registers 4
    .param p1, "imeId"    # Ljava/lang/String;
    .param p2, "userId"    # I

    .line 294
    const/4 v0, 0x0

    return v0
.end method

.method public transferTouchFocusToImeWindow(Landroid/os/IBinder;II)Z
    .registers 5
    .param p1, "sourceInputToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "displayId"    # I
    .param p3, "userId"    # I

    .line 316
    const/4 v0, 0x0

    return v0
.end method

.method public unbindAccessibilityFromCurrentClient(II)V
    .registers 3
    .param p1, "accessibilityConnectionId"    # I
    .param p2, "userId"    # I

    .line 345
    return-void
.end method

.method public updateImeWindowStatus(ZI)V
    .registers 3
    .param p1, "disableImeIcon"    # Z
    .param p2, "displayId"    # I

    .line 335
    return-void
.end method
