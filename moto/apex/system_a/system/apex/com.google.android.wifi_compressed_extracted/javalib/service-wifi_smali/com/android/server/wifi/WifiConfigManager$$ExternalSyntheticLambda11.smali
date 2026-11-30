.class public final synthetic Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda11;->f$0:Z

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 2

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiConfigManager$$ExternalSyntheticLambda11;->f$0:Z

    check-cast p1, Landroid/net/wifi/WifiConfiguration;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiConfigManager;->$r8$lambda$vLDlJ9hdHnHiA7sbTSrSu3yZuFg(ZLandroid/net/wifi/WifiConfiguration;)V

    return-void
.end method
