.class Lcom/android/server/wifi/WifiServiceImpl$TdlsTask;
.super Landroid/os/AsyncTask;
.source "WifiServiceImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiServiceImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;)V
    .registers 2

    .line 5931
    iput-object p1, p0, Lcom/android/server/wifi/WifiServiceImpl$TdlsTask;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiServiceImpl;Lcom/android/server/wifi/WifiServiceImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$TdlsTask;-><init>(Lcom/android/server/wifi/WifiServiceImpl;)V

    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Lcom/android/server/wifi/WifiServiceImpl$TdlsTaskParams;)Ljava/lang/Integer;
    .registers 9

    .line 5936
    const-string v0, "WifiService"

    const/4 v1, 0x0

    aget-object p1, p1, v1

    .line 5937
    iget-object v2, p1, Lcom/android/server/wifi/WifiServiceImpl$TdlsTaskParams;->mRemoteIpAddress:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 5938
    iget-boolean p1, p1, Lcom/android/server/wifi/WifiServiceImpl$TdlsTaskParams;->mEnable:Z

    .line 5943
    :try_start_d
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/FileReader;

    const-string v5, "/proc/net/arp"

    invoke-direct {v4, v5}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_19
    .catch Ljava/io/FileNotFoundException; {:try_start_d .. :try_end_19} :catch_70
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_19} :catch_6a

    .line 5945
    :try_start_19
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 5948
    :cond_1c
    :goto_1c
    invoke-virtual {v3}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3b

    .line 5949
    const-string v5, "[ ]+"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 5950
    array-length v5, v4

    const/4 v6, 0x6

    if-ge v5, v6, :cond_2d

    goto :goto_1c

    .line 5956
    :cond_2d
    aget-object v5, v4, v1

    const/4 v6, 0x3

    .line 5957
    aget-object v4, v4, v6

    .line 5959
    invoke-static {v2, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1c

    goto :goto_3c

    :catchall_39
    move-exception p0

    goto :goto_61

    :cond_3b
    const/4 v4, 0x0

    :goto_3c
    if-nez v4, :cond_58

    .line 5966
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Did not find remoteAddress {"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "} in /proc/net/arp"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5d

    .line 5969
    :cond_58
    iget-object p0, p0, Lcom/android/server/wifi/WifiServiceImpl$TdlsTask;->this$0:Lcom/android/server/wifi/WifiServiceImpl;

    invoke-virtual {p0, v4, p1}, Lcom/android/server/wifi/WifiServiceImpl;->enableTdlsWithMacAddress(Ljava/lang/String;Z)V
    :try_end_5d
    .catchall {:try_start_19 .. :try_end_5d} :catchall_39

    .line 5972
    :goto_5d
    :try_start_5d
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_60
    .catch Ljava/io/FileNotFoundException; {:try_start_5d .. :try_end_60} :catch_70
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_60} :catch_6a

    goto :goto_75

    .line 5943
    :goto_61
    :try_start_61
    invoke-virtual {v3}, Ljava/io/BufferedReader;->close()V
    :try_end_64
    .catchall {:try_start_61 .. :try_end_64} :catchall_65

    goto :goto_69

    :catchall_65
    move-exception p1

    :try_start_66
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_69
    throw p0
    :try_end_6a
    .catch Ljava/io/FileNotFoundException; {:try_start_66 .. :try_end_6a} :catch_70
    .catch Ljava/io/IOException; {:try_start_66 .. :try_end_6a} :catch_6a

    .line 5975
    :catch_6a
    const-string p0, "Could not read /proc/net/arp to lookup mac address"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_75

    .line 5973
    :catch_70
    const-string p0, "Could not open /proc/net/arp to lookup mac address"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 5977
    :goto_75
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 5931
    check-cast p1, [Lcom/android/server/wifi/WifiServiceImpl$TdlsTaskParams;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$TdlsTask;->doInBackground([Lcom/android/server/wifi/WifiServiceImpl$TdlsTaskParams;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method
