.class public Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;
.super Ljava/lang/Object;
.source "BluetoothSatelliteModeListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;
    }
.end annotation


# static fields
.field private static final MSG_SATELLITE_MODE_CHANGED:I = 0x0

.field static final SETTINGS_SATELLITE_MODE_ENABLED:Ljava/lang/String; = "satellite_mode_enabled"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final SETTINGS_SATELLITE_MODE_RADIOS:Ljava/lang/String; = "satellite_mode_radios"
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "BluetoothSatelliteModeListener"


# instance fields
.field private final mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;

.field private final mSatelliteModeObserver:Landroid/database/ContentObserver;


# direct methods
.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;)Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mHandler:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Lcom/android/server/bluetooth/BluetoothManagerService;Landroid/os/Looper;Landroid/content/Context;)V
    .registers 7

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$1;-><init>(Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mSatelliteModeObserver:Landroid/database/ContentObserver;

    .line 55
    sget-object v1, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->TAG:Ljava/lang/String;

    const-string v2, " BluetoothSatelliteModeListener"

    invoke-static {v1, v2}, Lcom/android/server/bluetooth/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 56
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    .line 57
    new-instance p1, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;

    invoke-direct {p1, p0, p2}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;-><init>(Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mHandler:Lcom/android/server/bluetooth/BluetoothSatelliteModeListener$BluetoothSatelliteModeHandler;

    .line 58
    iput-object p3, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mContext:Landroid/content/Context;

    .line 60
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "satellite_mode_radios"

    .line 62
    invoke-static {p1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const/4 p2, 0x0

    .line 61
    invoke-virtual {p0, p1, p2, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 65
    invoke-virtual {p3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "satellite_mode_enabled"

    .line 67
    invoke-static {p1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 66
    invoke-virtual {p0, p1, p2, v0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method


# virtual methods
.method public handleSatelliteModeChange()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 97
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mBluetoothManagerService:Lcom/android/server/bluetooth/BluetoothManagerService;

    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->isSatelliteModeOn()Z

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/server/bluetooth/BluetoothManagerService;->onSatelliteModeChanged(Z)Lkotlin/Unit;

    return-void
.end method

.method isSatelliteModeOn()Z
    .registers 3

    .line 108
    invoke-virtual {p0}, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->isSatelliteModeSensitive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 109
    :cond_8
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mContext:Landroid/content/Context;

    .line 110
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "satellite_mode_enabled"

    .line 109
    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_18

    move v1, v0

    :cond_18
    return v1
.end method

.method isSatelliteModeSensitive()Z
    .registers 2

    .line 101
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothSatelliteModeListener;->mContext:Landroid/content/Context;

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "satellite_mode_radios"

    .line 102
    invoke-static {p0, v0}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_18

    .line 104
    const-string v0, "bluetooth"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_18

    const/4 p0, 0x1

    goto :goto_19

    :cond_18
    const/4 p0, 0x0

    :goto_19
    return p0
.end method
