.class public Lcom/android/server/wifi/BackupManagerProxy;
.super Ljava/lang/Object;
.source "BackupManagerProxy.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public notifyDataChanged()V
    .registers 1

    .line 31
    const-string p0, "com.android.providers.settings"

    invoke-static {p0}, Landroid/app/backup/BackupManager;->dataChanged(Ljava/lang/String;)V

    return-void
.end method
