.class public Lcom/mediatek/duraspeed/manager/g;
.super Ljava/lang/Object;
.source "go/retraceme 4e726f16c5803c9e36a8ead8b6a2dd3b334fa4e2bf4c4345105b705df058f9c2"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/duraspeed/manager/g$b;
    }
.end annotation


# static fields
.field private static final f:Ljava/lang/String; = "/data/duraspeed/launchcount/"

.field private static final g:Ljava/lang/String; = "utf-8"

.field private static final h:Ljava/lang/String; = "http://xmlpull.org/v1/doc/features.html#indent-output"

.field private static final i:Ljava/lang/String; = "launchcount"

.field private static final j:Ljava/lang/String; = "package"

.field private static final k:Ljava/lang/String; = "version"

.field private static final l:Ljava/lang/String; = "package"

.field private static final m:Ljava/lang/String; = "launchcount"

.field private static final n:I = 0x1

.field private static final o:Ljava/lang/String; = ".bak"

.field private static final p:J = 0x7d0L

.field public static final q:J = 0x5265c00L

.field private static final r:I = 0x2

.field private static s:J

.field private static t:J

.field private static u:Lcom/mediatek/duraspeed/manager/g;


# instance fields
.field private a:Lcom/mediatek/duraspeed/manager/g$b;

.field private b:Ljava/io/File;

.field private c:Landroid/util/LongSparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Landroid/util/AtomicFile;",
            ">;"
        }
    .end annotation
.end field

.field private d:Ljava/io/File;

.field private e:Ljava/text/SimpleDateFormat;


# direct methods
.method private constructor <init>()V
    .registers 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/text/SimpleDateFormat;

    .line 5
    .line 6
    const-string v1, "yyyy-MM-dd HH:mm:ss:SSS"

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->e:Ljava/text/SimpleDateFormat;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 14
    .line 15
    .line 16
    move-result-wide v0

    .line 17
    sput-wide v0, Lcom/mediatek/duraspeed/manager/g;->s:J

    .line 18
    .line 19
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 20
    .line 21
    .line 22
    move-result-wide v0

    .line 23
    sput-wide v0, Lcom/mediatek/duraspeed/manager/g;->t:J

    .line 24
    .line 25
    new-instance v0, Landroid/util/LongSparseArray;

    .line 26
    .line 27
    invoke-direct {v0}, Landroid/util/LongSparseArray;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 31
    .line 32
    new-instance v0, Ljava/io/File;

    .line 33
    .line 34
    const-string v1, "/data/duraspeed/launchcount/"

    .line 35
    .line 36
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->b:Ljava/io/File;

    .line 40
    .line 41
    return-void
.end method

.method public static b()Lcom/mediatek/duraspeed/manager/g;
    .registers 1

    .line 1
    sget-object v0, Lcom/mediatek/duraspeed/manager/g;->u:Lcom/mediatek/duraspeed/manager/g;

    .line 2
    .line 3
    if-nez v0, :cond_b

    .line 4
    .line 5
    new-instance v0, Lcom/mediatek/duraspeed/manager/g;

    .line 6
    .line 7
    invoke-direct {v0}, Lcom/mediatek/duraspeed/manager/g;-><init>()V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lcom/mediatek/duraspeed/manager/g;->u:Lcom/mediatek/duraspeed/manager/g;

    .line 11
    .line 12
    :cond_b
    sget-object v0, Lcom/mediatek/duraspeed/manager/g;->u:Lcom/mediatek/duraspeed/manager/g;

    .line 13
    .line 14
    return-object v0
.end method

