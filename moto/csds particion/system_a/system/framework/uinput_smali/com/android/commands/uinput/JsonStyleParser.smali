.class public Lcom/android/commands/uinput/JsonStyleParser;
.super Ljava/lang/Object;
.source "JsonStyleParser.java"

# interfaces
.implements Lcom/android/commands/uinput/EventParser;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "UinputJsonStyleParser"


# instance fields
.field private mReader:Landroid/util/JsonReader;


# direct methods
.method public static synthetic $r8$lambda$2_Wr8z5f27etLv8w-xN9qGmaLXs(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$4()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$G4oxjwC2N0Cls3RvJCjmuwRmveQ(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$7()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$GfsfTxfop_Ip2IhqgxSzl_1mYyc(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$2()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$JMpq_zwHbMF8WEmUMuNqMGoo7j8(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$6()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$JXLSfn6lkmzmarLG1ift2Um7P80(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$8()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$NboSkIHdmYoo53HpFyLRgVDumls(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevInputProp()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$SEwU6aD_sLDk9lKBthU3Dv7GgzA(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventType()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$T0_Sf5hm4XJfvTFL43Q-fJcVoZc(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$5()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$aJlHZr9tyd0Z8JzpbFUzA5wT8xE(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$3()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$fwiR-xSM-8z5xMWkzx4F2T8j6a0(Lcom/android/commands/uinput/JsonStyleParser;)I
    .registers 1

    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->lambda$readDataForControlCode$9()I

    move-result p0

    return p0
.end method

.method public constructor <init>(Ljava/io/Reader;)V
    .registers 4
    .param p1, "in"    # Ljava/io/Reader;

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/util/JsonReader;

    invoke-direct {v0, p1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    iput-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    .line 45
    iget-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/util/JsonReader;->setLenient(Z)V

    .line 46
    return-void
.end method

.method private consumeRemainingElements()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 361
    nop

    :goto_1
    iget-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 362
    iget-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1

    .line 364
    :cond_f
    return-void
.end method

.method private static error(Ljava/lang/String;Ljava/lang/Exception;)V
    .registers 4
    .param p0, "msg"    # Ljava/lang/String;
    .param p1, "e"    # Ljava/lang/Exception;

    .line 367
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    invoke-virtual {v0, p0}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 368
    const-string v0, "UinputJsonStyleParser"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    if-eqz p1, :cond_13

    .line 370
    invoke-static {p1}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    :cond_13
    return-void
.end method

.method private synthetic lambda$readDataForControlCode$2()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 250
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$3()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 251
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$4()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 252
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$5()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 253
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$6()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 254
    const/16 v0, 0x11

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$7()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    const/16 v0, 0x12

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$8()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 256
    const/16 v0, 0x15

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$readDataForControlCode$9()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 257
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v0

    return v0
.end method

.method static synthetic lambda$readEvdevEventCode$10(ILjava/lang/String;)Ljava/lang/Integer;
    .registers 3
    .param p0, "type"    # I
    .param p1, "str"    # Ljava/lang/String;

    .line 353
    invoke-static {p0, p1}, Lcom/android/commands/uinput/Device;->getEvdevEventCodeByLabel(ILjava/lang/String;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method static synthetic lambda$readInt$0(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3
    .param p0, "str"    # Ljava/lang/String;

    .line 151
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Encountered malformed data. Expected int."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic lambda$readUinputControlCode$1(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 3
    .param p0, "controlTypeStr"    # Ljava/lang/String;

    .line 233
    :try_start_0
    invoke-static {p0}, Lcom/android/commands/uinput/Event$UinputControlCode;->valueOf(Ljava/lang/String;)Lcom/android/commands/uinput/Event$UinputControlCode;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/commands/uinput/Event$UinputControlCode;->getValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0
    :try_end_c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_c} :catch_d

    return-object v0

    .line 234
    :catch_d
    move-exception v0

    .line 235
    .local v0, "ex":Ljava/lang/IllegalArgumentException;
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method private readAbsInfo()Lsrc/com/android/commands/uinput/InputAbsInfo;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 284
    new-instance v0, Lsrc/com/android/commands/uinput/InputAbsInfo;

    invoke-direct {v0}, Lsrc/com/android/commands/uinput/InputAbsInfo;-><init>()V

    .line 286
    .local v0, "absInfo":Lsrc/com/android/commands/uinput/InputAbsInfo;
    :try_start_5
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 287
    :goto_a
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ad

    .line 288
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    .line 289
    .local v1, "name":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_c6

    :cond_1f
    goto :goto_5c

    :sswitch_20
    const-string v2, "minimum"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x1

    goto :goto_5d

    :sswitch_2a
    const-string v2, "maximum"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x2

    goto :goto_5d

    :sswitch_34
    const-string v2, "value"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x0

    goto :goto_5d

    :sswitch_3e
    const-string v2, "fuzz"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x3

    goto :goto_5d

    :sswitch_48
    const-string v2, "flat"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x4

    goto :goto_5d

    :sswitch_52
    const-string v2, "resolution"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v2, 0x5

    goto :goto_5d

    :goto_5c
    const/4 v2, -0x1

    :goto_5d
    packed-switch v2, :pswitch_data_e0

    .line 297
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    goto :goto_8f

    .line 295
    :pswitch_64
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    iput v2, v0, Lsrc/com/android/commands/uinput/InputAbsInfo;->resolution:I

    goto :goto_8d

    .line 294
    :pswitch_6b
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    iput v2, v0, Lsrc/com/android/commands/uinput/InputAbsInfo;->flat:I

    goto :goto_8d

    .line 293
    :pswitch_72
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    iput v2, v0, Lsrc/com/android/commands/uinput/InputAbsInfo;->fuzz:I

    goto :goto_8d

    .line 292
    :pswitch_79
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    iput v2, v0, Lsrc/com/android/commands/uinput/InputAbsInfo;->maximum:I

    goto :goto_8d

    .line 291
    :pswitch_80
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    iput v2, v0, Lsrc/com/android/commands/uinput/InputAbsInfo;->minimum:I

    goto :goto_8d

    .line 290
    :pswitch_87
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    iput v2, v0, Lsrc/com/android/commands/uinput/InputAbsInfo;->value:I

    .line 302
    .end local v1    # "name":Ljava/lang/String;
    :goto_8d
    goto/16 :goto_a

    .line 298
    .restart local v1    # "name":Ljava/lang/String;
    :goto_8f
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endObject()V

    .line 299
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid key in abs info: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "absInfo":Lsrc/com/android/commands/uinput/InputAbsInfo;
    .end local p0    # "this":Lcom/android/commands/uinput/JsonStyleParser;
    throw v2

    .line 303
    .end local v1    # "name":Ljava/lang/String;
    .restart local v0    # "absInfo":Lsrc/com/android/commands/uinput/InputAbsInfo;
    .restart local p0    # "this":Lcom/android/commands/uinput/JsonStyleParser;
    :cond_ad
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V
    :try_end_b2
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_b2} :catch_b4
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_b2} :catch_b4

    .line 308
    nop

    .line 309
    return-object v0

    .line 304
    :catch_b4
    move-exception v1

    .line 305
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    .line 306
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endObject()V

    .line 307
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Encountered malformed data."

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    nop

    :sswitch_data_c6
    .sparse-switch
        -0x5f5e8754 -> :sswitch_52
        0x2fff79 -> :sswitch_48
        0x30244f -> :sswitch_3e
        0x6ac9171 -> :sswitch_34
        0x3259b620 -> :sswitch_2a
        0x3f73900e -> :sswitch_20
    .end sparse-switch

    :pswitch_data_e0
    .packed-switch 0x0
        :pswitch_87
        :pswitch_80
        :pswitch_79
        :pswitch_72
        :pswitch_6b
        :pswitch_64
    .end packed-switch
.end method

.method private readAbsInfoArray()Landroid/util/SparseArray;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "Lsrc/com/android/commands/uinput/InputAbsInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 314
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 316
    .local v0, "infoArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lsrc/com/android/commands/uinput/InputAbsInfo;>;"
    :try_start_5
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 317
    :goto_a
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_81

    .line 318
    const/4 v1, 0x0

    .line 319
    .local v1, "type":I
    const/4 v2, 0x0

    .line 320
    .local v2, "absInfo":Lsrc/com/android/commands/uinput/InputAbsInfo;
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginObject()V

    .line 321
    :goto_19
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_76

    .line 322
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v3

    .line 323
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_9a

    :cond_2e
    goto :goto_43

    :sswitch_2f
    const-string v4, "info"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v4, 0x1

    goto :goto_44

    :sswitch_39
    const-string v4, "code"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v4, 0x0

    goto :goto_44

    :goto_43
    const/4 v4, -0x1

    :goto_44
    packed-switch v4, :pswitch_data_a4

    .line 327
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    goto :goto_58

    .line 325
    :pswitch_4b
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readAbsInfo()Lsrc/com/android/commands/uinput/InputAbsInfo;

    move-result-object v4

    move-object v2, v4

    goto :goto_57

    .line 324
    :pswitch_51
    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v4

    move v1, v4

    .line 333
    .end local v3    # "name":Ljava/lang/String;
    :goto_57
    goto :goto_19

    .line 328
    .restart local v3    # "name":Ljava/lang/String;
    :goto_58
    iget-object v4, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v4}, Landroid/util/JsonReader;->endObject()V

    .line 329
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid key in abs info array: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "infoArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lsrc/com/android/commands/uinput/InputAbsInfo;>;"
    .end local p0    # "this":Lcom/android/commands/uinput/JsonStyleParser;
    throw v4

    .line 334
    .end local v3    # "name":Ljava/lang/String;
    .restart local v0    # "infoArray":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lsrc/com/android/commands/uinput/InputAbsInfo;>;"
    .restart local p0    # "this":Lcom/android/commands/uinput/JsonStyleParser;
    :cond_76
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->endObject()V

    .line 335
    if-eqz v2, :cond_80

    .line 336
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 338
    .end local v1    # "type":I
    .end local v2    # "absInfo":Lsrc/com/android/commands/uinput/InputAbsInfo;
    :cond_80
    goto :goto_a

    .line 339
    :cond_81
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V
    :try_end_86
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_86} :catch_88
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_86} :catch_88

    .line 344
    nop

    .line 345
    return-object v0

    .line 340
    :catch_88
    move-exception v1

    .line 341
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    .line 342
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endArray()V

    .line 343
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Encountered malformed data."

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    nop

    :sswitch_data_9a
    .sparse-switch
        0x2eaded -> :sswitch_39
        0x3164ae -> :sswitch_2f
    .end sparse-switch

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_51
        :pswitch_4b
    .end packed-switch
.end method

.method private readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;
    .registers 6
    .param p1, "nextValueReader"    # Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 268
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 270
    .local v0, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :try_start_5
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 271
    :goto_a
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 272
    invoke-interface {p1}, Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;->readNextValue()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 274
    :cond_1e
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V
    :try_end_23
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_23} :catch_25
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_23} :catch_25

    .line 279
    nop

    .line 280
    return-object v0

    .line 275
    :catch_25
    move-exception v1

    .line 276
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    .line 277
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endArray()V

    .line 278
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Encountered malformed data."

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private readBus()I
    .registers 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 156
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    .line 158
    .local v1, "val":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    const/16 v4, 0x16

    const/16 v5, 0x15

    const/16 v6, 0x14

    const/16 v7, 0x13

    const/16 v8, 0x12

    const/16 v9, 0x11

    const/16 v10, 0x10

    const/4 v11, 0x6

    const/4 v12, 0x5

    const/4 v13, 0x4

    const/4 v14, 0x3

    const/4 v15, 0x2

    const/16 v16, 0x1

    sparse-switch v3, :sswitch_data_17c

    :cond_28
    goto/16 :goto_127

    :sswitch_2a
    const-string v3, "VIRTUAL"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v12

    goto/16 :goto_128

    :sswitch_35
    const-string v3, "BLUETOOTH"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v13

    goto/16 :goto_128

    :sswitch_40
    const-string v3, "XTKBD"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0x8

    goto/16 :goto_128

    :sswitch_4c
    const-string v3, "RS232"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0x9

    goto/16 :goto_128

    :sswitch_58
    const-string v3, "I8042"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/4 v2, 0x7

    goto/16 :goto_128

    :sswitch_63
    const-string v3, "ATARI"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v9

    goto/16 :goto_128

    :sswitch_6e
    const-string v3, "AMIGA"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0xc

    goto/16 :goto_128

    :sswitch_7a
    const-string v3, "HOST"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0xf

    goto/16 :goto_128

    :sswitch_86
    const-string v3, "USB"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v15

    goto/16 :goto_128

    :sswitch_91
    const-string v3, "SPI"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v8

    goto/16 :goto_128

    :sswitch_9c
    const-string v3, "RMI"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v7

    goto/16 :goto_128

    :sswitch_a7
    const-string v3, "PCI"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/4 v2, 0x0

    goto/16 :goto_128

    :sswitch_b2
    const-string v3, "ISA"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v11

    goto/16 :goto_128

    :sswitch_bd
    const-string v3, "I2C"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0xe

    goto/16 :goto_128

    :sswitch_c9
    const-string v3, "HIL"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v14

    goto :goto_128

    :sswitch_d3
    const-string v3, "GSC"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v10

    goto :goto_128

    :sswitch_dd
    const-string v3, "CEC"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v6

    goto :goto_128

    :sswitch_e7
    const-string v3, "ADB"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0xd

    goto :goto_128

    :sswitch_f2
    const-string v3, "PARPORT"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0xb

    goto :goto_128

    :sswitch_fd
    const-string v3, "AMD_SFH"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v4

    goto :goto_128

    :sswitch_107
    const-string v3, "INTEL_ISHTP"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move v2, v5

    goto :goto_128

    :sswitch_111
    const-string v3, "GAMEPORT"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    const/16 v2, 0xa

    goto :goto_128

    :sswitch_11c
    const-string v3, "ISAPNP"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_28

    move/from16 v2, v16

    goto :goto_128

    :goto_127
    const/4 v2, -0x1

    :goto_128
    packed-switch v2, :pswitch_data_1da

    .line 182
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Invalid bus ID "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 181
    :pswitch_144
    const/16 v4, 0x20

    goto :goto_17b

    .line 180
    :pswitch_147
    const/16 v4, 0x1f

    goto :goto_17b

    .line 179
    :pswitch_14a
    const/16 v4, 0x1e

    goto :goto_17b

    .line 178
    :pswitch_14d
    const/16 v4, 0x1d

    goto :goto_17b

    .line 177
    :pswitch_150
    const/16 v4, 0x1c

    goto :goto_17b

    .line 176
    :pswitch_153
    const/16 v4, 0x1b

    goto :goto_17b

    .line 175
    :pswitch_156
    const/16 v4, 0x1a

    goto :goto_17b

    .line 174
    :pswitch_159
    const/16 v4, 0x19

    goto :goto_17b

    .line 173
    :pswitch_15c
    const/16 v4, 0x18

    goto :goto_17b

    .line 172
    :pswitch_15f
    const/16 v4, 0x17

    goto :goto_17b

    .line 171
    :pswitch_162
    goto :goto_17b

    .line 170
    :pswitch_163
    move v4, v5

    goto :goto_17b

    .line 169
    :pswitch_165
    move v4, v6

    goto :goto_17b

    .line 168
    :pswitch_167
    move v4, v7

    goto :goto_17b

    .line 167
    :pswitch_169
    move v4, v8

    goto :goto_17b

    .line 166
    :pswitch_16b
    move v4, v9

    goto :goto_17b

    .line 165
    :pswitch_16d
    move v4, v10

    goto :goto_17b

    .line 164
    :pswitch_16f
    move v4, v11

    goto :goto_17b

    .line 163
    :pswitch_171
    move v4, v12

    goto :goto_17b

    .line 162
    :pswitch_173
    move v4, v13

    goto :goto_17b

    .line 161
    :pswitch_175
    move v4, v14

    goto :goto_17b

    .line 160
    :pswitch_177
    move v4, v15

    goto :goto_17b

    .line 159
    :pswitch_179
    move/from16 v4, v16

    .line 158
    :goto_17b
    return v4

    :sswitch_data_17c
    .sparse-switch
        -0x7ebdd9a5 -> :sswitch_11c
        -0x3ac0748d -> :sswitch_111
        -0x1ba1896f -> :sswitch_107
        -0xa3b1ed2 -> :sswitch_fd
        -0x479637e -> :sswitch_f2
        0xfc7f -> :sswitch_e7
        0x10421 -> :sswitch_dd
        0x114d7 -> :sswitch_d3
        0x1176b -> :sswitch_c9
        0x1185a -> :sswitch_bd
        0x11c57 -> :sswitch_b2
        0x134b6 -> :sswitch_a7
        0x13d6e -> :sswitch_9c
        0x1418c -> :sswitch_91
        0x14964 -> :sswitch_86
        0x21eda8 -> :sswitch_7a
        0x3b81337 -> :sswitch_6e
        0x3bb2525 -> :sswitch_63
        0x41ee33f -> :sswitch_58
        0x4aa0430 -> :sswitch_4c
        0x4ff6551 -> :sswitch_40
        0x1b72d28e -> :sswitch_35
        0x4694aaeb -> :sswitch_2a
    .end sparse-switch

    :pswitch_data_1da
    .packed-switch 0x0
        :pswitch_179
        :pswitch_177
        :pswitch_175
        :pswitch_173
        :pswitch_171
        :pswitch_16f
        :pswitch_16d
        :pswitch_16b
        :pswitch_169
        :pswitch_167
        :pswitch_165
        :pswitch_163
        :pswitch_162
        :pswitch_15f
        :pswitch_15c
        :pswitch_159
        :pswitch_156
        :pswitch_153
        :pswitch_150
        :pswitch_14d
        :pswitch_14a
        :pswitch_147
        :pswitch_144
    .end packed-switch
.end method

.method private readCommand()Lcom/android/commands/uinput/Event$Command;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    iget-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    .line 96
    .local v0, "commandStr":Ljava/lang/String;
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_78

    :cond_13
    goto :goto_46

    :sswitch_14
    const-string v2, "delay"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x1

    goto :goto_47

    :sswitch_1e
    const-string v2, "sync"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x3

    goto :goto_47

    :sswitch_28
    const-string v2, "register"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x0

    goto :goto_47

    :sswitch_32
    const-string v2, "inject"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x2

    goto :goto_47

    :sswitch_3c
    const-string v2, "updatetimebase"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    const/4 v1, 0x4

    goto :goto_47

    :goto_46
    const/4 v1, -0x1

    :goto_47
    packed-switch v1, :pswitch_data_8e

    .line 102
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid command \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 101
    :pswitch_69
    sget-object v1, Lcom/android/commands/uinput/Event$Command;->UPDATE_TIME_BASE:Lcom/android/commands/uinput/Event$Command;

    goto :goto_77

    .line 100
    :pswitch_6c
    sget-object v1, Lcom/android/commands/uinput/Event$Command;->SYNC:Lcom/android/commands/uinput/Event$Command;

    goto :goto_77

    .line 99
    :pswitch_6f
    sget-object v1, Lcom/android/commands/uinput/Event$Command;->INJECT:Lcom/android/commands/uinput/Event$Command;

    goto :goto_77

    .line 98
    :pswitch_72
    sget-object v1, Lcom/android/commands/uinput/Event$Command;->DELAY:Lcom/android/commands/uinput/Event$Command;

    goto :goto_77

    .line 97
    :pswitch_75
    sget-object v1, Lcom/android/commands/uinput/Event$Command;->REGISTER:Lcom/android/commands/uinput/Event$Command;

    .line 96
    :goto_77
    return-object v1

    :sswitch_data_78
    .sparse-switch
        -0x4bc87519 -> :sswitch_3c
        -0x4693566f -> :sswitch_32
        -0x2923d15d -> :sswitch_28
        0x361a9b -> :sswitch_1e
        0x5b0b983 -> :sswitch_14
    .end sparse-switch

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
    .end packed-switch
.end method

.method private readConfiguration()Landroid/util/SparseArray;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 188
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 190
    .local v0, "configuration":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    :try_start_5
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 191
    :goto_a
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b7

    .line 192
    const/4 v1, 0x0

    .line 193
    .local v1, "controlCode":Lcom/android/commands/uinput/Event$UinputControlCode;
    const/4 v2, 0x0

    .line 194
    .local v2, "data":Ljava/util/stream/IntStream;
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginObject()V

    .line 195
    :goto_19
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_88

    .line 196
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v3

    .line 197
    .local v3, "name":Ljava/lang/String;
    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_d0

    :cond_2e
    goto :goto_43

    :sswitch_2f
    const-string v4, "type"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v4, 0x0

    goto :goto_44

    :sswitch_39
    const-string v4, "data"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e

    const/4 v4, 0x1

    goto :goto_44

    :goto_43
    const/4 v4, -0x1

    :goto_44
    packed-switch v4, :pswitch_data_da

    .line 208
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    goto :goto_6a

    .line 202
    :pswitch_4b
    const-string v4, "Configuration \'type\' must be specified before \'data\'."

    invoke-static {v1, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 204
    invoke-direct {p0, v1}, Lcom/android/commands/uinput/JsonStyleParser;->readDataForControlCode(Lcom/android/commands/uinput/Event$UinputControlCode;)Ljava/util/List;

    move-result-object v4

    .line 205
    invoke-interface {v4}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda1;

    invoke-direct {v5}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v4

    move-object v2, v4

    .line 206
    goto :goto_69

    .line 199
    :pswitch_63
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readUinputControlCode()Lcom/android/commands/uinput/Event$UinputControlCode;

    move-result-object v4

    move-object v1, v4

    .line 200
    nop

    .line 213
    .end local v3    # "name":Ljava/lang/String;
    :goto_69
    goto :goto_19

    .line 209
    .restart local v3    # "name":Ljava/lang/String;
    :goto_6a
    iget-object v4, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v4}, Landroid/util/JsonReader;->endObject()V

    .line 210
    new-instance v4, Ljava/lang/IllegalStateException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Invalid key in device configuration: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "configuration":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .end local p0    # "this":Lcom/android/commands/uinput/JsonStyleParser;
    throw v4

    .line 214
    .end local v3    # "name":Ljava/lang/String;
    .restart local v0    # "configuration":Landroid/util/SparseArray;, "Landroid/util/SparseArray<[I>;"
    .restart local p0    # "this":Lcom/android/commands/uinput/JsonStyleParser;
    :cond_88
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->endObject()V

    .line 215
    if-eqz v1, :cond_b5

    if-eqz v2, :cond_b5

    .line 216
    invoke-virtual {v1}, Lcom/android/commands/uinput/Event$UinputControlCode;->getValue()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 217
    .local v3, "existing":[I
    invoke-virtual {v1}, Lcom/android/commands/uinput/Event$UinputControlCode;->getValue()I

    move-result v4

    if-nez v3, :cond_a6

    invoke-interface {v2}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v5

    goto :goto_b2

    .line 218
    :cond_a6
    invoke-static {v3}, Ljava/util/stream/IntStream;->of([I)Ljava/util/stream/IntStream;

    move-result-object v5

    invoke-static {v5, v2}, Ljava/util/stream/IntStream;->concat(Ljava/util/stream/IntStream;Ljava/util/stream/IntStream;)Ljava/util/stream/IntStream;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v5

    .line 217
    :goto_b2
    invoke-virtual {v0, v4, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 220
    .end local v1    # "controlCode":Lcom/android/commands/uinput/Event$UinputControlCode;
    .end local v2    # "data":Ljava/util/stream/IntStream;
    .end local v3    # "existing":[I
    :cond_b5
    goto/16 :goto_a

    .line 221
    :cond_b7
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V
    :try_end_bc
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_bc} :catch_be
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_bc} :catch_be

    .line 226
    nop

    .line 227
    return-object v0

    .line 222
    :catch_be
    move-exception v1

    .line 223
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    .line 224
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endArray()V

    .line 225
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Encountered malformed data."

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    nop

    :sswitch_data_d0
    .sparse-switch
        0x2eefaa -> :sswitch_39
        0x368f3a -> :sswitch_2f
    .end sparse-switch

    :pswitch_data_da
    .packed-switch 0x0
        :pswitch_63
        :pswitch_4b
    .end packed-switch
.end method

.method private readDataForControlCode(Lcom/android/commands/uinput/Event$UinputControlCode;)Ljava/util/List;
    .registers 4
    .param p1, "controlCode"    # Lcom/android/commands/uinput/Event$UinputControlCode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/commands/uinput/Event$UinputControlCode;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 248
    sget-object v0, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$com$android$commands$uinput$Event$UinputControlCode:[I

    invoke-virtual {p1}, Lcom/android/commands/uinput/Event$UinputControlCode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_76

    new-instance v0, Ljava/lang/IncompatibleClassChangeError;

    invoke-direct {v0}, Ljava/lang/IncompatibleClassChangeError;-><init>()V

    throw v0

    .line 258
    :pswitch_11
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda15;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 257
    :pswitch_1b
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda14;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 256
    :pswitch_25
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda13;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 255
    :pswitch_2f
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda12;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 254
    :pswitch_39
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda11;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 253
    :pswitch_43
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda10;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 252
    :pswitch_4d
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda9;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 251
    :pswitch_57
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda8;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 250
    :pswitch_61
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda7;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_74

    .line 249
    :pswitch_6b
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda6;-><init>(Lcom/android/commands/uinput/JsonStyleParser;)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readArrayAsInts(Lcom/android/commands/uinput/JsonStyleParser$IntValueReader;)Ljava/util/ArrayList;

    move-result-object v0

    .line 248
    :goto_74
    return-object v0

    nop

    :pswitch_data_76
    .packed-switch 0x1
        :pswitch_6b
        :pswitch_61
        :pswitch_57
        :pswitch_4d
        :pswitch_43
        :pswitch_39
        :pswitch_2f
        :pswitch_25
        :pswitch_1b
        :pswitch_11
    .end packed-switch
.end method

.method private readEvdevEventCode(I)I
    .registers 3
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readValueAsInt(Ljava/util/function/Function;)I

    move-result v0

    return v0
.end method

.method private readEvdevEventType()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 349
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda3;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readValueAsInt(Ljava/util/function/Function;)I

    move-result v0

    return v0
.end method

.method private readEvdevInputProp()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 357
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda2;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readValueAsInt(Ljava/util/function/Function;)I

    move-result v0

    return v0
.end method

.method private readInjectedEvents()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 109
    .local v0, "data":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Integer;>;"
    :try_start_5
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 110
    :goto_a
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    .line 113
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventType()I

    move-result v1

    .line 114
    .local v1, "type":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 115
    invoke-direct {p0, v1}, Lcom/android/commands/uinput/JsonStyleParser;->readEvdevEventCode(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 116
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 117
    nop

    .end local v1    # "type":I
    goto :goto_a

    .line 118
    :cond_35
    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V
    :try_end_3a
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_3a} :catch_3c
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_3a} :catch_3c

    .line 123
    nop

    .line 124
    return-object v0

    .line 119
    :catch_3c
    move-exception v1

    .line 120
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    .line 121
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endArray()V

    .line 122
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Encountered malformed data."

    invoke-direct {v2, v3, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private readInt()I
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 150
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda4;

    invoke-direct {v0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda4;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readValueAsInt(Ljava/util/function/Function;)I

    move-result v0

    return v0
.end method

.method private readUinputControlCode()Lcom/android/commands/uinput/Event$UinputControlCode;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    new-instance v0, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda5;-><init>()V

    invoke-direct {p0, v0}, Lcom/android/commands/uinput/JsonStyleParser;->readValueAsInt(Ljava/util/function/Function;)I

    move-result v0

    .line 238
    .local v0, "code":I
    invoke-static {}, Lcom/android/commands/uinput/Event$UinputControlCode;->values()[Lcom/android/commands/uinput/Event$UinputControlCode;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_f
    if-ge v3, v2, :cond_1d

    aget-object v4, v1, v3

    .line 239
    .local v4, "controlCode":Lcom/android/commands/uinput/Event$UinputControlCode;
    invoke-virtual {v4}, Lcom/android/commands/uinput/Event$UinputControlCode;->getValue()I

    move-result v5

    if-ne v5, v0, :cond_1a

    .line 240
    return-object v4

    .line 238
    .end local v4    # "controlCode":Lcom/android/commands/uinput/Event$UinputControlCode;
    :cond_1a
    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    .line 243
    :cond_1d
    const/4 v1, 0x0

    return-object v1
.end method

.method private readValueAsInt(Ljava/util/function/Function;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Function<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)I"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 128
    .local p1, "stringToInt":Ljava/util/function/Function;, "Ljava/util/function/Function<Ljava/lang/String;Ljava/lang/Integer;>;"
    sget-object v0, Lcom/android/commands/uinput/JsonStyleParser$1;->$SwitchMap$android$util$JsonToken:[I

    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v1

    invoke-virtual {v1}, Landroid/util/JsonToken;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_3c

    .line 143
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Encountered malformed data. Expected int or string."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 133
    :pswitch_19
    iget-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    .line 136
    .local v0, "str":Ljava/lang/String;
    :try_start_1f
    invoke-static {v0}, Ljava/lang/Integer;->decode(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1
    :try_end_27
    .catch Ljava/lang/NumberFormatException; {:try_start_1f .. :try_end_27} :catch_28

    return v1

    .line 137
    :catch_28
    move-exception v1

    .line 139
    .local v1, "e":Ljava/lang/NumberFormatException;
    invoke-interface {p1, v0}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    return v2

    .line 130
    .end local v0    # "str":Ljava/lang/String;
    .end local v1    # "e":Ljava/lang/NumberFormatException;
    :pswitch_34
    iget-object v0, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v0}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    return v0

    nop

    :pswitch_data_3c
    .packed-switch 0x1
        :pswitch_34
        :pswitch_19
    .end packed-switch
.end method


# virtual methods
.method public getNextEvent()Lcom/android/commands/uinput/Event;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 52
    const/4 v0, 0x0

    .line 53
    .local v0, "e":Lcom/android/commands/uinput/Event;
    :goto_1
    if-nez v0, :cond_167

    iget-object v1, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v1

    sget-object v2, Landroid/util/JsonToken;->END_DOCUMENT:Landroid/util/JsonToken;

    if-eq v1, v2, :cond_167

    .line 54
    new-instance v1, Lcom/android/commands/uinput/Event$Builder;

    invoke-direct {v1}, Lcom/android/commands/uinput/Event$Builder;-><init>()V

    .line 56
    .local v1, "eb":Lcom/android/commands/uinput/Event$Builder;
    :try_start_12
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->beginObject()V

    .line 57
    :goto_17
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14b

    .line 58
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v2

    .line 59
    .local v2, "name":Ljava/lang/String;
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_168

    :cond_2c
    goto/16 :goto_b8

    :sswitch_2e
    const-string v3, "configuration"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x7

    goto/16 :goto_b9

    :sswitch_39
    const-string v3, "abs_info"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/16 v3, 0x9

    goto/16 :goto_b9

    :sswitch_45
    const-string v3, "ff_effects_max"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/16 v3, 0x8

    goto/16 :goto_b9

    :sswitch_51
    const-string v3, "command"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x1

    goto :goto_b9

    :sswitch_5b
    const-string v3, "syncToken"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/16 v3, 0xc

    goto :goto_b9

    :sswitch_66
    const-string v3, "port"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/16 v3, 0xb

    goto :goto_b9

    :sswitch_71
    const-string v3, "name"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x2

    goto :goto_b9

    :sswitch_7b
    const-string v3, "vid"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x3

    goto :goto_b9

    :sswitch_85
    const-string v3, "pid"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x4

    goto :goto_b9

    :sswitch_8f
    const-string v3, "bus"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x5

    goto :goto_b9

    :sswitch_99
    const-string v3, "id"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x0

    goto :goto_b9

    :sswitch_a3
    const-string v3, "events"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/4 v3, 0x6

    goto :goto_b9

    :sswitch_ad
    const-string v3, "duration"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    const/16 v3, 0xa

    goto :goto_b9

    :goto_b8
    const/4 v3, -0x1

    :goto_b9
    packed-switch v3, :pswitch_data_19e

    .line 78
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    goto/16 :goto_146

    .line 77
    :pswitch_c0
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setSyncToken(Ljava/lang/String;)V

    goto/16 :goto_149

    .line 76
    :pswitch_cb
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setInputPort(Ljava/lang/String;)V

    goto/16 :goto_149

    .line 75
    :pswitch_d6
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v3

    int-to-long v3, v3

    const-wide/32 v5, 0xf4240

    mul-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Lcom/android/commands/uinput/Event$Builder;->setDurationNanos(J)V

    goto :goto_149

    .line 73
    :pswitch_e3
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readAbsInfoArray()Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setAbsInfo(Landroid/util/SparseArray;)V

    goto :goto_149

    .line 72
    :pswitch_eb
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setFfEffectsMax(I)V

    goto :goto_149

    .line 71
    :pswitch_f3
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readConfiguration()Landroid/util/SparseArray;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setConfiguration(Landroid/util/SparseArray;)V

    goto :goto_149

    .line 67
    :pswitch_fb
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInjectedEvents()Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/android/commands/uinput/JsonStyleParser$$ExternalSyntheticLambda1;-><init>()V

    .line 68
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v3

    .line 69
    .local v3, "injections":[I
    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setInjections([I)V

    .line 70
    .end local v3    # "injections":[I
    goto :goto_149

    .line 65
    :pswitch_114
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readBus()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setBusId(I)V

    goto :goto_149

    .line 64
    :pswitch_11c
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setProductId(I)V

    goto :goto_149

    .line 63
    :pswitch_124
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setVendorId(I)V

    goto :goto_149

    .line 62
    :pswitch_12c
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setName(Ljava/lang/String;)V

    goto :goto_149

    .line 61
    :pswitch_136
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readCommand()Lcom/android/commands/uinput/Event$Command;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setCommand(Lcom/android/commands/uinput/Event$Command;)V

    goto :goto_149

    .line 60
    :pswitch_13e
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->readInt()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/commands/uinput/Event$Builder;->setId(I)V

    goto :goto_149

    .line 78
    :goto_146
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    .line 80
    .end local v2    # "name":Ljava/lang/String;
    :goto_149
    goto/16 :goto_17

    .line 81
    :cond_14b
    iget-object v2, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v2}, Landroid/util/JsonReader;->endObject()V
    :try_end_150
    .catch Ljava/lang/IllegalStateException; {:try_start_12 .. :try_end_150} :catch_157

    .line 87
    nop

    .line 88
    invoke-virtual {v1}, Lcom/android/commands/uinput/Event$Builder;->build()Lcom/android/commands/uinput/Event;

    move-result-object v0

    .line 89
    .end local v1    # "eb":Lcom/android/commands/uinput/Event$Builder;
    goto/16 :goto_1

    .line 82
    .restart local v1    # "eb":Lcom/android/commands/uinput/Event$Builder;
    :catch_157
    move-exception v2

    .line 83
    .local v2, "ex":Ljava/lang/IllegalStateException;
    const-string v3, "Error reading in object, ignoring."

    invoke-static {v3, v2}, Lcom/android/commands/uinput/JsonStyleParser;->error(Ljava/lang/String;Ljava/lang/Exception;)V

    .line 84
    invoke-direct {p0}, Lcom/android/commands/uinput/JsonStyleParser;->consumeRemainingElements()V

    .line 85
    iget-object v3, p0, Lcom/android/commands/uinput/JsonStyleParser;->mReader:Landroid/util/JsonReader;

    invoke-virtual {v3}, Landroid/util/JsonReader;->endObject()V

    .line 86
    goto/16 :goto_1

    .line 91
    .end local v1    # "eb":Lcom/android/commands/uinput/Event$Builder;
    .end local v2    # "ex":Ljava/lang/IllegalStateException;
    :cond_167
    return-object v0

    :sswitch_data_168
    .sparse-switch
        -0x76bbb26c -> :sswitch_ad
        -0x4cf81ee7 -> :sswitch_a3
        0xd1b -> :sswitch_99
        0x17e80 -> :sswitch_8f
        0x1b18b -> :sswitch_85
        0x1c811 -> :sswitch_7b
        0x337a8b -> :sswitch_71
        0x349881 -> :sswitch_66
        0x1cdd181e -> :sswitch_5b
        0x38a5df4b -> :sswitch_51
        0x459447a8 -> :sswitch_45
        0x661e1c5b -> :sswitch_39
        0x733374f6 -> :sswitch_2e
    .end sparse-switch

    :pswitch_data_19e
    .packed-switch 0x0
        :pswitch_13e
        :pswitch_136
        :pswitch_12c
        :pswitch_124
        :pswitch_11c
        :pswitch_114
        :pswitch_fb
        :pswitch_f3
        :pswitch_eb
        :pswitch_e3
        :pswitch_d6
        :pswitch_cb
        :pswitch_c0
    .end packed-switch
.end method
