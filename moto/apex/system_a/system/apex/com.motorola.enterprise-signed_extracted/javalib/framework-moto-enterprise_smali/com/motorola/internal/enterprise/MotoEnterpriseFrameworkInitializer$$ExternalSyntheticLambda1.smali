.class public final synthetic Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Landroid/app/SystemServiceRegistry$ContextAwareServiceProducerWithBinder;


# direct methods
.method public synthetic constructor blacklist <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final whitelist createService(Landroid/content/Context;Landroid/os/IBinder;)Ljava/lang/Object;
    .registers 3

    .line 0
    invoke-static {p1, p2}, Lcom/motorola/internal/enterprise/MotoEnterpriseFrameworkInitializer;->$r8$lambda$5d3s7dlpJY953vUeatfZpQovuGI(Landroid/content/Context;Landroid/os/IBinder;)Lcom/motorola/internal/enterprise/license/MotoEnterpriseLicenseManager;

    move-result-object p0

    return-object p0
.end method