.method private g()V
    .registers 9

    .line 1
    new-instance v0, Lcom/mediatek/duraspeed/manager/g$a;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lcom/mediatek/duraspeed/manager/g$a;-><init>(Lcom/mediatek/duraspeed/manager/g;)V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 7
    .line 8
    monitor-enter v1

    .line 9
    :try_start_8
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 10
    .line 11
    if-nez v2, :cond_16

    .line 12
    .line 13
    new-instance v2, Landroid/util/LongSparseArray;

    .line 14
    .line 15
    invoke-direct {v2}, Landroid/util/LongSparseArray;-><init>()V

    .line 16
    .line 17
    .line 18
    iput-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 19
    .line 20
    goto :goto_19

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    goto :goto_3a

    .line 23
    :cond_16
    invoke-virtual {v2}, Landroid/util/LongSparseArray;->clear()V

    .line 24
    .line 25
    .line 26
    :goto_19
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->b:Ljava/io/File;

    .line 27
    .line 28
    invoke-virtual {v2, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    if-eqz v0, :cond_38

    .line 33
    .line 34
    array-length v2, v0

    .line 35
    const/4 v3, 0x0

    .line 36
    :goto_23
    if-ge v3, v2, :cond_38

    .line 37
    .line 38
    aget-object v4, v0, v3

    .line 39
    .line 40
    new-instance v5, Landroid/util/AtomicFile;

    .line 41
    .line 42
    invoke-direct {v5, v4}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 43
    .line 44
    .line 45
    iget-object v4, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 46
    .line 47
    invoke-static {v5}, Lcom/mediatek/duraspeed/utils/c;->d(Landroid/util/AtomicFile;)J

    .line 48
    .line 49
    .line 50
    move-result-wide v6

    .line 51
    invoke-virtual {v4, v6, v7, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    add-int/lit8 v3, v3, 0x1

    .line 55
    .line 56
    goto :goto_23

    .line 57
    :cond_38
    monitor-exit v1

    .line 58
    return-void

    .line 59
    :goto_3a
    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_8 .. :try_end_3b} :catchall_14

    .line 60
    throw p0
.end method

.method private i(Landroid/util/AtomicFile;Lcom/mediatek/duraspeed/manager/g$b;)V
    .registers 10

    .line 1
    const-string v0, "package"

    .line 2
    .line 3
    const-string v1, "launchcount"

    .line 4
    .line 5
    :try_start_4
    invoke-virtual {p1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    invoke-static {p1}, Lcom/mediatek/duraspeed/utils/c;->d(Landroid/util/AtomicFile;)J

    .line 10
    .line 11
    .line 12
    move-result-wide v3

    .line 13
    iput-wide v3, p2, Lcom/mediatek/duraspeed/manager/g$b;->b:J

    .line 14
    .line 15
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/manager/g$b;->c()Landroid/util/ArrayMap;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    const-string v3, "utf-8"

    .line 24
    .line 25
    invoke-interface {p1, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-static {p1, v1}, Lcom/android/internal/util/XmlUtils;->beginDocument(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const-string v3, "version"

    .line 32
    .line 33
    const/4 v4, 0x0

    .line 34
    invoke-interface {p1, v4, v3}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v3

    .line 38
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    const/4 v4, 0x1

    .line 43
    if-ne v3, v4, :cond_66

    .line 44
    .line 45
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    :cond_30
    :goto_30
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 50
    .line 51
    .line 52
    move-result v5

    .line 53
    if-eq v5, v4, :cond_66

    .line 54
    .line 55
    const/4 v6, 0x3

    .line 56
    if-ne v5, v6, :cond_48

    .line 57
    .line 58
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    if-le v6, v3, :cond_66

    .line 63
    .line 64
    goto :goto_48

    .line 65
    :catch_40
    move-exception p1

    .line 66
    goto :goto_6a

    .line 67
    :catch_42
    move-exception p1

    .line 68
    goto :goto_72

    .line 69
    :catch_44
    move-exception p1

    .line 70
    goto :goto_7a

    .line 71
    :catch_46
    move-exception p1

    .line 72
    goto :goto_82

    .line 73
    :cond_48
    :goto_48
    const/4 v6, 0x2

    .line 74
    if-eq v5, v6, :cond_4c

    .line 75
    .line 76
    goto :goto_30

    .line 77
    :cond_4c
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v5

    .line 81
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v5

    .line 85
    if-eqz v5, :cond_30

    .line 86
    .line 87
    invoke-static {p1, v0}, Lcom/android/internal/util/XmlUtils;->readStringAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    invoke-static {p1, v1}, Lcom/android/internal/util/XmlUtils;->readIntAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    move-result v6

    .line 95
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    invoke-virtual {p2, v5, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    goto :goto_30

    .line 103
    :cond_66
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_69
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_69} :catch_46
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_69} :catch_44
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_69} :catch_42
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_69} :catch_40

    .line 104
    .line 105
    .line 106
    goto :goto_89

    .line 107
    :goto_6a
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    goto :goto_89

    .line 115
    :goto_72
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    goto :goto_89

    .line 123
    :goto_7a
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    goto :goto_89

    .line 131
    :goto_82
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    invoke-static {p0, p1}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    :goto_89
    return-void
.end method

.method private o(Landroid/util/AtomicFile;Lcom/mediatek/duraspeed/manager/g$b;)V
    .registers 10

    .line 1
    const-string v0, "utf-8"

    .line 2
    .line 3
    const-string v1, "package"

    .line 4
    .line 5
    const-string v2, "launchcount"

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    :try_start_7
    invoke-virtual {p1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    .line 9
    .line 10
    .line 11
    move-result-object v4
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_b} :catch_70
    .catchall {:try_start_7 .. :try_end_b} :catchall_6e

    .line 12
    :try_start_b
    new-instance v5, Lcom/android/internal/util/FastXmlSerializer;

    .line 13
    .line 14
    invoke-direct {v5}, Lcom/android/internal/util/FastXmlSerializer;-><init>()V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v5, v4, v0}, Lcom/android/internal/util/FastXmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 21
    .line 22
    invoke-virtual {v5, v0, v6}, Lcom/android/internal/util/FastXmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 23
    .line 24
    .line 25
    const-string v0, "http://xmlpull.org/v1/doc/features.html#indent-output"

    .line 26
    .line 27
    const/4 v6, 0x1

    .line 28
    invoke-virtual {v5, v0, v6}, Lcom/android/internal/util/FastXmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v5, v3, v2}, Lcom/android/internal/util/FastXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 32
    .line 33
    .line 34
    const-string v0, "version"

    .line 35
    .line 36
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object v6

    .line 40
    invoke-virtual {v5, v3, v0, v6}, Lcom/android/internal/util/FastXmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p2}, Lcom/mediatek/duraspeed/manager/g$b;->c()Landroid/util/ArrayMap;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    if-eqz p2, :cond_61

    .line 48
    .line 49
    invoke-virtual {p2}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    :goto_38
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 58
    .line 59
    .line 60
    move-result v6

    .line 61
    if-eqz v6, :cond_61

    .line 62
    .line 63
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    check-cast v6, Ljava/lang/String;

    .line 68
    .line 69
    invoke-virtual {v5, v3, v1}, Lcom/android/internal/util/FastXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 70
    .line 71
    .line 72
    invoke-static {v5, v1, v6}, Lcom/android/internal/util/XmlUtils;->writeStringAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p2, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    check-cast v6, Ljava/lang/Integer;

    .line 80
    .line 81
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 82
    .line 83
    .line 84
    move-result v6

    .line 85
    invoke-static {v5, v2, v6}, Lcom/android/internal/util/XmlUtils;->writeIntAttribute(Lorg/xmlpull/v1/XmlSerializer;Ljava/lang/String;I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v5, v3, v1}, Lcom/android/internal/util/FastXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 89
    .line 90
    .line 91
    goto :goto_38

    .line 92
    :catchall_5b
    move-exception p0

    .line 93
    move-object v3, v4

    .line 94
    goto :goto_7a

    .line 95
    :catch_5e
    move-exception p2

    .line 96
    move-object v3, v4

    .line 97
    goto :goto_71

    .line 98
    :cond_61
    invoke-virtual {v5, v3, v2}, Lcom/android/internal/util/FastXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v5}, Lcom/android/internal/util/FastXmlSerializer;->endDocument()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {p1, v4}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_6a} :catch_5e
    .catchall {:try_start_b .. :try_end_6a} :catchall_5b

    .line 105
    .line 106
    .line 107
    :goto_6a
    invoke-virtual {p1, v3}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 108
    .line 109
    .line 110
    goto :goto_79

    .line 111
    :catchall_6e
    move-exception p0

    .line 112
    goto :goto_7a

    .line 113
    :catch_70
    move-exception p2

    .line 114
    :goto_71
    :try_start_71
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    invoke-static {p0, p2}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_78
    .catchall {:try_start_71 .. :try_end_78} :catchall_6e

    .line 119
    .line 120
    .line 121
    goto :goto_6a

    .line 122
    :goto_79
    return-void

    .line 123
    :goto_7a
    invoke-virtual {p1, v3}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 124
    .line 125
    .line 126
    throw p0
