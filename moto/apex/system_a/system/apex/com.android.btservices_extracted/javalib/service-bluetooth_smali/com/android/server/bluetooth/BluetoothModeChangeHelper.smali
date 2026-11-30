.class public Lcom/android/server/bluetooth/BluetoothModeChangeHelper;
.super Ljava/lang/Object;
.source "BluetoothModeChangeHelper.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "BluetoothModeChangeHelper"


# instance fields
.field private final mAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private mBluetoothPackageName:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    .line 47
    iput-object p1, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public getBluetoothPackageName()Ljava/lang/String;
    .registers 8

    .line 111
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mBluetoothPackageName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 114
    :cond_5
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/16 v1, 0x3ea

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v0

    .line 115
    array-length v1, v0

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_60

    aget-object v3, v0, v2

    .line 118
    :try_start_17
    iget-object v4, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 119
    invoke-virtual {v4, v3}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v4
    :try_end_21
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_17 .. :try_end_21} :catch_47
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_21} :catch_2f

    .line 128
    const-string v5, "bluetooth_and_wifi_stays_on_title"

    const-string v6, "string"

    invoke-virtual {v4, v5, v6, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-nez v4, :cond_2c

    goto :goto_5d

    .line 132
    :cond_2c
    iput-object v3, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mBluetoothPackageName:Ljava/lang/String;

    goto :goto_5d

    :catch_2f
    move-exception v3

    .line 125
    sget-object v4, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Error while loading package"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5d

    .line 122
    :catch_47
    sget-object v4, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->TAG:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Could not find package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/android/server/bluetooth/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5d
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    .line 134
    :cond_60
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mBluetoothPackageName:Ljava/lang/String;

    return-object p0
.end method

.method public getSettingsInt(Ljava/lang/String;)I
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 61
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getSettingsSecureInt(Ljava/lang/String;I)I
    .registers 5

    .line 75
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    .line 76
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    .line 75
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 77
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public isBluetoothOn()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 52
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 56
    :cond_6
    invoke-virtual {p0}, Landroid/bluetooth/BluetoothAdapter;->isLeEnabled()Z

    move-result p0

    return p0
.end method

.method public isBluetoothOnAPM()Z
    .registers 3

    .line 101
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    .line 102
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    .line 101
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "bluetooth_apm_state"

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1d

    move v1, v0

    :cond_1d
    return v1
.end method

.method public setSettingsInt(Ljava/lang/String;I)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 67
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method public setSettingsSecureInt(Ljava/lang/String;I)V
    .registers 5

    .line 84
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    .line 85
    invoke-static {}, Landroid/app/ActivityManager;->getCurrentUser()I

    move-result v0

    invoke-static {v0}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v0

    const/4 v1, 0x0

    .line 84
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createContextAsUser(Landroid/os/UserHandle;I)Landroid/content/Context;

    move-result-object p0

    .line 86
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Secure;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    return-void
.end method

.method public showToastMessage()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 92
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "string"

    const-string v3, "android"

    const-string v4, "bluetooth_airplane_mode_toast"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 94
    iget-object p0, p0, Lcom/android/server/bluetooth/BluetoothModeChangeHelper;->mContext:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
