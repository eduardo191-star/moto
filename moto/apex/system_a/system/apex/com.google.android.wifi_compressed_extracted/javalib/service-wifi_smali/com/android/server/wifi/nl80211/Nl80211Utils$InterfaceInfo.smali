.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public final ifIndex:I

.field public final macAddress:[B

.field public final name:Ljava/lang/String;

.field public final wiphyIndex:I


# direct methods
.method public constructor <init>(IILjava/lang/String;[B)V
    .registers 5

    .line 333
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 334
    iput p1, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->ifIndex:I

    .line 335
    iput p2, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->wiphyIndex:I

    .line 336
    iput-object p3, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->name:Ljava/lang/String;

    .line 337
    iput-object p4, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$InterfaceInfo;->macAddress:[B

    return-void
.end method
