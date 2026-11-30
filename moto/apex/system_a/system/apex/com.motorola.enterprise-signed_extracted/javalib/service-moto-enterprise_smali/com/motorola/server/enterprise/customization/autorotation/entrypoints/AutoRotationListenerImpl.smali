.class public Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;
.super Ljava/lang/Object;
.source "AutoRotationListenerImpl.java"

# interfaces
.implements Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/AutoRotationListener;


# static fields
.field private static final IS_DEBUG:Z

.field private static final LOG_TAG:Ljava/lang/String; = "AutoRotationListenerImpl"


# instance fields
.field private isListenerRegistered:Z

.field private final mAutoRotationObserver:Landroid/database/ContentObserver;

.field private final mContext:Landroid/content/Context;

.field private final mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDataDAO(Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;)Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetIS_DEBUG()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->IS_DEBUG:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetLOG_TAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->LOG_TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 29
    sget-boolean v0, Landroid/os/Build;->IS_DEBUGGABLE:Z

    sput-boolean v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->IS_DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V
    .registers 4

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mContext:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mDataDAO:Lcom/motorola/server/enterprise/data/MotoDevicePolicyDataDAO;

    .line 41
    new-instance p1, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2, p3}, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl$1;-><init>(Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;Landroid/os/Handler;Lcom/motorola/server/enterprise/customization/autorotation/domain/interfaces/ScreenRotation;)V

    iput-object p1, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mAutoRotationObserver:Landroid/database/ContentObserver;

    return-void
.end method


# virtual methods
.method public registerListener()V
    .registers 9

    .line 55
    sget-boolean v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->IS_DEBUG:Z

    if-eqz v0, :cond_b

    .line 56
    sget-object v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "registering"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 59
    :cond_b
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->isListenerRegistered:Z

    if-eqz v0, :cond_10

    return-void

    .line 63
    :cond_10
    const-string v0, "accelerometer_rotation"

    .line 64
    invoke-static {v0}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 66
    const-string v1, "user_rotation"

    .line 67
    invoke-static {v1}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 69
    const-string v2, "show_rotation_suggestions"

    .line 70
    invoke-static {v2}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 72
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 74
    :try_start_26
    iget-object v5, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    iget-object v6, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mAutoRotationObserver:Landroid/database/ContentObserver;

    const/4 v7, 0x1

    invoke-virtual {v5, v0, v7, v6}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 76
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v5, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mAutoRotationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v7, v5}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 78
    iget-object v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mAutoRotationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v2, v7, v1}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 81
    iput-boolean v7, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->isListenerRegistered:Z
    :try_end_4a
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_4a} :catch_50
    .catchall {:try_start_26 .. :try_end_4a} :catchall_4e

    .line 86
    :goto_4a
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_59

    :catchall_4e
    move-exception p0

    goto :goto_5a

    :catch_50
    move-exception p0

    .line 83
    :try_start_51
    const-string v0, "Error during registering listener"

    .line 84
    sget-object v1, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v1, v0, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_58
    .catchall {:try_start_51 .. :try_end_58} :catchall_4e

    goto :goto_4a

    :goto_59
    return-void

    .line 86
    :goto_5a
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 87
    throw p0
.end method

.method public unregisterListener()V
    .registers 5

    .line 92
    sget-boolean v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->IS_DEBUG:Z

    if-eqz v0, :cond_b

    .line 93
    sget-object v0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->LOG_TAG:Ljava/lang/String;

    const-string v1, "unregistering"

    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    :cond_b
    iget-boolean v0, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->isListenerRegistered:Z

    if-nez v0, :cond_10

    return-void

    .line 100
    :cond_10
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 102
    :try_start_14
    iget-object v2, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v3, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->mAutoRotationObserver:Landroid/database/ContentObserver;

    invoke-virtual {v2, v3}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v2, 0x0

    .line 103
    iput-boolean v2, p0, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->isListenerRegistered:Z
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_22} :catch_28
    .catchall {:try_start_14 .. :try_end_22} :catchall_26

    .line 108
    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_31

    :catchall_26
    move-exception p0

    goto :goto_32

    :catch_28
    move-exception p0

    .line 105
    :try_start_29
    const-string v2, "Error during unregistering listener"

    .line 106
    sget-object v3, Lcom/motorola/server/enterprise/customization/autorotation/entrypoints/AutoRotationListenerImpl;->LOG_TAG:Ljava/lang/String;

    invoke-static {v3, v2, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_30
    .catchall {:try_start_29 .. :try_end_30} :catchall_26

    goto :goto_22

    :goto_31
    return-void

    .line 108
    :goto_32
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 109
    throw p0
.end method
