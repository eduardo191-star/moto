.class public Landroid/credentials/selection/IntentFactory;
.super Ljava/lang/Object;
.source "IntentFactory.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "CredManIntentHelper"


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 294
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 295
    return-void
.end method

.method public static blacklist createCancelUiIntent(Landroid/content/Context;Landroid/os/IBinder;ZLjava/lang/String;)Landroid/content/Intent;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestToken"    # Landroid/os/IBinder;
    .param p2, "shouldShowCancellationUi"    # Z
    .param p3, "appPackageName"    # Ljava/lang/String;

    .line 146
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 147
    .local v0, "intent":Landroid/content/Intent;
    new-instance v1, Landroid/credentials/selection/IntentCreationResult$Builder;

    invoke-direct {v1, v0}, Landroid/credentials/selection/IntentCreationResult$Builder;-><init>(Landroid/content/Intent;)V

    .line 148
    .local v1, "intentResultBuilder":Landroid/credentials/selection/IntentCreationResult$Builder;
    invoke-static {p0, v0, v1}, Landroid/credentials/selection/IntentFactory;->setCredentialSelectorUiComponentName(Landroid/content/Context;Landroid/content/Intent;Landroid/credentials/selection/IntentCreationResult$Builder;)V

    .line 149
    new-instance v2, Landroid/credentials/selection/CancelSelectionRequest;

    new-instance v3, Landroid/credentials/selection/RequestToken;

    invoke-direct {v3, p1}, Landroid/credentials/selection/RequestToken;-><init>(Landroid/os/IBinder;)V

    invoke-direct {v2, v3, p2, p3}, Landroid/credentials/selection/CancelSelectionRequest;-><init>(Landroid/credentials/selection/RequestToken;ZLjava/lang/String;)V

    const-string v3, "android.credentials.selection.extra.CANCEL_UI_REQUEST"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 152
    return-object v0
.end method

