.class public final synthetic Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lcom/android/server/adservices/AdServicesManagerService;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/adservices/AdServicesManagerService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/adservices/AdServicesManagerService;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/adservices/AdServicesManagerService$$ExternalSyntheticLambda4;->f$0:Lcom/android/server/adservices/AdServicesManagerService;

    check-cast p1, Landroid/content/pm/PackageInfo;

    invoke-static {p0, p1}, Lcom/android/server/adservices/AdServicesManagerService;->$r8$lambda$ZMr6OTIjoYQETGfekD_dG9nheKM(Lcom/android/server/adservices/AdServicesManagerService;Landroid/content/pm/PackageInfo;)V

    return-void
.end method
