.class Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver$1;
.super Landroid/database/ContentObserver;
.source "AdaptiveConnectivityEnabledSettingObserver.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;Landroid/os/Handler;)V
    .registers 3

    .line 73
    iput-object p1, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver$1;->this$0:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .registers 2

    .line 76
    iget-object p0, p0, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver$1;->this$0:Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;

    invoke-static {p0}, Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;->-$$Nest$mhandleChange(Lcom/android/server/wifi/AdaptiveConnectivityEnabledSettingObserver;)V

    return-void
.end method
