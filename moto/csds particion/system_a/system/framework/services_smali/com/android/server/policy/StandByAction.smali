.class final Lcom/android/server/policy/StandByAction;
.super Lcom/android/internal/globalactions/SinglePressAction;
.source "StandbyAction.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "StandByAction"


# direct methods
.method constructor <init>()V
    .registers 3

    .line 33
    const v0, 0x1080030

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/android/internal/globalactions/SinglePressAction;-><init>(II)V

    .line 34
    const-string/jumbo v0, "global_action_stand_by"

    invoke-virtual {p0, v0}, Lcom/android/server/policy/StandByAction;->getMtkStringResourceId(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/internal/globalactions/SinglePressAction;->setMessageResId(I)V

    .line 35
    return-void
.end method


# virtual methods
.method public getMtkStringResourceId(Ljava/lang/String;)I
    .registers 6
    .param p1, "name"    # Ljava/lang/String;

    .line 60
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "com.mediatek.internal.R$string"

    .line 61
    invoke-static {}, Ljava/lang/ClassLoader;->getSystemClassLoader()Ljava/lang/ClassLoader;

    move-result-object v2

    .line 60
    invoke-static {v1, v0, v2}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    .line 62
    .local v1, "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    invoke-virtual {v1, p1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    .line 63
    .local v2, "field":Ljava/lang/reflect/Field;
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 64
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_18} :catch_19

    return v0

    .line 65
    .end local v1    # "rCls":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .end local v2    # "field":Ljava/lang/reflect/Field;
    :catch_19
    move-exception v1

    .line 66
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot get MTK resource - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "StandByAction"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    return v0
.end method

.method public onPress()V
    .registers 4

    .line 50
    :try_start_0
    const-string/jumbo v0, "power"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 51
    .local v0, "b":Landroid/os/IBinder;
    invoke-static {v0}, Landroid/os/IPowerManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPowerManager;

    move-result-object v1

    .line 52
    .local v1, "pm":Landroid/os/IPowerManager;
    invoke-interface {v1}, Landroid/os/IPowerManager;->LowPowerStartIPO()V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_e} :catch_f

    .line 55
    .end local v0    # "b":Landroid/os/IBinder;
    .end local v1    # "pm":Landroid/os/IPowerManager;
    goto :goto_17

    .line 53
    :catch_f
    move-exception v0

    .line 54
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "StandByAction"

    const-string v2, "Can\'t call IPowerManager.LowPowerStartIPO()"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 56
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_17
    return-void
.end method

.method public showBeforeProvisioning()Z
    .registers 2

    .line 44
    const/4 v0, 0x1

    return v0
.end method

.method public showDuringKeyguard()Z
    .registers 2

    .line 39
    const/4 v0, 0x1

    return v0
.end method
