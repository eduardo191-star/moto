.class public final Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic this$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;->this$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    .line 1
    const-string v0, "AppSearchAppsIndexerManagerS"

    .line 2
    .line 3
    const-string v1, "Received unknown intent: "

    .line 4
    .line 5
    const-string v2, "userid in package receiver: "

    .line 6
    .line 7
    const-string v3, "uid is missing in the intent: "

    .line 8
    .line 9
    :try_start_8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 20
    .line 21
    .line 22
    move-result v4
    :try_end_16
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_16} :catch_26

    .line 23
    const-string v5, "android.intent.action.LOCALE_CHANGED"

    .line 24
    .line 25
    sparse-switch v4, :sswitch_data_a4

    .line 26
    .line 27
    .line 28
    goto/16 :goto_8e

    .line 29
    .line 30
    :sswitch_1d
    :try_start_1d
    const-string v4, "android.intent.action.PACKAGE_FULLY_REMOVED"

    .line 31
    .line 32
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p1

    .line 36
    if-eqz p1, :cond_8e

    .line 37
    .line 38
    goto :goto_50

    .line 39
    :catch_26
    move-exception p0

    .line 40
    goto/16 :goto_9e

    .line 41
    .line 42
    :sswitch_29
    const-string v4, "android.intent.action.PACKAGE_ADDED"

    .line 43
    .line 44
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-eqz p1, :cond_8e

    .line 49
    .line 50
    goto :goto_50

    .line 51
    :sswitch_32
    const-string v4, "android.intent.action.PACKAGE_CHANGED"

    .line 52
    .line 53
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 54
    .line 55
    .line 56
    move-result p1

    .line 57
    if-eqz p1, :cond_8e

    .line 58
    .line 59
    invoke-virtual {p0, p2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;->shouldRunIndexerOnPackageChange(Landroid/content/Intent;)Z

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    if-nez p1, :cond_50

    .line 64
    .line 65
    return-void

    .line 66
    :sswitch_41
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result p1

    .line 70
    if-eqz p1, :cond_8e

    .line 71
    .line 72
    goto :goto_50

    .line 73
    :sswitch_48
    const-string v4, "android.intent.action.PACKAGE_REPLACED"

    .line 74
    .line 75
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result p1

    .line 79
    if-eqz p1, :cond_8e

    .line 80
    .line 81
    :cond_50
    :goto_50
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    const-string p1, "android.intent.extra.UID"

    .line 89
    .line 90
    const/4 v1, -0x1

    .line 91
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    if-ne p1, v1, :cond_70

    .line 96
    .line 97
    new-instance p0, Ljava/lang/StringBuilder;

    .line 98
    .line 99
    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    new-instance p2, Ljava/lang/StringBuilder;

    .line 114
    .line 115
    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p2

    .line 125
    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    .line 127
    .line 128
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    iget-object p0, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;->this$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 133
    .line 134
    invoke-static {p0}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->-$$Nest$fgetmLocalService(Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;)Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    const/4 p2, 0x0

    .line 139
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$LocalService;->doUpdateForUser(Landroid/os/UserHandle;Landroid/os/CancellationSignal;)V

    .line 140
    .line 141
    .line 142
    return-void

    .line 143
    :cond_8e
    :goto_8e
    new-instance p0, Ljava/lang/StringBuilder;

    .line 144
    .line 145
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p0

    .line 155
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_9d} :catch_26

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :goto_9e
    const-string p1, "AppsProviderChangedReceiver.onReceive() failed "

    .line 160
    .line 161
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 162
    .line 163
    .line 164
    return-void

    .line 165
    :sswitch_data_a4
    .sparse-switch
        -0x304ed112 -> :sswitch_48
        -0x122164c -> :sswitch_41
        0xa480416 -> :sswitch_32
        0x5c1076e2 -> :sswitch_29
        0x5e33a4ad -> :sswitch_1d
    .end sparse-switch
.end method

.method public final shouldRunIndexerOnPackageChange(Landroid/content/Intent;)Z
    .registers 9

    .line 1
    const-string v0, "android.intent.extra.changed_component_name_list"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "AppSearchAppsIndexerManagerS"

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-nez v0, :cond_11

    .line 11
    .line 12
    const-string p0, "Received ACTION_PACKAGE_CHANGED event with null changed components"

    .line 13
    .line 14
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    return v2

    .line 18
    :cond_11
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    if-nez v3, :cond_1d

    .line 23
    .line 24
    const-string p0, "Received ACTION_PACKAGE_CHANGED event with null data"

    .line 25
    .line 26
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    return v2

    .line 30
    :cond_1d
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    move v1, v2

    .line 39
    :goto_26
    array-length v3, v0

    .line 40
    if-ge v1, v3, :cond_6c

    .line 41
    .line 42
    aget-object v3, v0, v1

    .line 43
    .line 44
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v4

    .line 48
    if-eqz v4, :cond_32

    .line 49
    .line 50
    goto :goto_64

    .line 51
    :cond_32
    new-instance v4, Landroid/content/Intent;

    .line 52
    .line 53
    const-string v5, "android.app.appfunctions.AppFunctionService"

    .line 54
    .line 55
    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v4, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    iget-object v5, p0, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService$AppsProviderChangedReceiver;->this$0:Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;

    .line 63
    .line 64
    invoke-static {v5}, Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;->-$$Nest$fgetmContext(Lcom/android/server/appsearch/appsindexer/AppsIndexerManagerService;)Landroid/content/Context;

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    const/16 v6, 0x200

    .line 73
    .line 74
    invoke-virtual {v5, v4, v6}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    move v5, v2

    .line 79
    :goto_4e
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 80
    .line 81
    .line 82
    move-result v6

    .line 83
    if-ge v5, v6, :cond_69

    .line 84
    .line 85
    invoke-interface {v4, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v6

    .line 89
    check-cast v6, Landroid/content/pm/ResolveInfo;

    .line 90
    .line 91
    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    .line 92
    .line 93
    iget-object v6, v6, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    .line 94
    .line 95
    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v6

    .line 99
    if-eqz v6, :cond_66

    .line 100
    .line 101
    :goto_64
    const/4 p0, 0x1

    .line 102
    return p0

    .line 103
    :cond_66
    add-int/lit8 v5, v5, 0x1

    .line 104
    .line 105
    goto :goto_4e

    .line 106
    :cond_69
    add-int/lit8 v1, v1, 0x1

    .line 107
    .line 108
    goto :goto_26

    .line 109
    :cond_6c
    return v2
.end method