.method public static blacklist createCredentialSelectorIntent(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/content/Intent;
    .registers 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestInfo"    # Landroid/credentials/selection/RequestInfo;
    .param p4, "resultReceiver"    # Landroid/os/ResultReceiver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/credentials/selection/RequestInfo;",
            "Ljava/util/ArrayList<",
            "Landroid/credentials/selection/ProviderData;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/credentials/selection/DisabledProviderData;",
            ">;",
            "Landroid/os/ResultReceiver;",
            ")",
            "Landroid/content/Intent;"
        }
    .end annotation

    .line 134
    .local p2, "enabledProviderDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/credentials/selection/ProviderData;>;"
    .local p3, "disabledProviderDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/credentials/selection/DisabledProviderData;>;"
    invoke-static {p0, p1, p2, p3, p4}, Landroid/credentials/selection/IntentFactory;->createCredentialSelectorIntentForCredMan(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/credentials/selection/IntentCreationResult;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Landroid/credentials/selection/IntentCreationResult;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 134
    return-object v0
.end method

.method public static blacklist createCredentialSelectorIntentForAutofill(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/credentials/selection/IntentCreationResult;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestInfo"    # Landroid/credentials/selection/RequestInfo;
    .param p3, "resultReceiver"    # Landroid/os/ResultReceiver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/credentials/selection/RequestInfo;",
            "Ljava/util/ArrayList<",
            "Landroid/credentials/selection/DisabledProviderData;",
            ">;",
            "Landroid/os/ResultReceiver;",
            ")",
            "Landroid/credentials/selection/IntentCreationResult;"
        }
    .end annotation

    .line 69
    .local p2, "disabledProviderDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/credentials/selection/DisabledProviderData;>;"
    invoke-static {p0, p1, p2, p3}, Landroid/credentials/selection/IntentFactory;->createCredentialSelectorIntentInternal(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/credentials/selection/IntentCreationResult;

    move-result-object v0

    return-object v0
.end method

.method public static blacklist createCredentialSelectorIntentForCredMan(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/credentials/selection/IntentCreationResult;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestInfo"    # Landroid/credentials/selection/RequestInfo;
    .param p4, "resultReceiver"    # Landroid/os/ResultReceiver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/credentials/selection/RequestInfo;",
            "Ljava/util/ArrayList<",
            "Landroid/credentials/selection/ProviderData;",
            ">;",
            "Ljava/util/ArrayList<",
            "Landroid/credentials/selection/DisabledProviderData;",
            ">;",
            "Landroid/os/ResultReceiver;",
            ")",
            "Landroid/credentials/selection/IntentCreationResult;"
        }
    .end annotation

    .line 100
    .local p2, "enabledProviderDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/credentials/selection/ProviderData;>;"
    .local p3, "disabledProviderDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/credentials/selection/DisabledProviderData;>;"
    invoke-static {p0, p1, p3, p4}, Landroid/credentials/selection/IntentFactory;->createCredentialSelectorIntentInternal(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/credentials/selection/IntentCreationResult;

    move-result-object v0

    .line 102
    .local v0, "result":Landroid/credentials/selection/IntentCreationResult;
    invoke-virtual {v0}, Landroid/credentials/selection/IntentCreationResult;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "android.credentials.selection.extra.ENABLED_PROVIDER_DATA_LIST"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 104
    return-object v0
.end method

.method private static blacklist createCredentialSelectorIntentInternal(Landroid/content/Context;Landroid/credentials/selection/RequestInfo;Ljava/util/ArrayList;Landroid/os/ResultReceiver;)Landroid/credentials/selection/IntentCreationResult;
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "requestInfo"    # Landroid/credentials/selection/RequestInfo;
    .param p3, "resultReceiver"    # Landroid/os/ResultReceiver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/credentials/selection/RequestInfo;",
            "Ljava/util/ArrayList<",
            "Landroid/credentials/selection/DisabledProviderData;",
            ">;",
            "Landroid/os/ResultReceiver;",
            ")",
            "Landroid/credentials/selection/IntentCreationResult;"
        }
    .end annotation

    .line 166
    .local p2, "disabledProviderDataList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/credentials/selection/DisabledProviderData;>;"
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 167
    .local v0, "intent":Landroid/content/Intent;
    new-instance v1, Landroid/credentials/selection/IntentCreationResult$Builder;

    invoke-direct {v1, v0}, Landroid/credentials/selection/IntentCreationResult$Builder;-><init>(Landroid/content/Intent;)V

    .line 168
    .local v1, "intentResultBuilder":Landroid/credentials/selection/IntentCreationResult$Builder;
    invoke-static {p0, v0, v1}, Landroid/credentials/selection/IntentFactory;->setCredentialSelectorUiComponentName(Landroid/content/Context;Landroid/content/Intent;Landroid/credentials/selection/IntentCreationResult$Builder;)V

    .line 169
    const-string v2, "android.credentials.selection.extra.DISABLED_PROVIDER_DATA_LIST"

    invoke-virtual {v0, v2, p2}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 171
    const-string v2, "android.credentials.selection.extra.REQUEST_INFO"

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 172
    nop

    .line 173
    invoke-static {p3}, Landroid/credentials/selection/IntentFactory;->toIpcFriendlyResultReceiver(Landroid/os/ResultReceiver;)Landroid/os/ResultReceiver;

    move-result-object v2

    .line 172
    const-string v3, "android.credentials.selection.extra.RESULT_RECEIVER"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 174
    invoke-virtual {v1}, Landroid/credentials/selection/IntentCreationResult$Builder;->build()Landroid/credentials/selection/IntentCreationResult;

    move-result-object v2

    return-object v2
.end method

.method private static blacklist getOemOverrideComponentName(Landroid/content/Context;Landroid/credentials/selection/IntentCreationResult$Builder;)Landroid/content/ComponentName;
    .registers 11
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "intentResultBuilder"    # Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 214
    const/4 v0, 0x0

    .line 216
    .local v0, "result":Landroid/content/ComponentName;
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    .line 217
    const v2, 0x104028c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 220
    .local v1, "oemComponentString":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "CredManIntentHelper"

    if-nez v2, :cond_c3

    .line 221
    const/4 v2, 0x0

    .line 223
    .local v2, "oemComponentName":Landroid/content/ComponentName;
    :try_start_15
    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_19} :catch_1b

    move-object v2, v4

    .line 227
    goto :goto_3c

    .line 225
    :catch_1b
    move-exception v4

    .line 226
    .local v4, "e":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Failed to parse OEM component name "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    .end local v4    # "e":Ljava/lang/Exception;
    :goto_3c
    if-eqz v2, :cond_b8

    .line 230
    :try_start_3e
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/credentials/selection/IntentCreationResult$Builder;->setOemUiPackageName(Ljava/lang/String;)Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 231
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    .line 233
    const-wide/32 v5, 0x100000

    invoke-static {v5, v6}, Landroid/content/pm/PackageManager$ComponentInfoFlags;->of(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;

    move-result-object v5

    .line 231
    invoke-virtual {v4, v2, v5}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ActivityInfo;

    move-result-object v4

    .line 235
    .local v4, "info":Landroid/content/pm/ActivityInfo;
    iget-boolean v5, v4, Landroid/content/pm/ActivityInfo;->enabled:Z

    .line 236
    .local v5, "oemComponentEnabled":Z
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    .line 237
    invoke-virtual {v6, v2}, Landroid/content/pm/PackageManager;->getComponentEnabledSetting(Landroid/content/ComponentName;)I

    move-result v6

    .line 238
    .local v6, "runtimeComponentEnabledState":I
    const/4 v7, 0x1

    if-ne v6, v7, :cond_63

    .line 240
    const/4 v5, 0x1

    goto :goto_67

    .line 241
    :cond_63
    const/4 v7, 0x2

    if-ne v6, v7, :cond_67

    .line 243
    const/4 v5, 0x0

    .line 245
    :cond_67
    :goto_67
    if-eqz v5, :cond_8a

    iget-boolean v7, v4, Landroid/content/pm/ActivityInfo;->exported:Z

    if-eqz v7, :cond_8a

    .line 246
    sget-object v7, Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;->SUCCESS:Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;

    invoke-virtual {p1, v7}, Landroid/credentials/selection/IntentCreationResult$Builder;->setOemUiUsageStatus(Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;)Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 248
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Found enabled oem CredMan UI component."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 251
    move-object v0, v2

    goto :goto_94

    .line 253
    :cond_8a
    sget-object v7, Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;->OEM_UI_CONFIG_SPECIFIED_FOUND_BUT_NOT_ENABLED:Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;

    invoke-virtual {p1, v7}, Landroid/credentials/selection/IntentCreationResult$Builder;->setOemUiUsageStatus(Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;)Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 255
    const-string v7, "Found enabled oem CredMan UI component but it was not enabled."

    invoke-static {v3, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_94
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3e .. :try_end_94} :catch_95

    .line 264
    .end local v4    # "info":Landroid/content/pm/ActivityInfo;
    .end local v5    # "oemComponentEnabled":Z
    .end local v6    # "runtimeComponentEnabledState":I
    :goto_94
    goto :goto_c2

    .line 259
    :catch_95
    move-exception v4

    .line 260
    .local v4, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    sget-object v5, Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;->OEM_UI_CONFIG_SPECIFIED_BUT_NOT_FOUND:Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;

    invoke-virtual {p1, v5}, Landroid/credentials/selection/IntentCreationResult$Builder;->setOemUiUsageStatus(Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;)Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 262
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unable to find oem CredMan UI component: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .end local v4    # "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    goto :goto_94

    .line 266
    :cond_b8
    sget-object v4, Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;->OEM_UI_CONFIG_SPECIFIED_BUT_NOT_FOUND:Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;

    invoke-virtual {p1, v4}, Landroid/credentials/selection/IntentCreationResult$Builder;->setOemUiUsageStatus(Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;)Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 268
    const-string v4, "Invalid OEM ComponentName format."

    invoke-static {v3, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 270
    .end local v2    # "oemComponentName":Landroid/content/ComponentName;
    :goto_c2
    goto :goto_cd

    .line 271
    :cond_c3
    sget-object v2, Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;->OEM_UI_CONFIG_NOT_SPECIFIED:Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;

    invoke-virtual {p1, v2}, Landroid/credentials/selection/IntentCreationResult$Builder;->setOemUiUsageStatus(Landroid/credentials/selection/IntentCreationResult$OemUiUsageStatus;)Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 273
    const-string v2, "Invalid empty OEM component name."

    invoke-static {v3, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    :goto_cd
    return-object v0
.end method

.method private static blacklist setCredentialSelectorUiComponentName(Landroid/content/Context;Landroid/content/Intent;Landroid/credentials/selection/IntentCreationResult$Builder;)V
    .registers 8
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "intentResultBuilder"    # Landroid/credentials/selection/IntentCreationResult$Builder;

    .line 179
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/credentials/flags/Flags;->configurableSelectorUiEnabled()Z

    move-result v0

    const v1, 0x1040267

    if-eqz v0, :cond_44

    .line 180
    invoke-static {p0, p2}, Landroid/credentials/selection/IntentFactory;->getOemOverrideComponentName(Landroid/content/Context;Landroid/credentials/selection/IntentCreationResult$Builder;)Landroid/content/ComponentName;

    move-result-object v0

    .line 182
    .local v0, "componentName":Landroid/content/ComponentName;
    const/4 v2, 0x0

    .line 185
    .local v2, "fallbackUiComponentName":Landroid/content/ComponentName;
    :try_start_e
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 184
    invoke-static {v1}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v1

    move-object v2, v1

    .line 188
    nop

    .line 189
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 188
    invoke-virtual {p2, v1}, Landroid/credentials/selection/IntentCreationResult$Builder;->setFallbackUiPackageName(Ljava/lang/String;)Landroid/credentials/selection/IntentCreationResult$Builder;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_23} :catch_24

    .line 192
    goto :goto_3d

    .line 190
    :catch_24
    move-exception v1

    .line 191
    .local v1, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fallback CredMan IU not found: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "CredManIntentHelper"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_3d
    if-nez v0, :cond_40

    .line 195
    move-object v0, v2

    .line 198
    :cond_40
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 199
    .end local v0    # "componentName":Landroid/content/ComponentName;
    .end local v2    # "fallbackUiComponentName":Landroid/content/ComponentName;
    goto :goto_53

    .line 200
    :cond_44
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 201
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-static {v0}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    .line 203
    .restart local v0    # "componentName":Landroid/content/ComponentName;
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 205
    .end local v0    # "componentName":Landroid/content/ComponentName;
    :goto_53
    return-void
.end method

.method private static blacklist toIpcFriendlyResultReceiver(Landroid/os/ResultReceiver;)Landroid/os/ResultReceiver;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/os/ResultReceiver;",
            ">(TT;)",
            "Landroid/os/ResultReceiver;"
        }
    .end annotation

    .line 284
    .local p0, "resultReceiver":Landroid/os/ResultReceiver;, "TT;"
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 285
    .local v0, "parcel":Landroid/os/Parcel;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/os/ResultReceiver;->writeToParcel(Landroid/os/Parcel;I)V

    .line 286
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 288
    sget-object v1, Landroid/os/ResultReceiver;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, v0}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ResultReceiver;

    .line 289
    .local v1, "ipcFriendly":Landroid/os/ResultReceiver;
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 291
    return-object v1
.end method
