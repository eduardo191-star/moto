.class public final synthetic Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;

.field public final synthetic f$1:Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

.field public final synthetic f$2:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;

    iput-object p2, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    iput-object p3, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;

    iget-object v1, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;

    iget-object p0, p0, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$$ExternalSyntheticLambda0;->f$2:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {v0, v1, p0}, Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;->$r8$lambda$a04ri_XvN8rDd9-6lNXI2HBOeN4(Lcom/android/server/nearby/managers/registration/BinderListenerRegistration;Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    return-void
.end method
