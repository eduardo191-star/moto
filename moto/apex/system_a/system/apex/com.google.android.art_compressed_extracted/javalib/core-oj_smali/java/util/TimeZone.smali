.class public abstract Ljava/util/TimeZone;
.super Ljava/lang/Object;
.source "TimeZone.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Cloneable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ljava/util/TimeZone$NoImagePreloadHolder;
    }
.end annotation


# static fields
.field private static final greylist-max-o GMT:Ljava/util/TimeZone;

.field static final blacklist GMT_ID:Ljava/lang/String; = "GMT"

.field public static final whitelist test-api LONG:I = 0x1

.field static final greylist-max-o NO_TIMEZONE:Ljava/util/TimeZone;

.field public static final whitelist test-api SHORT:I = 0x0

.field private static final greylist-max-o UTC:Ljava/util/TimeZone;

.field private static volatile greylist-max-o defaultTimeZone:Ljava/util/TimeZone; = null

.field static final whitelist serialVersionUID:J = 0x31b3e9f57744aca1L


# instance fields
.field private greylist-max-o ID:Ljava/lang/String;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 3

    .line 196
    new-instance v0, Ljava/util/SimpleTimeZone;

    const-string v1, "GMT"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    sput-object v0, Ljava/util/TimeZone;->GMT:Ljava/util/TimeZone;

    .line 197
    new-instance v0, Ljava/util/SimpleTimeZone;

    const-string v1, "UTC"

    invoke-direct {v0, v2, v1}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    sput-object v0, Ljava/util/TimeZone;->UTC:Ljava/util/TimeZone;

    .line 924
    const/4 v0, 0x0

    sput-object v0, Ljava/util/TimeZone;->NO_TIMEZONE:Ljava/util/TimeZone;

    return-void
.end method

.method public constructor whitelist test-api <init>()V
    .registers 1

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 156
    return-void
.end method

.method private static greylist-max-o appendNumber(Ljava/lang/StringBuilder;II)V
    .registers 6
    .param p0, "builder"    # Ljava/lang/StringBuilder;
    .param p1, "count"    # I
    .param p2, "value"    # I

    .line 511
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 512
    .local v0, "string":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    sub-int v2, p1, v2

    if-ge v1, v2, :cond_15

    .line 513
    const/16 v2, 0x30

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 512
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_15
    nop

    .line 515
    .end local v1    # "i":I
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 516
    return-void
.end method

.method public static greylist-max-o createGmtOffsetString(ZZI)Ljava/lang/String;
    .registers 8
    .param p0, "includeGmt"    # Z
    .param p1, "includeMinuteSeparator"    # Z
    .param p2, "offsetMillis"    # I

    .line 491
    const v0, 0xea60

    div-int v0, p2, v0

    .line 492
    .local v0, "offsetMinutes":I
    const/16 v1, 0x2b

    .line 493
    .local v1, "sign":C
    if-gez v0, :cond_c

    .line 494
    const/16 v1, 0x2d

    .line 495
    neg-int v0, v0

    .line 497
    :cond_c
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 498
    .local v2, "builder":Ljava/lang/StringBuilder;
    if-eqz p0, :cond_1a

    .line 499
    const-string v3, "GMT"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 501
    :cond_1a
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 502
    div-int/lit8 v3, v0, 0x3c

    const/4 v4, 0x2

    invoke-static {v2, v4, v3}, Ljava/util/TimeZone;->appendNumber(Ljava/lang/StringBuilder;II)V

    .line 503
    if-eqz p1, :cond_2a

    .line 504
    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 506
    :cond_2a
    rem-int/lit8 v3, v0, 0x3c

    invoke-static {v2, v4, v3}, Ljava/util/TimeZone;->appendNumber(Ljava/lang/StringBuilder;II)V

    .line 507
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    return-object v3
.end method

