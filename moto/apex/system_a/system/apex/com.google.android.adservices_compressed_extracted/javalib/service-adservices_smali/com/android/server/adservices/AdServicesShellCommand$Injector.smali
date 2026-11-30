.class Lcom/android/server/adservices/AdServicesShellCommand$Injector;
.super Ljava/lang/Object;
.source "AdServicesShellCommand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/adservices/AdServicesShellCommand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Injector"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 279
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method getCallingUid()I
    .registers 1

    .line 281
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method getShellCommandService(Landroid/content/Context;)Landroid/adservices/shell/IShellCommand;
    .registers 3

    .line 285
    new-instance p0, Lcom/android/server/adservices/AdServicesShellCommand$Injector$$ExternalSyntheticLambda0;

    invoke-direct {p0}, Lcom/android/server/adservices/AdServicesShellCommand$Injector$$ExternalSyntheticLambda0;-><init>()V

    .line 286
    const-string v0, "android.adservices.SHELL_COMMAND_SERVICE"

    invoke-static {p1, v0, p0}, Lcom/android/adservices/ServiceBinder;->getServiceBinder(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Function;)Lcom/android/adservices/ServiceBinder;

    move-result-object p0

    .line 290
    invoke-virtual {p0}, Lcom/android/adservices/ServiceBinder;->getService()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/adservices/shell/IShellCommand;

    return-object p0
.end method
