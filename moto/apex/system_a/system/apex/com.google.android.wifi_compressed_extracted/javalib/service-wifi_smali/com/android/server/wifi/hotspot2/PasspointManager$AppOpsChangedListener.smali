.class final Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;
.super Ljava/lang/Object;
.source "PasspointManager.java"

# interfaces
.implements Landroid/app/AppOpsManager$OnOpChangedListener;


# instance fields
.field private final mPackageName:Ljava/lang/String;

.field private final mUid:I

.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;


# direct methods
.method public static synthetic $r8$lambda$GEz7TB6AJNwa3E7Geuo9XNUn4s0(Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->lambda$onOpChanged$0(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointManager;Ljava/lang/String;I)V
    .registers 4

    .line 256
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    iput-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    .line 258
    iput p3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mUid:I

    return-void
.end method

.method private synthetic lambda$onOpChanged$0(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 264
    const-string v0, "PasspointManager"

    iget-object v1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    goto :goto_4a

    .line 265
    :cond_b
    const-string v1, "android:change_wifi_state"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_14

    goto :goto_4a

    .line 269
    :cond_14
    :try_start_14
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmAppOps(Lcom/android/server/wifi/hotspot2/PasspointManager;)Landroid/app/AppOpsManager;

    move-result-object p2

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mUid:I

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, v2, v3}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_21
    .catch Ljava/lang/SecurityException; {:try_start_14 .. :try_end_21} :catch_4b

    .line 274
    iget-object p2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {p2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmAppOps(Lcom/android/server/wifi/hotspot2/PasspointManager;)Landroid/app/AppOpsManager;

    move-result-object p2

    iget v2, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mUid:I

    iget-object v3, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {p2, v1, v2, v3}, Landroid/app/AppOpsManager;->unsafeCheckOpNoThrow(Ljava/lang/String;ILjava/lang/String;)I

    move-result p2

    const/4 v1, 0x1

    if-ne p2, v1, :cond_4a

    .line 276
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "User disallowed change wifi state for "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 279
    iget-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->removePasspointProviderWithPackage(Ljava/lang/String;)V

    :cond_4a
    :goto_4a
    return-void

    .line 271
    :catch_4b
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Invalid uid/package"

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public onOpChanged(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 263
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;->this$0:Lcom/android/server/wifi/hotspot2/PasspointManager;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->-$$Nest$fgetmHandler(Lcom/android/server/wifi/hotspot2/PasspointManager;)Lcom/android/server/wifi/RunnerHandler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointManager$AppOpsChangedListener;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