.method public static declared-synchronized whitelist test-api getAvailableIDs()[Ljava/lang/String;
    .registers 2

    const-class v0, Ljava/util/TimeZone;

    monitor-enter v0

    .line 753
    :try_start_3
    invoke-static {}, Lcom/android/i18n/timezone/ZoneInfoDb;->getInstance()Lcom/android/i18n/timezone/ZoneInfoDb;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/i18n/timezone/ZoneInfoDb;->getAvailableIDs()[Ljava/lang/String;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_d

    monitor-exit v0

    return-object v1

    :catchall_d
    move-exception v1

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v1
.end method

.method public static declared-synchronized whitelist test-api getAvailableIDs(I)[Ljava/lang/String;
    .registers 3
    .param p0, "rawOffset"    # I

    const-class v0, Ljava/util/TimeZone;

    monitor-enter v0

    .line 745
    :try_start_3
    invoke-static {}, Lcom/android/i18n/timezone/ZoneInfoDb;->getInstance()Lcom/android/i18n/timezone/ZoneInfoDb;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/i18n/timezone/ZoneInfoDb;->getAvailableIDs(I)[Ljava/lang/String;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_d

    monitor-exit v0

    return-object v1

    .end local p0    # "rawOffset":I
    :catchall_d
    move-exception p0

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p0
.end method

.method private static greylist-max-o getCustomTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    .registers 12
    .param p0, "id"    # Ljava/lang/String;

    .line 692
    sget-object v0, Ljava/util/TimeZone$NoImagePreloadHolder;->CUSTOM_ZONE_ID_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 693
    .local v0, "m":Ljava/util/regex/Matcher;
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    .line 694
    return-object v2

    .line 698
    :cond_e
    const/4 v1, 0x0

    .line 699
    .local v1, "minute":I
    const/4 v3, 0x0

    .line 701
    .local v3, "second":I
    const/4 v4, 0x1

    :try_start_11
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 702
    .local v4, "hour":I
    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2d

    .line 703
    invoke-virtual {v0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    move v1, v6

    goto :goto_2d

    .line 711
    .end local v4    # "hour":I
    :catch_2a
    move-exception v2

    goto/16 :goto_b2

    .line 705
    .restart local v4    # "hour":I
    :cond_2d
    :goto_2d
    const/4 v6, 0x5

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_3d

    .line 706
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    move v1, v6

    .line 708
    :cond_3d
    const/4 v6, 0x7

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4d

    .line 709
    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6
    :try_end_4c
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_4c} :catch_2a

    move v3, v6

    .line 713
    :cond_4d
    nop

    .line 715
    if-ltz v4, :cond_5e

    const/16 v6, 0x17

    if-gt v4, v6, :cond_5e

    if-ltz v1, :cond_5e

    const/16 v6, 0x3b

    if-gt v1, v6, :cond_5e

    if-ltz v3, :cond_5e

    if-le v3, v6, :cond_5f

    :cond_5e
    goto :goto_b1

    .line 719
    :cond_5f
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 720
    .local v2, "sign":C
    const v5, 0x36ee80

    mul-int/2addr v5, v4

    const v6, 0xea60

    mul-int/2addr v6, v1

    add-int/2addr v5, v6

    mul-int/lit16 v6, v3, 0x3e8

    add-int/2addr v5, v6

    .line 721
    .local v5, "raw":I
    const/16 v6, 0x2d

    if-ne v2, v6, :cond_74

    .line 722
    neg-int v5, v5

    .line 726
    :cond_74
    if-nez v3, :cond_8f

    .line 727
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v7, v8, v9}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "GMT%c%02d:%02d"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .local v6, "cleanId":Ljava/lang/String;
    goto :goto_ab

    .line 729
    .end local v6    # "cleanId":Ljava/lang/String;
    :cond_8f
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v2}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v7, v8, v9, v10}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "GMT%c%02d:%02d:%02d"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 732
    .restart local v6    # "cleanId":Ljava/lang/String;
    :goto_ab
    new-instance v7, Ljava/util/SimpleTimeZone;

    invoke-direct {v7, v5, v6}, Ljava/util/SimpleTimeZone;-><init>(ILjava/lang/String;)V

    return-object v7

    .line 716
    .end local v2    # "sign":C
    .end local v5    # "raw":I
    .end local v6    # "cleanId":Ljava/lang/String;
    :goto_b1
    return-object v2

    .line 711
    .end local v4    # "hour":I
    :goto_b2
    nop

    .line 712
    .local v2, "impossible":Ljava/lang/NumberFormatException;
    new-instance v4, Ljava/lang/AssertionError;

    invoke-direct {v4, v2}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v4
.end method

.method public static whitelist test-api getDefault()Ljava/util/TimeZone;
    .registers 1

    .line 777
    invoke-static {}, Ljava/util/TimeZone;->getDefaultRef()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/TimeZone;

    return-object v0
.end method

.method public static declared-synchronized greylist-max-o getDefaultRef()Ljava/util/TimeZone;
    .registers 5

    const-class v0, Ljava/util/TimeZone;

    monitor-enter v0

    .line 788
    :try_start_3
    sget-object v1, Ljava/util/TimeZone;->defaultTimeZone:Ljava/util/TimeZone;

    if-nez v1, :cond_39

    .line 789
    invoke-static {}, Ldalvik/system/RuntimeHooks;->getTimeZoneIdSupplier()Ljava/util/function/Supplier;

    move-result-object v1

    .line 790
    .local v1, "tzGetter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/String;>;"
    if-eqz v1, :cond_16

    invoke-interface {v1}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    goto :goto_17

    .line 787
    .end local v1    # "tzGetter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/String;>;"
    :catchall_14
    move-exception v1

    goto :goto_3d

    .line 790
    .restart local v1    # "tzGetter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/String;>;"
    :cond_16
    const/4 v2, 0x0

    .line 791
    .local v2, "zoneName":Ljava/lang/String;
    :goto_17
    if-eqz v2, :cond_1e

    .line 792
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    move-object v2, v3

    .line 794
    :cond_1e
    if-eqz v2, :cond_26

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_14

    if-eqz v3, :cond_33

    .line 797
    :cond_26
    :try_start_26
    const-string v3, "/etc/timezone"

    invoke-static {v3}, Llibcore/io/IoUtils;->readFileAsString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3
    :try_end_2c
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_2c} :catch_2e
    .catchall {:try_start_26 .. :try_end_2c} :catchall_14

    move-object v2, v3

    .line 802
    goto :goto_33

    .line 798
    :catch_2e
    move-exception v3

    nop

    .line 801
    .local v3, "ex":Ljava/io/IOException;
    :try_start_30
    const-string v4, "GMT"

    move-object v2, v4

    .line 804
    .end local v3    # "ex":Ljava/io/IOException;
    :cond_33
    :goto_33
    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v3

    sput-object v3, Ljava/util/TimeZone;->defaultTimeZone:Ljava/util/TimeZone;

    .line 806
    .end local v1    # "tzGetter":Ljava/util/function/Supplier;, "Ljava/util/function/Supplier<Ljava/lang/String;>;"
    .end local v2    # "zoneName":Ljava/lang/String;
    :cond_39
    sget-object v1, Ljava/util/TimeZone;->defaultTimeZone:Ljava/util/TimeZone;
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_14

    monitor-exit v0

    return-object v1

    .line 787
    :goto_3d
    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_14

    throw v1
