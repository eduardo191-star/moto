.class public final synthetic Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/devicelock/DeviceLockPersistentStore;

.field public final synthetic f$1:Ljava/util/concurrent/Executor;

.field public final synthetic f$2:Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/devicelock/DeviceLockPersistentStore;Ljava/util/concurrent/Executor;Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    iput-object p2, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/Executor;

    iput-object p3, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;->f$0:Lcom/android/server/devicelock/DeviceLockPersistentStore;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;->f$1:Ljava/util/concurrent/Executor;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;->f$2:Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;

    invoke-static {v0, v1, v2}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->$r8$lambda$JWTQs1ON1SKuyUbd1Utu9UyHWzA(Lcom/android/server/devicelock/DeviceLockPersistentStore;Ljava/util/concurrent/Executor;Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;)V

    return-void
.end method
