.class public Lcom/android/internal/app/NfcResolverActivity;
.super Lcom/android/internal/app/ResolverActivity;
.source "NfcResolverActivity.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/android/internal/app/ResolverActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected whitelist onCreate(Landroid/os/Bundle;)V
    .registers 13
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 37
    invoke-static {}, Landroid/nfc/Flags;->enableNfcMainline()Z

    move-result v0

    if-nez v0, :cond_d

    .line 38
    invoke-virtual {p0, p1}, Lcom/android/internal/app/NfcResolverActivity;->super_onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-virtual {p0}, Lcom/android/internal/app/NfcResolverActivity;->finish()V

    .line 40
    return-void

    .line 43
    :cond_d
    invoke-virtual {p0}, Lcom/android/internal/app/NfcResolverActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 44
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "android.intent.extra.INTENT"

    const-class v2, Landroid/content/Intent;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .line 45
    .local v1, "target":Landroid/content/Intent;
    const-class v2, Landroid/content/pm/ResolveInfo;

    .line 46
    const-string v3, "android.nfc.extra.RESOLVE_INFOS"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/util/ArrayList;

    move-result-object v9

    .line 48
    .local v9, "rList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/content/pm/ResolveInfo;>;"
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 50
    invoke-virtual {p0}, Lcom/android/internal/app/NfcResolverActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x10401cf

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    .line 48
    const-string v4, "android.intent.extra.TITLE"

    invoke-virtual {v2, v4, v3}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v10

    .line 52
    .local v10, "title":Ljava/lang/CharSequence;
    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    move-object v4, v1

    move-object v5, v10

    move-object v7, v9

    invoke-super/range {v2 .. v8}, Lcom/android/internal/app/ResolverActivity;->onCreate(Landroid/os/Bundle;Landroid/content/Intent;Ljava/lang/CharSequence;[Landroid/content/Intent;Ljava/util/List;Z)V

    .line 59
    return-void
.end method
