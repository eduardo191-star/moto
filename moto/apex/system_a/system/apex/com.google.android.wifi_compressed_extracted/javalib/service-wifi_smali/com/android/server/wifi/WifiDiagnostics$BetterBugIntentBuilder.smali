.class Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
.super Ljava/lang/Object;
.source "WifiDiagnostics.java"


# instance fields
.field private final mBetterBugIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDiagnostics;)V
    .registers 4

    .line 913
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 914
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-static {p1}, Lcom/android/server/wifi/WifiDiagnostics;->-$$Nest$fgetmContext(Lcom/android/server/wifi/WifiDiagnostics;)Landroid/content/Context;

    move-result-object p1

    .line 915
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f080004

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 917
    const-string v0, "EXTRA_DEEPLINK"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const/4 p1, 0x0

    .line 918
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setAutoUpload(Z)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    .line 919
    invoke-virtual {p0, v1}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setBugreportRequired(Z)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    .line 920
    const-string p1, "android-wifi-team@google.com"

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setBugAssignee(Ljava/lang/String;)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    const-wide/32 v0, 0x8352

    .line 921
    invoke-virtual {p0, v0, v1}, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->setComponentId(J)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;

    return-void
.end method


# virtual methods
.method public build()Landroid/content/Intent;
    .registers 1

    .line 994
    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    return-object p0
.end method

.method public setAutoUpload(Z)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 935
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_DEEPLINK_SILENT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object p0
.end method

.method public setBugAssignee(Ljava/lang/String;)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 979
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_BUG_ASSIGNEE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public setBugreportRequired(Z)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 950
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_REQUIRE_BUGREPORT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object p0
.end method

.method public setComponentId(J)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 5

    .line 945
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_COMPONENT_ID"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    return-object p0
.end method

.method public setHappenedTimestamp(J)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 5

    .line 955
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_HAPPENED_TIME"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    return-object p0
.end method

.method public setIssueDescription(Ljava/lang/String;)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 930
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_ISSUE_DESCRIPTION"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public setIssueTitle(Ljava/lang/String;)Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 925
    iget-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_ISSUE_TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method