.end method


# virtual methods
.method public a(Ljava/io/PrintWriter;)V
    .registers 6

    .line 1
    const-string v0, "Today launch count: "

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 7
    .line 8
    if-eqz p0, :cond_53

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/g$b;->c()Landroid/util/ArrayMap;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-virtual {p0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    if-eqz v1, :cond_53

    .line 27
    .line 28
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    check-cast v1, Ljava/lang/String;

    .line 33
    .line 34
    new-instance v2, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 37
    .line 38
    .line 39
    const-string v3, " Package name: "

    .line 40
    .line 41
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string v3, ","

    .line 48
    .line 49
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    new-instance v2, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 62
    .line 63
    .line 64
    const-string v3, " launch count: "

    .line 65
    .line 66
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    goto :goto_15

    .line 84
    :cond_53
    return-void
.end method

.method public c()V
    .registers 6

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->b:Ljava/io/File;

    .line 6
    .line 7
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 8
    .line 9
    .line 10
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    new-instance v3, Ljava/io/File;

    .line 15
    .line 16
    const-string v4, "system/app_switch_log.txt"

    .line 17
    .line 18
    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    iput-object v3, p0, Lcom/mediatek/duraspeed/manager/g;->d:Ljava/io/File;

    .line 22
    .line 23
    :try_start_16
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    if-eqz v2, :cond_24

    .line 28
    .line 29
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->d:Ljava/io/File;

    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 32
    .line 33
    .line 34
    goto :goto_24

    .line 35
    :catch_22
    move-exception v2

    .line 36
    goto :goto_2a

    .line 37
    :cond_24
    :goto_24
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->d:Ljava/io/File;

    .line 38
    .line 39
    invoke-virtual {v2}, Ljava/io/File;->createNewFile()Z
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_29} :catch_22

    .line 40
    .line 41
    .line 42
    goto :goto_34

    .line 43
    :goto_2a
    invoke-virtual {v2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    invoke-static {p0, v3}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v2}, Ljava/io/IOException;->printStackTrace()V

    .line 51
    .line 52
    .line 53
    :goto_34
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->b:Ljava/io/File;

    .line 54
    .line 55
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    if-nez v2, :cond_41

    .line 60
    .line 61
    const-string v2, "init, failed to create directory!"

    .line 62
    .line 63
    invoke-static {p0, v2}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    :cond_41
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/g;->g()V

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/g;->f()V

    .line 70
    .line 71
    .line 72
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 73
    .line 74
    monitor-enter v2

    .line 75
    :try_start_4a
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 76
    .line 77
    invoke-virtual {v3, v0, v1}, Landroid/util/LongSparseArray;->firstIndexOnOrAfter(J)I

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    if-gez v0, :cond_56

    .line 82
    .line 83
    monitor-exit v2

    .line 84
    return-void

    .line 85
    :catchall_54
    move-exception p0

    .line 86
    goto :goto_79

    .line 87
    :cond_56
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 88
    .line 89
    invoke-virtual {v1}, Landroid/util/LongSparseArray;->size()I

    .line 90
    .line 91
    .line 92
    move-result v1

    .line 93
    move v3, v0

    .line 94
    :goto_5d
    if-ge v3, v1, :cond_6d

    .line 95
    .line 96
    iget-object v4, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 97
    .line 98
    invoke-virtual {v4, v3}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v4

    .line 102
    check-cast v4, Landroid/util/AtomicFile;

    .line 103
    .line 104
    invoke-virtual {v4}, Landroid/util/AtomicFile;->delete()V

    .line 105
    .line 106
    .line 107
    add-int/lit8 v3, v3, 0x1

    .line 108
    .line 109
    goto :goto_5d

    .line 110
    :cond_6d
    :goto_6d
    if-ge v0, v1, :cond_77

    .line 111
    .line 112
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 113
    .line 114
    invoke-virtual {v3, v0}, Landroid/util/LongSparseArray;->removeAt(I)V

    .line 115
    .line 116
    .line 117
    add-int/lit8 v0, v0, 0x1

    .line 118
    .line 119
    goto :goto_6d

    .line 120
    :cond_77
    monitor-exit v2

    .line 121
    return-void

    .line 122
    :goto_79
    monitor-exit v2
    :try_end_7a
    .catchall {:try_start_4a .. :try_end_7a} :catchall_54

    .line 123
    throw p0
