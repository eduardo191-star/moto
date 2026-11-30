.class public abstract Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;
.super Ljava/lang/Object;
.source "SafetyCenterIssuesPersistence.java"


# direct methods
.method private static attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/persistence/PersistenceException;
    .registers 6

    .line 229
    new-instance v0, Lcom/android/safetycenter/persistence/PersistenceException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Attribute value \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\" for "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " invalid"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p2}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method private static attributeUnexpected(Ljava/lang/String;)Lcom/android/safetycenter/persistence/PersistenceException;
    .registers 4

    .line 225
    new-instance v0, Lcom/android/safetycenter/persistence/PersistenceException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected attribute "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static parseInstant(Ljava/lang/String;Ljava/lang/String;)Ljava/time/Instant;
    .registers 4

    .line 218
    :try_start_0
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0
    :try_end_8
    .catch Ljava/time/DateTimeException; {:try_start_0 .. :try_end_8} :catch_9
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p0

    :catch_9
    move-exception v0

    .line 220
    invoke-static {p0, p1, v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/persistence/PersistenceException;

    move-result-object p0

    throw p0
.end method

.method private static parseInteger(Ljava/lang/String;Ljava/lang/String;)I
    .registers 3

    .line 210
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    move-exception v0

    .line 212
    invoke-static {p0, p1, v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/persistence/PersistenceException;

    move-result-object p0

    throw p0
.end method

.method private static parseIssue(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;
    .registers 10

    .line 147
    new-instance v0, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    invoke-direct {v0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    move v4, v3

    .line 148
    :goto_9
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v5

    const/4 v6, 0x1

    if-ge v2, v5, :cond_bd

    .line 149
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    const/4 v8, -0x1

    sparse-switch v7, :sswitch_data_de

    goto :goto_56

    :sswitch_20
    const-string v7, "first_seen_at_epoch_millis"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_29

    goto :goto_56

    :cond_29
    const/4 v8, 0x4

    goto :goto_56

    :sswitch_2b
    const-string v7, "dismiss_count"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_34

    goto :goto_56

    :cond_34
    const/4 v8, 0x3

    goto :goto_56

    :sswitch_36
    const-string v7, "key"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3f

    goto :goto_56

    :cond_3f
    const/4 v8, 0x2

    goto :goto_56

    :sswitch_41
    const-string v7, "dismissed_at_epoch_millis"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4a

    goto :goto_56

    :cond_4a
    move v8, v6

    goto :goto_56

    :sswitch_4c
    const-string v7, "notification_dismissed_at_epoch_millis"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_55

    goto :goto_56

    :cond_55
    move v8, v1

    :goto_56
    packed-switch v8, :pswitch_data_f4

    .line 178
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->attributeUnexpected(Ljava/lang/String;)Lcom/android/safetycenter/persistence/PersistenceException;

    move-result-object p0

    throw p0

    .line 155
    :pswitch_62
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseInstant(Ljava/lang/String;Ljava/lang/String;)Ljava/time/Instant;

    move-result-object v5

    .line 154
    invoke-virtual {v0, v5}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setFirstSeenAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    goto :goto_b9

    .line 167
    :pswitch_72
    :try_start_72
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v5

    .line 166
    invoke-static {v4, v5}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseInteger(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 165
    invoke-virtual {v0, v4}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setDismissCount(I)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;
    :try_end_81
    .catch Ljava/lang/IllegalArgumentException; {:try_start_72 .. :try_end_81} :catch_83

    move v4, v6

    goto :goto_b9

    :catch_83
    move-exception v0

    .line 170
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    .line 169
    invoke-static {v1, p0, v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->attributeInvalid(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)Lcom/android/safetycenter/persistence/PersistenceException;

    move-result-object p0

    throw p0

    .line 151
    :pswitch_91
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setKey(Ljava/lang/String;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    goto :goto_b9

    .line 160
    :pswitch_99
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseInstant(Ljava/lang/String;Ljava/lang/String;)Ljava/time/Instant;

    move-result-object v3

    .line 159
    invoke-virtual {v0, v3}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setDismissedAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    move v3, v6

    goto :goto_b9

    .line 175
    :pswitch_aa
    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v2}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseInstant(Ljava/lang/String;Ljava/lang/String;)Ljava/time/Instant;

    move-result-object v5

    .line 174
    invoke-virtual {v0, v5}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setNotificationDismissedAt(Ljava/time/Instant;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    :goto_b9
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_9

    :cond_bd
    if-eqz v3, :cond_c4

    if-nez v4, :cond_c4

    .line 182
    invoke-virtual {v0, v6}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->setDismissCount(I)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;

    .line 184
    :cond_c4
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 185
    const-string v1, "issue"

    invoke-static {p0, v1}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 186
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 188
    :try_start_cf
    invoke-virtual {v0}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue$Builder;->build()Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    move-result-object p0
    :try_end_d3
    .catch Ljava/lang/IllegalStateException; {:try_start_cf .. :try_end_d3} :catch_d4

    return-object p0

    :catch_d4
    move-exception p0

    .line 190
    new-instance v0, Lcom/android/safetycenter/persistence/PersistenceException;

    const-string v1, "Element issue invalid"

    invoke-direct {v0, v1, p0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    nop

    :sswitch_data_de
    .sparse-switch
        -0x5bb6cea2 -> :sswitch_4c
        -0x18a7904e -> :sswitch_41
        0x19e5f -> :sswitch_36
        0x1e75d71a -> :sswitch_2b
        0x2beeebb3 -> :sswitch_20
    .end sparse-switch

    :pswitch_data_f4
    .packed-switch 0x0
        :pswitch_aa
        :pswitch_99
        :pswitch_91
        :pswitch_72
        :pswitch_62
    .end packed-switch
.end method

.method private static parseIssues(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;
    .registers 5

    const/4 v0, -0x1

    const/4 v1, 0x0

    move v2, v0

    .line 117
    :goto_3
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeCount()I

    move-result v3

    if-ge v1, v3, :cond_30

    .line 118
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    const-string v3, "version"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    .line 120
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeValue(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseInteger(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 123
    :cond_27
    invoke-interface {p0, v1}, Lorg/xmlpull/v1/XmlPullParser;->getAttributeName(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->attributeUnexpected(Ljava/lang/String;)Lcom/android/safetycenter/persistence/PersistenceException;

    move-result-object p0

    throw p0

    :cond_30
    if-eq v2, v0, :cond_76

    const/4 v0, 0x2

    if-gt v2, v0, :cond_62

    if-ltz v2, :cond_62

    .line 133
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 134
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 135
    :goto_3f
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v2

    if-ne v2, v0, :cond_59

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "issue"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    .line 136
    invoke-static {p0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseIssue(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3f

    .line 138
    :cond_59
    const-string v0, "issues"

    invoke-static {p0, v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 139
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    return-object v1

    .line 130
    :cond_62
    new-instance p0, Lcom/android/safetycenter/persistence/PersistenceException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unsupported version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 127
    :cond_76
    new-instance p0, Lcom/android/safetycenter/persistence/PersistenceException;

    const-string v0, "Missing version"

    invoke-direct {p0, v0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseXml(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;
    .registers 4

    .line 99
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_33

    .line 102
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->nextTag()I

    .line 103
    const-string v0, "issues"

    invoke-static {p0, v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->validateElementStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V

    .line 104
    invoke-static {p0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseIssues(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;

    move-result-object v0

    .line 105
    :goto_12
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_23

    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->isWhitespace()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 106
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    goto :goto_12

    .line 108
    :cond_23
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result p0

    const/4 v1, 0x1

    if-ne p0, v1, :cond_2b

    return-object v0

    .line 109
    :cond_2b
    new-instance p0, Lcom/android/safetycenter/persistence/PersistenceException;

    const-string v0, "Unexpected extra root element"

    invoke-direct {p0, v0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 100
    :cond_33
    new-instance p0, Lcom/android/safetycenter/persistence/PersistenceException;

    const-string v0, "Unexpected parser state"

    invoke-direct {p0, v0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static read(Ljava/io/File;)Ljava/util/List;
    .registers 5

    .line 84
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 85
    :try_start_4
    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {v1, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Landroid/util/AtomicFile;->openRead()Ljava/io/FileInputStream;

    move-result-object v1
    :try_end_d
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_d} :catch_48
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_d} :catch_25
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_d} :catch_25

    .line 86
    :try_start_d
    const-string v2, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v3, 0x1

    invoke-interface {v0, v2, v3}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    const/4 v2, 0x0

    .line 87
    invoke-interface {v0, v1, v2}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 88
    invoke-static {v0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->parseXml(Lorg/xmlpull/v1/XmlPullParser;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_d .. :try_end_1f} :catchall_28

    if-eqz v1, :cond_27

    .line 89
    :try_start_21
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_24
    .catch Ljava/io/FileNotFoundException; {:try_start_21 .. :try_end_24} :catch_48
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_24} :catch_25
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_21 .. :try_end_24} :catch_25

    return-object v0

    :catch_25
    move-exception v0

    goto :goto_34

    :cond_27
    return-object v0

    :catchall_28
    move-exception v0

    if-eqz v1, :cond_33

    .line 85
    :try_start_2b
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2e
    .catchall {:try_start_2b .. :try_end_2e} :catchall_2f

    goto :goto_33

    :catchall_2f
    move-exception v1

    :try_start_30
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_33
    :goto_33
    throw v0
    :try_end_34
    .catch Ljava/io/FileNotFoundException; {:try_start_30 .. :try_end_34} :catch_48
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_34} :catch_25
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_30 .. :try_end_34} :catch_25

    .line 93
    :goto_34
    new-instance v1, Lcom/android/safetycenter/persistence/PersistenceException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Failed to read file: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0, v0}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    .line 90
    :catch_48
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File not found: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SafetyCenterIssuesPersi"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static serializeIssues(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V
    .registers 9

    const/4 v0, 0x0

    .line 272
    const-string v1, "issues"

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v2, 0x2

    .line 273
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "version"

    invoke-interface {p0, v0, v3, v2}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    const/4 v2, 0x0

    .line 275
    :goto_11
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_77

    .line 277
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;

    .line 279
    const-string v4, "issue"

    invoke-interface {p0, v0, v4}, Lorg/xmlpull/v1/XmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 280
    const-string v5, "key"

    invoke-virtual {v3}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getKey()Ljava/lang/String;

    move-result-object v6

    invoke-interface {p0, v0, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 284
    invoke-virtual {v3}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getFirstSeenAt()Ljava/time/Instant;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    .line 281
    const-string v6, "first_seen_at_epoch_millis"

    invoke-interface {p0, v0, v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 285
    invoke-virtual {v3}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getDismissedAt()Ljava/time/Instant;

    move-result-object v5

    if-eqz v5, :cond_4f

    .line 288
    invoke-virtual {v5}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v5

    .line 287
    const-string v6, "dismissed_at_epoch_millis"

    invoke-interface {p0, v0, v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 290
    :cond_4f
    invoke-virtual {v3}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getDismissCount()I

    move-result v5

    if-lez v5, :cond_5e

    .line 292
    const-string v6, "dismiss_count"

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {p0, v0, v6, v5}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 295
    :cond_5e
    invoke-virtual {v3}, Lcom/android/safetycenter/persistence/PersistedSafetyCenterIssue;->getNotificationDismissedAt()Ljava/time/Instant;

    move-result-object v3

    if-eqz v3, :cond_71

    .line 300
    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    .line 297
    const-string v5, "notification_dismissed_at_epoch_millis"

    invoke-interface {p0, v0, v5, v3}, Lorg/xmlpull/v1/XmlSerializer;->attribute(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 302
    :cond_71
    invoke-interface {p0, v0, v4}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 305
    :cond_77
    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    return-void
.end method

.method private static validateElementEnd(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .registers 4

    .line 203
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

    .line 204
    :cond_12
    new-instance p0, Lcom/android/safetycenter/persistence/PersistenceException;

    const-string v0, "Element %s not closed"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static validateElementStart(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)V
    .registers 4

    .line 196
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

    .line 197
    :cond_12
    new-instance p0, Lcom/android/safetycenter/persistence/PersistenceException;

    const-string v0, "Element %s missing"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/safetycenter/persistence/PersistenceException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static write(Ljava/util/List;Ljava/io/File;)V
    .registers 9

    .line 243
    const-string v0, "Failed to write, restoring backup: "

    new-instance v1, Landroid/util/AtomicFile;

    invoke-direct {v1, p1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    const/4 v2, 0x0

    .line 246
    :try_start_8
    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object v3
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_c} :catch_39
    .catchall {:try_start_8 .. :try_end_c} :catchall_37

    .line 248
    :try_start_c
    invoke-static {}, Landroid/util/Xml;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v4

    .line 249
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5}, Ljava/nio/charset/Charset;->name()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v3, v5}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 250
    const-string v5, "http://xmlpull.org/v1/doc/features.html#indent-output"

    const/4 v6, 0x1

    invoke-interface {v4, v5, v6}, Lorg/xmlpull/v1/XmlSerializer;->setFeature(Ljava/lang/String;Z)V

    .line 251
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v4, v2, v5}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 253
    invoke-static {v4, p0}, Lcom/android/safetycenter/persistence/SafetyCenterIssuesPersistence;->serializeIssues(Lorg/xmlpull/v1/XmlSerializer;Ljava/util/List;)V

    .line 255
    invoke-interface {v4}, Lorg/xmlpull/v1/XmlSerializer;->endDocument()V

    .line 256
    invoke-virtual {v1, v3}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_2d} :catch_34
    .catchall {:try_start_c .. :try_end_2d} :catchall_31

    .line 262
    :try_start_2d
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_30} :catch_51

    return-void

    :catchall_31
    move-exception p0

    move-object v2, v3

    goto :goto_52

    :catch_34
    move-exception p0

    move-object v2, v3

    goto :goto_3a

    :catchall_37
    move-exception p0

    goto :goto_52

    :catch_39
    move-exception p0

    .line 258
    :goto_3a
    :try_start_3a
    const-string v3, "SafetyCenterIssuesPersi"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 259
    invoke-virtual {v1, v2}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V
    :try_end_4e
    .catchall {:try_start_3a .. :try_end_4e} :catchall_37

    .line 262
    :try_start_4e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_51} :catch_51

    :catch_51
    return-void

    :goto_52
    :try_start_52
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_55
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_55} :catch_55

    .line 266
    :catch_55
    throw p0
.end method
