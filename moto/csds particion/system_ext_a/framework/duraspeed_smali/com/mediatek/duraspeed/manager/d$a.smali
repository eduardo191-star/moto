.class public Lcom/mediatek/duraspeed/manager/d$a;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/duraspeed/manager/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field private a:Landroid/net/LocalSocket;

.field private b:Z

.field private c:Ljava/io/InputStreamReader;

.field private d:Ljava/io/DataOutputStream;

.field final synthetic e:Lcom/mediatek/duraspeed/manager/d;


# direct methods
.method public constructor <init>(Lcom/mediatek/duraspeed/manager/d;Landroid/net/LocalSocket;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 1
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/d$a;->e:Lcom/mediatek/duraspeed/manager/d;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 p1, 0x1

    .line 7
    iput-boolean p1, p0, Lcom/mediatek/duraspeed/manager/d$a;->b:Z

    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/d$a;->c:Ljava/io/InputStreamReader;

    .line 11
    .line 12
    iput-object p1, p0, Lcom/mediatek/duraspeed/manager/d$a;->d:Ljava/io/DataOutputStream;

    .line 13
    .line 14
    iput-object p2, p0, Lcom/mediatek/duraspeed/manager/d$a;->a:Landroid/net/LocalSocket;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    .line 1
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "DuraSpeed memory trigger process terminate."

    .line 6
    .line 7
    invoke-static {v0, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput-boolean v0, p0, Lcom/mediatek/duraspeed/manager/d$a;->b:Z

    .line 12
    .line 13
    return-void
.end method

.method public run()V
    .registers 7

    .line 1
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 8
    .line 9
    .line 10
    const-string v2, "DuraSpeed new connection: "

    .line 11
    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/d$a;->a:Landroid/net/LocalSocket;

    .line 16
    .line 17
    invoke-virtual {v2}, Landroid/net/LocalSocket;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    :try_start_1e
    new-instance v0, Ljava/io/InputStreamReader;

    .line 32
    .line 33
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/d$a;->a:Landroid/net/LocalSocket;

    .line 34
    .line 35
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-direct {v0, v1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 40
    .line 41
    .line 42
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/d$a;->c:Ljava/io/InputStreamReader;

    .line 43
    .line 44
    new-instance v0, Ljava/io/DataOutputStream;

    .line 45
    .line 46
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/d$a;->a:Landroid/net/LocalSocket;

    .line 47
    .line 48
    invoke-virtual {v1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 53
    .line 54
    .line 55
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/d$a;->d:Ljava/io/DataOutputStream;
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_38} :catch_b9

    .line 56
    .line 57
    :try_start_38
    new-instance v0, Ljava/io/BufferedReader;

    .line 58
    .line 59
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/d$a;->c:Ljava/io/InputStreamReader;

    .line 60
    .line 61
    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 62
    .line 63
    .line 64
    :cond_3f
    :goto_3f
    iget-boolean v1, p0, Lcom/mediatek/duraspeed/manager/d$a;->b:Z

    .line 65
    .line 66
    if-eqz v1, :cond_af

    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    const-string v2, ":"

    .line 73
    .line 74
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    const/4 v2, 0x0

    .line 79
    aget-object v2, v1, v2

    .line 80
    .line 81
    if-eqz v2, :cond_96

    .line 82
    .line 83
    const/4 v3, 0x1

    .line 84
    aget-object v4, v1, v3

    .line 85
    .line 86
    if-nez v4, :cond_58

    .line 87
    .line 88
    goto :goto_96

    .line 89
    :cond_58
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    aget-object v3, v1, v3

    .line 98
    .line 99
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    const/4 v4, 0x2

    .line 108
    aget-object v4, v1, v4

    .line 109
    .line 110
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v4

    .line 114
    const/4 v5, 0x3

    .line 115
    aget-object v1, v1, v5

    .line 116
    .line 117
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 122
    .line 123
    .line 124
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 125
    .line 126
    .line 127
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/d$a;->e:Lcom/mediatek/duraspeed/manager/d;

    .line 128
    .line 129
    invoke-static {v1}, Lcom/mediatek/duraspeed/manager/d;->a(Lcom/mediatek/duraspeed/manager/d;)Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    invoke-virtual {v1}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->isDuraSpeedEnabled()Z

    .line 134
    .line 135
    .line 136
    move-result v1

    .line 137
    if-eqz v1, :cond_3f

    .line 138
    .line 139
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/d$a;->e:Lcom/mediatek/duraspeed/manager/d;

    .line 140
    .line 141
    invoke-static {v1}, Lcom/mediatek/duraspeed/manager/d;->a(Lcom/mediatek/duraspeed/manager/d;)Lcom/mediatek/duraspeed/manager/DuraSpeedService;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    invoke-virtual {v1, v2, v3}, Lcom/mediatek/duraspeed/manager/DuraSpeedService;->handleMemoryKillSupress(II)V

    .line 146
    .line 147
    .line 148
    goto :goto_3f

    .line 149
    :catch_94
    move-exception v0

    .line 150
    goto :goto_a0

    .line 151
    :cond_96
    :goto_96
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v1

    .line 155
    const-string v2, "Received lmkdData error"

    .line 156
    .line 157
    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9f
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_9f} :catch_94

    .line 158
    .line 159
    .line 160
    goto :goto_3f

    .line 161
    :goto_a0
    :try_start_a0
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    const-string v2, "duraSpeed: memory Exception."

    .line 166
    .line 167
    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 171
    .line 172
    .line 173
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/d$a;->a()V

    .line 174
    .line 175
    .line 176
    :cond_af
    invoke-static {}, Lcom/mediatek/duraspeed/manager/d;->b()Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    const-string v0, "duraSpeed: New connection running ending "

    .line 181
    .line 182
    invoke-static {p0, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b8
    .catch Ljava/io/IOException; {:try_start_a0 .. :try_end_b8} :catch_b9

    .line 183
    .line 184
    .line 185
    goto :goto_bd

    .line 186
    :catch_b9
    move-exception p0

    .line 187
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 188
    .line 189
    .line 190
    :goto_bd
    return-void
.end method
