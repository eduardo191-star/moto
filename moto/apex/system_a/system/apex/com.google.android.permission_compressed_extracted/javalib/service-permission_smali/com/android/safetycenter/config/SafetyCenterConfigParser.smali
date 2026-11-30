.class public abstract Lcom/android/safetycenter/config/SafetyCenterConfigParser;
.super Ljava/lang/Object;
.source "SafetyCenterConfigParser.java"


# direct methods
.method private static attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;
    .registers 4

    .line 515
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalidString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/config/ParseException;
    .registers 5

    .line 520
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalidString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p3}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static attributeInvalidString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 511
    const-string v0, "Attribute value \"%s\" in %s.%s invalid"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;
    .registers 4

    .line 507
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    const-string v1, "Unexpected attribute %s.%s"

    filled-new-array {p0, p1}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static elementInvalid(Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;
    .registers 3

    .line 499
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    const-string v1, "Element %s invalid"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static elementInvalid(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/config/ParseException;
    .registers 4

    .line 503
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    const-string v1, "Element %s invalid"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static elementMissing(Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;
    .registers 3

    .line 491
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    const-string v1, "Element %s missing"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static elementNotClosed(Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;
    .registers 3

    .line 495
    new-instance v0, Lcom/android/safetycenter/config/ParseException;

    const-string v1, "Element %s not closed"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 705
    :try_start_0
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result p1

    .line 707
    invoke-virtual {p3, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0
    :try_end_8
    .catch Lcom/android/safetycenter/config/ParseException; {:try_start_0 .. :try_end_8} :catch_8

    :catch_8
    return-object p0
.end method

.method private static parseBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Z
    .registers 5

    .line 547
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 548
    invoke-virtual {p0, p3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 549
    const-string p3, "true"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_14

    const/4 p0, 0x1

    return p0

    .line 551
    :cond_14
    const-string p3, "false"

    invoke-virtual {p0, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1e

    const/4 p0, 0x0

    return p0

    .line 552
    :cond_1e
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0
.end method

.method private static parseGroupType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I
    .registers 8

    .line 644
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 645
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 p4, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch p3, :sswitch_data_3e

    goto :goto_33

    :sswitch_13
    const-string p3, "stateful"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1c

    goto :goto_33

    :cond_1c
    move v2, p4

    goto :goto_33

    :sswitch_1e
    const-string p3, "hidden"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_27

    goto :goto_33

    :cond_27
    move v2, v0

    goto :goto_33

    :sswitch_29
    const-string p3, "stateless"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_32

    goto :goto_33

    :cond_32
    move v2, v1

    :goto_33
    packed-switch v2, :pswitch_data_4c

    .line 653
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    :pswitch_3b
    return v1

    :pswitch_3c
    return p4

    :pswitch_3d
    return v0

    :sswitch_data_3e
    .sparse-switch
        -0x7c494a56 -> :sswitch_29
        -0x48916256 -> :sswitch_1e
        0x4e92334c -> :sswitch_13
    .end sparse-switch

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
    .end packed-switch
.end method

.method private static parseInitialDisplayState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I
    .registers 8

    .line 684
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 685
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p3

    const/4 p4, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch p3, :sswitch_data_3e

    goto :goto_33

    :sswitch_13
    const-string p3, "disabled"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1c

    goto :goto_33

    :cond_1c
    move v2, p4

    goto :goto_33

    :sswitch_1e
    const-string p3, "hidden"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_27

    goto :goto_33

    :cond_27
    move v2, v0

    goto :goto_33

    :sswitch_29
    const-string p3, "enabled"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_32

    goto :goto_33

    :cond_32
    move v2, v1

    :goto_33
    packed-switch v2, :pswitch_data_4c

    .line 693
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    :pswitch_3b
    return v0

    :pswitch_3c
    return p4

    :pswitch_3d
    return v1

    :sswitch_data_3e
    .sparse-switch
        -0x5ff074bf -> :sswitch_29
        -0x48916256 -> :sswitch_1e
        0x10263a7c -> :sswitch_13
    .end sparse-switch

    :pswitch_data_4c
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_3c
        :pswitch_3b
    .end packed-switch
.end method

.method private static parseInteger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I
    .registers 5

    .line 531
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 533
    :try_start_4
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_8
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_8} :catch_9

    return p0

    :catch_9
    move-exception p3

    .line 535
    invoke-static {p0, p1, p2, p3}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0
.end method

.method private static parseProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I
    .registers 5

    .line 665
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 666
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    const-string p3, "all_profiles"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1e

    const-string p3, "primary_profile_only"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_19

    const/4 p0, 0x1

    return p0

    .line 672
    :cond_19
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    :cond_1e
    const/4 p0, 0x2

    return p0
.end method

.method private static parseSafetyCenterConfig(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 8

    .line 161
    const-string v0, "safety-center-config"

    invoke-static {p0, v0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementHasNoAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 162
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 163
    const-string v1, "safety-sources-config"

    invoke-static {p0, v1}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 164
    invoke-static {p0, v1}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementHasNoAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 165
    new-instance v2, Landroid/safetycenter/config/SafetyCenterConfig$Builder;

    invoke-direct {v2}, Landroid/safetycenter/config/SafetyCenterConfig$Builder;-><init>()V

    .line 166
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 167
    :goto_18
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_33

    .line 168
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "safety-sources-group"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_33

    .line 170
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseSafetySourcesGroup(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/safetycenter/config/SafetySourcesGroup;

    move-result-object v3

    .line 169
    invoke-virtual {v2, v3}, Landroid/safetycenter/config/SafetyCenterConfig$Builder;->addSafetySourcesGroup(Landroid/safetycenter/config/SafetySourcesGroup;)Landroid/safetycenter/config/SafetyCenterConfig$Builder;

    goto :goto_18

    .line 172
    :cond_33
    invoke-static {p0, v1}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 173
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 174
    invoke-static {p0, v0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 175
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 177
    :try_start_3f
    invoke-virtual {v2}, Landroid/safetycenter/config/SafetyCenterConfig$Builder;->build()Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0
    :try_end_43
    .catch Ljava/lang/IllegalStateException; {:try_start_3f .. :try_end_43} :catch_44

    return-object p0

    :catch_44
    move-exception p0

    .line 179
    invoke-static {v1, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->elementInvalid(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0
.end method

.method private static parseSafetySource(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;ILjava/lang/String;Ljava/lang/String;)Landroid/safetycenter/config/SafetySource;
    .registers 10

    .line 280
    new-instance v0, Landroid/safetycenter/config/SafetySource$Builder;

    invoke-direct {v0, p2}, Landroid/safetycenter/config/SafetySource$Builder;-><init>(I)V

    const/4 p2, 0x0

    move v1, p2

    .line 281
    :goto_7
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v2

    if-ge v1, v2, :cond_246

    .line 282
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/4 v4, -0x1

    sparse-switch v3, :sswitch_data_25a

    goto/16 :goto_e5

    :sswitch_1e
    const-string v3, "intentAction"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_28

    goto/16 :goto_e5

    :cond_28
    const/16 v4, 0xf

    goto/16 :goto_e5

    :sswitch_2c
    const-string v3, "notificationsAllowed"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    goto/16 :goto_e5

    :cond_36
    const/16 v4, 0xe

    goto/16 :goto_e5

    :sswitch_3a
    const-string v3, "packageCertificateHashes"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_44

    goto/16 :goto_e5

    :cond_44
    const/16 v4, 0xd

    goto/16 :goto_e5

    :sswitch_48
    const-string v3, "packageName"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_52

    goto/16 :goto_e5

    :cond_52
    const/16 v4, 0xc

    goto/16 :goto_e5

    :sswitch_56
    const-string v3, "title"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_60

    goto/16 :goto_e5

    :cond_60
    const/16 v4, 0xb

    goto/16 :goto_e5

    :sswitch_64
    const-string v3, "titleForWork"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6e

    goto/16 :goto_e5

    :cond_6e
    const/16 v4, 0xa

    goto/16 :goto_e5

    :sswitch_72
    const-string v3, "deduplicationGroup"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7c

    goto/16 :goto_e5

    :cond_7c
    const/16 v4, 0x9

    goto/16 :goto_e5

    :sswitch_80
    const-string v3, "id"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8a

    goto/16 :goto_e5

    :cond_8a
    const/16 v4, 0x8

    goto/16 :goto_e5

    :sswitch_8e
    const-string v3, "refreshOnPageOpenAllowed"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_97

    goto :goto_e5

    :cond_97
    const/4 v4, 0x7

    goto :goto_e5

    :sswitch_99
    const-string v3, "profile"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a2

    goto :goto_e5

    :cond_a2
    const/4 v4, 0x6

    goto :goto_e5

    :sswitch_a4
    const-string v3, "titleForPrivateProfile"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ad

    goto :goto_e5

    :cond_ad
    const/4 v4, 0x5

    goto :goto_e5

    :sswitch_af
    const-string v3, "searchTerms"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b8

    goto :goto_e5

    :cond_b8
    const/4 v4, 0x4

    goto :goto_e5

    :sswitch_ba
    const-string v3, "maxSeverityLevel"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c3

    goto :goto_e5

    :cond_c3
    const/4 v4, 0x3

    goto :goto_e5

    :sswitch_c5
    const-string v3, "initialDisplayState"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_ce

    goto :goto_e5

    :cond_ce
    const/4 v4, 0x2

    goto :goto_e5

    :sswitch_d0
    const-string v3, "loggingAllowed"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d9

    goto :goto_e5

    :cond_d9
    const/4 v4, 0x1

    goto :goto_e5

    :sswitch_db
    const-string v3, "summary"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e4

    goto :goto_e5

    :cond_e4
    move v4, p2

    :goto_e5
    packed-switch v4, :pswitch_data_29c

    .line 456
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 352
    :pswitch_f1
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 354
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 351
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 350
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setIntentAction(Ljava/lang/String;)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 413
    :pswitch_102
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    if-eqz v2, :cond_119

    .line 416
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 418
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 415
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Z

    move-result v2

    .line 414
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setNotificationsAllowed(Z)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 422
    :cond_119
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 439
    :pswitch_122
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    if-eqz v2, :cond_146

    .line 442
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 444
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 441
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 447
    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    move v3, p2

    .line 448
    :goto_13b
    array-length v4, v2

    if-ge v3, v4, :cond_242

    .line 449
    aget-object v4, v2, v3

    invoke-virtual {v0, v4}, Landroid/safetycenter/config/SafetySource$Builder;->addPackageCertificateHash(Ljava/lang/String;)Landroid/safetycenter/config/SafetySource$Builder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_13b

    .line 452
    :cond_146
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 295
    :pswitch_14f
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 297
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 294
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 293
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setPackageName(Ljava/lang/String;)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 304
    :pswitch_160
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 306
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 303
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 302
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setTitleResId(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 313
    :pswitch_171
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 315
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 312
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 311
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setTitleForWorkResId(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 426
    :pswitch_182
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v2

    if-eqz v2, :cond_199

    .line 429
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 431
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 428
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 427
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setDeduplicationGroup(Ljava/lang/String;)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 435
    :cond_199
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 286
    :pswitch_1a2
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 288
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 285
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 284
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setId(Ljava/lang/String;)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 406
    :pswitch_1b3
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 408
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 405
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Z

    move-result v2

    .line 404
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setRefreshOnPageOpenAllowed(Z)Landroid/safetycenter/config/SafetySource$Builder;

    goto/16 :goto_242

    .line 361
    :pswitch_1c4
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 363
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 360
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseProfile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 359
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setProfile(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto :goto_242

    .line 320
    :pswitch_1d4
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v2

    if-eqz v2, :cond_1ea

    .line 324
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 326
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 323
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 322
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setTitleForPrivateProfileResId(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto :goto_242

    .line 338
    :cond_1ea
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p3, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 388
    :pswitch_1f3
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 390
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 387
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 386
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setSearchTermsResId(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto :goto_242

    .line 379
    :pswitch_203
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 381
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 378
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseInteger(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 377
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setMaxSeverityLevel(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto :goto_242

    .line 370
    :pswitch_213
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 372
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 369
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseInitialDisplayState(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 368
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setInitialDisplayState(I)Landroid/safetycenter/config/SafetySource$Builder;

    goto :goto_242

    .line 397
    :pswitch_223
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 399
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 396
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseBoolean(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Z

    move-result v2

    .line 395
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setLoggingAllowed(Z)Landroid/safetycenter/config/SafetySource$Builder;

    goto :goto_242

    .line 343
    :pswitch_233
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    .line 345
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    .line 342
    invoke-static {v2, p3, v3, p1, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v2

    .line 341
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySource$Builder;->setSummaryResId(I)Landroid/safetycenter/config/SafetySource$Builder;

    :cond_242
    :goto_242
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_7

    .line 459
    :cond_246
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 460
    invoke-static {p0, p3}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 461
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 463
    :try_start_24f
    invoke-virtual {v0}, Landroid/safetycenter/config/SafetySource$Builder;->build()Landroid/safetycenter/config/SafetySource;

    move-result-object p0
    :try_end_253
    .catch Ljava/lang/IllegalStateException; {:try_start_24f .. :try_end_253} :catch_254

    return-object p0

    :catch_254
    move-exception p0

    .line 465
    invoke-static {p3, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->elementInvalid(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    :sswitch_data_25a
    .sparse-switch
        -0x6eb9585a -> :sswitch_db
        -0x6b1aeab7 -> :sswitch_d0
        -0x69f235ad -> :sswitch_c5
        -0x3bd4a47d -> :sswitch_ba
        -0x20c5c341 -> :sswitch_af
        -0x191bcfa9 -> :sswitch_a4
        -0x12717657 -> :sswitch_99
        -0xed23f8b -> :sswitch_8e
        0xd1b -> :sswitch_80
        0xb86a72 -> :sswitch_72
        0x316de02 -> :sswitch_64
        0x6942258 -> :sswitch_56
        0x362a8ff1 -> :sswitch_48
        0x3db2830d -> :sswitch_3a
        0x56522fa0 -> :sswitch_2c
        0x62113bf2 -> :sswitch_1e
    .end sparse-switch

    :pswitch_data_29c
    .packed-switch 0x0
        :pswitch_233
        :pswitch_223
        :pswitch_213
        :pswitch_203
        :pswitch_1f3
        :pswitch_1d4
        :pswitch_1c4
        :pswitch_1b3
        :pswitch_1a2
        :pswitch_182
        :pswitch_171
        :pswitch_160
        :pswitch_14f
        :pswitch_122
        :pswitch_102
        :pswitch_f1
    .end packed-switch
.end method

.method private static parseSafetySourcesGroup(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/safetycenter/config/SafetySourcesGroup;
    .registers 13

    .line 187
    new-instance v0, Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    invoke-direct {v0}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 188
    :goto_7
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v3

    const/4 v4, 0x3

    const/4 v5, -0x1

    const/4 v6, 0x2

    const/4 v7, 0x1

    const-string v8, "safety-sources-group"

    if-ge v2, v3, :cond_c5

    .line 189
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_124

    :goto_21
    move v4, v5

    goto :goto_57

    :sswitch_23
    const-string v4, "statelessIconType"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_21

    :cond_2c
    const/4 v4, 0x4

    goto :goto_57

    :sswitch_2e
    const-string v6, "title"

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_57

    goto :goto_21

    :sswitch_37
    const-string v4, "type"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_40

    goto :goto_21

    :cond_40
    move v4, v6

    goto :goto_57

    :sswitch_42
    const-string v4, "id"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4b

    goto :goto_21

    :cond_4b
    move v4, v7

    goto :goto_57

    :sswitch_4d
    const-string v4, "summary"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_56

    goto :goto_21

    :cond_56
    move v4, v1

    :cond_57
    :goto_57
    packed-switch v4, :pswitch_data_13a

    .line 240
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 220
    :pswitch_63
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 222
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 219
    invoke-static {v3, v8, v4, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStatelessIconType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v3

    .line 218
    invoke-virtual {v0, v3}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setStatelessIconType(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    goto :goto_c1

    .line 202
    :pswitch_73
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 204
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 201
    invoke-static {v3, v8, v4, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v3

    .line 200
    invoke-virtual {v0, v3}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setTitleResId(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    goto :goto_c1

    .line 227
    :pswitch_83
    invoke-static {}, Lcom/android/permission/jarjar/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v3

    if-eqz v3, :cond_99

    .line 230
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 232
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 229
    invoke-static {v3, v8, v4, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseGroupType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v3

    .line 228
    invoke-virtual {v0, v3}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setType(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    goto :goto_c1

    .line 236
    :cond_99
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeUnexpected(Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    .line 193
    :pswitch_a2
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 195
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 192
    invoke-static {v3, v8, v4, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 191
    invoke-virtual {v0, v3}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setId(Ljava/lang/String;)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    goto :goto_c1

    .line 211
    :pswitch_b2
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    .line 213
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v4

    .line 210
    invoke-static {v3, v8, v4, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I

    move-result v3

    .line 209
    invoke-virtual {v0, v3}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->setSummaryResId(I)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    :goto_c1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_7

    .line 243
    :cond_c5
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 245
    :goto_c8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    if-ne v2, v6, :cond_113

    .line 247
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_148

    :goto_dc
    move v2, v5

    goto :goto_fe

    :sswitch_de
    const-string v3, "static-safety-source"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e7

    goto :goto_dc

    :cond_e7
    move v2, v6

    goto :goto_fe

    :sswitch_e9
    const-string v3, "issue-only-safety-source"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f2

    goto :goto_dc

    :cond_f2
    move v2, v7

    goto :goto_fe

    :sswitch_f4
    const-string v3, "dynamic-safety-source"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_fd

    goto :goto_dc

    :cond_fd
    move v2, v1

    :goto_fe
    packed-switch v2, :pswitch_data_156

    goto :goto_113

    :pswitch_102
    move v2, v7

    goto :goto_107

    :pswitch_104
    move v2, v4

    goto :goto_107

    :pswitch_106
    move v2, v6

    .line 262
    :goto_107
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    .line 261
    invoke-static {p0, p1, v2, v3, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseSafetySource(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;ILjava/lang/String;Ljava/lang/String;)Landroid/safetycenter/config/SafetySource;

    move-result-object v2

    .line 260
    invoke-virtual {v0, v2}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->addSafetySource(Landroid/safetycenter/config/SafetySource;)Landroid/safetycenter/config/SafetySourcesGroup$Builder;

    goto :goto_c8

    .line 264
    :cond_113
    :goto_113
    invoke-static {p0, v8}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 265
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 267
    :try_start_119
    invoke-virtual {v0}, Landroid/safetycenter/config/SafetySourcesGroup$Builder;->build()Landroid/safetycenter/config/SafetySourcesGroup;

    move-result-object p0
    :try_end_11d
    .catch Ljava/lang/IllegalStateException; {:try_start_119 .. :try_end_11d} :catch_11e

    return-object p0

    :catch_11e
    move-exception p0

    .line 269
    invoke-static {v8, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->elementInvalid(Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    :sswitch_data_124
    .sparse-switch
        -0x6eb9585a -> :sswitch_4d
        0xd1b -> :sswitch_42
        0x368f3a -> :sswitch_37
        0x6942258 -> :sswitch_2e
        0x1d822b1d -> :sswitch_23
    .end sparse-switch

    :pswitch_data_13a
    .packed-switch 0x0
        :pswitch_b2
        :pswitch_a2
        :pswitch_83
        :pswitch_73
        :pswitch_63
    .end packed-switch

    :sswitch_data_148
    .sparse-switch
        -0x4a894598 -> :sswitch_f4
        -0x38154b77 -> :sswitch_e9
        0x628f2a57 -> :sswitch_de
    .end sparse-switch

    :pswitch_data_156
    .packed-switch 0x0
        :pswitch_106
        :pswitch_104
        :pswitch_102
    .end packed-switch
.end method

.method private static parseStatelessIconType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I
    .registers 5

    .line 625
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 626
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    const-string p3, "privacy"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1e

    const-string p3, "none"

    invoke-virtual {p0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_19

    const/4 p0, 0x0

    return p0

    .line 632
    :cond_19
    invoke-static {p0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0

    :cond_1e
    const/4 p0, 0x1

    return p0
.end method

.method private static parseStringResourceName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)I
    .registers 10

    .line 565
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a0

    const/4 v0, 0x0

    .line 569
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x40

    if-ne v1, v2, :cond_90

    const/4 v1, 0x1

    .line 575
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, ":"

    const/4 v4, 0x2

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 576
    array-length v3, v2

    if-ne v3, v4, :cond_80

    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_80

    if-nez p4, :cond_2a

    .line 582
    aget-object p4, v2, v0

    .line 583
    :cond_2a
    aget-object v2, v2, v1

    const-string v3, "/"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    .line 584
    array-length v3, v2

    if-ne v3, v4, :cond_70

    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_70

    .line 590
    aget-object v0, v2, v0

    .line 591
    const-string v3, "string"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_60

    .line 597
    aget-object v1, v2, v1

    .line 598
    invoke-virtual {p3, v1, v0, p4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p3

    if-eqz p3, :cond_50

    return p3

    .line 600
    :cond_50
    new-instance p3, Lcom/android/safetycenter/config/ParseException;

    const-string p4, "Resource name \"%s\" in %s.%s missing or invalid"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 601
    invoke-static {p4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 592
    :cond_60
    new-instance p3, Lcom/android/safetycenter/config/ParseException;

    const-string p4, "Resource name \"%s\" in %s.%s is not a string"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 593
    invoke-static {p4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 585
    :cond_70
    new-instance p3, Lcom/android/safetycenter/config/ParseException;

    const-string p4, "Resource name \"%s\" in %s.%s does not specify a type"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 586
    invoke-static {p4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 577
    :cond_80
    new-instance p3, Lcom/android/safetycenter/config/ParseException;

    const-string p4, "Resource name \"%s\" in %s.%s does not specify a package"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 578
    invoke-static {p4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 570
    :cond_90
    new-instance p3, Lcom/android/safetycenter/config/ParseException;

    const-string p4, "Resource name \"%s\" in %s.%s does not start with @"

    filled-new-array {p0, p1, p2}, [Ljava/lang/Object;

    move-result-object p0

    .line 571
    invoke-static {p4, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p3, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p3

    .line 566
    :cond_a0
    new-instance p0, Lcom/android/safetycenter/config/ParseException;

    const-string p3, "Resource name in %s.%s cannot be empty"

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 567
    invoke-static {p3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseStringResourceValue(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 614
    invoke-static {p0, p1, p2, p3, p4}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->getValueToParse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/Resources;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static parseXmlResource(Ljava/io/InputStream;Landroid/content/res/Resources;)Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 3

    const/4 v0, 0x0

    .line 111
    invoke-static {p0, p1, v0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseXmlResource(Ljava/io/InputStream;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    return-object p0
.end method

.method private static parseXmlResource(Ljava/io/InputStream;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/safetycenter/config/SafetyCenterConfig;
    .registers 6

    .line 133
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    :try_start_6
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v0

    invoke-virtual {v0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 137
    const-string v1, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    const/4 v1, 0x0

    .line 138
    invoke-interface {v0, p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 139
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    if-nez p0, :cond_49

    .line 142
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 143
    const-string p0, "safety-center-config"

    invoke-static {v0, p0}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->validateElementStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 145
    invoke-static {v0, p1, p2}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->parseSafetyCenterConfig(Lorg/xmlpull/v1/XmlPullParser;Landroid/content/res/Resources;Ljava/lang/String;)Landroid/safetycenter/config/SafetyCenterConfig;

    move-result-object p0

    .line 146
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p1

    const/4 p2, 0x4

    if-ne p1, p2, :cond_3a

    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->isWhitespace()Z

    move-result p1

    if-eqz p1, :cond_3a

    .line 147
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    .line 149
    :cond_3a
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p1

    if-ne p1, v2, :cond_41

    return-object p0

    .line 150
    :cond_41
    new-instance p0, Lcom/android/safetycenter/config/ParseException;

    const-string p1, "Unexpected extra root element"

    invoke-direct {p0, p1}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 140
    :cond_49
    new-instance p0, Lcom/android/safetycenter/config/ParseException;

    const-string p1, "Unexpected parser state"

    invoke-direct {p0, p1}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_51
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_6 .. :try_end_51} :catch_51
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_51} :catch_51

    :catch_51
    move-exception p0

    .line 154
    new-instance p1, Lcom/android/safetycenter/config/ParseException;

    const-string p2, "Exception while parsing the XML resource"

    invoke-direct {p1, p2, p0}, Lcom/android/safetycenter/config/ParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p1
.end method

.method private static validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .registers 4

    .line 478
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_12

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    return-void

    .line 479
    :cond_12
    invoke-static {p1}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->elementNotClosed(Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0
.end method

.method private static validateElementHasNoAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .registers 2

    .line 485
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 486
    :cond_7
    invoke-static {p1}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->elementInvalid(Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0
.end method

.method private static validateElementStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .registers 4

    .line 471
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_12

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_12

    return-void

    .line 472
    :cond_12
    invoke-static {p1}, Lcom/android/safetycenter/config/SafetyCenterConfigParser;->elementMissing(Ljava/lang/String;)Lcom/android/safetycenter/config/ParseException;

    move-result-object p0

    throw p0
.end method
