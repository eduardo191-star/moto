.class public final synthetic Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/adservices/AdServicesManagerService$ThrowableGetter;


# instance fields
.field public final synthetic f$0:Lcom/android/server/adservices/AdServicesManagerService;

.field public final synthetic f$1:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/adservices/AdServicesManagerService;Ljava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/adservices/AdServicesManagerService;

    iput-object p2, p0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;->f$1:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;->f$0:Lcom/android/server/adservices/AdServicesManagerService;

    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda15;->f$1:Ljava/util/List;

    invoke-static {v0, p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->$r8$lambda$VTyTaf2Rl65n0XYzBBrXMEtFlEY(Lcom/android/server/adservices/AdServicesManagerService;Ljava/util/List;I)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
