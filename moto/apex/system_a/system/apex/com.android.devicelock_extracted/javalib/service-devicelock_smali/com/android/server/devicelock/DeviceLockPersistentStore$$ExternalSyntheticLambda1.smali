.class public final synthetic Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockPersistentStore;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockPersistentStore;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    iput-boolean p2, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;->f$1:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    iget-boolean v1, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;->f$1:Z

    invoke-static {v0, v1}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->$r8$lambda$IGoeA__TSAoX_KHET133Qz2vNAU(Lcom/android/server/devicelock/DeviceLockPersistentStore;Z)V

    return-void
.end method
