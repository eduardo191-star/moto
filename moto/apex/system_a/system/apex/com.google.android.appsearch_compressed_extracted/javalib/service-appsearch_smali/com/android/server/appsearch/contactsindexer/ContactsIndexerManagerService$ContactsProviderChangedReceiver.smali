.class public final Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$ContactsProviderChangedReceiver;
.super Landroid/content/BroadcastReceiver;
.source "go/retraceme 4b35b1d0335779bf3503db8b6d4c463377b1dccaf52b5251bacbe47de43d3dd8"


# instance fields
.field public final synthetic this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;


# direct methods
.method public constructor <init>(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)V
    .registers 2

    .line 1
    iput-object p1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$ContactsProviderChangedReceiver;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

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
    const-string v0, "ContactsIndexerManagerS"

    .line 2
    .line 3
    const-string v1, "Received unknown intent: "

    .line 4
    .line 5
    const-string v2, "uid is missing in the intent: "

    .line 6
    .line 7
    const-string v3, "Received package data cleared event for "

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

    .line 23
    const v5, 0xa480416

    .line 24
    .line 25
    .line 26
    if-eq v4, v5, :cond_2c

    .line 27
    .line 28
    const v5, 0xff13fb5

    .line 29
    .line 30
    .line 31
    if-eq v4, v5, :cond_21

    .line 32
    .line 33
    goto :goto_88

    .line 34
    :cond_21
    const-string v4, "android.intent.action.PACKAGE_DATA_CLEARED"

    .line 35
    .line 36
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-eqz p1, :cond_88

    .line 41
    .line 42
    goto :goto_34

    .line 43
    :catch_2a
    move-exception p0

    .line 44
    goto :goto_98

    .line 45
    :cond_2c
    const-string v4, "android.intent.action.PACKAGE_CHANGED"

    .line 46
    .line 47
    invoke-virtual {p1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    if-eqz p1, :cond_88

    .line 52
    .line 53
    :goto_34
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    sget-boolean v1, Landroid/app/appsearch/util/LogUtil;->DEBUG:Z

    .line 62
    .line 63
    if-eqz v1, :cond_4f

    .line 64
    .line 65
    new-instance v1, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    :cond_4f
    iget-object v1, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$ContactsProviderChangedReceiver;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 81
    .line 82
    invoke-static {v1}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->-$$Nest$fgetmContactsProviderPackageName(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Ljava/lang/String;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    move-result p1

    .line 90
    if-nez p1, :cond_5c

    .line 91
    .line 92
    return-void

    .line 93
    :cond_5c
    const-string p1, "android.intent.extra.UID"

    .line 94
    .line 95
    const/4 v1, -0x1

    .line 96
    invoke-virtual {p2, p1, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 97
    .line 98
    .line 99
    move-result p1

    .line 100
    if-ne p1, v1, :cond_75

    .line 101
    .line 102
    new-instance p0, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    .line 116
    .line 117
    return-void

    .line 118
    :cond_75
    iget-object p0, p0, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$ContactsProviderChangedReceiver;->this$0:Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;

    .line 119
    .line 120
    invoke-static {p0}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;->-$$Nest$fgetmLocalService(Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService;)Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-static {p1}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    new-instance p2, Landroid/os/CancellationSignal;

    .line 129
    .line 130
    invoke-direct {p2}, Landroid/os/CancellationSignal;-><init>()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0, p1, p2}, Lcom/android/server/appsearch/contactsindexer/ContactsIndexerManagerService$LocalService;->doUpdateForUser(Landroid/os/UserHandle;Landroid/os/CancellationSignal;)V

    .line 134
    .line 135
    .line 136
    return-void

    .line 137
    :cond_88
    :goto_88
    new-instance p0, Ljava/lang/StringBuilder;

    .line 138
    .line 139
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_97
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_97} :catch_2a

    .line 150
    .line 151
    .line 152
    return-void

    .line 153
    :goto_98
    const-string p1, "ContactsProviderChangedReceiver.onReceive() failed "

    .line 154
    .line 155
    invoke-static {v0, p1, p0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 156
    .line 157
    .line 158
    return-void
.end method
