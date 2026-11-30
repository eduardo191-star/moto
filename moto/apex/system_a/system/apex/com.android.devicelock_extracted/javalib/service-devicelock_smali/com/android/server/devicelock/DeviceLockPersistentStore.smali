.class public final Lcom/android/server/devicelock/DeviceLockPersistentStore;
.super Ljava/lang/Object;
.source "DeviceLockPersistentStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;
    }
.end annotation


# static fields
.field private static final ATTR_IS_DEVICE_FINALIZED:Ljava/lang/String; = "is_device_finalized"

.field private static final DEVICE_LOCK_DIR:Ljava/lang/String; = "device_lock"

.field private static final DEVICE_STATE_FILE:Ljava/lang/String; = "device_state.xml"

.field private static final SYSTEM_DIR:Ljava/lang/String; = "system"

.field private static final TAG:Ljava/lang/String;

.field private static final TAG_DEVICE_STATE:Ljava/lang/String; = "device_state"


# instance fields
.field private final mBgExecutor:Ljava/util/concurrent/Executor;

.field private final mFile:Ljava/io/File;


# direct methods
.method public static synthetic $r8$lambda$IGoeA__TSAoX_KHET133Qz2vNAU(Lcom/android/server/devicelock/DeviceLockPersistentStore;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->lambda$scheduleWrite$0(Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$JWTQs1ON1SKuyUbd1Utu9UyHWzA(Lcom/android/server/devicelock/DeviceLockPersistentStore;Ljava/util/concurrent/Executor;Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->lambda$readFinalizedState$2(Ljava/util/concurrent/Executor;Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 40
    const-class v0, Lcom/android/server/devicelock/DeviceLockPersistentStore;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/util/concurrent/Executor;Ljava/io/File;)V
    .registers 9
    .param p1, "bgExecutor"    # Ljava/util/concurrent/Executor;
    .param p2, "dataDirectory"    # Ljava/io/File;

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-object p1, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mBgExecutor:Ljava/util/concurrent/Executor;

    .line 52
    new-instance v0, Ljava/io/File;

    const-string v1, "system"

    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 53
    .local v0, "systemDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "device_lock"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 54
    .local v1, "deviceLockDir":Ljava/io/File;
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3b

    .line 55
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    .line 56
    .local v2, "madeDirs":Z
    if-nez v2, :cond_3b

    .line 57
    sget-object v3, Lcom/android/server/devicelock/DeviceLockPersistentStore;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to make directory "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 60
    .end local v2    # "madeDirs":Z
    :cond_3b
    new-instance v2, Ljava/io/File;

    const-string v3, "device_state.xml"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mFile:Ljava/io/File;

    .line 61
    return-void
.end method

.method private getStateFromXml(Lorg/xmlpull/v1/XmlPullParser;)Z
    .registers 4
    .param p1, "parser"    # Lorg/xmlpull/v1/XmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 139
    nop

    :goto_1
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_22

    .line 140
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "device_state"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_22

    .line 146
    :cond_15
    nop

    .line 147
    const/4 v0, 0x0

    const-string v1, "is_device_finalized"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 146
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    return v0

    .line 141
    :cond_22
    :goto_22
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2d

    .line 144
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_1

    .line 142
    :cond_2d
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string v1, "Malformed XML. Unable to find start of tag."

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic lambda$readFinalizedState$1(Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;Z)V
    .registers 2
    .param p0, "callback"    # Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;
    .param p1, "isFinalized"    # Z

    .line 81
    invoke-interface {p0, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;->onDeviceStateRead(Z)V

    return-void
.end method

.method private synthetic lambda$readFinalizedState$2(Ljava/util/concurrent/Executor;Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;)V
    .registers 5
    .param p1, "callbackExecutor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;

    .line 80
    invoke-direct {p0}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->readState()Z

    move-result v0

    .line 81
    .local v0, "isFinalized":Z
    new-instance v1, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda0;

    invoke-direct {v1, p2, v0}, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;Z)V

    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 82
    return-void
.end method

.method private synthetic lambda$scheduleWrite$0(Z)V
    .registers 2
    .param p1, "finalized"    # Z

    .line 69
    invoke-direct {p0, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->writeState(Z)V

    return-void
.end method

.method private readState()Z
    .registers 6

    .line 119
    const-string v0, "readState"

    invoke-static {v0}, Lcom/android/devicelockcontroller/util/ThreadAsserts;->assertWorkerThread(Ljava/lang/String;)V

    .line 120
    monitor-enter p0

    .line 121
    :try_start_6
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    .line 122
    monitor-exit p0

    return v1

    .line 124
    :cond_11
    new-instance v0, Landroid/util/AtomicFile;

    iget-object v2, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mFile:Ljava/io/File;

    invoke-direct {v0, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V
    :try_end_18
    .catchall {:try_start_6 .. :try_end_18} :catchall_45

    .line 126
    .local v0, "atomicFile":Landroid/util/AtomicFile;
    :try_start_18
    invoke-virtual {v0}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v2
    :try_end_1c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_18 .. :try_end_1c} :catch_3b
    .catch Ljava/io/IOException; {:try_start_18 .. :try_end_1c} :catch_3b
    .catchall {:try_start_18 .. :try_end_1c} :catchall_45

    .line 127
    .local v2, "inputStream":Ljava/io/FileInputStream;
    :try_start_1c
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 128
    .local v3, "parser":Lorg/xmlpull/v1/XmlPullParser;
    const/4 v4, 0x0

    invoke-interface {v3, v2, v4}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 129
    invoke-direct {p0, v3}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->getStateFromXml(Lorg/xmlpull/v1/XmlPullParser;)Z

    move-result v4
    :try_end_28
    .catchall {:try_start_1c .. :try_end_28} :catchall_2f

    .line 130
    if-eqz v2, :cond_2d

    :try_start_2a
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2d
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2a .. :try_end_2d} :catch_3b
    .catch Ljava/io/IOException; {:try_start_2a .. :try_end_2d} :catch_3b
    .catchall {:try_start_2a .. :try_end_2d} :catchall_45

    :cond_2d
    :try_start_2d
    monitor-exit p0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_45

    .line 129
    return v4

    .line 126
    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    :catchall_2f
    move-exception v3

    if-eqz v2, :cond_3a

    :try_start_32
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_35
    .catchall {:try_start_32 .. :try_end_35} :catchall_36

    goto :goto_3a

    :catchall_36
    move-exception v4

    :try_start_37
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "atomicFile":Landroid/util/AtomicFile;
    .end local p0    # "this":Lcom/android/server/devicelock/DeviceLockPersistentStore;
    :cond_3a
    :goto_3a
    throw v3
    :try_end_3b
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_37 .. :try_end_3b} :catch_3b
    .catch Ljava/io/IOException; {:try_start_37 .. :try_end_3b} :catch_3b
    .catchall {:try_start_37 .. :try_end_3b} :catchall_45

    .line 130
    .end local v2    # "inputStream":Ljava/io/FileInputStream;
    .restart local v0    # "atomicFile":Landroid/util/AtomicFile;
    .restart local p0    # "this":Lcom/android/server/devicelock/DeviceLockPersistentStore;
    :catch_3b
    move-exception v2

    .line 131
    .local v2, "e":Ljava/lang/Exception;
    :try_start_3c
    sget-object v3, Lcom/android/server/devicelock/DeviceLockPersistentStore;->TAG:Ljava/lang/String;

    const-string v4, "Failed to read XML"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 132
    monitor-exit p0

    return v1

    .line 134
    .end local v0    # "atomicFile":Landroid/util/AtomicFile;
    .end local v2    # "e":Ljava/lang/Exception;
    :catchall_45
    move-exception v0

    monitor-exit p0
    :try_end_47
    .catchall {:try_start_3c .. :try_end_47} :catchall_45

    throw v0
.end method

.method private writeState(Z)V
    .registers 7
    .param p1, "finalized"    # Z

    .line 87
    const-string v0, "writeState"

    invoke-static {v0}, Lcom/android/devicelockcontroller/util/ThreadAsserts;->assertWorkerThread(Ljava/lang/String;)V

    .line 88
    monitor-enter p0

    .line 89
    :try_start_6
    new-instance v0, Landroid/util/AtomicFile;

    iget-object v1, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mFile:Ljava/io/File;

    invoke-direct {v0, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_61

    .line 91
    .local v0, "atomicFile":Landroid/util/AtomicFile;
    :try_start_d
    invoke-virtual {v0}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v1
    :try_end_11
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_11} :catch_57
    .catchall {:try_start_d .. :try_end_11} :catchall_61

    .line 93
    .local v1, "fileOutputStream":Ljava/io/FileOutputStream;
    :try_start_11
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v2

    .line 94
    .local v2, "serializer":Lorg/xmlpull/v1/XmlSerializer;
    sget-object v3, Landroid/util/Xml$Encoding;->UTF_16:Landroid/util/Xml$Encoding;

    invoke-virtual {v3}, Landroid/util/Xml$Encoding;->name()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 95
    sget-object v3, Landroid/util/Xml$Encoding;->UTF_16:Landroid/util/Xml$Encoding;

    invoke-virtual {v3}, Landroid/util/Xml$Encoding;->name()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 96
    invoke-direct {p0, v2, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore;->writeToXml(Lorg/xmlpull/v1/XmlSerializer;Z)V

    .line 97
    invoke-interface {v2}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 98
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V

    .line 99
    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_38} :catch_3b
    .catchall {:try_start_11 .. :try_end_38} :catchall_39

    .line 103
    .end local v2    # "serializer":Lorg/xmlpull/v1/XmlSerializer;
    goto :goto_46

    .line 91
    :catchall_39
    move-exception v2

    goto :goto_4c

    .line 100
    :catch_3b
    move-exception v2

    .line 101
    .local v2, "e":Ljava/io/IOException;
    :try_start_3c
    sget-object v3, Lcom/android/server/devicelock/DeviceLockPersistentStore;->TAG:Ljava/lang/String;

    const-string v4, "Failed to write to XML"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 102
    invoke-virtual {v0, v1}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_46
    .catchall {:try_start_3c .. :try_end_46} :catchall_39

    .line 104
    .end local v2    # "e":Ljava/io/IOException;
    :goto_46
    if-eqz v1, :cond_4b

    :try_start_48
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_48 .. :try_end_4b} :catch_57
    .catchall {:try_start_48 .. :try_end_4b} :catchall_61

    .line 106
    .end local v1    # "fileOutputStream":Ljava/io/FileOutputStream;
    :cond_4b
    goto :goto_5f

    .line 91
    .restart local v1    # "fileOutputStream":Ljava/io/FileOutputStream;
    :goto_4c
    if-eqz v1, :cond_56

    :try_start_4e
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_51
    .catchall {:try_start_4e .. :try_end_51} :catchall_52

    goto :goto_56

    :catchall_52
    move-exception v3

    :try_start_53
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "atomicFile":Landroid/util/AtomicFile;
    .end local p0    # "this":Lcom/android/server/devicelock/DeviceLockPersistentStore;
    .end local p1    # "finalized":Z
    :cond_56
    :goto_56
    throw v2
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_53 .. :try_end_57} :catch_57
    .catchall {:try_start_53 .. :try_end_57} :catchall_61

    .line 104
    .end local v1    # "fileOutputStream":Ljava/io/FileOutputStream;
    .restart local v0    # "atomicFile":Landroid/util/AtomicFile;
    .restart local p0    # "this":Lcom/android/server/devicelock/DeviceLockPersistentStore;
    .restart local p1    # "finalized":Z
    :catch_57
    move-exception v1

    .line 105
    .local v1, "e":Ljava/io/IOException;
    :try_start_58
    sget-object v2, Lcom/android/server/devicelock/DeviceLockPersistentStore;->TAG:Ljava/lang/String;

    const-string v3, "Failed to start write"

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 107
    .end local v0    # "atomicFile":Landroid/util/AtomicFile;
    .end local v1    # "e":Ljava/io/IOException;
    :goto_5f
    monitor-exit p0

    .line 108
    return-void

    .line 107
    :catchall_61
    move-exception v0

    monitor-exit p0
    :try_end_63
    .catchall {:try_start_58 .. :try_end_63} :catchall_61

    throw v0
