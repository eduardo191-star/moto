.class public final synthetic Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/android/server/wifi/WifiServiceImpl;

.field public final synthetic f$1:Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;IILjava/lang/String;Ljava/lang/String;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iput-object p2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$1:Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

    iput p3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$2:I

    iput p4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$3:I

    iput-object p5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$4:Ljava/lang/String;

    iput-object p6, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$0:Lcom/android/server/wifi/WifiServiceImpl;

    iget-object v1, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$1:Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;

    iget v2, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$2:I

    iget v3, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$3:I

    iget-object v4, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$4:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticLambda30;->f$5:Ljava/lang/String;

    invoke-static/range {v0 .. v5}, Lcom/android/server/wifi/WifiServiceImpl;->$r8$lambda$l_mNiDjA-5bpo2hHBOqO_Vudbz8(Lcom/android/server/wifi/WifiServiceImpl;Landroid/net/wifi/IOnWifiDriverCountryCodeChangedListener;IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
