.class public final synthetic Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/nearby/managers/registration/BinderListenerRegistration$ListenerOperation;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda1;->f$0:I

    return-void
.end method


# virtual methods
.method public final operate(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget p0, p0, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration$$ExternalSyntheticLambda1;->f$0:I

    check-cast p1, Landroid/nearby/IScanListener;

    invoke-static {p0, p1}, Lcom/android/server/nearby/managers/registration/DiscoveryRegistration;->$r8$lambda$oRU8pJaobJLe6tcQHAcr2R8HaDM(ILandroid/nearby/IScanListener;)V

    return-void
.end method
