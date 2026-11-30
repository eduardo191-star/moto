.class public final synthetic Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "R8$$SyntheticClass"

# interfaces
.implements Lcom/android/server/wifi/nl80211/Nl80211Native$CountryCodeChangedListener;


# instance fields
.field public final synthetic f$0:Ljava/io/PrintWriter;


# direct methods
.method public synthetic constructor <init>(Ljava/io/PrintWriter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda21;->f$0:Ljava/io/PrintWriter;

    return-void
.end method


# virtual methods
.method public final onCountryCodeChanged(Ljava/lang/String;)V
    .registers 2

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiShellCommand$$ExternalSyntheticLambda21;->f$0:Ljava/io/PrintWriter;

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiShellCommand;->$r8$lambda$usHXRm8k2tc-hipuxP59gAOAeL8(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method