.end method

.method public d()V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 2
    .line 3
    if-eqz v0, :cond_17

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_5
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 7
    .line 8
    invoke-static {v1}, Lcom/mediatek/duraspeed/manager/g$b;->a(Lcom/mediatek/duraspeed/manager/g$b;)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 14
    .line 15
    .line 16
    move-result-wide v1

    .line 17
    iput-wide v1, p0, Lcom/mediatek/duraspeed/manager/g$b;->b:J

    .line 18
    .line 19
    monitor-exit v0

    .line 20
    goto :goto_1e

    .line 21
    :catchall_14
    move-exception p0

    .line 22
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_5 .. :try_end_16} :catchall_14

    .line 23
    throw p0

    .line 24
    :cond_17
    new-instance v0, Lcom/mediatek/duraspeed/manager/g$b;

    .line 25
    .line 26
    invoke-direct {v0, p0}, Lcom/mediatek/duraspeed/manager/g$b;-><init>(Lcom/mediatek/duraspeed/manager/g;)V

    .line 27
    .line 28
    .line 29
    iput-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 30
    .line 31
    :goto_1e
    return-void
.end method

.method public e()Landroid/util/ArrayMap;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lcom/mediatek/duraspeed/manager/a;",
            ">;"
        }
    .end annotation

    .line 1
    new-instance v0, Landroid/util/ArrayMap;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 12
    .line 13
    monitor-enter v1

    .line 14
    :try_start_d
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 15
    .line 16
    invoke-virtual {v2}, Landroid/util/LongSparseArray;->size()I

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    const/4 v3, 0x0

    .line 21
    :goto_14
    if-ge v3, v2, :cond_84

    .line 22
    .line 23
    iget-object v4, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 24
    .line 25
    invoke-virtual {v4, v3}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    check-cast v4, Landroid/util/AtomicFile;

    .line 30
    .line 31
    new-instance v5, Lcom/mediatek/duraspeed/manager/g$b;

    .line 32
    .line 33
    invoke-direct {v5, p0}, Lcom/mediatek/duraspeed/manager/g$b;-><init>(Lcom/mediatek/duraspeed/manager/g;)V

    .line 34
    .line 35
    .line 36
    invoke-static {v4}, Lcom/mediatek/duraspeed/utils/c;->d(Landroid/util/AtomicFile;)J

    .line 37
    .line 38
    .line 39
    move-result-wide v6

    .line 40
    iget-object v8, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 41
    .line 42
    if-eqz v8, :cond_35

    .line 43
    .line 44
    iget-wide v9, v8, Lcom/mediatek/duraspeed/manager/g$b;->b:J

    .line 45
    .line 46
    cmp-long v6, v9, v6

    .line 47
    .line 48
    if-nez v6, :cond_35

    .line 49
    .line 50
    move-object v5, v8

    .line 51
    goto :goto_38

    .line 52
    :catchall_33
    move-exception p0

    .line 53
    goto :goto_86

    .line 54
    :cond_35
    invoke-direct {p0, v4, v5}, Lcom/mediatek/duraspeed/manager/g;->i(Landroid/util/AtomicFile;Lcom/mediatek/duraspeed/manager/g$b;)V

    .line 55
    .line 56
    .line 57
    :goto_38
    invoke-virtual {v5}, Lcom/mediatek/duraspeed/manager/g$b;->c()Landroid/util/ArrayMap;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-virtual {v4}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    :goto_44
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v6

    .line 73
    if-eqz v6, :cond_81

    .line 74
    .line 75
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    check-cast v6, Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    .line 82
    .line 83
    .line 84
    move-result v7

    .line 85
    if-eqz v7, :cond_6c

    .line 86
    .line 87
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v7

    .line 91
    check-cast v7, Lcom/mediatek/duraspeed/manager/a;

    .line 92
    .line 93
    iget v8, v7, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 94
    .line 95
    invoke-virtual {v4, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    check-cast v6, Ljava/lang/Integer;

    .line 100
    .line 101
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 102
    .line 103
    .line 104
    move-result v6

    .line 105
    add-int/2addr v8, v6

    .line 106
    iput v8, v7, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 107
    .line 108
    goto :goto_44

    .line 109
    :cond_6c
    new-instance v7, Lcom/mediatek/duraspeed/manager/a;

    .line 110
    .line 111
    invoke-direct {v7, v6}, Lcom/mediatek/duraspeed/manager/a;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v4, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v8

    .line 118
    check-cast v8, Ljava/lang/Integer;

    .line 119
    .line 120
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 121
    .line 122
    .line 123
    move-result v8

    .line 124
    iput v8, v7, Lcom/mediatek/duraspeed/manager/a;->b:I

    .line 125
    .line 126
    invoke-virtual {v0, v6, v7}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    goto :goto_44

    .line 130
    :cond_81
    add-int/lit8 v3, v3, 0x1

    .line 131
    .line 132
    goto :goto_14

    .line 133
    :cond_84
    monitor-exit v1

    .line 134
    return-object v0

    .line 135
    :goto_86
    monitor-exit v1
    :try_end_87
    .catchall {:try_start_d .. :try_end_87} :catchall_33

    .line 136
    throw p0
.end method

.method public f()V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 5
    .line 6
    .line 7
    move-result-wide v1

    .line 8
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 9
    .line 10
    invoke-virtual {v3, v1, v2}, Landroid/util/LongSparseArray;->lastIndexOnOrBefore(J)I

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    new-instance v4, Lcom/mediatek/duraspeed/manager/g$b;

    .line 15
    .line 16
    invoke-direct {v4, p0}, Lcom/mediatek/duraspeed/manager/g$b;-><init>(Lcom/mediatek/duraspeed/manager/g;)V

    .line 17
    .line 18
    .line 19
    if-ltz v3, :cond_2c

    .line 20
    .line 21
    iget-object v5, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 22
    .line 23
    invoke-virtual {v5, v3}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    check-cast v3, Landroid/util/AtomicFile;

    .line 28
    .line 29
    invoke-static {v3}, Lcom/mediatek/duraspeed/utils/c;->d(Landroid/util/AtomicFile;)J

    .line 30
    .line 31
    .line 32
    move-result-wide v5

    .line 33
    invoke-static {v5, v6, v1, v2}, Lcom/mediatek/duraspeed/utils/c;->x(JJ)Z

    .line 34
    .line 35
    .line 36
    move-result v1

    .line 37
    if-eqz v1, :cond_2c

    .line 38
    .line 39
    invoke-direct {p0, v3, v4}, Lcom/mediatek/duraspeed/manager/g;->i(Landroid/util/AtomicFile;Lcom/mediatek/duraspeed/manager/g$b;)V

    .line 40
    .line 41
    .line 42
    goto :goto_2c

    .line 43
    :catchall_2a
    move-exception p0

    .line 44
    goto :goto_30

    .line 45
    :cond_2c
    :goto_2c
    iput-object v4, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 46
    .line 47
    monitor-exit v0

    .line 48
    return-void

    .line 49
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_3 .. :try_end_31} :catchall_2a

    .line 50
    throw p0
