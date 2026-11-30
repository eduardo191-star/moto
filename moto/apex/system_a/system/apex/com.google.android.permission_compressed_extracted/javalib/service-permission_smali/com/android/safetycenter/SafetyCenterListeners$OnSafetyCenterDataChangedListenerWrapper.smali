.class final Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;
.super Ljava/lang/Object;
.source "SafetyCenterListeners.java"

# interfaces
.implements Landroid/safetycenter/IOnSafetyCenterDataChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/safetycenter/SafetyCenterListeners;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "OnSafetyCenterDataChangedListenerWrapper"
.end annotation


# instance fields
.field private final mDelegate:Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

.field private final mLastSafetyCenterData:Ljava/util/concurrent/atomic/AtomicReference;

.field private final mPackageName:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/safetycenter/IOnSafetyCenterDataChangedListener;Ljava/lang/String;)V
    .registers 4

    .line 273
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 269
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    iput-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mLastSafetyCenterData:Ljava/util/concurrent/atomic/AtomicReference;

    .line 274
    iput-object p1, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mDelegate:Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    .line 275
    iput-object p2, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mPackageName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 295
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mDelegate:Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    invoke-interface {p0}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public getPackageName()Ljava/lang/String;
    .registers 1

    .line 299
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public onError(Landroid/safetycenter/SafetyCenterErrorDetails;)V
    .registers 2

    .line 290
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mDelegate:Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    invoke-interface {p0, p1}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener;->onError(Landroid/safetycenter/SafetyCenterErrorDetails;)V

    return-void
.end method

.method public onSafetyCenterDataChanged(Landroid/safetycenter/SafetyCenterData;)V
    .registers 3

    .line 281
    iget-object v0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mLastSafetyCenterData:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/safetycenter/SafetyCenterData;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    return-void

    .line 284
    :cond_d
    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mDelegate:Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    invoke-interface {p0, p1}, Landroid/safetycenter/IOnSafetyCenterDataChangedListener;->onSafetyCenterDataChanged(Landroid/safetycenter/SafetyCenterData;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 304
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OnSafetyCenterDataChangedListenerWrapper{mDelegate="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mDelegate:Landroid/safetycenter/IOnSafetyCenterDataChangedListener;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mPackageName=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mLastSafetyCenterData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/safetycenter/SafetyCenterListeners$OnSafetyCenterDataChangedListenerWrapper;->mLastSafetyCenterData:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p0, 0x7d

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
