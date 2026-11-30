.class public Landroid/net/http/internal/org/chromium/base/CommandLine;
.super Ljava/lang/Object;
.source "CommandLine.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z = false

.field private static final blacklist SWITCH_PREFIX:Ljava/lang/String; = "--"

.field private static final blacklist SWITCH_TERMINATOR:Ljava/lang/String; = "--"

.field private static final blacklist SWITCH_VALUE_SEPARATOR:Ljava/lang/String; = "="

.field private static final blacklist TAG:Ljava/lang/String; = "CommandLine"

.field private static final blacklist sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;


# instance fields
.field private blacklist mArgs:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile blacklist mArgsBegin:I

.field private blacklist mSwitches:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 1

    .line 44
    nop

    .line 51
    new-instance v0, Landroid/net/http/internal/org/chromium/base/CommandLine;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private blacklist appendSwitchesInternalLocked([Ljava/lang/String;I)V
    .registers 12
    .param p1, "array"    # [Ljava/lang/String;
    .param p2, "skipCount"    # I

    .line 341
    const/4 v0, 0x1

    .line 342
    .local v0, "parseSwitches":Z
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_4
    if-ge v3, v1, :cond_43

    aget-object v4, p1, v3

    .line 343
    .local v4, "arg":Ljava/lang/String;
    if-lez p2, :cond_d

    .line 344
    add-int/lit8 p2, p2, -0x1

    .line 345
    goto :goto_40

    .line 348
    :cond_d
    const-string v5, "--"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    .line 349
    const/4 v0, 0x0

    .line 352
    :cond_16
    if-eqz v0, :cond_3b

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3b

    .line 353
    const-string v6, "="

    const/4 v7, 0x2

    invoke-virtual {v4, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 354
    .local v6, "parts":[Ljava/lang/String;
    array-length v7, v6

    const/4 v8, 0x1

    if-le v7, v8, :cond_2c

    aget-object v7, v6, v8

    goto :goto_2d

    :cond_2c
    const/4 v7, 0x0

    .line 355
    .local v7, "value":Ljava/lang/String;
    :goto_2d
    aget-object v8, v6, v2

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v8, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0, v5, v7}, Landroid/net/http/internal/org/chromium/base/CommandLine;->appendSwitchWithValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    .end local v6    # "parts":[Ljava/lang/String;
    .end local v7    # "value":Ljava/lang/String;
    goto :goto_40

    .line 357
    :cond_3b
    iget-object v5, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 342
    .end local v4    # "arg":Ljava/lang/String;
    :goto_40
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 360
    :cond_43
    return-void
.end method

.method public static blacklist getInstance()Landroid/net/http/internal/org/chromium/base/CommandLine;
    .registers 1

    .line 76
    nop

    .line 77
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    return-object v0
.end method

.method public static blacklist getJavaSwitchesForTesting()[Ljava/lang/String;
    .registers 3

    .line 203
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    .line 204
    .local v0, "commandLine":Landroid/net/http/internal/org/chromium/base/CommandLine;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 205
    new-array v1, v1, [Ljava/lang/String;

    return-object v1

    .line 207
    :cond_8
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    invoke-static {v2}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    return-object v1
.end method

.method public static blacklist hasSwitchedToNative()Z
    .registers 1

    .line 70
    nop

    .line 71
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    iget-object v0, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    if-nez v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return v0
.end method

.method public static blacklist init([Ljava/lang/String;)V
    .registers 2
    .param p0, "args"    # [Ljava/lang/String;

    .line 86
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->initInternal([Ljava/lang/String;)V

    .line 87
    return-void
.end method

.method public static blacklist initFromFile(Ljava/lang/String;)V
    .registers 6
    .param p0, "file"    # Ljava/lang/String;

    .line 107
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->readFileAsUtf8(Ljava/lang/String;)[C

    move-result-object v0

    .line 108
    .local v0, "buffer":[C
    if-nez v0, :cond_8

    const/4 v1, 0x0

    goto :goto_c

    :cond_8
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->tokenizeQuotedArguments([C)[Ljava/lang/String;

    move-result-object v1

    .line 109
    .local v1, "tokenized":[Ljava/lang/String;
    :goto_c
    invoke-static {v1}, Landroid/net/http/internal/org/chromium/base/CommandLine;->init([Ljava/lang/String;)V

    .line 112
    if-eqz v1, :cond_1c

    .line 113
    const-string v2, "COMMAND-LINE FLAGS: %s (from %s)"

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "CommandLine"

    invoke-static {v4, v2, v3, p0}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 115
    :cond_1c
    return-void
.end method

.method private declared-synchronized blacklist initInternal([Ljava/lang/String;)V
    .registers 5
    .param p1, "args"    # [Ljava/lang/String;

    monitor-enter p0

    .line 212
    nop

    .line 214
    :try_start_2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    .line 215
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 216
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    .line 218
    if-eqz p1, :cond_29

    array-length v1, p1

    if-eqz v1, :cond_29

    const/4 v1, 0x0

    aget-object v2, p1, v1

    if-nez v2, :cond_1e

    goto :goto_29

    .line 221
    :cond_1e
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    aget-object v1, p1, v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 222
    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->appendSwitchesInternalLocked([Ljava/lang/String;I)V

    goto :goto_30

    .line 219
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/CommandLine;
    :cond_29
    :goto_29
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_30
    .catchall {:try_start_2 .. :try_end_30} :catchall_34

    .line 224
    :goto_30
    monitor-exit p0

    return-void

    .line 211
    .end local p1    # "args":[Ljava/lang/String;
    :goto_32
    :try_start_32
    monitor-exit p0
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_34

    throw p1

    :catchall_34
    move-exception p1

    goto :goto_32
.end method

.method public static blacklist isInitialized()Z
    .registers 1

    .line 65
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    iget v0, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static synthetic blacklist lambda$resetForTesting$0(Landroid/net/http/internal/org/chromium/base/CommandLine;Ljava/util/Map;Ljava/util/ArrayList;I)V
    .registers 4
    .param p0, "instance"    # Landroid/net/http/internal/org/chromium/base/CommandLine;
    .param p1, "origSwitches"    # Ljava/util/Map;
    .param p2, "origArgs"    # Ljava/util/ArrayList;
    .param p3, "origArgsBegin"    # I

    .line 131
    iput-object p1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 132
    iput-object p2, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    .line 133
    iput p3, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    .line 134
    return-void
.end method

.method private static blacklist readFileAsUtf8(Ljava/lang/String;)[C
    .registers 6
    .param p0, "fileName"    # Ljava/lang/String;

    .line 94
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 95
    .local v0, "f":Ljava/io/File;
    :try_start_5
    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_a} :catch_28

    .line 96
    .local v1, "reader":Ljava/io/FileReader;
    :try_start_a
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    long-to-int v2, v2

    new-array v2, v2, [C

    .line 97
    .local v2, "buffer":[C
    invoke-virtual {v1, v2}, Ljava/io/FileReader;->read([C)I

    move-result v3

    .line 99
    .local v3, "charsRead":I
    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Ljava/util/Arrays;->copyOfRange([CII)[C

    move-result-object v4
    :try_end_1a
    .catchall {:try_start_a .. :try_end_1a} :catchall_1e

    .line 100
    :try_start_1a
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_1d
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_1d} :catch_28

    .line 99
    return-object v4

    .line 95
    .end local v2    # "buffer":[C
    .end local v3    # "charsRead":I
    :catchall_1e
    move-exception v2

    :try_start_1f
    invoke-virtual {v1}, Ljava/io/FileReader;->close()V
    :try_end_22
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    goto :goto_27

    :catchall_23
    move-exception v3

    :try_start_24
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "f":Ljava/io/File;
    .end local p0    # "fileName":Ljava/lang/String;
    :goto_27
    throw v2
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_24 .. :try_end_28} :catch_28

    .line 100
    .end local v1    # "reader":Ljava/io/FileReader;
    .restart local v0    # "f":Ljava/io/File;
    .restart local p0    # "fileName":Ljava/lang/String;
    :catch_28
    move-exception v1

    .line 101
    .local v1, "e":Ljava/io/IOException;
    const/4 v2, 0x0

    return-object v2
.end method

.method public static blacklist resetForTesting(Z)V
    .registers 7
    .param p0, "initialize"    # Z

    .line 119
    sget-object v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->sInstance:Landroid/net/http/internal/org/chromium/base/CommandLine;

    .line 120
    .local v0, "instance":Landroid/net/http/internal/org/chromium/base/CommandLine;
    iget-object v1, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 121
    .local v1, "origSwitches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    iget-object v2, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    .line 122
    .local v2, "origArgs":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    iget v3, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    .line 123
    .local v3, "origArgsBegin":I
    const/4 v4, 0x0

    iput-object v4, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 124
    iput-object v4, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    .line 125
    const/4 v5, 0x0

    iput v5, v0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    .line 126
    if-eqz p0, :cond_15

    .line 127
    invoke-direct {v0, v4}, Landroid/net/http/internal/org/chromium/base/CommandLine;->initInternal([Ljava/lang/String;)V

    .line 129
    :cond_15
    new-instance v4, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0, v1, v2, v3}, Landroid/net/http/internal/org/chromium/base/CommandLine$$ExternalSyntheticLambda0;-><init>(Landroid/net/http/internal/org/chromium/base/CommandLine;Ljava/util/Map;Ljava/util/ArrayList;I)V

    invoke-static {v4}, Landroid/net/http/internal/org/chromium/base/ResettersForTesting;->register(Ljava/lang/Runnable;)V

    .line 135
    return-void
.end method

.method static blacklist tokenizeQuotedArguments([C)[Ljava/lang/String;
    .registers 13
    .param p0, "buffer"    # [C

    .line 149
    array-length v0, p0

    const v1, 0x18000

    if-gt v0, v1, :cond_8c

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 155
    .local v0, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    const/4 v1, 0x0

    .line 156
    .local v1, "arg":Ljava/lang/StringBuilder;
    const/4 v2, 0x0

    .line 157
    .local v2, "noQuote":C
    const/16 v3, 0x27

    .line 158
    .local v3, "singleQuote":C
    const/16 v4, 0x22

    .line 159
    .local v4, "doubleQuote":C
    const/4 v5, 0x0

    .line 160
    .local v5, "currentQuote":C
    array-length v6, p0

    const/4 v7, 0x0

    move v8, v7

    :goto_15
    if-ge v8, v6, :cond_6d

    aget-char v9, p0, v8

    .line 162
    .local v9, "c":C
    if-nez v5, :cond_23

    const/16 v10, 0x27

    if-eq v9, v10, :cond_25

    const/16 v10, 0x22

    if-eq v9, v10, :cond_25

    :cond_23
    if-ne v9, v5, :cond_4c

    .line 164
    :cond_25
    if-eqz v1, :cond_45

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    if-lez v10, :cond_45

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v10

    const/16 v11, 0x5c

    if-ne v10, v11, :cond_45

    .line 166
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v10

    add-int/lit8 v10, v10, -0x1

    invoke-virtual {v1, v10, v9}, Ljava/lang/StringBuilder;->setCharAt(IC)V

    goto :goto_6a

    .line 168
    :cond_45
    if-nez v5, :cond_49

    move v10, v9

    goto :goto_4a

    :cond_49
    move v10, v7

    :goto_4a
    move v5, v10

    .end local v5    # "currentQuote":C
    .local v10, "currentQuote":C
    goto :goto_6a

    .line 170
    .end local v10    # "currentQuote":C
    .restart local v5    # "currentQuote":C
    :cond_4c
    if-nez v5, :cond_5f

    invoke-static {v9}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v10

    if-eqz v10, :cond_5f

    .line 171
    if-eqz v1, :cond_6a

    .line 172
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    const/4 v1, 0x0

    goto :goto_6a

    .line 176
    :cond_5f
    if-nez v1, :cond_67

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    move-object v1, v10

    .line 177
    :cond_67
    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 160
    .end local v9    # "c":C
    :cond_6a
    :goto_6a
    add-int/lit8 v8, v8, 0x1

    goto :goto_15

    .line 180
    :cond_6d
    if-eqz v1, :cond_7f

    .line 181
    if-eqz v5, :cond_78

    .line 182
    const-string v6, "CommandLine"

    const-string v7, "Unterminated quoted string: %s"

    invoke-static {v6, v7, v1}, Landroid/net/http/internal/org/chromium/base/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 184
    :cond_78
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 186
    :cond_7f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    new-array v6, v6, [Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    return-object v6

    .line 151
    .end local v0    # "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v1    # "arg":Ljava/lang/StringBuilder;
    .end local v2    # "noQuote":C
    .end local v3    # "singleQuote":C
    .end local v4    # "doubleQuote":C
    .end local v5    # "currentQuote":C
    :cond_8c
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Flags file too big: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public blacklist appendSwitch(Ljava/lang/String;)V
    .registers 3
    .param p1, "switchString"    # Ljava/lang/String;

    .line 291
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->appendSwitchWithValue(Ljava/lang/String;Ljava/lang/String;)V

    .line 292
    return-void
.end method

.method public declared-synchronized blacklist appendSwitchWithValue(Ljava/lang/String;Ljava/lang/String;)V
    .registers 7
    .param p1, "switchString"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/String;

    monitor-enter p0

    .line 302
    if-nez p2, :cond_6

    .line 303
    :try_start_3
    const-string v0, ""

    move-object p2, v0

    .line 306
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/CommandLine;
    :cond_6
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    if-nez v0, :cond_13

    .line 307
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->appendSwitchWithValue(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_5b

    .line 308
    monitor-exit p0

    return-void

    .line 310
    :cond_13
    :try_start_13
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 314
    .local v0, "combinedSwitchString":Ljava/lang/String;
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_49

    .line 315
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 318
    :cond_49
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    iget v2, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    :try_end_59
    .catchall {:try_start_13 .. :try_end_59} :catchall_5b

    .line 320
    monitor-exit p0

    return-void

    .line 301
    .end local v0    # "combinedSwitchString":Ljava/lang/String;
    .end local p1    # "switchString":Ljava/lang/String;
    .end local p2    # "value":Ljava/lang/String;
    :catchall_5b
    move-exception p1

    :try_start_5c
    monitor-exit p0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_5b

    throw p1
.end method

.method public declared-synchronized blacklist appendSwitchesAndArguments([Ljava/lang/String;)V
    .registers 3
    .param p1, "array"    # [Ljava/lang/String;

    monitor-enter p0

    .line 331
    :try_start_1
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    if-nez v0, :cond_d

    .line 332
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v0

    invoke-interface {v0, p1}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->appendSwitchesAndArguments([Ljava/lang/String;)V

    goto :goto_11

    .line 334
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/CommandLine;
    :cond_d
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/http/internal/org/chromium/base/CommandLine;->appendSwitchesInternalLocked([Ljava/lang/String;I)V
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_13

    .line 336
    :goto_11
    monitor-exit p0

    return-void

    .line 330
    .end local p1    # "array":[Ljava/lang/String;
    :catchall_13
    move-exception p1

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p1
.end method

.method public blacklist getSwitchValue(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "switchString"    # Ljava/lang/String;

    .line 260
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 262
    .local v0, "switches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez v0, :cond_d

    .line 263
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .local v1, "ret":Ljava/lang/String;
    goto :goto_15

    .line 265
    .end local v1    # "ret":Ljava/lang/String;
    :cond_d
    monitor-enter p0

    .line 266
    :try_start_e
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 267
    .restart local v1    # "ret":Ljava/lang/String;
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_e .. :try_end_15} :catchall_1f

    .line 270
    :goto_15
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1d

    const/4 v2, 0x0

    goto :goto_1e

    :cond_1d
    move-object v2, v1

    :goto_1e
    return-object v2

    .line 267
    .end local v1    # "ret":Ljava/lang/String;
    :catchall_1f
    move-exception v1

    :try_start_20
    monitor-exit p0
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    throw v1
.end method

.method public blacklist getSwitchValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "switchString"    # Ljava/lang/String;
    .param p2, "defaultValue"    # Ljava/lang/String;

    .line 235
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/base/CommandLine;->getSwitchValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 236
    .local v0, "value":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_c

    move-object v1, p2

    goto :goto_d

    :cond_c
    move-object v1, v0

    :goto_d
    return-object v1
.end method

.method public blacklist getSwitches()Ljava/util/Map;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 275
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 276
    .local v0, "switches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez v0, :cond_d

    .line 277
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v1

    invoke-interface {v1}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->getSwitches()Ljava/util/Map;

    move-result-object v1

    return-object v1

    .line 279
    :cond_d
    monitor-enter p0

    .line 280
    :try_start_e
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    monitor-exit p0

    return-object v1

    .line 281
    :catchall_15
    move-exception v1

    monitor-exit p0
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_15

    throw v1
.end method

.method public blacklist hasSwitch(Ljava/lang/String;)Z
    .registers 4
    .param p1, "switchString"    # Ljava/lang/String;

    .line 244
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 245
    .local v0, "switches":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/String;>;"
    if-nez v0, :cond_d

    .line 246
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->hasSwitch(Ljava/lang/String;)Z

    move-result v1

    return v1

    .line 248
    :cond_d
    monitor-enter p0

    .line 249
    :try_start_e
    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    monitor-exit p0

    return v1

    .line 250
    :catchall_14
    move-exception v1

    monitor-exit p0
    :try_end_16
    .catchall {:try_start_e .. :try_end_16} :catchall_14

    throw v1
.end method

.method public declared-synchronized blacklist removeSwitch(Ljava/lang/String;)V
    .registers 8
    .param p1, "switchString"    # Ljava/lang/String;

    monitor-enter p0

    .line 368
    :try_start_1
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    .line 369
    .local v0, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    if-nez v0, :cond_e

    .line 370
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->removeSwitch(Ljava/lang/String;)V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_6a

    .line 371
    monitor-exit p0

    return-void

    .line 373
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/CommandLine;
    :cond_e
    :try_start_e
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "--"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 379
    .local v1, "combinedSwitchString":Ljava/lang/String;
    iget v2, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_2f
    if-lez v2, :cond_68

    .line 380
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5c

    .line 381
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_65

    .line 382
    :cond_5c
    iget v3, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    add-int/lit8 v3, v3, -0x1

    iput v3, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgsBegin:I

    .line 383
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    :try_end_65
    .catchall {:try_start_e .. :try_end_65} :catchall_6a

    .line 379
    :cond_65
    add-int/lit8 v2, v2, -0x1

    goto :goto_2f

    .line 386
    .end local v2    # "i":I
    :cond_68
    monitor-exit p0

    return-void

    .line 367
    .end local v0    # "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    .end local v1    # "combinedSwitchString":Ljava/lang/String;
    .end local p1    # "switchString":Ljava/lang/String;
    :catchall_6a
    move-exception p1

    :try_start_6b
    monitor-exit p0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6a

    throw p1
.end method

.method public declared-synchronized blacklist switchToNativeImpl()V
    .registers 4

    monitor-enter p0

    .line 191
    :try_start_1
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLine;->hasSwitchedToNative()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_29

    if-eqz v0, :cond_9

    .line 193
    monitor-exit p0

    return-void

    .line 195
    :cond_9
    :try_start_9
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/CommandLineJni;->get()Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;

    move-result-object v0

    iget-object v1, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/build/NullUtil;->assumeNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/base/CommandLine$Natives;->init(Ljava/util/List;)V

    .line 196
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mArgs:Ljava/util/ArrayList;

    .line 197
    iput-object v0, p0, Landroid/net/http/internal/org/chromium/base/CommandLine;->mSwitches:Ljava/util/Map;

    .line 198
    const-string v0, "CommandLine"

    const-string v1, "Switched to native command-line"

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Landroid/net/http/internal/org/chromium/base/Log;->v(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_27
    .catchall {:try_start_9 .. :try_end_27} :catchall_29

    .line 199
    monitor-exit p0

    return-void

    .line 190
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/base/CommandLine;
    :catchall_29
    move-exception v0

    :try_start_2a
    monitor-exit p0
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_29

    throw v0
.end method
