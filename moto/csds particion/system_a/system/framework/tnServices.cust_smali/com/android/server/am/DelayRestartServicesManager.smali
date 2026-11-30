.class public Lcom/android/server/am/DelayRestartServicesManager;
.super Ljava/lang/Object;
.source "DelayRestartServicesManager.java"

# interfaces
.implements Lcom/android/server/am/IDelayRestartServicesManager;


# static fields
.field private static final TAG:Ljava/lang/String; = "DelayRestartServicesManager"

.field private static final mPackageListAll:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mAms:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Lcom/android/server/am/ActivityManagerService;)V
    .registers 4
    .param p1, "ams"    # Lcom/android/server/am/ActivityManagerService;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lcom/android/server/am/DelayRestartServicesManager;->mAms:Lcom/android/server/am/ActivityManagerService;

    .line 29
    sget-boolean v0, Lcom/journey/system/JourneyCustomFeature;->DELAY_RESTART_ENABLED:Z

    if-eqz v0, :cond_13

    .line 30
    const-string v0, "DelayRestartServicesManager"

    const-string v1, "delay restart servicesManager enabled!!!"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    invoke-direct {p0}, Lcom/android/server/am/DelayRestartServicesManager;->parserDelayAppList()V

    .line 33
    :cond_13
    return-void
.end method

