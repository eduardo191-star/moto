.class Ljava/io/Console$LineReader;
.super Ljava/io/Reader;
.source "Console.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/io/Console;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LineReader"
.end annotation


# instance fields
.field private greylist-max-o cb:[C

.field private greylist-max-o in:Ljava/io/Reader;

.field greylist-max-o leftoverLF:Z

.field private greylist-max-o nChars:I

.field private greylist-max-o nextChar:I

.field final synthetic blacklist this$0:Ljava/io/Console;


# direct methods
.method constructor blacklist <init>(Ljava/io/Console;Ljava/io/Reader;)V
    .registers 4
    .param p1, "this$0"    # Ljava/io/Console;
    .param p2, "in"    # Ljava/io/Reader;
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

    .line 483
    iput-object p1, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-direct {p0}, Ljava/io/Reader;-><init>()V

    .line 484
    iput-object p2, p0, Ljava/io/Console$LineReader;->in:Ljava/io/Reader;

    .line 485
    const/16 v0, 0x400

    new-array v0, v0, [C

    iput-object v0, p0, Ljava/io/Console$LineReader;->cb:[C

    .line 486
    const/4 v0, 0x0

    iput v0, p0, Ljava/io/Console$LineReader;->nChars:I

    iput v0, p0, Ljava/io/Console$LineReader;->nextChar:I

    .line 487
    iput-boolean v0, p0, Ljava/io/Console$LineReader;->leftoverLF:Z

    .line 488
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 1

    .line 494
    return-void
.end method

.method public whitelist test-api read([CII)I
    .registers 16
    .param p1, "cbuf"    # [C
    .param p2, "offset"    # I
    .param p3, "length"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    move v0, p2

    .line 504
    .local v0, "off":I
    add-int v1, p2, p3

    .line 505
    .local v1, "end":I
    if-ltz p2, :cond_119

    array-length v2, p1

    if-gt p2, v2, :cond_119

    if-ltz p3, :cond_119

    if-ltz v1, :cond_119

    array-length v2, p1

    if-gt v1, v2, :cond_119

    .line 509
    iget-object v2, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-static {v2}, Ljava/io/Console;->-$$Nest$fgetreadLock(Ljava/io/Console;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 510
    const/4 v3, 0x0

    .line 511
    .local v3, "eof":Z
    const/4 v4, 0x0

    .line 513
    .local v4, "c":C
    :cond_18
    :try_start_18
    iget v5, p0, Ljava/io/Console$LineReader;->nextChar:I

    iget v6, p0, Ljava/io/Console$LineReader;->nChars:I

    const/16 v7, 0xd

    const/16 v8, 0xa

    const/4 v9, 0x0

    if-lt v5, v6, :cond_5d

    .line 514
    const/4 v5, 0x0

    .line 516
    .local v5, "n":I
    :cond_24
    iget-object v6, p0, Ljava/io/Console$LineReader;->in:Ljava/io/Reader;

    iget-object v10, p0, Ljava/io/Console$LineReader;->cb:[C

    iget-object v11, p0, Ljava/io/Console$LineReader;->cb:[C

    array-length v11, v11

    invoke-virtual {v6, v10, v9, v11}, Ljava/io/Reader;->read([CII)I

    move-result v6

    move v5, v6

    .line 517
    if-eqz v5, :cond_24

    .line 518
    if-lez v5, :cond_52

    .line 519
    iput v5, p0, Ljava/io/Console$LineReader;->nChars:I

    .line 520
    iput v9, p0, Ljava/io/Console$LineReader;->nextChar:I

    .line 521
    iget-object v6, p0, Ljava/io/Console$LineReader;->cb:[C

    array-length v6, v6

    if-ge v5, v6, :cond_5d

    iget-object v6, p0, Ljava/io/Console$LineReader;->cb:[C

    add-int/lit8 v10, v5, -0x1

    aget-char v6, v6, v10

    if-eq v6, v8, :cond_5d

    iget-object v6, p0, Ljava/io/Console$LineReader;->cb:[C

    add-int/lit8 v10, v5, -0x1

    aget-char v6, v6, v10

    if-eq v6, v7, :cond_5d

    .line 528
    const/4 v3, 0x1

    goto :goto_5d

    .line 591
    .end local v3    # "eof":Z
    .end local v4    # "c":C
    .end local v5    # "n":I
    :catchall_4f
    move-exception v3

    goto/16 :goto_117

    .line 531
    .restart local v3    # "eof":Z
    .restart local v4    # "c":C
    .restart local v5    # "n":I
    :cond_52
    sub-int v6, v0, p2

    if-nez v6, :cond_59

    .line 532
    monitor-exit v2

    const/4 v2, -0x1

    return v2

    .line 533
    :cond_59
    sub-int v6, v0, p2

    monitor-exit v2

    return v6

    .line 536
    .end local v5    # "n":I
    :cond_5d
    :goto_5d
    iget-boolean v5, p0, Ljava/io/Console$LineReader;->leftoverLF:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_77

    iget-object v5, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-static {v5}, Ljava/io/Console;->-$$Nest$fgetrcb(Ljava/io/Console;)[C

    move-result-object v5

    if-ne p1, v5, :cond_77

    iget-object v5, p0, Ljava/io/Console$LineReader;->cb:[C

    iget v10, p0, Ljava/io/Console$LineReader;->nextChar:I

    aget-char v5, v5, v10

    if-ne v5, v8, :cond_77

    .line 541
    iget v5, p0, Ljava/io/Console$LineReader;->nextChar:I

    add-int/2addr v5, v6

    iput v5, p0, Ljava/io/Console$LineReader;->nextChar:I

    .line 543
    :cond_77
    iput-boolean v9, p0, Ljava/io/Console$LineReader;->leftoverLF:Z

    .line 544
    :goto_79
    iget v5, p0, Ljava/io/Console$LineReader;->nextChar:I

    iget v10, p0, Ljava/io/Console$LineReader;->nChars:I
    :try_end_7d
    .catchall {:try_start_18 .. :try_end_7d} :catchall_4f

    if-ge v5, v10, :cond_111

    .line 545
    add-int/lit8 v5, v0, 0x1

    .end local v0    # "off":I
    .local v5, "off":I
    :try_start_81
    iget-object v10, p0, Ljava/io/Console$LineReader;->cb:[C

    iget v11, p0, Ljava/io/Console$LineReader;->nextChar:I

    aget-char v10, v10, v11

    aput-char v10, p1, v0

    move v4, v10

    .line 546
    iget-object v0, p0, Ljava/io/Console$LineReader;->cb:[C

    iget v10, p0, Ljava/io/Console$LineReader;->nextChar:I

    add-int/lit8 v11, v10, 0x1

    iput v11, p0, Ljava/io/Console$LineReader;->nextChar:I

    aput-char v9, v0, v10

    .line 547
    if-ne v4, v8, :cond_9e

    .line 548
    sub-int v0, v5, p2

    monitor-exit v2

    return v0

    .line 591
    .end local v3    # "eof":Z
    .end local v4    # "c":C
    :catchall_9a
    move-exception v3

    move v0, v5

    goto/16 :goto_117

    .line 549
    .restart local v3    # "eof":Z
    .restart local v4    # "c":C
    :cond_9e
    if-ne v4, v7, :cond_f4

    .line 550
    if-ne v5, v1, :cond_ba

    .line 555
    iget-object v0, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-static {v0}, Ljava/io/Console;->-$$Nest$fgetrcb(Ljava/io/Console;)[C

    move-result-object v0

    if-ne p1, v0, :cond_b4

    .line 556
    iget-object v0, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-static {v0}, Ljava/io/Console;->-$$Nest$mgrow(Ljava/io/Console;)[C

    move-result-object v0

    move-object p1, v0

    .line 557
    array-length v0, p1

    move v1, v0

    .end local v1    # "end":I
    .local v0, "end":I
    goto :goto_ba

    .line 559
    .end local v0    # "end":I
    .restart local v1    # "end":I
    :cond_b4
    iput-boolean v6, p0, Ljava/io/Console$LineReader;->leftoverLF:Z

    .line 560
    sub-int v0, v5, p2

    monitor-exit v2

    return v0

    .line 563
    :cond_ba
    :goto_ba
    iget v0, p0, Ljava/io/Console$LineReader;->nextChar:I

    iget v7, p0, Ljava/io/Console$LineReader;->nChars:I

    if-ne v0, v7, :cond_d7

    iget-object v0, p0, Ljava/io/Console$LineReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    if-eqz v0, :cond_d7

    .line 571
    iget-object v0, p0, Ljava/io/Console$LineReader;->in:Ljava/io/Reader;

    iget-object v7, p0, Ljava/io/Console$LineReader;->cb:[C

    iget-object v10, p0, Ljava/io/Console$LineReader;->cb:[C

    array-length v10, v10

    invoke-virtual {v0, v7, v9, v10}, Ljava/io/Reader;->read([CII)I

    move-result v0

    iput v0, p0, Ljava/io/Console$LineReader;->nChars:I

    .line 572
    iput v9, p0, Ljava/io/Console$LineReader;->nextChar:I

    .line 574
    :cond_d7
    iget v0, p0, Ljava/io/Console$LineReader;->nextChar:I

    iget v7, p0, Ljava/io/Console$LineReader;->nChars:I

    if-ge v0, v7, :cond_ef

    iget-object v0, p0, Ljava/io/Console$LineReader;->cb:[C

    iget v7, p0, Ljava/io/Console$LineReader;->nextChar:I

    aget-char v0, v0, v7
    :try_end_e3
    .catchall {:try_start_81 .. :try_end_e3} :catchall_9a

    if-ne v0, v8, :cond_ef

    .line 575
    add-int/lit8 v0, v5, 0x1

    .end local v5    # "off":I
    .local v0, "off":I
    :try_start_e7
    aput-char v8, p1, v5

    .line 576
    iget v5, p0, Ljava/io/Console$LineReader;->nextChar:I

    add-int/2addr v5, v6

    iput v5, p0, Ljava/io/Console$LineReader;->nextChar:I

    goto :goto_f0

    .line 578
    .end local v0    # "off":I
    .restart local v5    # "off":I
    :cond_ef
    move v0, v5

    .end local v5    # "off":I
    .restart local v0    # "off":I
    :goto_f0
    sub-int v5, v0, p2

    monitor-exit v2
    :try_end_f3
    .catchall {:try_start_e7 .. :try_end_f3} :catchall_4f

    return v5

    .line 579
    .end local v0    # "off":I
    .restart local v5    # "off":I
    :cond_f4
    if-ne v5, v1, :cond_10e

    .line 580
    :try_start_f6
    iget-object v0, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-static {v0}, Ljava/io/Console;->-$$Nest$fgetrcb(Ljava/io/Console;)[C

    move-result-object v0

    if-ne p1, v0, :cond_10a

    .line 581
    iget-object v0, p0, Ljava/io/Console$LineReader;->this$0:Ljava/io/Console;

    invoke-static {v0}, Ljava/io/Console;->-$$Nest$mgrow(Ljava/io/Console;)[C

    move-result-object v0

    move-object p1, v0

    .line 582
    array-length v0, p1

    move v1, v0

    move v0, v5

    goto/16 :goto_79

    .line 584
    :cond_10a
    sub-int v0, v5, p2

    monitor-exit v2
    :try_end_10d
    .catchall {:try_start_f6 .. :try_end_10d} :catchall_9a

    return v0

    .line 579
    :cond_10e
    move v0, v5

    goto/16 :goto_79

    .line 588
    .end local v5    # "off":I
    .restart local v0    # "off":I
    :cond_111
    if-eqz v3, :cond_18

    .line 589
    sub-int v5, v0, p2

    :try_start_115
    monitor-exit v2

    return v5

    .line 591
    .end local v3    # "eof":Z
    .end local v4    # "c":C
    :goto_117
    monitor-exit v2
    :try_end_118
    .catchall {:try_start_115 .. :try_end_118} :catchall_4f

    throw v3

    .line 507
    :cond_119
    new-instance v2, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v2}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v2
.end method

.method public whitelist test-api ready()Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 497
    iget-object v0, p0, Ljava/io/Console$LineReader;->in:Ljava/io/Reader;

    invoke-virtual {v0}, Ljava/io/Reader;->ready()Z

    move-result v0

    return v0
.end method

.method public blacklist zeroOut()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 490
    iget-object v0, p0, Ljava/io/Console$LineReader;->in:Ljava/io/Reader;

    instance-of v1, v0, Lsun/nio/cs/StreamDecoder;

    nop

    if-eqz v1, :cond_c

    check-cast v0, Lsun/nio/cs/StreamDecoder;

    .line 491
    .local v0, "sd":Lsun/nio/cs/StreamDecoder;
    invoke-virtual {v0}, Lsun/nio/cs/StreamDecoder;->fillZeroToPosition()V

    .line 493
    .end local v0    # "sd":Lsun/nio/cs/StreamDecoder;
    :cond_c
    return-void
.end method