.end method

.method private static native greylist-max-o getSystemGMTOffsetID()Ljava/lang/String;
.end method

.method private static native greylist-max-o getSystemTimeZoneID(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static declared-synchronized whitelist test-api getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;
    .registers 6
    .param p0, "id"    # Ljava/lang/String;

    const-class v0, Ljava/util/TimeZone;

    monitor-enter v0

    .line 617
    if-eqz p0, :cond_65

    .line 622
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_32

    .line 623
    const-string v1, "GMT"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 624
    sget-object v1, Ljava/util/TimeZone;->GMT:Ljava/util/TimeZone;

    invoke-virtual {v1}, Ljava/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/TimeZone;
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_1e

    monitor-exit v0

    return-object v1

    .line 616
    .end local p0    # "id":Ljava/lang/String;
    :catchall_1e
    move-exception p0

    goto :goto_6d

    .line 626
    .restart local p0    # "id":Ljava/lang/String;
    :cond_20
    :try_start_20
    const-string v1, "UTC"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_32

    .line 627
    sget-object v1, Ljava/util/TimeZone;->UTC:Ljava/util/TimeZone;

    invoke-virtual {v1}, Ljava/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/TimeZone;
    :try_end_30
    .catchall {:try_start_20 .. :try_end_30} :catchall_1e

    monitor-exit v0

    return-object v1

    .line 633
    :cond_32
    :try_start_32
    invoke-static {}, Lcom/android/i18n/timezone/ZoneInfoDb;->getInstance()Lcom/android/i18n/timezone/ZoneInfoDb;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/android/i18n/timezone/ZoneInfoDb;->makeZoneInfoData(Ljava/lang/String;)Lcom/android/i18n/timezone/ZoneInfoData;

    move-result-object v1

    .line 634
    .local v1, "zoneInfoData":Lcom/android/i18n/timezone/ZoneInfoData;
    if-nez v1, :cond_3e

    const/4 v3, 0x0

    goto :goto_42

    :cond_3e
    invoke-static {v1}, Llibcore/util/ZoneInfo;->createZoneInfo(Lcom/android/i18n/timezone/ZoneInfoData;)Llibcore/util/ZoneInfo;

    move-result-object v3

    .line 637
    .local v3, "zone":Ljava/util/TimeZone;
    :goto_42
    if-nez v3, :cond_57

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v2, :cond_57

    const-string v2, "GMT"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_57

    .line 638
    invoke-static {p0}, Ljava/util/TimeZone;->getCustomTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    move-object v3, v2

    .line 642
    :cond_57
    if-eqz v3, :cond_5b

    move-object v2, v3

    goto :goto_63

    :cond_5b
    sget-object v2, Ljava/util/TimeZone;->GMT:Ljava/util/TimeZone;

    invoke-virtual {v2}, Ljava/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/TimeZone;
    :try_end_63
    .catchall {:try_start_32 .. :try_end_63} :catchall_1e

    :goto_63
    monitor-exit v0

    return-object v2

    .line 618
    .end local v1    # "zoneInfoData":Lcom/android/i18n/timezone/ZoneInfoData;
    .end local v3    # "zone":Ljava/util/TimeZone;
    :cond_65
    :try_start_65
    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "id == null"

    invoke-direct {v1, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 616
    .end local p0    # "id":Ljava/lang/String;
    :goto_6d
    monitor-exit v0
    :try_end_6e
    .catchall {:try_start_65 .. :try_end_6e} :catchall_1e

    throw p0
.end method

.method public static whitelist test-api getTimeZone(Ljava/time/ZoneId;)Ljava/util/TimeZone;
    .registers 5
    .param p0, "zoneId"    # Ljava/time/ZoneId;

    .line 655
    invoke-virtual {p0}, Ljava/time/ZoneId;->getId()Ljava/lang/String;

    move-result-object v0

    .line 666
    .local v0, "tzid":Ljava/lang/String;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 667
    .local v1, "c":C
    const/16 v2, 0x2b

    if-eq v1, v2, :cond_11

    const/16 v2, 0x2d

    if-ne v1, v2, :cond_12

    :cond_11
    goto :goto_20

    .line 669
    :cond_12
    const/16 v2, 0x5a

    if-ne v1, v2, :cond_31

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_31

    .line 670
    const-string v0, "UTC"

    goto :goto_31

    .line 668
    :goto_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "GMT"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 672
    :cond_31
    :goto_31
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    return-object v2
.end method

.method public static declared-synchronized whitelist test-api setDefault(Ljava/util/TimeZone;)V
    .registers 6
    .param p0, "timeZone"    # Ljava/util/TimeZone;

    const-class v0, Ljava/util/TimeZone;

    monitor-enter v0

    .line 878
    :try_start_3
    invoke-static {}, Ljava/lang/System;->getSecurityManager()Ljava/lang/SecurityManager;

    move-result-object v1

    .line 879
    .local v1, "sm":Ljava/lang/SecurityManager;
    if-eqz v1, :cond_18

    .line 880
    new-instance v2, Ljava/util/PropertyPermission;

    const-string v3, "user.timezone"

    const-string v4, "write"

    invoke-direct {v2, v3, v4}, Ljava/util/PropertyPermission;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/SecurityManager;->checkPermission(Ljava/security/Permission;)V

    goto :goto_18

    .line 877
    .end local v1    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "timeZone":Ljava/util/TimeZone;
    :catchall_16
    move-exception p0

    goto :goto_29

    .line 888
    .restart local v1    # "sm":Ljava/lang/SecurityManager;
    .restart local p0    # "timeZone":Ljava/util/TimeZone;
    :cond_18
    :goto_18
    if-nez p0, :cond_1c

    const/4 v2, 0x0

    goto :goto_22

    :cond_1c
    invoke-virtual {p0}, Ljava/util/TimeZone;->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/TimeZone;

    :goto_22
    sput-object v2, Ljava/util/TimeZone;->defaultTimeZone:Ljava/util/TimeZone;

    .line 890
    invoke-static {}, Lcom/android/icu/util/ExtendedTimeZone;->clearDefaultTimeZone()V
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_16

    .line 891
    monitor-exit v0

    return-void

    .line 877
    .end local v1    # "sm":Ljava/lang/SecurityManager;
    .end local p0    # "timeZone":Ljava/util/TimeZone;
    :goto_29
    :try_start_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_16

    throw p0
.end method


# virtual methods
.method public whitelist test-api clone()Ljava/lang/Object;
    .registers 3

    .line 915
    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_4} :catch_5

    return-object v0

    .line 916
    :catch_5
    move-exception v0

    .line 917
    .local v0, "e":Ljava/lang/CloneNotSupportedException;
    new-instance v1, Ljava/lang/InternalError;

    invoke-direct {v1, v0}, Ljava/lang/InternalError;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public whitelist test-api getDSTSavings()I
    .registers 2

    .line 546
    invoke-virtual {p0}, Ljava/util/TimeZone;->useDaylightTime()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 547
    const v0, 0x36ee80

    return v0

    .line 549
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final whitelist test-api getDisplayName()Ljava/lang/String;
    .registers 4

    .line 357
    sget-object v0, Ljava/util/Locale$Category;->DISPLAY:Ljava/util/Locale$Category;

    .line 358
    invoke-static {v0}, Ljava/util/Locale;->getDefault(Ljava/util/Locale$Category;)Ljava/util/Locale;

    move-result-object v0

    .line 357
    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2, v0}, Ljava/util/TimeZone;->getDisplayName(ZILjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api getDisplayName(Ljava/util/Locale;)Ljava/lang/String;
    .registers 4
    .param p1, "locale"    # Ljava/util/Locale;

    .line 380
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1, p1}, Ljava/util/TimeZone;->getDisplayName(ZILjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final whitelist test-api getDisplayName(ZI)Ljava/lang/String;
    .registers 4
    .param p1, "daylight"    # Z
    .param p2, "style"    # I

    .line 411
    sget-object v0, Ljava/util/Locale$Category;->DISPLAY:Ljava/util/Locale$Category;

    .line 412
    invoke-static {v0}, Ljava/util/Locale;->getDefault(Ljava/util/Locale$Category;)Ljava/util/Locale;

    move-result-object v0

    .line 411
    invoke-virtual {p0, p1, p2, v0}, Ljava/util/TimeZone;->getDisplayName(ZILjava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api getDisplayName(ZILjava/util/Locale;)Ljava/lang/String;
    .registers 10
    .param p1, "daylightTime"    # Z
    .param p2, "style"    # I
    .param p3, "locale"    # Ljava/util/Locale;

    .line 441
    packed-switch p2, :pswitch_data_56

    .line 453
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Illegal style: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 448
    :pswitch_1a
    if-eqz p1, :cond_1f

    .line 449
    sget-object v0, Landroid/icu/text/TimeZoneNames$NameType;->LONG_DAYLIGHT:Landroid/icu/text/TimeZoneNames$NameType;

    goto :goto_21

    .line 450
    :cond_1f
    sget-object v0, Landroid/icu/text/TimeZoneNames$NameType;->LONG_STANDARD:Landroid/icu/text/TimeZoneNames$NameType;

    :goto_21
    nop

    .line 451
    .local v0, "nameType":Landroid/icu/text/TimeZoneNames$NameType;
    goto :goto_2c

    .line 443
    .end local v0    # "nameType":Landroid/icu/text/TimeZoneNames$NameType;
    :pswitch_23
    if-eqz p1, :cond_28

    .line 444
    sget-object v0, Landroid/icu/text/TimeZoneNames$NameType;->SHORT_DAYLIGHT:Landroid/icu/text/TimeZoneNames$NameType;

    goto :goto_2a

    .line 445
    :cond_28
    sget-object v0, Landroid/icu/text/TimeZoneNames$NameType;->SHORT_STANDARD:Landroid/icu/text/TimeZoneNames$NameType;

    :goto_2a
    nop

    .line 446
    .restart local v0    # "nameType":Landroid/icu/text/TimeZoneNames$NameType;
    nop

    .line 455
    :goto_2c
    invoke-virtual {p0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/icu/util/TimeZone;->getCanonicalID(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 456
    .local v1, "canonicalID":Ljava/lang/String;
    if-eqz v1, :cond_45

    .line 457
    invoke-static {p3}, Landroid/icu/text/TimeZoneNames;->getInstance(Ljava/util/Locale;)Landroid/icu/text/TimeZoneNames;

    move-result-object v2

    .line 458
    .local v2, "names":Landroid/icu/text/TimeZoneNames;
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 459
    .local v3, "now":J
    invoke-virtual {v2, v1, v0, v3, v4}, Landroid/icu/text/TimeZoneNames;->getDisplayName(Ljava/lang/String;Landroid/icu/text/TimeZoneNames$NameType;J)Ljava/lang/String;

    move-result-object v5

    .line 460
    .local v5, "displayName":Ljava/lang/String;
    if-eqz v5, :cond_45

    .line 461
    return-object v5

    .line 467
    .end local v2    # "names":Landroid/icu/text/TimeZoneNames;
    .end local v3    # "now":J
    .end local v5    # "displayName":Ljava/lang/String;
    :cond_45
    invoke-virtual {p0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v2

    .line 468
    .local v2, "offsetMillis":I
    if-eqz p1, :cond_50

    .line 469
    invoke-virtual {p0}, Ljava/util/TimeZone;->getDSTSavings()I

    move-result v3

    add-int/2addr v2, v3

    .line 471
    :cond_50
    const/4 v3, 0x1

    invoke-static {v3, v3, v2}, Ljava/util/TimeZone;->createGmtOffsetString(ZZI)Ljava/lang/String;

    move-result-object v3

    return-object v3

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_23
        :pswitch_1a
    .end packed-switch
.end method

.method public whitelist test-api getID()Ljava/lang/String;
    .registers 2

    .line 316
    iget-object v0, p0, Ljava/util/TimeZone;->ID:Ljava/lang/String;

    return-object v0
.end method

.method public abstract whitelist test-api getOffset(IIIIII)I
.end method

.method public whitelist test-api getOffset(J)I
    .registers 5
    .param p1, "date"    # J

    .line 243
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v0}, Ljava/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 244
    invoke-virtual {p0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    invoke-virtual {p0}, Ljava/util/TimeZone;->getDSTSavings()I

    move-result v1

    add-int/2addr v0, v1

    return v0

    .line 246
    :cond_15
    invoke-virtual {p0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    return v0
.end method

.method greylist-max-o getOffsets(J[I)I
    .registers 7
    .param p1, "date"    # J
    .param p3, "offsets"    # [I

    .line 266
    invoke-virtual {p0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    .line 267
    .local v0, "rawoffset":I
    const/4 v1, 0x0

    .line 268
    .local v1, "dstoffset":I
    new-instance v2, Ljava/util/Date;

    invoke-direct {v2, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p0, v2}, Ljava/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 269
    invoke-virtual {p0}, Ljava/util/TimeZone;->getDSTSavings()I

    move-result v1

    .line 271
    :cond_14
    if-eqz p3, :cond_1c

    .line 272
    const/4 v2, 0x0

    aput v0, p3, v2

    .line 273
    const/4 v2, 0x1

    aput v1, p3, v2

    .line 275
    :cond_1c
    add-int v2, v0, v1

    return v2
.end method

.method public abstract whitelist test-api getRawOffset()I
.end method

.method public whitelist test-api hasSameRules(Ljava/util/TimeZone;)Z
    .registers 4
    .param p1, "other"    # Ljava/util/TimeZone;

    .line 903
    if-eqz p1, :cond_18

    invoke-virtual {p0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    invoke-virtual {p1}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v1

    if-ne v0, v1, :cond_18

    .line 904
    invoke-virtual {p0}, Ljava/util/TimeZone;->useDaylightTime()Z

    move-result v0

    invoke-virtual {p1}, Ljava/util/TimeZone;->useDaylightTime()Z

    move-result v1

    if-ne v0, v1, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 903
    :goto_19
    return v0
.end method

.method public abstract whitelist test-api inDaylightTime(Ljava/util/Date;)Z
.end method

.method public whitelist test-api observesDaylightTime()Z
    .registers 2

    .line 588
    invoke-virtual {p0}, Ljava/util/TimeZone;->useDaylightTime()Z

    move-result v0

    if-nez v0, :cond_11

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {p0, v0}, Ljava/util/TimeZone;->inDaylightTime(Ljava/util/Date;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_11
    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :goto_14
    const/4 v0, 0x1

    :goto_15
    return v0
.end method

.method public whitelist test-api setID(Ljava/lang/String;)V
    .registers 3
    .param p1, "ID"    # Ljava/lang/String;

    .line 330
    if-eqz p1, :cond_5

    .line 333
    iput-object p1, p0, Ljava/util/TimeZone;->ID:Ljava/lang/String;

    .line 334
    return-void

    .line 331
    :cond_5
    new-instance v0, Ljava/lang/NullPointerException;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0
.end method

.method public abstract whitelist test-api setRawOffset(I)V
.end method

.method public whitelist test-api toZoneId()Ljava/time/ZoneId;
    .registers 3

    .line 684
    invoke-virtual {p0}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/time/ZoneId;->SHORT_IDS:Ljava/util/Map;

    invoke-static {v0, v1}, Ljava/time/ZoneId;->of(Ljava/lang/String;Ljava/util/Map;)Ljava/time/ZoneId;

    move-result-object v0

    return-object v0
.end method

.method public abstract whitelist test-api useDaylightTime()Z
.end method
