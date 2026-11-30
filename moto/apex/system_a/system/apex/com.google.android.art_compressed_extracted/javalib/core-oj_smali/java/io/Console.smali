.class public final Ljava/io/Console;
.super Ljava/lang/Object;
.source "Console.java"

# interfaces
.implements Ljava/io/Flushable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/io/Console$LineReader;
    }
.end annotation


# static fields
.field static final synthetic blacklist $assertionsDisabled:Z

.field private static final blacklist CHARSET:Ljava/nio/charset/Charset;

.field private static greylist-max-o cons:Ljava/io/Console;


# instance fields
.field private greylist-max-o formatter:Ljava/util/Formatter;

.field private greylist-max-o out:Ljava/io/Writer;

.field private greylist-max-o pw:Ljava/io/PrintWriter;

.field private greylist-max-o rcb:[C

.field private greylist-max-o readLock:Ljava/lang/Object;

.field private greylist-max-o reader:Ljava/io/Reader;

.field private blacklist restoreEcho:Z

.field private blacklist shutdownHookInstalled:Z

.field private greylist-max-o writeLock:Ljava/lang/Object;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetrcb(Ljava/io/Console;)[C
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/io/Console;->rcb:[C

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetreadLock(Ljava/io/Console;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Ljava/io/Console;->readLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mgrow(Ljava/io/Console;)[C
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/io/Console;->grow()[C

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 95
    nop

    .line 597
    invoke-static {}, Ljava/io/Console;->encoding()Ljava/lang/String;

    move-result-object v0

    .line 598
    .local v0, "csname":Ljava/lang/String;
    const/4 v1, 0x0

    .line 605
    .local v1, "cs":Ljava/nio/charset/Charset;
    if-eqz v0, :cond_f

    .line 607
    :try_start_8
    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_c} :catch_e

    move-object v1, v2

    .line 609
    goto :goto_f

    .line 608
    :catch_e
    move-exception v2

    .line 611
    :cond_f
    :goto_f
    if-nez v1, :cond_16

    invoke-static {}, Ljava/nio/charset/Charset;->defaultCharset()Ljava/nio/charset/Charset;

    move-result-object v2

    goto :goto_17

    :cond_16
    move-object v2, v1

    :goto_17
    sput-object v2, Ljava/io/Console;->CHARSET:Ljava/nio/charset/Charset;

    .line 631
    .end local v0    # "csname":Ljava/lang/String;
    .end local v1    # "cs":Ljava/nio/charset/Charset;
    return-void
.end method

.method private constructor greylist-max-o <init>()V
    .registers 4

    .line 647
    new-instance v0, Ljava/io/FileInputStream;

    sget-object v1, Ljava/io/FileDescriptor;->in:Ljava/io/FileDescriptor;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/FileDescriptor;)V

    new-instance v1, Ljava/io/FileOutputStream;

    sget-object v2, Ljava/io/FileDescriptor;->out:Ljava/io/FileDescriptor;

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {p0, v0, v1}, Ljava/io/Console;-><init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 648
    return-void
.end method

.method private constructor greylist-max-o <init>(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    .registers 6
    .param p1, "inStream"    # Ljava/io/InputStream;
    .param p2, "outStream"    # Ljava/io/OutputStream;

    .line 651
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 653
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/io/Console;->readLock:Ljava/lang/Object;

    .line 654
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljava/io/Console;->writeLock:Ljava/lang/Object;

    .line 655
    iget-object v0, p0, Ljava/io/Console;->writeLock:Ljava/lang/Object;

    sget-object v1, Ljava/io/Console;->CHARSET:Ljava/nio/charset/Charset;

    invoke-static {p2, v0, v1}, Lsun/nio/cs/StreamEncoder;->forOutputStreamWriter(Ljava/io/OutputStream;Ljava/lang/Object;Ljava/nio/charset/Charset;)Lsun/nio/cs/StreamEncoder;

    move-result-object v0

    iput-object v0, p0, Ljava/io/Console;->out:Ljava/io/Writer;

    .line 659
    new-instance v0, Ljava/io/Console$1;

    iget-object v1, p0, Ljava/io/Console;->out:Ljava/io/Writer;

    const/4 v2, 0x1

    invoke-direct {v0, p0, v1, v2}, Ljava/io/Console$1;-><init>(Ljava/io/Console;Ljava/io/Writer;Z)V

    iput-object v0, p0, Ljava/io/Console;->pw:Ljava/io/PrintWriter;

    .line 660
    new-instance v0, Ljava/util/Formatter;

    iget-object v1, p0, Ljava/io/Console;->out:Ljava/io/Writer;

    invoke-direct {v0, v1}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;)V

    iput-object v0, p0, Ljava/io/Console;->formatter:Ljava/util/Formatter;

    .line 661
    new-instance v0, Ljava/io/Console$LineReader;

    iget-object v1, p0, Ljava/io/Console;->readLock:Ljava/lang/Object;

    sget-object v2, Ljava/io/Console;->CHARSET:Ljava/nio/charset/Charset;

    invoke-static {p1, v1, v2}, Lsun/nio/cs/StreamDecoder;->forInputStreamReader(Ljava/io/InputStream;Ljava/lang/Object;Ljava/nio/charset/Charset;)Lsun/nio/cs/StreamDecoder;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ljava/io/Console$LineReader;-><init>(Ljava/io/Console;Ljava/io/Reader;)V

    iput-object v0, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    .line 665
    const/16 v0, 0x400

    new-array v0, v0, [C

    iput-object v0, p0, Ljava/io/Console;->rcb:[C

    .line 666
    return-void
.end method

.method public static greylist-max-o console()Ljava/io/Console;
    .registers 1

    .line 636
    invoke-static {}, Ljava/io/Console;->istty()Z

    move-result v0

    if-eqz v0, :cond_14

    .line 637
    sget-object v0, Ljava/io/Console;->cons:Ljava/io/Console;

    if-nez v0, :cond_11

    .line 638
    new-instance v0, Ljava/io/Console;

    invoke-direct {v0}, Ljava/io/Console;-><init>()V

    sput-object v0, Ljava/io/Console;->cons:Ljava/io/Console;

    .line 639
    :cond_11
    sget-object v0, Ljava/io/Console;->cons:Ljava/io/Console;

    return-object v0

    .line 641
    :cond_14
    const/4 v0, 0x0

    return-object v0
.end method

.method private static native greylist-max-o echo(Z)Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method private static native greylist-max-r encoding()Ljava/lang/String;
.end method

.method private greylist-max-o grow()[C
    .registers 5

    .line 471
    nop

    .line 472
    iget-object v0, p0, Ljava/io/Console;->rcb:[C

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    new-array v0, v0, [C

    .line 473
    .local v0, "t":[C
    iget-object v1, p0, Ljava/io/Console;->rcb:[C

    iget-object v2, p0, Ljava/io/Console;->rcb:[C

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v0, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 474
    iput-object v0, p0, Ljava/io/Console;->rcb:[C

    .line 475
    iget-object v1, p0, Ljava/io/Console;->rcb:[C

    return-object v1
.end method

.method private static native greylist-max-o istty()Z
.end method

.method private greylist-max-o readline(Z)[C
    .registers 7
    .param p1, "zeroOut"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 447
    iget-object v0, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    iget-object v1, p0, Ljava/io/Console;->rcb:[C

    iget-object v2, p0, Ljava/io/Console;->rcb:[C

    array-length v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/Reader;->read([CII)I

    move-result v0

    .line 448
    .local v0, "len":I
    if-gez v0, :cond_10

    .line 449
    const/4 v1, 0x0

    return-object v1

    .line 450
    :cond_10
    iget-object v1, p0, Ljava/io/Console;->rcb:[C

    add-int/lit8 v2, v0, -0x1

    aget-char v1, v1, v2

    const/16 v2, 0xd

    if-ne v1, v2, :cond_1d

    .line 451
    add-int/lit8 v0, v0, -0x1

    goto :goto_35

    .line 452
    :cond_1d
    iget-object v1, p0, Ljava/io/Console;->rcb:[C

    add-int/lit8 v4, v0, -0x1

    aget-char v1, v1, v4

    const/16 v4, 0xa

    if-ne v1, v4, :cond_35

    .line 453
    add-int/lit8 v0, v0, -0x1

    .line 454
    if-lez v0, :cond_35

    iget-object v1, p0, Ljava/io/Console;->rcb:[C

    add-int/lit8 v4, v0, -0x1

    aget-char v1, v1, v4

    if-ne v1, v2, :cond_35

    .line 455
    add-int/lit8 v0, v0, -0x1

    .line 457
    :cond_35
    :goto_35
    new-array v1, v0, [C

    .line 458
    .local v1, "b":[C
    if-lez v0, :cond_53

    .line 459
    iget-object v2, p0, Ljava/io/Console;->rcb:[C

    invoke-static {v2, v3, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 460
    if-eqz p1, :cond_53

    .line 461
    iget-object v2, p0, Ljava/io/Console;->rcb:[C

    const/16 v4, 0x20

    invoke-static {v2, v3, v0, v4}, Ljava/util/Arrays;->fill([CIIC)V

    .line 462
    iget-object v2, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    instance-of v3, v2, Ljava/io/Console$LineReader;

    nop

    if-eqz v3, :cond_53

    check-cast v2, Ljava/io/Console$LineReader;

    .line 463
    .local v2, "lr":Ljava/io/Console$LineReader;
    invoke-virtual {v2}, Ljava/io/Console$LineReader;->zeroOut()V

    .line 467
    .end local v2    # "lr":Ljava/io/Console$LineReader;
    :cond_53
    return-object v1
.end method


# virtual methods
.method public whitelist test-api charset()Ljava/nio/charset/Charset;
    .registers 2

    .line 423
    nop

    .line 424
    sget-object v0, Ljava/io/Console;->CHARSET:Ljava/nio/charset/Charset;

    return-object v0
.end method

.method public whitelist test-api flush()V
    .registers 2

    .line 405
    iget-object v0, p0, Ljava/io/Console;->pw:Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 406
    return-void
.end method

.method public varargs whitelist test-api format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/Console;
    .registers 4
    .param p1, "fmt"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 173
    iget-object v0, p0, Ljava/io/Console;->formatter:Ljava/util/Formatter;

    invoke-virtual {v0, p1, p2}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Formatter;->flush()V

    .line 174
    return-object p0
.end method

.method public varargs whitelist test-api printf(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/Console;
    .registers 4
    .param p1, "format"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 213
    invoke-virtual {p0, p1, p2}, Ljava/io/Console;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/Console;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api readLine()Ljava/lang/String;
    .registers 3

    .line 276
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, ""

    invoke-virtual {p0, v1, v0}, Ljava/io/Console;->readLine(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public varargs whitelist test-api readLine(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    .registers 8
    .param p1, "fmt"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 248
    const/4 v0, 0x0

    .line 249
    .local v0, "line":Ljava/lang/String;
    iget-object v1, p0, Ljava/io/Console;->writeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 250
    :try_start_4
    iget-object v2, p0, Ljava/io/Console;->readLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_29

    .line 251
    :try_start_7
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_15

    .line 252
    iget-object v3, p0, Ljava/io/Console;->pw:Ljava/io/PrintWriter;

    invoke-virtual {v3, p1, p2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_13

    goto :goto_15

    .line 260
    :catchall_13
    move-exception v3

    goto :goto_32

    .line 254
    :cond_15
    :goto_15
    const/4 v3, 0x0

    :try_start_16
    invoke-direct {p0, v3}, Ljava/io/Console;->readline(Z)[C

    move-result-object v3

    .line 255
    .local v3, "ca":[C
    if-eqz v3, :cond_25

    .line 256
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([C)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_21} :catch_23
    .catchall {:try_start_16 .. :try_end_21} :catchall_13

    move-object v0, v4

    goto :goto_25

    .line 257
    .end local v3    # "ca":[C
    :catch_23
    move-exception v3

    goto :goto_2b

    .line 259
    :cond_25
    :goto_25
    nop

    .line 260
    :try_start_26
    monitor-exit v2
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_13

    .line 261
    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_29

    .line 262
    return-object v0

    .line 261
    :catchall_29
    move-exception v2

    goto :goto_34

    .line 257
    :goto_2b
    nop

    .line 258
    .local v3, "x":Ljava/io/IOException;
    :try_start_2c
    new-instance v4, Ljava/io/IOError;

    invoke-direct {v4, v3}, Ljava/io/IOError;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "line":Ljava/lang/String;
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    throw v4

    .line 260
    .end local v3    # "x":Ljava/io/IOException;
    .restart local v0    # "line":Ljava/lang/String;
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :goto_32
    monitor-exit v2
    :try_end_33
    .catchall {:try_start_2c .. :try_end_33} :catchall_13

    .end local v0    # "line":Ljava/lang/String;
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    :try_start_33
    throw v3

    .line 261
    .restart local v0    # "line":Ljava/lang/String;
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :goto_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_33 .. :try_end_35} :catchall_29

    throw v2
.end method

.method public whitelist test-api readPassword()[C
    .registers 3

    .line 397
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, ""

    invoke-virtual {p0, v1, v0}, Ljava/io/Console;->readPassword(Ljava/lang/String;[Ljava/lang/Object;)[C

    move-result-object v0

    return-object v0
.end method

.method public varargs whitelist test-api readPassword(Ljava/lang/String;[Ljava/lang/Object;)[C
    .registers 11
    .param p1, "fmt"    # Ljava/lang/String;
    .param p2, "args"    # [Ljava/lang/Object;

    .line 312
    const/4 v0, 0x0

    .line 313
    .local v0, "passwd":[C
    iget-object v1, p0, Ljava/io/Console;->writeLock:Ljava/lang/Object;

    monitor-enter v1

    .line 314
    :try_start_4
    iget-object v2, p0, Ljava/io/Console;->readLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_65

    .line 318
    const/4 v3, 0x0

    :try_start_8
    invoke-static {v3}, Ljava/io/Console;->echo(Z)Z

    move-result v3

    iput-boolean v3, p0, Ljava/io/Console;->restoreEcho:Z
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_e} :catch_c6
    .catchall {:try_start_8 .. :try_end_e} :catchall_34

    .line 321
    nop

    .line 322
    const/4 v3, 0x0

    .line 324
    .local v3, "ioe":Ljava/io/IOError;
    const/16 v4, 0x20

    const/4 v5, 0x1

    :try_start_13
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_24

    .line 325
    iget-object v6, p0, Ljava/io/Console;->pw:Ljava/io/PrintWriter;

    invoke-virtual {v6, p1, p2}, Ljava/io/PrintWriter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/io/PrintWriter;

    goto :goto_24

    .line 330
    :catchall_1f
    move-exception v6

    goto/16 :goto_96

    .line 327
    :catch_22
    move-exception v6

    goto :goto_68

    .line 326
    :cond_24
    :goto_24
    invoke-direct {p0, v5}, Ljava/io/Console;->readline(Z)[C

    move-result-object v6
    :try_end_28
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_28} :catch_22
    .catchall {:try_start_13 .. :try_end_28} :catchall_1f

    move-object v0, v6

    .line 331
    :try_start_29
    iget-boolean v6, p0, Ljava/io/Console;->restoreEcho:Z

    if-eqz v6, :cond_39

    .line 332
    invoke-static {v5}, Ljava/io/Console;->echo(Z)Z

    move-result v5

    iput-boolean v5, p0, Ljava/io/Console;->restoreEcho:Z
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_29 .. :try_end_33} :catch_37
    .catchall {:try_start_29 .. :try_end_33} :catchall_34

    goto :goto_39

    .line 352
    .end local v3    # "ioe":Ljava/io/IOError;
    :catchall_34
    move-exception v3

    goto/16 :goto_ce

    .line 333
    .restart local v3    # "ioe":Ljava/io/IOError;
    :catch_37
    move-exception v5

    goto :goto_3a

    .line 338
    :cond_39
    :goto_39
    goto :goto_47

    .line 333
    :goto_3a
    nop

    .line 334
    .local v5, "x":Ljava/io/IOException;
    if-nez v3, :cond_44

    .line 335
    :try_start_3d
    new-instance v6, Ljava/io/IOError;

    invoke-direct {v6, v5}, Ljava/io/IOError;-><init>(Ljava/lang/Throwable;)V

    move-object v3, v6

    goto :goto_47

    .line 337
    :cond_44
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 339
    .end local v5    # "x":Ljava/io/IOException;
    :goto_47
    if-eqz v3, :cond_5d

    .line 340
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([CC)V
    :try_end_4c
    .catchall {:try_start_3d .. :try_end_4c} :catchall_34

    .line 342
    :try_start_4c
    iget-object v4, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    instance-of v5, v4, Ljava/io/Console$LineReader;

    if-eqz v5, :cond_5a

    check-cast v4, Ljava/io/Console$LineReader;

    .line 343
    .local v4, "lr":Ljava/io/Console$LineReader;
    invoke-virtual {v4}, Ljava/io/Console$LineReader;->zeroOut()V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_4c .. :try_end_57} :catch_58
    .catchall {:try_start_4c .. :try_end_57} :catchall_34

    goto :goto_5a

    .line 345
    .end local v4    # "lr":Ljava/io/Console$LineReader;
    :catch_58
    move-exception v4

    goto :goto_5b

    .line 347
    :cond_5a
    :goto_5a
    nop

    .line 348
    :goto_5b
    nop

    .end local v0    # "passwd":[C
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    :try_start_5c
    throw v3

    .line 351
    .restart local v0    # "passwd":[C
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :cond_5d
    iget-object v4, p0, Ljava/io/Console;->pw:Ljava/io/PrintWriter;

    invoke-virtual {v4}, Ljava/io/PrintWriter;->println()V

    .line 352
    .end local v3    # "ioe":Ljava/io/IOError;
    monitor-exit v2
    :try_end_63
    .catchall {:try_start_5c .. :try_end_63} :catchall_34

    .line 353
    :try_start_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_65

    .line 354
    return-object v0

    .line 353
    :catchall_65
    move-exception v2

    goto/16 :goto_d0

    .line 327
    .restart local v3    # "ioe":Ljava/io/IOError;
    :goto_68
    nop

    .line 328
    .local v6, "x":Ljava/io/IOException;
    :try_start_69
    new-instance v7, Ljava/io/IOError;

    invoke-direct {v7, v6}, Ljava/io/IOError;-><init>(Ljava/lang/Throwable;)V
    :try_end_6e
    .catchall {:try_start_69 .. :try_end_6e} :catchall_1f

    .line 331
    .end local v3    # "ioe":Ljava/io/IOError;
    .end local v6    # "x":Ljava/io/IOException;
    .local v7, "ioe":Ljava/io/IOError;
    :try_start_6e
    iget-boolean v3, p0, Ljava/io/Console;->restoreEcho:Z

    if-eqz v3, :cond_7b

    .line 332
    invoke-static {v5}, Ljava/io/Console;->echo(Z)Z

    move-result v3

    iput-boolean v3, p0, Ljava/io/Console;->restoreEcho:Z
    :try_end_78
    .catch Ljava/io/IOException; {:try_start_6e .. :try_end_78} :catch_79
    .catchall {:try_start_6e .. :try_end_78} :catchall_34

    goto :goto_7b

    .line 333
    :catch_79
    move-exception v3

    goto :goto_7c

    .line 338
    :cond_7b
    :goto_7b
    goto :goto_81

    .line 333
    :goto_7c
    nop

    .line 334
    .local v3, "x":Ljava/io/IOException;
    nop

    .line 337
    :try_start_7e
    invoke-virtual {v7, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 339
    .end local v3    # "x":Ljava/io/IOException;
    :goto_81
    nop

    .line 340
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([CC)V
    :try_end_85
    .catchall {:try_start_7e .. :try_end_85} :catchall_34

    .line 342
    :try_start_85
    iget-object v3, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    instance-of v4, v3, Ljava/io/Console$LineReader;

    if-eqz v4, :cond_93

    check-cast v3, Ljava/io/Console$LineReader;

    .line 343
    .local v3, "lr":Ljava/io/Console$LineReader;
    invoke-virtual {v3}, Ljava/io/Console$LineReader;->zeroOut()V
    :try_end_90
    .catch Ljava/io/IOException; {:try_start_85 .. :try_end_90} :catch_91
    .catchall {:try_start_85 .. :try_end_90} :catchall_34

    goto :goto_93

    .line 345
    .end local v3    # "lr":Ljava/io/Console$LineReader;
    :catch_91
    move-exception v3

    goto :goto_94

    .line 347
    :cond_93
    :goto_93
    nop

    .line 348
    :goto_94
    nop

    .end local v0    # "passwd":[C
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    :try_start_95
    throw v7
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_34

    .line 331
    .end local v7    # "ioe":Ljava/io/IOError;
    .restart local v0    # "passwd":[C
    .local v3, "ioe":Ljava/io/IOError;
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :goto_96
    :try_start_96
    iget-boolean v7, p0, Ljava/io/Console;->restoreEcho:Z

    if-eqz v7, :cond_a3

    .line 332
    invoke-static {v5}, Ljava/io/Console;->echo(Z)Z

    move-result v5

    iput-boolean v5, p0, Ljava/io/Console;->restoreEcho:Z
    :try_end_a0
    .catch Ljava/io/IOException; {:try_start_96 .. :try_end_a0} :catch_a1
    .catchall {:try_start_96 .. :try_end_a0} :catchall_34

    goto :goto_a3

    .line 333
    :catch_a1
    move-exception v5

    goto :goto_a4

    .line 338
    :cond_a3
    :goto_a3
    goto :goto_b1

    .line 333
    :goto_a4
    nop

    .line 334
    .restart local v5    # "x":Ljava/io/IOException;
    if-nez v3, :cond_ae

    .line 335
    :try_start_a7
    new-instance v7, Ljava/io/IOError;

    invoke-direct {v7, v5}, Ljava/io/IOError;-><init>(Ljava/lang/Throwable;)V

    move-object v3, v7

    goto :goto_b1

    .line 337
    :cond_ae
    invoke-virtual {v3, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 339
    .end local v5    # "x":Ljava/io/IOException;
    :goto_b1
    if-eqz v3, :cond_c4

    .line 340
    invoke-static {v0, v4}, Ljava/util/Arrays;->fill([CC)V
    :try_end_b6
    .catchall {:try_start_a7 .. :try_end_b6} :catchall_34

    .line 342
    :try_start_b6
    iget-object v4, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    instance-of v5, v4, Ljava/io/Console$LineReader;

    if-eqz v5, :cond_5a

    check-cast v4, Ljava/io/Console$LineReader;

    .line 343
    .restart local v4    # "lr":Ljava/io/Console$LineReader;
    invoke-virtual {v4}, Ljava/io/Console$LineReader;->zeroOut()V
    :try_end_c1
    .catch Ljava/io/IOException; {:try_start_b6 .. :try_end_c1} :catch_c2
    .catchall {:try_start_b6 .. :try_end_c1} :catchall_34

    goto :goto_5a

    .line 345
    .end local v4    # "lr":Ljava/io/Console$LineReader;
    :catch_c2
    move-exception v4

    goto :goto_5b

    .line 350
    :cond_c4
    nop

    .end local v0    # "passwd":[C
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    :try_start_c5
    throw v6

    .line 319
    .end local v3    # "ioe":Ljava/io/IOError;
    .restart local v0    # "passwd":[C
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :catch_c6
    move-exception v3

    nop

    .line 320
    .local v3, "x":Ljava/io/IOException;
    new-instance v4, Ljava/io/IOError;

    invoke-direct {v4, v3}, Ljava/io/IOError;-><init>(Ljava/lang/Throwable;)V

    .end local v0    # "passwd":[C
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    throw v4

    .line 352
    .end local v3    # "x":Ljava/io/IOException;
    .restart local v0    # "passwd":[C
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :goto_ce
    monitor-exit v2
    :try_end_cf
    .catchall {:try_start_c5 .. :try_end_cf} :catchall_34

    .end local v0    # "passwd":[C
    .end local p0    # "this":Ljava/io/Console;
    .end local p1    # "fmt":Ljava/lang/String;
    .end local p2    # "args":[Ljava/lang/Object;
    :try_start_cf
    throw v3

    .line 353
    .restart local v0    # "passwd":[C
    .restart local p0    # "this":Ljava/io/Console;
    .restart local p1    # "fmt":Ljava/lang/String;
    .restart local p2    # "args":[Ljava/lang/Object;
    :goto_d0
    monitor-exit v1
    :try_end_d1
    .catchall {:try_start_cf .. :try_end_d1} :catchall_65

    throw v2
.end method

.method public whitelist test-api reader()Ljava/io/Reader;
    .registers 2

    .line 139
    iget-object v0, p0, Ljava/io/Console;->reader:Ljava/io/Reader;

    return-object v0
.end method

.method public whitelist test-api writer()Ljava/io/PrintWriter;
    .registers 2

    .line 104
    iget-object v0, p0, Ljava/io/Console;->pw:Ljava/io/PrintWriter;

    return-object v0
.end method
