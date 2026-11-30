.class public Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;
.super Ljava/lang/Object;
.source "Nl80211Utils.java"


# instance fields
.field public band2g:Ljava/util/List;

.field public band5g:Ljava/util/List;

.field public band60g:Ljava/util/List;

.field public band6g:Ljava/util/List;

.field public bandDfs:Ljava/util/List;

.field public is160MhzSupported:Z

.field public is320MhzSupported:Z

.field public is80211acSupported:Z

.field public is80211axSupported:Z

.field public is80211beSupported:Z

.field public is80211nSupported:Z

.field public is80p80MhzSupported:Z

.field public maxRxStreams:I

.field public maxTxStreams:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band2g:Ljava/util/List;

    .line 252
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band5g:Ljava/util/List;

    .line 254
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band6g:Ljava/util/List;

    .line 256
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->band60g:Ljava/util/List;

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->bandDfs:Ljava/util/List;

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211nSupported:Z

    .line 261
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211acSupported:Z

    .line 262
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211axSupported:Z

    .line 263
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80211beSupported:Z

    .line 264
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is160MhzSupported:Z

    .line 265
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is80p80MhzSupported:Z

    .line 266
    iput-boolean v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->is320MhzSupported:Z

    .line 267
    iput v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxTxStreams:I

    .line 268
    iput v0, p0, Lcom/android/server/wifi/nl80211/Nl80211Utils$BandInfo;->maxRxStreams:I

    return-void
.end method
