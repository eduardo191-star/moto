.class Landroid/net/connectivity/com/android/server/NsdService$1;
.super Ljava/lang/Object;
.source "NsdService.java"

# interfaces
.implements Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags$FlagOverrideProvider;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/net/connectivity/com/android/server/NsdService;-><init>(Landroid/content/Context;Landroid/os/Looper;JLandroid/net/connectivity/com/android/server/NsdService$Dependencies;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/NsdService;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/NsdService;)V
    .registers 2

    .line 2471
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/NsdService$1;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getIntValueForTest(Ljava/lang/String;I)I
    .registers 5

    .line 2481
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$1;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "test_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->getDeviceConfigPropertyInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public isForceEnabledForTest(Ljava/lang/String;)Z
    .registers 5

    .line 2474
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/NsdService$1;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/net/connectivity/com/android/server/NsdService$Dependencies;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/NsdService$1;->this$0:Landroid/net/connectivity/com/android/server/NsdService;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/NsdService;->-$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/NsdService;)Landroid/content/Context;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "test_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method
