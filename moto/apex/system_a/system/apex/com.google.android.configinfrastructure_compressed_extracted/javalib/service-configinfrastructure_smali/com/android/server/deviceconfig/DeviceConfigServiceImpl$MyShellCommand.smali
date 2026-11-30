.class final Lcom/android/server/deviceconfig/DeviceConfigServiceImpl$MyShellCommand;
.super Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;
.source "DeviceConfigServiceImpl.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/deviceconfig/DeviceConfigServiceImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MyShellCommand"
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 81
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;-><init>()V

    return-void
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 4

    const/4 v0, -0x1

    if-eqz p1, :cond_15

    .line 86
    const-string v1, "help"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    const-string v1, "-h"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    goto :goto_15

    :cond_14
    return v0

    .line 87
    :cond_15
    :goto_15
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/DeviceConfigServiceImpl$MyShellCommand;->onHelp()V

    return v0
.end method

.method public onHelp()V
    .registers 2

    .line 95
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/modules/utils/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 96
    const-string v0, "Device Config implemented in mainline"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
