.class Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworksExtractor;
.super Ljava/lang/Object;
.source "TelephonyLookup.java"

# interfaces
.implements Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworkProcessor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/i18n/timezone/TelephonyLookup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "TelephonyNetworksExtractor"
.end annotation


# instance fields
.field private blacklist networksList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/i18n/timezone/TelephonyNetwork;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor blacklist <init>()V
    .registers 3

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 313
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworksExtractor;->networksList:Ljava/util/List;

    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworksExtractor-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworksExtractor;-><init>()V

    return-void
.end method


# virtual methods
.method blacklist getTelephonyNetworkFinder()Lcom/android/i18n/timezone/TelephonyNetworkFinder;
    .registers 2

    .line 323
    iget-object v0, p0, Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworksExtractor;->networksList:Ljava/util/List;

    invoke-static {v0}, Lcom/android/i18n/timezone/TelephonyNetworkFinder;->create(Ljava/util/List;)Lcom/android/i18n/timezone/TelephonyNetworkFinder;

    move-result-object v0

    return-object v0
.end method

.method public blacklist processNetwork(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "mcc"    # Ljava/lang/String;
    .param p2, "mnc"    # Ljava/lang/String;
    .param p3, "countryIso"    # Ljava/lang/String;
    .param p4, "debugInfo"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;
        }
    .end annotation

    .line 318
    invoke-static {p1, p2, p3}, Lcom/android/i18n/timezone/TelephonyNetwork;->create(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/i18n/timezone/TelephonyNetwork;

    move-result-object v0

    .line 319
    .local v0, "network":Lcom/android/i18n/timezone/TelephonyNetwork;
    iget-object v1, p0, Lcom/android/i18n/timezone/TelephonyLookup$TelephonyNetworksExtractor;->networksList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 320
    return-void
.end method