.end method

.method public h()V
    .registers 15

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    sget-wide v4, Lcom/mediatek/duraspeed/manager/g;->t:J

    .line 10
    .line 11
    sub-long v4, v2, v4

    .line 12
    .line 13
    sget-wide v6, Lcom/mediatek/duraspeed/manager/g;->s:J

    .line 14
    .line 15
    add-long/2addr v4, v6

    .line 16
    sub-long v4, v0, v4

    .line 17
    .line 18
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    .line 19
    .line 20
    .line 21
    move-result-wide v6

    .line 22
    const-wide/16 v8, 0x7d0

    .line 23
    .line 24
    cmp-long v6, v6, v8

    .line 25
    .line 26
    if-lez v6, :cond_9f

    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/g;->m()V

    .line 29
    .line 30
    .line 31
    iget-object v6, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 32
    .line 33
    monitor-enter v6

    .line 34
    :try_start_21
    iget-object v7, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 35
    .line 36
    invoke-virtual {v7}, Landroid/util/LongSparseArray;->size()I

    .line 37
    .line 38
    .line 39
    move-result v7

    .line 40
    const/4 v8, 0x0

    .line 41
    :goto_28
    if-ge v8, v7, :cond_91

    .line 42
    .line 43
    iget-object v9, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 44
    .line 45
    invoke-virtual {v9, v8}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v9

    .line 49
    check-cast v9, Landroid/util/AtomicFile;

    .line 50
    .line 51
    iget-object v10, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 52
    .line 53
    invoke-virtual {v10, v8}, Landroid/util/LongSparseArray;->keyAt(I)J

    .line 54
    .line 55
    .line 56
    move-result-wide v10

    .line 57
    add-long/2addr v10, v4

    .line 58
    const-wide/16 v12, 0x0

    .line 59
    .line 60
    cmp-long v12, v10, v12

    .line 61
    .line 62
    if-gez v12, :cond_45

    .line 63
    .line 64
    invoke-virtual {v9}, Landroid/util/AtomicFile;->delete()V
    :try_end_42
    .catchall {:try_start_21 .. :try_end_42} :catchall_43

    .line 65
    .line 66
    .line 67
    goto :goto_8e

    .line 68
    :catchall_43
    move-exception p0

    .line 69
    goto :goto_9d

    .line 70
    :cond_45
    :try_start_45
    invoke-virtual {v9}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    .line 71
    .line 72
    .line 73
    move-result-object v12

    .line 74
    invoke-virtual {v12}, Ljava/io/FileInputStream;->close()V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_45 .. :try_end_4c} :catch_4d
    .catchall {:try_start_45 .. :try_end_4c} :catchall_43

    .line 75
    .line 76
    .line 77
    goto :goto_55

    .line 78
    :catch_4d
    move-exception v12

    .line 79
    :try_start_4e
    invoke-virtual {v12}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v12

    .line 83
    invoke-static {p0, v12}, Lcom/mediatek/duraspeed/utils/b;->b(Ljava/lang/Object;Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    :goto_55
    invoke-static {v10, v11}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v10

    .line 90
    invoke-virtual {v9}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    .line 91
    .line 92
    .line 93
    move-result-object v11

    .line 94
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v11

    .line 98
    const-string v12, "-c"

    .line 99
    .line 100
    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 101
    .line 102
    .line 103
    move-result v11

    .line 104
    if-eqz v11, :cond_7a

    .line 105
    .line 106
    new-instance v11, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string v10, "-c"

    .line 115
    .line 116
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v10

    .line 123
    :cond_7a
    new-instance v11, Ljava/io/File;

    .line 124
    .line 125
    invoke-virtual {v9}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    .line 126
    .line 127
    .line 128
    move-result-object v12

    .line 129
    invoke-virtual {v12}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 130
    .line 131
    .line 132
    move-result-object v12

    .line 133
    invoke-direct {v11, v12, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v9}, Landroid/util/AtomicFile;->getBaseFile()Ljava/io/File;

    .line 137
    .line 138
    .line 139
    move-result-object v9

    .line 140
    invoke-virtual {v9, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 141
    .line 142
    .line 143
    :goto_8e
    add-int/lit8 v8, v8, 0x1

    .line 144
    .line 145
    goto :goto_28

    .line 146
    :cond_91
    monitor-exit v6
    :try_end_92
    .catchall {:try_start_4e .. :try_end_92} :catchall_43

    .line 147
    invoke-direct {p0}, Lcom/mediatek/duraspeed/manager/g;->g()V

    .line 148
    .line 149
    .line 150
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/g;->k()V

    .line 151
    .line 152
    .line 153
    sput-wide v0, Lcom/mediatek/duraspeed/manager/g;->s:J

    .line 154
    .line 155
    sput-wide v2, Lcom/mediatek/duraspeed/manager/g;->t:J

    .line 156
    .line 157
    goto :goto_9f

    .line 158
    :goto_9d
    :try_start_9d
    monitor-exit v6
    :try_end_9e
    .catchall {:try_start_9d .. :try_end_9e} :catchall_43

    .line 159
    throw p0

    .line 160
    :cond_9f
    :goto_9f
    return-void
.end method

.method public j(Ljava/io/PrintWriter;)V
    .registers 5

    .line 1
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->J:Z

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    const/4 v0, 0x0

    .line 7
    :try_start_6
    new-instance v1, Ljava/io/BufferedReader;

    .line 8
    .line 9
    new-instance v2, Ljava/io/FileReader;

    .line 10
    .line 11
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/g;->d:Ljava/io/File;

    .line 12
    .line 13
    invoke-direct {v2, p0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    .line 14
    .line 15
    .line 16
    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_12
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_12} :catch_2d
    .catchall {:try_start_6 .. :try_end_12} :catchall_2b

    .line 17
    .line 18
    .line 19
    :goto_12
    :try_start_12
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    if-eqz p0, :cond_22

    .line 24
    .line 25
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_1b} :catch_1f
    .catchall {:try_start_12 .. :try_end_1b} :catchall_1c

    .line 26
    .line 27
    .line 28
    goto :goto_12

    .line 29
    :catchall_1c
    move-exception p0

    .line 30
    move-object v0, v1

    .line 31
    goto :goto_37

    .line 32
    :catch_1f
    move-exception p0

    .line 33
    move-object v0, v1

    .line 34
    goto :goto_2e

    .line 35
    :cond_22
    :try_start_22
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_25} :catch_26

    .line 36
    .line 37
    .line 38
    goto :goto_36

    .line 39
    :catch_26
    move-exception p0

    .line 40
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 41
    .line 42
    .line 43
    goto :goto_36

    .line 44
    :catchall_2b
    move-exception p0

    .line 45
    goto :goto_37

    .line 46
    :catch_2d
    move-exception p0

    .line 47
    :goto_2e
    :try_start_2e
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_31
    .catchall {:try_start_2e .. :try_end_31} :catchall_2b

    .line 48
    .line 49
    .line 50
    if-eqz v0, :cond_36

    .line 51
    .line 52
    :try_start_33
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_36} :catch_26

    .line 53
    .line 54
    .line 55
    :cond_36
    :goto_36
    return-void

    .line 56
    :goto_37
    if-eqz v0, :cond_41

    .line 57
    .line 58
    :try_start_39
    invoke-virtual {v0}, Ljava/io/BufferedReader;->close()V
    :try_end_3c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3c} :catch_3d

    .line 59
    .line 60
    .line 61
    goto :goto_41

    .line 62
    :catch_3d
    move-exception p1

    .line 63
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 64
    .line 65
    .line 66
    :cond_41
    :goto_41
    throw p0
