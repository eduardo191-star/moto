.class public Lcom/android/server/wifi/SsidTranslator;
.super Ljava/lang/Object;
.source "SsidTranslator.java"


# static fields
.field static final BSSID_CACHE_TIMEOUT_MS:J = 0x7530L


# instance fields
.field private mCharsetsPerLocaleLanguage:Ljava/util/Map;

.field private mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

.field private mMockCharsetsPerLocaleLanguage:Ljava/util/Map;

.field private final mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

.field private mTranslatedBssids:Ljava/util/Map;

.field private final mTranslatedSsidForStaIface:Ljava/util/Map;

.field private final mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

.field private mUntranslatedBssids:Ljava/util/Map;

.field private final mWifiContext:Landroid/net/wifi/WifiContext;

.field private final mWifiHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$Utsg-1xfl8VqAAyJNRh_H4YvV50(Landroid/net/wifi/WifiSsid;)Ljava/util/Set;
    .registers 1

    .line 290
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$jjeVReSqh2ZIY68fx0znCV-UuBc(Landroid/net/wifi/WifiSsid;)Ljava/util/Set;
    .registers 1

    .line 270
    new-instance p0, Landroid/util/ArraySet;

    invoke-direct {p0}, Landroid/util/ArraySet;-><init>()V

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhandleTranslatedBssidTimeout(Lcom/android/server/wifi/SsidTranslator;Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SsidTranslator;->handleTranslatedBssidTimeout(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUntranslatedBssidTimeout(Lcom/android/server/wifi/SsidTranslator;Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/SsidTranslator;->handleUntranslatedBssidTimeout(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateCurrentLocaleCharset(Lcom/android/server/wifi/SsidTranslator;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/SsidTranslator;->updateCurrentLocaleCharset()V

    return-void
.end method

.method public constructor <init>(Landroid/net/wifi/WifiContext;Landroid/os/Handler;)V
    .registers 4

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 79
    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    .line 80
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCharsetsPerLocaleLanguage:Ljava/util/Map;

    .line 81
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mMockCharsetsPerLocaleLanguage:Ljava/util/Map;

    .line 84
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    .line 86
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    .line 87
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    .line 89
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    .line 91
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedSsidForStaIface:Ljava/util/Map;

    .line 94
    iput-object p1, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiContext:Landroid/net/wifi/WifiContext;

    .line 95
    iput-object p2, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    return-void
.end method

.method private declared-synchronized handleTranslatedBssidTimeout(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V
    .registers 6

    monitor-enter p0

    .line 312
    :try_start_1
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 313
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_30

    if-eq v1, p3, :cond_10

    .line 315
    monitor-exit p0

    return-void

    .line 317
    :cond_10
    :try_start_10
    iget-object p3, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    iget-object p3, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Set;
    :try_end_1d
    .catchall {:try_start_10 .. :try_end_1d} :catchall_30

    if-nez p3, :cond_21

    .line 320
    monitor-exit p0

    return-void

    .line 322
    :cond_21
    :try_start_21
    invoke-interface {p3, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 323
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_32

    .line 324
    iget-object p2, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_30

    goto :goto_32

    :catchall_30
    move-exception p1

    goto :goto_34

    .line 326
    :cond_32
    :goto_32
    monitor-exit p0

    return-void

    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_30

    throw p1
.end method

.method private declared-synchronized handleUntranslatedBssidTimeout(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;Ljava/lang/Runnable;)V
    .registers 6

    monitor-enter p0

    .line 331
    :try_start_1
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 332
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_30

    if-eq v1, p3, :cond_10

    .line 334
    monitor-exit p0

    return-void

    .line 336
    :cond_10
    :try_start_10
    iget-object p3, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {p3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 337
    iget-object p3, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Set;
    :try_end_1d
    .catchall {:try_start_10 .. :try_end_1d} :catchall_30

    if-nez p3, :cond_21

    .line 339
    monitor-exit p0

    return-void

    .line 341
    :cond_21
    :try_start_21
    invoke-interface {p3, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 342
    invoke-interface {p3}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_32

    .line 343
    iget-object p2, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2f
    .catchall {:try_start_21 .. :try_end_2f} :catchall_30

    goto :goto_32

    :catchall_30
    move-exception p1

    goto :goto_34

    .line 345
    :cond_32
    :goto_32
    monitor-exit p0

    return-void

    :goto_34
    :try_start_34
    monitor-exit p0
    :try_end_35
    .catchall {:try_start_34 .. :try_end_35} :catchall_30

    throw p1
.end method

.method private translateSsid(Landroid/net/wifi/WifiSsid;Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Landroid/net/wifi/WifiSsid;
    .registers 4

    .line 197
    invoke-virtual {p2}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object p0

    sget-object p2, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    .line 198
    invoke-virtual {p0, p2}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object p0

    .line 199
    invoke-virtual {p0, p2}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object p0

    .line 200
    invoke-virtual {p3}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object p3

    .line 201
    invoke-virtual {p3, p2}, Ljava/nio/charset/CharsetEncoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;

    move-result-object p3

    .line 202
    invoke-virtual {p3, p2}, Ljava/nio/charset/CharsetEncoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetEncoder;

    move-result-object p2

    .line 204
    :try_start_1a
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object p3

    invoke-static {p3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p3

    invoke-virtual {p0, p3}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 205
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result p2

    new-array p2, p2, [B

    .line 206
    invoke-virtual {p0, p2}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 207
    invoke-static {p2}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p0
    :try_end_37
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_1a .. :try_end_37} :catch_38
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_37} :catch_38

    return-object p0

    :catch_38
    move-exception p0

    .line 210
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Could not translate SSID "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SsidTranslator"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private declared-synchronized updateCurrentLocaleCharset()V
    .registers 5

    monitor-enter p0

    .line 151
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_20

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 152
    iget-object v2, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_b

    :catchall_1d
    move-exception v0

    goto/16 :goto_d8

    .line 154
    :cond_20
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 155
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 156
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 157
    iget-object v2, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_34

    .line 159
    :cond_46
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 160
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    .line 164
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v1}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_77

    .line 166
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v1

    if-eqz v1, :cond_6f

    .line 168
    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    goto :goto_7e

    .line 170
    :cond_6f
    const-string v1, "SsidTranslator"

    const-string v2, "Current Locale is null!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7e

    .line 173
    :cond_77
    const-string v1, "SsidTranslator"

    const-string v2, "Could not get resources to update locale!"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7e
    if-eqz v0, :cond_96

    .line 176
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mMockCharsetsPerLocaleLanguage:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/charset/Charset;

    iput-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    if-nez v1, :cond_96

    .line 178
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCharsetsPerLocaleLanguage:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/charset/Charset;

    iput-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    .line 182
    :cond_96
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    if-nez v1, :cond_a6

    .line 183
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mMockCharsetsPerLocaleLanguage:Ljava/util/Map;

    const-string v2, "all"

    .line 184
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/charset/Charset;

    iput-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    .line 186
    :cond_a6
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    if-nez v1, :cond_b6

    .line 187
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCharsetsPerLocaleLanguage:Ljava/util/Map;

    const-string v2, "all"

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/charset/Charset;

    iput-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    .line 189
    :cond_b6
    const-string v1, "SsidTranslator"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Locale language changed to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", alternate charset is now "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d6
    .catchall {:try_start_1 .. :try_end_d6} :catchall_1d

    .line 191
    monitor-exit p0

    return-void

    :goto_d8
    :try_start_d8
    monitor-exit p0
    :try_end_d9
    .catchall {:try_start_d8 .. :try_end_d9} :catchall_1d

    throw v0
.end method


# virtual methods
.method public declared-synchronized clearMockLocaleCharsets()V
    .registers 3

    monitor-enter p0

    .line 474
    :try_start_1
    const-string v0, "SsidTranslator"

    const-string v1, "Clearing mock charsets"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 475
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mMockCharsetsPerLocaleLanguage:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 476
    invoke-direct {p0}, Lcom/android/server/wifi/SsidTranslator;->updateCurrentLocaleCharset()V
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 477
    monitor-exit p0

    return-void

    :catchall_12
    move-exception v0

    :try_start_13
    monitor-exit p0
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_12

    throw v0
.end method

.method public declared-synchronized dump(Ljava/io/PrintWriter;)V
    .registers 6

    const-string v0, "mCurrentLocaleCharset: "

    monitor-enter p0

    .line 436
    :try_start_3
    const-string v1, "Dump of SsidTranslator"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 437
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 438
    const-string v0, "mCharsetsPerLocaleLanguage Begin ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 439
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCharsetsPerLocaleLanguage:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 440
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_28

    :catchall_56
    move-exception p1

    goto/16 :goto_fe

    .line 442
    :cond_59
    const-string v0, "mCharsetsPerLocaleLanguage End ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 443
    const-string v0, "mTranslatedBssids Begin ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 445
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 446
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Translated SSID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", BSSIDS: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 447
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 446
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_6d

    .line 449
    :cond_a8
    const-string v0, "mTranslatedBssids End ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 450
    const-string v0, "mUntranslatedBssids Begin ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 452
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_bc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 453
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Translated SSID: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", BSSIDS: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 453
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_bc

    .line 456
    :cond_f7
    const-string v0, "mUntranslatedBssids End ---"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_fc
    .catchall {:try_start_3 .. :try_end_fc} :catchall_56

    .line 457
    monitor-exit p0

    return-void

    :goto_fe
    :try_start_fe
    monitor-exit p0
    :try_end_ff
    .catchall {:try_start_fe .. :try_end_ff} :catchall_56

    throw p1
.end method

.method public declared-synchronized getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;
    .registers 6

    monitor-enter p0

    .line 416
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 418
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v1

    array-length v1, v1

    const/16 v2, 0x20

    if-gt v1, v2, :cond_15

    .line 419
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :catchall_13
    move-exception p1

    goto :goto_33

    .line 421
    :cond_15
    :goto_15
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    if-eqz v1, :cond_31

    .line 422
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v3, v1}, Lcom/android/server/wifi/SsidTranslator;->translateSsid(Landroid/net/wifi/WifiSsid;Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    if-eqz v1, :cond_31

    .line 424
    invoke-virtual {v1, p1}, Landroid/net/wifi/WifiSsid;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_31

    .line 425
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object p1

    array-length p1, p1

    if-gt p1, v2, :cond_31

    .line 426
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_31
    .catchall {:try_start_1 .. :try_end_31} :catchall_13

    .line 429
    :cond_31
    monitor-exit p0

    return-object v0

    :goto_33
    :try_start_33
    monitor-exit p0
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_13

    throw p1
.end method

.method public declared-synchronized getOriginalSsid(Landroid/net/wifi/WifiConfiguration;)Landroid/net/wifi/WifiSsid;
    .registers 6

    monitor-enter p0

    .line 392
    :try_start_1
    invoke-virtual {p1}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    .line 393
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getNetworkSelectionBSSID()Ljava/lang/String;

    move-result-object v1

    .line 394
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_19

    .line 395
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidate()Landroid/net/wifi/ScanResult;

    move-result-object v0

    iget-object v0, v0, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    goto :goto_1a

    :catchall_17
    move-exception p1

    goto :goto_4b

    :cond_19
    move-object v0, v3

    .line 397
    :goto_1a
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2d

    const-string v2, "any"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2d

    .line 399
    invoke-static {v1}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v3

    goto :goto_3f

    .line 400
    :cond_2d
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    const-string v1, "any"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3f

    .line 402
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v3

    .line 404
    :cond_3f
    :goto_3f
    iget-object p1, p1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromString(Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    invoke-virtual {p0, p1, v3}, Lcom/android/server/wifi/SsidTranslator;->getOriginalSsid(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;

    move-result-object p1
    :try_end_49
    .catchall {:try_start_1 .. :try_end_49} :catchall_17

    monitor-exit p0

    return-object p1

    :goto_4b
    :try_start_4b
    monitor-exit p0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_17

    throw p1
.end method

.method public declared-synchronized getOriginalSsid(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;
    .registers 9

    const-string v0, "Could not translate "

    monitor-enter p0

    .line 360
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    const/4 v2, 0x0

    const/16 v3, 0x20

    if-nez v1, :cond_17

    .line 361
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object p2

    array-length p2, p2
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_15

    if-gt p2, v3, :cond_12

    goto :goto_13

    :cond_12
    move-object p1, v2

    :goto_13
    monitor-exit p0

    return-object p1

    :catchall_15
    move-exception p1

    goto :goto_7e

    .line 363
    :cond_17
    :try_start_17
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 364
    iget-object v4, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    .line 365
    invoke-interface {v4, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Set;

    invoke-interface {v4, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2f

    const/4 v4, 0x1

    goto :goto_30

    :cond_2f
    const/4 v4, 0x0

    .line 366
    :goto_30
    iget-object v5, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v4, :cond_3c

    if-eqz v1, :cond_73

    if-nez v5, :cond_73

    .line 370
    :cond_3c
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    iget-object v4, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v1, v4}, Lcom/android/server/wifi/SsidTranslator;->translateSsid(Landroid/net/wifi/WifiSsid;Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    if-eqz v1, :cond_50

    .line 372
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v4

    array-length v4, v4
    :try_end_4b
    .catchall {:try_start_17 .. :try_end_4b} :catchall_15

    if-le v4, v3, :cond_4e

    goto :goto_50

    .line 376
    :cond_4e
    monitor-exit p0

    return-object v1

    .line 373
    :cond_50
    :goto_50
    :try_start_50
    const-string v1, "SsidTranslator"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " back to "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " for BSSID "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    :cond_73
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object p2

    array-length p2, p2
    :try_end_78
    .catchall {:try_start_50 .. :try_end_78} :catchall_15

    if-le p2, v3, :cond_7c

    .line 381
    monitor-exit p0

    return-object v2

    .line 383
    :cond_7c
    monitor-exit p0

    return-object p1

    :goto_7e
    :try_start_7e
    monitor-exit p0
    :try_end_7f
    .catchall {:try_start_7e .. :try_end_7f} :catchall_15

    throw p1
.end method

.method public declared-synchronized getTranslatedSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiSsid;
    .registers 3

    monitor-enter p0

    const/4 v0, 0x0

    .line 223
    :try_start_2
    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidAndRecordBssidCharset(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_8

    monitor-exit p0

    return-object p1

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public declared-synchronized getTranslatedSsidAndRecordBssidCharset(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;
    .registers 8

    monitor-enter p0

    .line 262
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_40

    if-nez v0, :cond_7

    .line 263
    monitor-exit p0

    return-object p1

    .line 265
    :cond_7
    :try_start_7
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->getUtf8Text()Ljava/lang/CharSequence;

    move-result-object v0

    const-wide/16 v1, 0x7530

    if-nez v0, :cond_53

    .line 266
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 267
    invoke-direct {p0, p1, v0, v3}, Lcom/android/server/wifi/SsidTranslator;->translateSsid(Landroid/net/wifi/WifiSsid;Ljava/nio/charset/Charset;Ljava/nio/charset/Charset;)Landroid/net/wifi/WifiSsid;

    move-result-object v0

    if-eqz v0, :cond_53

    if-eqz p2, :cond_51

    .line 270
    iget-object p1, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssids:Ljava/util/Map;

    new-instance v3, Lcom/android/server/wifi/SsidTranslator$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/android/server/wifi/SsidTranslator$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, v0, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    .line 271
    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 272
    new-instance p1, Landroid/util/Pair;

    invoke-direct {p1, v0, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 273
    iget-object v3, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    if-eqz v3, :cond_42

    .line 275
    iget-object v4, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {v4, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_42

    :catchall_40
    move-exception p1

    goto :goto_8a

    .line 277
    :cond_42
    :goto_42
    new-instance v3, Lcom/android/server/wifi/SsidTranslator$2;

    invoke-direct {v3, p0, v0, p2}, Lcom/android/server/wifi/SsidTranslator$2;-><init>(Lcom/android/server/wifi/SsidTranslator;Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)V

    .line 283
    iget-object p2, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {p2, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    iget-object p1, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {p1, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_51
    .catchall {:try_start_7 .. :try_end_51} :catchall_40

    .line 286
    :cond_51
    monitor-exit p0

    return-object v0

    :cond_53
    if-eqz p2, :cond_88

    .line 290
    :try_start_55
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssids:Ljava/util/Map;

    new-instance v3, Lcom/android/server/wifi/SsidTranslator$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/server/wifi/SsidTranslator$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, p1, v3}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 291
    new-instance v0, Landroid/util/Pair;

    invoke-direct {v0, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 292
    iget-object v3, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Runnable;

    if-eqz v3, :cond_79

    .line 294
    iget-object v4, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {v4, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 296
    :cond_79
    new-instance v3, Lcom/android/server/wifi/SsidTranslator$3;

    invoke-direct {v3, p0, p1, p2}, Lcom/android/server/wifi/SsidTranslator$3;-><init>(Lcom/android/server/wifi/SsidTranslator;Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)V

    .line 302
    iget-object p2, p0, Lcom/android/server/wifi/SsidTranslator;->mUntranslatedBssidTimeoutRunnables:Ljava/util/Map;

    invoke-interface {p2, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    iget-object p2, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    invoke-virtual {p2, v3, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_88
    .catchall {:try_start_55 .. :try_end_88} :catchall_40

    .line 306
    :cond_88
    monitor-exit p0

    return-object p1

    :goto_8a
    :try_start_8a
    monitor-exit p0
    :try_end_8b
    .catchall {:try_start_8a .. :try_end_8b} :catchall_40

    throw p1
.end method

.method public declared-synchronized getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;
    .registers 4

    monitor-enter p0

    .line 232
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedSsidForStaIface:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/WifiSsid;

    if-eqz p2, :cond_1a

    .line 233
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/SsidTranslator;->getAllPossibleOriginalSsids(Landroid/net/wifi/WifiSsid;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_18

    if-nez v0, :cond_16

    goto :goto_1a

    .line 238
    :cond_16
    monitor-exit p0

    return-object p2

    :catchall_18
    move-exception p1

    goto :goto_20

    .line 235
    :cond_1a
    :goto_1a
    :try_start_1a
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiSsid;

    move-result-object p1
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_18

    monitor-exit p0

    return-object p1

    :goto_20
    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_18

    throw p1
.end method

.method public declared-synchronized handleBootCompleted()V
    .registers 10

    monitor-enter p0

    .line 102
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiContext:Landroid/net/wifi/WifiContext;

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_14

    .line 104
    const-string v0, "SsidTranslator"

    const-string v1, "Boot completed but could not get resources!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_12

    .line 105
    monitor-exit p0

    return-void

    :catchall_12
    move-exception v0

    goto :goto_74

    :cond_14
    const v1, 0x7f010004

    .line 107
    :try_start_17
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_12

    if-nez v0, :cond_1f

    .line 110
    monitor-exit p0

    return-void

    .line 112
    :cond_1f
    :try_start_1f
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_22
    if-ge v3, v1, :cond_5b

    aget-object v4, v0, v3

    .line 113
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 114
    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_31

    goto :goto_58

    .line 117
    :cond_31
    aget-object v5, v4, v2
    :try_end_33
    .catchall {:try_start_1f .. :try_end_33} :catchall_12

    const/4 v6, 0x1

    .line 120
    :try_start_34
    aget-object v7, v4, v6

    invoke-static {v7}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4
    :try_end_3a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_34 .. :try_end_3a} :catch_40
    .catchall {:try_start_34 .. :try_end_3a} :catchall_12

    .line 125
    :try_start_3a
    iget-object v6, p0, Lcom/android/server/wifi/SsidTranslator;->mCharsetsPerLocaleLanguage:Ljava/util/Map;

    invoke-interface {v6, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    .line 122
    :catch_40
    const-string v5, "SsidTranslator"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Could not find Charset with name "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v4, v4, v6

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_58
    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    .line 128
    :cond_5b
    new-instance v0, Lcom/android/server/wifi/SsidTranslator$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/SsidTranslator$1;-><init>(Lcom/android/server/wifi/SsidTranslator;)V

    .line 141
    iget-object v1, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiContext:Landroid/net/wifi/WifiContext;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.LOCALE_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/android/server/wifi/SsidTranslator;->mWifiHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v2, v4, v3}, Landroid/net/wifi/WifiContext;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 145
    invoke-direct {p0}, Lcom/android/server/wifi/SsidTranslator;->updateCurrentLocaleCharset()V
    :try_end_72
    .catchall {:try_start_3a .. :try_end_72} :catchall_12

    .line 146
    monitor-exit p0

    return-void

    :goto_74
    :try_start_74
    monitor-exit p0
    :try_end_75
    .catchall {:try_start_74 .. :try_end_75} :catchall_12

    throw v0
.end method

.method public declared-synchronized isSsidTranslationEnabled()Z
    .registers 2

    monitor-enter p0

    .line 483
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mCurrentLocaleAlternateCharset:Ljava/nio/charset/Charset;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_a

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    monitor-exit p0

    return v0

    :catchall_a
    move-exception v0

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw v0
.end method

.method public declared-synchronized setMockLocaleCharset(Ljava/lang/String;Ljava/nio/charset/Charset;)V
    .registers 6

    const-string v0, "Setting mock alternate charset for "

    monitor-enter p0

    .line 465
    :try_start_3
    const-string v1, "SsidTranslator"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 466
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mMockCharsetsPerLocaleLanguage:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 467
    invoke-direct {p0}, Lcom/android/server/wifi/SsidTranslator;->updateCurrentLocaleCharset()V
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_26

    .line 468
    monitor-exit p0

    return-void

    :catchall_26
    move-exception p1

    :try_start_27
    monitor-exit p0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p1
.end method

.method public declared-synchronized setTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)V
    .registers 4

    monitor-enter p0

    .line 247
    :try_start_1
    iget-object v0, p0, Lcom/android/server/wifi/SsidTranslator;->mTranslatedSsidForStaIface:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 248
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method
