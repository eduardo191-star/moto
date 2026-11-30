.class Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
.super Ljava/lang/Object;
.source "UwbDiagnostics.java"


# instance fields
.field private final mBetterBugIntent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/android/server/uwb/UwbDiagnostics;)V
    .registers 4

    .line 138
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 139
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "com.google.android.apps.betterbug.intent.FILE_BUG_DEEPLINK"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 140
    const-string v0, "EXTRA_DEEPLINK"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const/4 p1, 0x0

    .line 141
    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->setAutoUpload(Z)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    .line 142
    invoke-virtual {p0, v1}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->setBugreportRequired(Z)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    .line 143
    const-string p1, "android-uwb-team@google.com"

    invoke-virtual {p0, p1}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->setBugAssignee(Ljava/lang/String;)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    const-wide/32 v0, 0xfe952

    .line 144
    invoke-virtual {p0, v0, v1}, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->setComponentId(J)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;

    return-void
.end method


# virtual methods
.method public build()Landroid/content/Intent;
    .registers 1

    .line 188
    iget-object p0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    return-object p0
.end method

.method public setAutoUpload(Z)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 153
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_DEEPLINK_SILENT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object p0
.end method

.method public setBugAssignee(Ljava/lang/String;)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 183
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_BUG_ASSIGNEE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method

.method public setBugreportRequired(Z)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 168
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_REQUIRE_BUGREPORT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object p0
.end method

.method public setComponentId(J)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
    .registers 5

    .line 163
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_COMPONENT_ID"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    return-object p0
.end method

.method public setHappenedTimestamp(J)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
    .registers 5

    .line 173
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_HAPPENED_TIME"

    invoke-virtual {v0, v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    return-object p0
.end method

.method public setIssueTitle(Ljava/lang/String;)Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;
    .registers 4

    .line 148
    iget-object v0, p0, Lcom/android/server/uwb/UwbDiagnostics$BetterBugIntentBuilder;->mBetterBugIntent:Landroid/content/Intent;

    const-string v1, "EXTRA_ISSUE_TITLE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object p0
.end method