.end method

.method private writeToXml(Lorg/xmlpull/v1/XmlSerializer;Z)V
    .registers 7
    .param p1, "serializer"    # Lorg/xmlpull/v1/XmlSerializer;
    .param p2, "finalized"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 111
    const/4 v0, 0x0

    const-string v1, "device_state"

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 112
    nop

    .line 113
    invoke-static {p2}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v2

    .line 112
    const-string v3, "is_device_finalized"

    invoke-interface {p1, v0, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 114
    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 115
    return-void
.end method


# virtual methods
.method public readFinalizedState(Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;Ljava/util/concurrent/Executor;)V
    .registers 5
    .param p1, "callback"    # Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;
    .param p2, "callbackExecutor"    # Ljava/util/concurrent/Executor;

    .line 79
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mBgExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p2, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/devicelock/DeviceLockPersistentStore;Ljava/util/concurrent/Executor;Lcom/android/server/devicelock/DeviceLockPersistentStore$DeviceStateCallback;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 83
    return-void
.end method

.method public scheduleWrite(Z)V
    .registers 4
    .param p1, "finalized"    # Z

    .line 69
    iget-object v0, p0, Lcom/android/server/devicelock/DeviceLockPersistentStore;->mBgExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/devicelock/DeviceLockPersistentStore$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/devicelock/DeviceLockPersistentStore;Z)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 70
    return-void
.end method
