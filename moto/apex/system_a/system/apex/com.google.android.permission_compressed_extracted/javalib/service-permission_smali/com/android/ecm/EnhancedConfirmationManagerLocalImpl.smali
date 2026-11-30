.class Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;
.super Ljava/lang/Object;
.source "EnhancedConfirmationManagerLocalImpl.java"

# interfaces
.implements Lcom/android/ecm/EnhancedConfirmationManagerLocal;


# instance fields
.field private final mService:Lcom/android/ecm/EnhancedConfirmationService;


# direct methods
.method constructor <init>(Lcom/android/ecm/EnhancedConfirmationService;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {}, Lcom/android/permission/jarjar/android/permission/flags/Flags;->unknownCallPackageInstallBlockingEnabled()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 33
    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;->mService:Lcom/android/ecm/EnhancedConfirmationService;

    return-void

    :cond_c
    const/4 p1, 0x0

    .line 35
    iput-object p1, p0, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;->mService:Lcom/android/ecm/EnhancedConfirmationService;

    return-void
.end method


# virtual methods
.method public addOngoingCall(Landroid/telecom/Call;)V
    .registers 2

    .line 41
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;->mService:Lcom/android/ecm/EnhancedConfirmationService;

    if-eqz p0, :cond_7

    .line 42
    invoke-virtual {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService;->addOngoingCall(Landroid/telecom/Call;)V

    :cond_7
    return-void
.end method

.method public clearOngoingCalls()V
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;->mService:Lcom/android/ecm/EnhancedConfirmationService;

    if-eqz p0, :cond_7

    .line 56
    invoke-virtual {p0}, Lcom/android/ecm/EnhancedConfirmationService;->clearOngoingCalls()V

    :cond_7
    return-void
.end method

.method public removeOngoingCall(Ljava/lang/String;)V
    .registers 2

    .line 48
    iget-object p0, p0, Lcom/android/ecm/EnhancedConfirmationManagerLocalImpl;->mService:Lcom/android/ecm/EnhancedConfirmationService;

    if-eqz p0, :cond_7

    .line 49
    invoke-virtual {p0, p1}, Lcom/android/ecm/EnhancedConfirmationService;->removeOngoingCall(Ljava/lang/String;)V

    :cond_7
    return-void
.end method
