.class Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;
.super Ljava/lang/Object;
.source "Nl80211Native.java"


# instance fields
.field public callback:Landroid/net/wifi/nl80211/WifiNl80211Manager$SoftApCallback;

.field public executor:Ljava/util/concurrent/Executor;

.field public final ifIndex:I

.field public final ifName:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .registers 3

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;->ifName:Ljava/lang/String;

    .line 153
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Native$ApInterfaceInfo;->ifIndex:I

    return-void
.end method
