.class Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "SettingInfo"
.end annotation


# instance fields
.field final forAllUsers:Z

.field final what:I


# direct methods
.method constructor <init>(IZ)V
    .registers 3

    .line 7959
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7960
    iput p1, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;->what:I

    .line 7961
    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/ConnectivityService$SettingsObserver$SettingInfo;->forAllUsers:Z

    return-void
.end method
