.class public Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;
.super Ljava/lang/Object;
.source "ScreenRotationImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;


# static fields
.field private static final LOG_TAG:Ljava/lang/String; = "ScreenRotationImpl"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->mContext:Landroid/content/Context;

    return-void
.end method

.method private initiateWindowManager()Landroid/view/IWindowManager;
    .registers 1

    .line 98
    invoke-static {}, Landroid/view/WindowManagerGlobal;->getWindowManagerService()Landroid/view/IWindowManager;

    move-result-object p0

    return-object p0
.end method

.method private setRotationSuggestions(Z)V
    .registers 3

    .line 94
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "show_rotation_suggestions"

    invoke-static {p0, v0, p1}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method


# virtual methods
.method public disableAutoRotate()V
    .registers 7

    .line 38
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 41
    :try_start_4
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->initiateWindowManager()Landroid/view/IWindowManager;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getDisplayId()I

    move-result v3

    const-string v4, "ScreenRotationImpl#disableAutoRotate"

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5, v4}, Landroid/view/IWindowManager;->freezeDisplayRotation(IILjava/lang/String;)V

    .line 43
    invoke-direct {p0, v5}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->setRotationSuggestions(Z)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_17} :catch_1d
    .catchall {:try_start_4 .. :try_end_17} :catchall_1b

    .line 49
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1b
    move-exception p0

    goto :goto_26

    :catch_1d
    move-exception p0

    .line 45
    :try_start_1e
    sget-object v2, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "RemoteException occurred on get WindowManagerService in disableAutoRotate"

    invoke-static {v2, v3, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 47
    throw p0
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_1b

    .line 49
    :goto_26
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 50
    throw p0
.end method

.method public enableAutoRotate()V
    .registers 6

    .line 55
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 58
    :try_start_4
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->initiateWindowManager()Landroid/view/IWindowManager;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getDisplayId()I

    move-result v3

    const-string v4, "ScreenRotationImpl#enableAutoRotate"

    invoke-interface {v2, v3, v4}, Landroid/view/IWindowManager;->thawDisplayRotation(ILjava/lang/String;)V

    const/4 v2, 0x1

    .line 60
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->setRotationSuggestions(Z)V
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_17} :catch_1d
    .catchall {:try_start_4 .. :try_end_17} :catchall_1b

    .line 66
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1b
    move-exception p0

    goto :goto_26

    :catch_1d
    move-exception p0

    .line 62
    :try_start_1e
    sget-object v2, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "RemoteException occurred on get WindowManagerService in enableAutoRotate"

    invoke-static {v2, v3, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    throw p0
    :try_end_26
    .catchall {:try_start_1e .. :try_end_26} :catchall_1b

    .line 66
    :goto_26
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 67
    throw p0
.end method

.method public resetAutoRotate()V
    .registers 7

    .line 72
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 75
    :try_start_4
    invoke-direct {p0}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->initiateWindowManager()Landroid/view/IWindowManager;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getDisplayId()I

    move-result v3

    const-string v4, "ScreenRotationImpl#resetAutoRotate"

    const/4 v5, 0x0

    invoke-interface {v2, v3, v5, v4}, Landroid/view/IWindowManager;->freezeDisplayRotation(IILjava/lang/String;)V

    const/4 v2, 0x1

    .line 77
    invoke-direct {p0, v2}, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->setRotationSuggestions(Z)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_18} :catch_1e
    .catchall {:try_start_4 .. :try_end_18} :catchall_1c

    .line 83
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_1c
    move-exception p0

    goto :goto_27

    :catch_1e
    move-exception p0

    .line 79
    :try_start_1f
    sget-object v2, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->LOG_TAG:Ljava/lang/String;

    const-string v3, "RemoteException occurred on get WindowManagerService in resetAutoRotate"

    invoke-static {v2, v3, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    throw p0
    :try_end_27
    .catchall {:try_start_1f .. :try_end_27} :catchall_1c

    .line 83
    :goto_27
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 84
    throw p0
.end method

.method public resetUserRotationFlag()V
    .registers 3

    .line 89
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/gateways/ScreenRotationImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "user_rotation"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method
