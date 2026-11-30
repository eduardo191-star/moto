.class public Lcom/android/internal/vibrator/persistence/VibrationEffectXmlParser;
.super Ljava/lang/Object;
.source "VibrationEffectXmlParser.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static blacklist parseTag(Lcom/android/modules/utils/TypedXmlPullParser;I)Lcom/android/internal/vibrator/persistence/XmlSerializedVibration;
    .registers 3
    .param p0, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/modules/utils/TypedXmlPullParser;",
            "I)",
            "Lcom/android/internal/vibrator/persistence/XmlSerializedVibration<",
            "Landroid/os/VibrationEffect;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/vibrator/persistence/XmlParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 97
    const-string v0, "vibration-effect"

    invoke-static {p0, v0}, Lcom/android/internal/vibrator/persistence/XmlValidator;->checkStartTag(Lcom/android/modules/utils/TypedXmlPullParser;Ljava/lang/String;)V

    .line 98
    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/android/internal/vibrator/persistence/XmlValidator;->checkTagHasNoUnexpectedAttributes(Lcom/android/modules/utils/TypedXmlPullParser;[Ljava/lang/String;)V

    .line 100
    invoke-static {p0, p1}, Lcom/android/internal/vibrator/persistence/VibrationEffectXmlParser;->parseVibrationContent(Lcom/android/modules/utils/TypedXmlPullParser;I)Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;

    move-result-object v0

    return-object v0
.end method

.method static blacklist parseVibrationContent(Lcom/android/modules/utils/TypedXmlPullParser;I)Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;
    .registers 8
    .param p0, "parser"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .param p1, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/vibrator/persistence/XmlParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v0

    .line 113
    .local v0, "vibrationTagName":Ljava/lang/String;
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v1

    .line 115
    .local v1, "vibrationTagDepth":I
    nop

    .line 116
    invoke-static {p0, v1}, Lcom/android/internal/vibrator/persistence/XmlReader;->readNextTagWithin(Lcom/android/modules/utils/TypedXmlPullParser;I)Z

    move-result v2

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    .line 115
    const-string v5, "Unsupported empty vibration tag"

    invoke-static {v2, v5, v4}, Lcom/android/internal/vibrator/persistence/XmlValidator;->checkParserCondition(ZLjava/lang/String;[Ljava/lang/Object;)V

    .line 121
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v4

    sparse-switch v4, :sswitch_data_a6

    :cond_20
    goto :goto_3e

    :sswitch_21
    const-string v3, "primitive-effect"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 v3, 0x1

    goto :goto_3f

    :sswitch_2b
    const-string v3, "waveform-effect"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    const/4 v3, 0x2

    goto :goto_3f

    :sswitch_35
    const-string v4, "predefined-effect"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_3f

    :goto_3e
    const/4 v3, -0x1

    :goto_3f
    packed-switch v3, :pswitch_data_b4

    .line 139
    new-instance v2, Lcom/android/internal/vibrator/persistence/XmlParserException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected tag "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " in vibration tag "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/internal/vibrator/persistence/XmlParserException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 135
    :pswitch_69
    new-instance v2, Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;

    .line 136
    invoke-static {p0}, Lcom/android/internal/vibrator/persistence/SerializedAmplitudeStepWaveform$Parser;->parseNext(Lcom/android/modules/utils/TypedXmlPullParser;)Lcom/android/internal/vibrator/persistence/SerializedAmplitudeStepWaveform;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;-><init>(Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;)V

    .line 137
    .local v2, "serializedVibration":Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;
    goto :goto_a2

    .line 127
    .end local v2    # "serializedVibration":Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;
    :pswitch_73
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 129
    .local v2, "primitives":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;>;"
    :cond_78
    invoke-static {p0}, Lcom/android/internal/vibrator/persistence/SerializedCompositionPrimitive$Parser;->parseNext(Lcom/android/modules/utils/TypedXmlPullParser;)Lcom/android/internal/vibrator/persistence/SerializedCompositionPrimitive;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 130
    invoke-static {p0, v1}, Lcom/android/internal/vibrator/persistence/XmlReader;->readNextTagWithin(Lcom/android/modules/utils/TypedXmlPullParser;I)Z

    move-result v3

    if-nez v3, :cond_78

    .line 131
    new-instance v3, Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;

    .line 132
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    new-array v4, v4, [Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;

    invoke-interface {v2, v4}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;

    invoke-direct {v3, v4}, Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;-><init>([Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;)V

    .line 133
    .local v3, "serializedVibration":Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;
    move-object v2, v3

    goto :goto_a2

    .line 123
    .end local v2    # "primitives":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;>;"
    .end local v3    # "serializedVibration":Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;
    :pswitch_98
    new-instance v2, Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;

    .line 124
    invoke-static {p0, p1}, Lcom/android/internal/vibrator/persistence/SerializedPredefinedEffect$Parser;->parseNext(Lcom/android/modules/utils/TypedXmlPullParser;I)Lcom/android/internal/vibrator/persistence/SerializedPredefinedEffect;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;-><init>(Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect$SerializedSegment;)V

    .line 125
    .local v2, "serializedVibration":Lcom/android/internal/vibrator/persistence/SerializedVibrationEffect;
    nop

    .line 144
    :goto_a2
    invoke-static {p0, v0, v1}, Lcom/android/internal/vibrator/persistence/XmlReader;->readEndTag(Lcom/android/modules/utils/TypedXmlPullParser;Ljava/lang/String;I)V

    .line 146
    return-object v2

    :sswitch_data_a6
    .sparse-switch
        -0x4f1c8cc8 -> :sswitch_35
        -0x2d8d05df -> :sswitch_2b
        0x8e61537 -> :sswitch_21
    .end sparse-switch

    :pswitch_data_b4
    .packed-switch 0x0
        :pswitch_98
        :pswitch_73
        :pswitch_69
    .end packed-switch
.end method