.end method

.method public k()V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 2
    .line 3
    if-eqz v0, :cond_12

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_5
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 7
    .line 8
    invoke-static {v1}, Lcom/mediatek/duraspeed/manager/g$b;->a(Lcom/mediatek/duraspeed/manager/g$b;)V

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    iput-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 13
    .line 14
    monitor-exit v0

    .line 15
    goto :goto_12

    .line 16
    :catchall_f
    move-exception p0

    .line 17
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_5 .. :try_end_11} :catchall_f

    .line 18
    throw p0

    .line 19
    :cond_12
    :goto_12
    invoke-virtual {p0}, Lcom/mediatek/duraspeed/manager/g;->f()V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public l()V
    .registers 11

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    const-wide/32 v2, 0xa4cb800

    .line 6
    .line 7
    .line 8
    sub-long/2addr v0, v2

    .line 9
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 10
    .line 11
    monitor-enter v2

    .line 12
    :try_start_b
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/g;->b:Ljava/io/File;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    if-eqz p0, :cond_4b

    .line 19
    .line 20
    array-length v3, p0

    .line 21
    const/4 v4, 0x0

    .line 22
    move v5, v4

    .line 23
    :goto_16
    if-ge v5, v3, :cond_4b

    .line 24
    .line 25
    aget-object v6, p0, v5

    .line 26
    .line 27
    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v7

    .line 31
    const-string v8, ".bak"

    .line 32
    .line 33
    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v8

    .line 37
    if-eqz v8, :cond_38

    .line 38
    .line 39
    new-instance v6, Ljava/io/File;

    .line 40
    .line 41
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 42
    .line 43
    .line 44
    move-result v8

    .line 45
    add-int/lit8 v8, v8, -0x4

    .line 46
    .line 47
    invoke-virtual {v7, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    goto :goto_38

    .line 55
    :catchall_36
    move-exception p0

    .line 56
    goto :goto_4d

    .line 57
    :cond_38
    :goto_38
    new-instance v7, Landroid/util/AtomicFile;

    .line 58
    .line 59
    invoke-direct {v7, v6}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 60
    .line 61
    .line 62
    invoke-static {v7}, Lcom/mediatek/duraspeed/utils/c;->d(Landroid/util/AtomicFile;)J

    .line 63
    .line 64
    .line 65
    move-result-wide v8

    .line 66
    cmp-long v6, v8, v0

    .line 67
    .line 68
    if-gez v6, :cond_48

    .line 69
    .line 70
    invoke-virtual {v7}, Landroid/util/AtomicFile;->delete()V

    .line 71
    .line 72
    .line 73
    :cond_48
    add-int/lit8 v5, v5, 0x1

    .line 74
    .line 75
    goto :goto_16

    .line 76
    :cond_4b
    monitor-exit v2

    .line 77
    return-void

    .line 78
    :goto_4d
    monitor-exit v2
    :try_end_4e
    .catchall {:try_start_b .. :try_end_4e} :catchall_36

    .line 79
    throw p0
.end method

.method public m()V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 2
    .line 3
    if-eqz v0, :cond_3e

    .line 4
    .line 5
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_7
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 9
    .line 10
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 11
    .line 12
    iget-wide v2, v2, Lcom/mediatek/duraspeed/manager/g$b;->b:J

    .line 13
    .line 14
    invoke-virtual {v1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Landroid/util/AtomicFile;

    .line 19
    .line 20
    if-nez v1, :cond_35

    .line 21
    .line 22
    new-instance v1, Landroid/util/AtomicFile;

    .line 23
    .line 24
    new-instance v2, Ljava/io/File;

    .line 25
    .line 26
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/g;->b:Ljava/io/File;

    .line 27
    .line 28
    iget-object v4, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 29
    .line 30
    iget-wide v4, v4, Lcom/mediatek/duraspeed/manager/g$b;->b:J

    .line 31
    .line 32
    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-direct {v1, v2}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 40
    .line 41
    .line 42
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->c:Landroid/util/LongSparseArray;

    .line 43
    .line 44
    iget-object v3, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 45
    .line 46
    iget-wide v3, v3, Lcom/mediatek/duraspeed/manager/g$b;->b:J

    .line 47
    .line 48
    invoke-virtual {v2, v3, v4, v1}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto :goto_35

    .line 52
    :catchall_33
    move-exception p0

    .line 53
    goto :goto_3c

    .line 54
    :cond_35
    :goto_35
    iget-object v2, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 55
    .line 56
    invoke-direct {p0, v1, v2}, Lcom/mediatek/duraspeed/manager/g;->o(Landroid/util/AtomicFile;Lcom/mediatek/duraspeed/manager/g$b;)V

    .line 57
    .line 58
    .line 59
    monitor-exit v0

    .line 60
    goto :goto_3e

    .line 61
    :goto_3c
    monitor-exit v0
    :try_end_3d
    .catchall {:try_start_7 .. :try_end_3d} :catchall_33

    .line 62
    throw p0

    .line 63
    :cond_3e
    :goto_3e
    return-void
.end method

.method public n(Ljava/lang/String;)V
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 2
    .line 3
    if-eqz v0, :cond_f

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_5
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/g;->a:Lcom/mediatek/duraspeed/manager/g$b;

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lcom/mediatek/duraspeed/manager/g$b;->d(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    monitor-exit v0

    .line 12
    goto :goto_f

    .line 13
    :catchall_c
    move-exception p0

    .line 14
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_5 .. :try_end_e} :catchall_c

    .line 15
    throw p0

    .line 16
    :cond_f
    :goto_f
    return-void
.end method

.method public p(Ljava/util/Date;Ljava/lang/String;)V
    .registers 5

    .line 1
    sget-boolean v0, Lcom/mediatek/duraspeed/utils/c;->J:Z

    .line 2
    .line 3
    if-nez v0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v1, p0, Lcom/mediatek/duraspeed/manager/g;->e:Ljava/text/SimpleDateFormat;

    .line 12
    .line 13
    invoke-virtual {v1, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    const-string p1, " DuraSpeed: "

    .line 21
    .line 22
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    const/4 p2, 0x0

    .line 33
    :try_start_20
    new-instance v0, Ljava/io/FileOutputStream;

    .line 34
    .line 35
    iget-object p0, p0, Lcom/mediatek/duraspeed/manager/g;->d:Ljava/io/File;

    .line 36
    .line 37
    const/4 v1, 0x1

    .line 38
    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_28} :catch_43
    .catchall {:try_start_20 .. :try_end_28} :catchall_41

    .line 39
    .line 40
    .line 41
    :try_start_28
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_32
    .catch Ljava/io/IOException; {:try_start_28 .. :try_end_32} :catch_3e
    .catchall {:try_start_28 .. :try_end_32} :catchall_3b

    .line 49
    .line 50
    .line 51
    :try_start_32
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_32 .. :try_end_35} :catch_36

    .line 52
    .line 53
    .line 54
    goto :goto_4c

    .line 55
    :catch_36
    move-exception p0

    .line 56
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 57
    .line 58
    .line 59
    goto :goto_4c

    .line 60
    :catchall_3b
    move-exception p0

    .line 61
    move-object p2, v0

    .line 62
    goto :goto_4d

    .line 63
    :catch_3e
    move-exception p0

    .line 64
    move-object p2, v0

    .line 65
    goto :goto_44

    .line 66
    :catchall_41
    move-exception p0

    .line 67
    goto :goto_4d

    .line 68
    :catch_43
    move-exception p0

    .line 69
    :goto_44
    :try_start_44
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_41

    .line 70
    .line 71
    .line 72
    if-eqz p2, :cond_4c

    .line 73
    .line 74
    :try_start_49
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_4c
    .catch Ljava/io/IOException; {:try_start_49 .. :try_end_4c} :catch_36

    .line 75
    .line 76
    .line 77
    :cond_4c
    :goto_4c
    return-void

    .line 78
    :goto_4d
    if-eqz p2, :cond_57

    .line 79
    .line 80
    :try_start_4f
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_52} :catch_53

    .line 81
    .line 82
    .line 83
    goto :goto_57

    .line 84
    :catch_53
    move-exception p1

    .line 85
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 86
    .line 87
    .line 88
    :cond_57
    :goto_57
    throw p0
.end method