.method private isCallerPackage(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4
    .param p1, "callerPackageName"    # Ljava/lang/String;
    .param p2, "processName"    # Ljava/lang/String;

    .line 42
    if-eqz p1, :cond_a

    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private isDelayServiceApp(Ljava/lang/String;)Z
    .registers 3
    .param p1, "processName"    # Ljava/lang/String;

    .line 36
    sget-object v0, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    if-eqz v0, :cond_16

    sget-object v0, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    .line 37
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    sget-object v0, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    .line 38
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    .line 36
    :goto_17
    return v0
.end method

.method private parserDelayAppList()V
    .registers 10

    .line 72
    const-string v0, "IOException : "

    const-string v1, "DelayRestartServicesManager"

    const/4 v2, 0x0

    .line 74
    .local v2, "reader":Ljava/io/FileReader;
    :try_start_5
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v3

    invoke-virtual {v3}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v3

    .line 75
    .local v3, "parser":Lorg/xmlpull/v1/XmlPullParser;
    new-instance v4, Ljava/io/File;

    const-string v5, "product/etc/tn_app_delay.xml"

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 76
    .local v4, "file":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_3b

    .line 77
    const-string v5, " file is not exist "

    invoke-static {v1, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1f
    .catch Ljava/io/FileNotFoundException; {:try_start_5 .. :try_end_1f} :catch_132
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_5 .. :try_end_1f} :catch_10d
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_1f} :catch_ea
    .catchall {:try_start_5 .. :try_end_1f} :catchall_e7

    .line 110
    if-eqz v2, :cond_3a

    .line 112
    :try_start_21
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_24} :catch_25

    .line 115
    goto :goto_3a

    .line 113
    :catch_25
    move-exception v5

    .line 114
    .local v5, "e":Ljava/io/IOException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .end local v5    # "e":Ljava/io/IOException;
    :cond_3a
    :goto_3a
    return-void

    .line 80
    :cond_3b
    if-nez v2, :cond_43

    .line 81
    :try_start_3d
    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    move-object v2, v5

    .line 83
    :cond_43
    invoke-interface {v3, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/Reader;)V

    .line 84
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    .line 85
    .local v5, "eventType":I
    :goto_4a
    const/4 v6, 0x1

    if-eq v5, v6, :cond_ad

    .line 86
    const/4 v6, 0x2

    if-ne v5, v6, :cond_90

    .line 87
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v6

    .line 88
    .local v6, "name":Ljava/lang/String;
    const-string v7, "app"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_90

    .line 89
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v7

    move v5, v7

    .line 90
    sget-object v7, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_90

    .line 91
    sget-object v7, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, " add package "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->getText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_90
    .catch Ljava/io/FileNotFoundException; {:try_start_3d .. :try_end_90} :catch_132
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3d .. :try_end_90} :catch_10d
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_90} :catch_ea
    .catchall {:try_start_3d .. :try_end_90} :catchall_e7

    .line 97
    .end local v6    # "name":Ljava/lang/String;
    :cond_90
    :try_start_90
    invoke-interface {v3}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v6
    :try_end_94
    .catch Ljava/io/IOException; {:try_start_90 .. :try_end_94} :catch_96
    .catch Ljava/io/FileNotFoundException; {:try_start_90 .. :try_end_94} :catch_132
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_90 .. :try_end_94} :catch_10d
    .catchall {:try_start_90 .. :try_end_94} :catchall_e7

    move v5, v6

    .line 100
    goto :goto_4a

    .line 98
    :catch_96
    move-exception v6

    .line 99
    .local v6, "e":Ljava/io/IOException;
    :try_start_97
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    nop

    .end local v6    # "e":Ljava/io/IOException;
    goto :goto_4a

    .line 102
    :cond_ad
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " mPackageListAll "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    sget-object v7, Lcom/android/server/am/DelayRestartServicesManager;->mPackageListAll:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c9
    .catch Ljava/io/FileNotFoundException; {:try_start_97 .. :try_end_c9} :catch_132
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_97 .. :try_end_c9} :catch_10d
    .catch Ljava/io/IOException; {:try_start_97 .. :try_end_c9} :catch_ea
    .catchall {:try_start_97 .. :try_end_c9} :catchall_e7

    .line 110
    nop

    .end local v3    # "parser":Lorg/xmlpull/v1/XmlPullParser;
    .end local v4    # "file":Ljava/io/File;
    .end local v5    # "eventType":I
    if-eqz v2, :cond_159

    .line 112
    :try_start_cc
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_cf
    .catch Ljava/io/IOException; {:try_start_cc .. :try_end_cf} :catch_d1

    .line 115
    :goto_cf
    goto/16 :goto_159

    .line 113
    :catch_d1
    move-exception v3

    .line 114
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    :goto_d7
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .end local v3    # "e":Ljava/io/IOException;
    goto :goto_cf

    .line 110
    :catchall_e7
    move-exception v3

    goto/16 :goto_15a

    .line 107
    :catch_ea
    move-exception v3

    .line 108
    .restart local v3    # "e":Ljava/io/IOException;
    :try_start_eb
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_ff
    .catchall {:try_start_eb .. :try_end_ff} :catchall_e7

    .line 110
    nop

    .end local v3    # "e":Ljava/io/IOException;
    if-eqz v2, :cond_159

    .line 112
    :try_start_102
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_105
    .catch Ljava/io/IOException; {:try_start_102 .. :try_end_105} :catch_106

    goto :goto_cf

    .line 113
    :catch_106
    move-exception v3

    .line 114
    .restart local v3    # "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_d7

    .line 105
    .end local v3    # "e":Ljava/io/IOException;
    :catch_10d
    move-exception v3

    .line 106
    .local v3, "e":Lorg/xmlpull/v1/XmlPullParserException;
    :try_start_10e
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "XmlPullParserException : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_124
    .catchall {:try_start_10e .. :try_end_124} :catchall_e7

    .line 110
    nop

    .end local v3    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    if-eqz v2, :cond_159

    .line 112
    :try_start_127
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_12a
    .catch Ljava/io/IOException; {:try_start_127 .. :try_end_12a} :catch_12b

    goto :goto_cf

    .line 113
    :catch_12b
    move-exception v3

    .line 114
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_d7

    .line 103
    .end local v3    # "e":Ljava/io/IOException;
    :catch_132
    move-exception v3

    .line 104
    .local v3, "e":Ljava/io/FileNotFoundException;
    :try_start_133
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "FileNotFoundException : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_149
    .catchall {:try_start_133 .. :try_end_149} :catchall_e7

    .line 110
    nop

    .end local v3    # "e":Ljava/io/FileNotFoundException;
    if-eqz v2, :cond_159

    .line 112
    :try_start_14c
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_14f
    .catch Ljava/io/IOException; {:try_start_14c .. :try_end_14f} :catch_151

    goto/16 :goto_cf

    .line 113
    :catch_151
    move-exception v3

    .line 114
    .local v3, "e":Ljava/io/IOException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_d7

    .line 118
    .end local v3    # "e":Ljava/io/IOException;
    :cond_159
    :goto_159
    return-void

    .line 110
    :goto_15a
    if-eqz v2, :cond_175

    .line 112
    :try_start_15c
    invoke-virtual {v2}, Ljava/io/FileReader;->close()V
    :try_end_15f
    .catch Ljava/io/IOException; {:try_start_15c .. :try_end_15f} :catch_160

    .line 115
    goto :goto_175

    .line 113
    :catch_160
    move-exception v4

    .line 114
    .local v4, "e":Ljava/io/IOException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    .end local v4    # "e":Ljava/io/IOException;
    :cond_175
    :goto_175
    throw v3
