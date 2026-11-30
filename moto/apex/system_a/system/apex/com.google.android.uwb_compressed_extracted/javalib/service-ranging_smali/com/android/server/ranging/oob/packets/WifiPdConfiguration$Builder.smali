.class public abstract Lcom/android/server/ranging/oob/packets/WifiPdConfiguration$Builder;
.super Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;
.source "WifiPdConfiguration.java"


# instance fields
.field protected channel:B

.field protected channelWidth:Lcom/android/server/ranging/oob/packets/WifiBandwidth;

.field protected feature:B

.field protected pasnMode:Lcom/android/server/ranging/oob/packets/PasnMode;

.field protected peerAddress:[B

.field protected preamble:Lcom/android/server/ranging/oob/packets/PreambleType;

.field protected rangingInterval:S


# direct methods
.method protected constructor <init>()V
    .registers 1

    .line 187
    invoke-direct {p0}, Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract self()Lcom/android/server/ranging/oob/packets/Configuration$WifiPdConfigurationBuilder;
.end method
