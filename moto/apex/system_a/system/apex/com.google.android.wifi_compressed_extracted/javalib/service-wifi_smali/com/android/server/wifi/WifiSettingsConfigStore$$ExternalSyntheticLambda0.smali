.class public final synthetic Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

.field public final synthetic f$1:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iput-object p2, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/wifi/WifiSettingsConfigStore;

    iget-object p0, p0, Lcom/android/server/wifi/WifiSettingsConfigStore$$ExternalSyntheticLambda0;->f$1:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->$r8$lambda$qiSq9osJCAGjYtgdBmXiGPqSZW4(Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)V

    return-void
.end method
