.class public final synthetic Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Function;


# instance fields
.field public final synthetic f$0:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/am/ActivityManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/am/ActivityManagerService;

    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/TnServiceExFactory$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/am/ActivityManagerService;

    check-cast p1, Lcom/android/server/TnServiceExFactory$ExFactory;

    invoke-static {v0, p1}, Lcom/android/server/TnServiceExFactory;->$r8$lambda$pYUfmGwdU_73wZZ9gQm_jV0D7UA(Lcom/android/server/am/ActivityManagerService;Lcom/android/server/TnServiceExFactory$ExFactory;)Lcom/android/server/am/IDelayRestartServicesManager;

    move-result-object p1

    return-object p1
.end method
