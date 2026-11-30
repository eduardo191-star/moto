.class Lcom/android/server/wifi/WifiDiagnostics$BugReport;
.super Ljava/lang/Object;
.source "WifiDiagnostics.java"


# instance fields
.field alertData:[B

.field errorCode:I

.field fwMemoryDump:[B

.field kernelLogLines:Ljava/util/ArrayList;

.field kernelTimeNanos:J

.field logcatLines:Ljava/util/ArrayList;

.field mDriverStateDump:[B

.field ringBuffers:Ljava/util/HashMap;

.field systemTimeMs:J

.field final synthetic this$0:Lcom/android/server/wifi/WifiDiagnostics;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/WifiDiagnostics;)V
    .registers 2

    .line 369
    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 373
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->ringBuffers:Ljava/util/HashMap;

    return-void
.end method


# virtual methods
.method clearVerboseLogs()V
    .registers 2

    const/4 v0, 0x0

    .line 381
    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->fwMemoryDump:[B

    .line 382
    iput-object v0, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->mDriverStateDump:[B

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 11

    .line 386
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "system time = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 388
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 389
    iget-wide v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->systemTimeMs:J

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 391
    invoke-static {v1}, Lcom/android/server/wifi/util/StringUtil;->calendarToString(Ljava/util/Calendar;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\nkernel time = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 393
    iget-wide v1, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->kernelTimeNanos:J

    const-wide/32 v3, 0xf4240

    div-long/2addr v1, v3

    const-wide/16 v3, 0x3e8

    .line 394
    div-long v5, v1, v3

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, "."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    rem-long/2addr v1, v3

    .line 395
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 397
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->alertData:[B

    if-nez v2, :cond_49

    .line 398
    const-string v2, "reason = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->errorCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_66

    .line 400
    :cond_49
    const-string v2, "errorCode = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->errorCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 401
    const-string v2, "data \n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 402
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v3, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->alertData:[B

    invoke-static {v2, v3}, Lcom/android/server/wifi/WifiDiagnostics;->-$$Nest$mcompressToBase64(Lcom/android/server/wifi/WifiDiagnostics;[B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 405
    :goto_66
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->kernelLogLines:Ljava/util/ArrayList;

    const/4 v3, 0x0

    if-eqz v2, :cond_8d

    .line 406
    const-string v2, "kernel log: \n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    .line 407
    :goto_71
    iget-object v4, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->kernelLogLines:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_8a

    .line 408
    iget-object v4, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->kernelLogLines:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_71

    .line 410
    :cond_8a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 413
    :cond_8d
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->logcatLines:Ljava/util/ArrayList;

    if-eqz v2, :cond_b3

    .line 414
    const-string v2, "system log: \n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    .line 415
    :goto_97
    iget-object v4, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->logcatLines:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v2, v4, :cond_b0

    .line 416
    iget-object v4, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->logcatLines:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_97

    .line 418
    :cond_b0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 421
    :cond_b3
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->ringBuffers:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_bd
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 422
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 423
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[B

    .line 424
    const-string v6, "ring-buffer = "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v5, v3

    move v6, v5

    .line 427
    :goto_e2
    array-length v7, v4

    if-ge v5, v7, :cond_ec

    .line 428
    aget-object v7, v4, v5

    array-length v7, v7

    add-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_e2

    .line 431
    :cond_ec
    new-array v5, v6, [B

    move v6, v3

    move v7, v6

    .line 433
    :goto_f0
    array-length v8, v4

    if-ge v6, v8, :cond_100

    .line 434
    aget-object v8, v4, v6

    array-length v9, v8

    invoke-static {v8, v3, v5, v7, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 435
    aget-object v8, v4, v6

    array-length v8, v8

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_f0

    .line 438
    :cond_100
    iget-object v4, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    invoke-static {v4, v5}, Lcom/android/server/wifi/WifiDiagnostics;->-$$Nest$mcompressToBase64(Lcom/android/server/wifi/WifiDiagnostics;[B)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_bd

    .line 442
    :cond_10d
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->fwMemoryDump:[B

    if-eqz v2, :cond_124

    .line 443
    const-string v2, "FW Memory dump\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 445
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object v3, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->fwMemoryDump:[B

    invoke-static {v2, v3}, Lcom/android/server/wifi/WifiDiagnostics;->-$$Nest$mcompressToBase64(Lcom/android/server/wifi/WifiDiagnostics;[B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 446
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 449
    :cond_124
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->mDriverStateDump:[B

    if-eqz v2, :cond_15e

    .line 450
    const-string v2, "Driver state dump"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    iget-object v2, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->mDriverStateDump:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/StringUtil;->isAsciiPrintable([B)Z

    move-result v2

    if-eqz v2, :cond_14e

    .line 452
    const-string v2, " (ascii)\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    new-instance v2, Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->mDriverStateDump:[B

    const-string v3, "US-ASCII"

    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_15e

    .line 456
    :cond_14e
    const-string v1, " (base64)\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 457
    iget-object v1, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->this$0:Lcom/android/server/wifi/WifiDiagnostics;

    iget-object p0, p0, Lcom/android/server/wifi/WifiDiagnostics$BugReport;->mDriverStateDump:[B

    invoke-static {v1, p0}, Lcom/android/server/wifi/WifiDiagnostics;->-$$Nest$mcompressToBase64(Lcom/android/server/wifi/WifiDiagnostics;[B)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 461
    :cond_15e
    :goto_15e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
