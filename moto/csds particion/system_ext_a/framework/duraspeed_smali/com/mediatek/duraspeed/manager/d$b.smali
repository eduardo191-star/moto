.class Lcom/mediatek/duraspeed/manager/d$b;
.super Ljava/lang/Thread;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/manager/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "b"
.end annotation


# static fields
.field public static final b:Ljava/lang/String; = "duraspeed_memory"


# instance fields
.field final synthetic a:Lcom/mediatek/duraspeed/manager/d;


# direct methods
.method private constructor <init>(Lcom/mediatek/duraspeed/manager/d;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 2
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/d$b;->a:Lcom/mediatek/duraspeed/manager/d;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/mediatek/duraspeed/manager/d;Lcom/mediatek/duraspeed/manager/e;)V
    .registers 3

    .line 1
    invoke-direct {p0, p1}, Lcom/mediatek/duraspeed/manager/d$b;-><init>(Lcom/mediatek/duraspeed/manager/d;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 1
    const-string v0, "listenConnection finally shutdown!!"

    .line 2
    .line 3
    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x0

    .line 8
    :try_start_7
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    const-string v4, "Crate local socket: duraspeed_memory"

    .line 13
    .line 14
    invoke-static {v3, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    new-instance v3, Landroid/net/LocalServerSocket;

    .line 18
    .line 19
    const-string v4, "duraspeed_memory"

    .line 20
    .line 21
    invoke-direct {v3, v4}, Landroid/net/LocalServerSocket;-><init>(Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_17} :catch_5b
    .catchall {:try_start_7 .. :try_end_17} :catchall_59

    .line 22
    .line 23
    .line 24
    :goto_17
    :try_start_17
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    const-string v4, "Waiting Client connected..."

    .line 29
    .line 30
    invoke-static {v2, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    invoke-virtual {v3}, Landroid/net/LocalServerSocket;->accept()Landroid/net/LocalSocket;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    const/16 v4, 0x100

    .line 38
    .line 39
    invoke-virtual {v2, v4}, Landroid/net/LocalSocket;->setReceiveBufferSize(I)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2, v4}, Landroid/net/LocalSocket;->setSendBufferSize(I)V

    .line 43
    .line 44
    .line 45
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v4

    .line 49
    new-instance v5, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 52
    .line 53
    .line 54
    const-string v6, "There is a client is accepted: "

    .line 55
    .line 56
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v2}, Landroid/net/LocalSocket;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v5

    .line 70
    invoke-static {v4, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 71
    .line 72
    .line 73
    new-instance v4, Lcom/mediatek/duraspeed/manager/d$a;

    .line 74
    .line 75
    iget-object v5, p0, Lcom/mediatek/duraspeed/manager/d$b;->a:Lcom/mediatek/duraspeed/manager/d;

    .line 76
    .line 77
    invoke-direct {v4, v5, v2}, Lcom/mediatek/duraspeed/manager/d$a;-><init>(Lcom/mediatek/duraspeed/manager/d;Landroid/net/LocalSocket;)V

    .line 78
    .line 79
    .line 80
    invoke-interface {v1, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_52} :catch_56
    .catchall {:try_start_17 .. :try_end_52} :catchall_53

    .line 81
    .line 82
    .line 83
    goto :goto_17

    .line 84
    :catchall_53
    move-exception p0

    .line 85
    move-object v2, v3

    .line 86
    goto :goto_88

    .line 87
    :catch_56
    move-exception p0

    .line 88
    move-object v2, v3

    .line 89
    goto :goto_5c

    .line 90
    :catchall_59
    move-exception p0

    .line 91
    goto :goto_88

    .line 92
    :catch_5b
    move-exception p0

    .line 93
    :goto_5c
    :try_start_5c
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v3

    .line 97
    const-string v4, "listenConnection catch Exception"

    .line 98
    .line 99
    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    .line 101
    .line 102
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_68
    .catchall {:try_start_5c .. :try_end_68} :catchall_59

    .line 103
    .line 104
    .line 105
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    if-eqz v1, :cond_74

    .line 113
    .line 114
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 115
    .line 116
    .line 117
    :cond_74
    if-eqz v2, :cond_7e

    .line 118
    .line 119
    :try_start_76
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->close()V
    :try_end_79
    .catch Ljava/io/IOException; {:try_start_76 .. :try_end_79} :catch_7a

    .line 120
    .line 121
    .line 122
    goto :goto_7e

    .line 123
    :catch_7a
    move-exception p0

    .line 124
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 125
    .line 126
    .line 127
    :cond_7e
    :goto_7e
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    const-string v0, "listenConnection() - end"

    .line 132
    .line 133
    invoke-static {p0, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    return-void

    .line 137
    :goto_88
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v3

    .line 141
    invoke-static {v3, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    if-eqz v1, :cond_94

    .line 145
    .line 146
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 147
    .line 148
    .line 149
    :cond_94
    if-eqz v2, :cond_9e

    .line 150
    .line 151
    :try_start_96
    invoke-virtual {v2}, Landroid/net/LocalServerSocket;->close()V
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_99} :catch_9a

    .line 152
    .line 153
    .line 154
    goto :goto_9e

    .line 155
    :catch_9a
    move-exception v0

    .line 156
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 157
    .line 158
    .line 159
    :cond_9e
    :goto_9e
    throw p0
.end method
