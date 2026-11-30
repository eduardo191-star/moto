.class public final synthetic Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/adservices/AdServicesManagerService$2;

.field public final synthetic f$1:Landroid/content/Intent;

.field public final synthetic f$2:Landroid/os/UserHandle;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/adservices/AdServicesManagerService$2;Landroid/content/Intent;Landroid/os/UserHandle;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/adservices/AdServicesManagerService$2;

    iput-object p2, p0, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    iput-object p3, p0, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/adservices/AdServicesManagerService$2;

    iget-object v1, p0, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;->f$1:Landroid/content/Intent;

    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$2$$ExternalSyntheticLambda0;->f$2:Landroid/os/UserHandle;

    invoke-static {v0, v1, p0}, Lcom/android/server/adservices/AdServicesManagerService$2;->$r8$lambda$hfPquqXKvi9gH_Vd6kc7wMiF6zU(Lcom/android/server/adservices/AdServicesManagerService$2;Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method