.end method


# virtual methods
.method public getDelayRestartServices(Lcom/android/server/am/ServiceRecord;)Z
    .registers 9
    .param p1, "sr"    # Lcom/android/server/am/ServiceRecord;

    .line 48
    sget-boolean v0, Lcom/journey/system/JourneyCustomFeature;->DELAY_RESTART_ENABLED:Z

    const/4 v1, 0x0

    const-string v2, "DelayRestartServicesManager"

    if-nez v0, :cond_d

    .line 49
    const-string v0, "delay restart servicesManager disabled!!!"

    invoke-static {v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    return v1

    .line 52
    :cond_d
    const/4 v0, 0x0

    .line 53
    .local v0, "topApp":Lcom/android/server/am/ProcessRecord;
    iget-object v3, p0, Lcom/android/server/am/DelayRestartServicesManager;->mAms:Lcom/android/server/am/ActivityManagerService;

    if-eqz v3, :cond_18

    .line 54
    iget-object v3, p0, Lcom/android/server/am/DelayRestartServicesManager;->mAms:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v3}, Lcom/android/server/am/ActivityManagerService;->getTopApp()Lcom/android/server/am/ProcessRecord;

    move-result-object v0

    .line 56
    :cond_18
    if-eqz v0, :cond_ba

    if-eqz p1, :cond_ba

    .line 57
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "!sr.processName.contains(topApp.processName)): "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/android/server/am/ServiceRecord;->processName:Ljava/lang/String;

    iget-object v5, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const/4 v5, 0x1

    xor-int/2addr v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",  isDelayServiceApp(topApp.processName) = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 58
    invoke-direct {p0, v4}, Lcom/android/server/am/DelayRestartServicesManager;->isDelayServiceApp(Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",  sr.bindings.size() = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/android/server/am/ServiceRecord;->bindings:Landroid/util/ArrayMap;

    .line 59
    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",,sr.processName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/android/server/am/ServiceRecord;->processName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",topApp.processName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",,sr.calleringPackage="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/android/server/am/ServiceRecord;->calleringPackage:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ",  isCallerPackage(sr.calleringPackage,topApp.processName) = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p1, Lcom/android/server/am/ServiceRecord;->calleringPackage:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 63
    invoke-direct {p0, v4, v6}, Lcom/android/server/am/DelayRestartServicesManager;->isCallerPackage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 57
    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    iget-object v2, p1, Lcom/android/server/am/ServiceRecord;->processName:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b8

    iget-object v2, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcom/android/server/am/DelayRestartServicesManager;->isDelayServiceApp(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b8

    iget-object v2, p1, Lcom/android/server/am/ServiceRecord;->bindings:Landroid/util/ArrayMap;

    .line 65
    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-nez v2, :cond_b8

    iget-object v2, p1, Lcom/android/server/am/ServiceRecord;->calleringPackage:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    invoke-direct {p0, v2, v3}, Lcom/android/server/am/DelayRestartServicesManager;->isCallerPackage(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b8

    move v1, v5

    goto :goto_b9

    :cond_b8
    nop

    .line 64
    :goto_b9
    return v1

    .line 67
    :cond_ba
    const-string v3, "An exception occurred when obtaining topApp "

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    return v1
.end method
