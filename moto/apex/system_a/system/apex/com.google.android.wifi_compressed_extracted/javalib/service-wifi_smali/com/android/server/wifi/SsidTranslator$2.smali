.class Lcom/android/server/wifi/SsidTranslator$2;
.super Ljava/lang/Object;
.source "SsidTranslator.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/SsidTranslator;

.field final synthetic val$bssid:Landroid/net/MacAddress;

.field final synthetic val$translatedSsid:Landroid/net/wifi/WifiSsid;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/SsidTranslator;Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)V
    .registers 4

    .line 277
    iput-object p1, p0, Lcom/android/server/wifi/SsidTranslator$2;->this$0:Lcom/android/server/wifi/SsidTranslator;

    iput-object p2, p0, Lcom/android/server/wifi/SsidTranslator$2;->val$translatedSsid:Landroid/net/wifi/WifiSsid;

    iput-object p3, p0, Lcom/android/server/wifi/SsidTranslator$2;->val$bssid:Landroid/net/MacAddress;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 280
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator$2;->this$0:Lcom/android/server/wifi/SsidTranslator;

    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator$2;->val$translatedSsid:Landroid/net/wifi/WifiSsid;

    iget-object v2, p0, Lcom/android/server/wifi/SsidTranslator$2;->val$bssid:Landroid/net/MacAddress;

    invoke-static {v0, v1, v2, p0}, Lcom/android/server/wifi/SsidTranslator;->-$$Nest$mhandleTranslatedBssidTimeout(Lcom/android/server/wifi/SsidTranslator;Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V

    return-void
.end method
