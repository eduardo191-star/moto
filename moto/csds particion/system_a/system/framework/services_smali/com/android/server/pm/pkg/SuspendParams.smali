.class public final Lcom/android/server/pm/pkg/SuspendParams;
.super Ljava/lang/Object;
.source "SuspendParams.java"


# static fields
.field private static final ATTR_QUARANTINED:Ljava/lang/String; = "quarantined"

.field private static final LOG_TAG:Ljava/lang/String; = "FrameworkPackageUserState"

.field private static final TAG_APP_EXTRAS:Ljava/lang/String; = "app-extras"

.field private static final TAG_DIALOG_INFO:Ljava/lang/String; = "dialog-info"

.field private static final TAG_LAUNCHER_EXTRAS:Ljava/lang/String; = "launcher-extras"


# instance fields
.field private final mAppExtras:Landroid/os/PersistableBundle;

.field private final mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

.field private final mLauncherExtras:Landroid/os/PersistableBundle;

.field private final mQuarantined:Z


# direct methods
.method public constructor <init>(Landroid/content/pm/SuspendDialogInfo;Landroid/os/PersistableBundle;Landroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "dialogInfo"    # Landroid/content/pm/SuspendDialogInfo;
    .param p2, "appExtras"    # Landroid/os/PersistableBundle;
    .param p3, "launcherExtras"    # Landroid/os/PersistableBundle;

    .line 55
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/pm/pkg/SuspendParams;-><init>(Landroid/content/pm/SuspendDialogInfo;Landroid/os/PersistableBundle;Landroid/os/PersistableBundle;Z)V

    .line 56
    return-void
.end method

.method public constructor <init>(Landroid/content/pm/SuspendDialogInfo;Landroid/os/PersistableBundle;Landroid/os/PersistableBundle;Z)V
    .registers 5
    .param p1, "dialogInfo"    # Landroid/content/pm/SuspendDialogInfo;
    .param p2, "appExtras"    # Landroid/os/PersistableBundle;
    .param p3, "launcherExtras"    # Landroid/os/PersistableBundle;
    .param p4, "quarantined"    # Z

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    .line 61
    iput-object p2, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    .line 62
    iput-object p3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    .line 63
    iput-boolean p4, p0, Lcom/android/server/pm/pkg/SuspendParams;->mQuarantined:Z

    .line 64
    return-void
.end method

.method public static restoreFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Lcom/android/server/pm/pkg/SuspendParams;
    .registers 12
    .param p0, "in"    # Lcom/android/modules/utils/TypedXmlPullParser;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 140
    const-string v0, "FrameworkPackageUserState"

    const/4 v1, 0x0

    .line 141
    .local v1, "readDialogInfo":Landroid/content/pm/SuspendDialogInfo;
    const/4 v2, 0x0

    .line 142
    .local v2, "readAppExtras":Landroid/os/PersistableBundle;
    const/4 v3, 0x0

    .line 144
    .local v3, "readLauncherExtras":Landroid/os/PersistableBundle;
    const/4 v4, 0x0

    const-string/jumbo v5, "quarantined"

    const/4 v6, 0x0

    invoke-interface {p0, v4, v5, v6}, Lcom/android/modules/utils/TypedXmlPullParser;->getAttributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v4

    .line 146
    .local v4, "quarantined":Z
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v5

    .line 149
    .local v5, "currentDepth":I
    :cond_12
    :goto_12
    :try_start_12
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->next()I

    move-result v7

    move v8, v7

    .local v8, "type":I
    const/4 v9, 0x1

    nop

    if-eq v7, v9, :cond_8f

    const/4 v7, 0x3

    if-ne v8, v7, :cond_28

    .line 151
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getDepth()I

    move-result v10

    if-le v10, v5, :cond_8f

    goto :goto_28

    .line 172
    .end local v8    # "type":I
    :catch_25
    move-exception v6

    goto/16 :goto_90

    .line 152
    .restart local v8    # "type":I
    :cond_28
    :goto_28
    nop

    nop

    if-eq v8, v7, :cond_12

    const/4 v7, 0x4

    if-ne v8, v7, :cond_30

    .line 154
    goto :goto_12

    .line 156
    :cond_30
    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v10

    sparse-switch v10, :sswitch_data_9c

    :cond_3b
    goto :goto_5a

    :sswitch_3c
    const-string/jumbo v9, "launcher-extras"

    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3b

    const/4 v9, 0x2

    goto :goto_5b

    :sswitch_47
    const-string v9, "dialog-info"

    invoke-virtual {v7, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3b

    move v9, v6

    goto :goto_5b

    :sswitch_51
    const-string v10, "app-extras"

    invoke-virtual {v7, v10}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3b

    goto :goto_5b

    :goto_5a
    const/4 v9, -0x1

    :goto_5b
    packed-switch v9, :pswitch_data_aa

    .line 167
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Unknown tag "

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lcom/android/modules/utils/TypedXmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " in SuspendParams. Ignoring"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8e

    .line 164
    :pswitch_7c
    invoke-static {p0}, Landroid/os/PersistableBundle;->restoreFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/PersistableBundle;

    move-result-object v7

    move-object v3, v7

    .line 165
    goto :goto_8e

    .line 161
    :pswitch_82
    invoke-static {p0}, Landroid/os/PersistableBundle;->restoreFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/os/PersistableBundle;

    move-result-object v7

    move-object v2, v7

    .line 162
    goto :goto_8e

    .line 158
    :pswitch_88
    invoke-static {p0}, Landroid/content/pm/SuspendDialogInfo;->restoreFromXml(Lcom/android/modules/utils/TypedXmlPullParser;)Landroid/content/pm/SuspendDialogInfo;

    move-result-object v7
    :try_end_8c
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_12 .. :try_end_8c} :catch_25

    move-object v1, v7

    .line 159
    nop

    .line 170
    :goto_8e
    goto :goto_12

    .line 175
    :cond_8f
    goto :goto_96

    .line 172
    .end local v8    # "type":I
    :goto_90
    nop

    .line 173
    .local v6, "e":Lorg/xmlpull/v1/XmlPullParserException;
    const-string v7, "Exception while trying to parse SuspendParams, some fields may default"

    invoke-static {v0, v7, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 176
    .end local v6    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_96
    new-instance v0, Lcom/android/server/pm/pkg/SuspendParams;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/android/server/pm/pkg/SuspendParams;-><init>(Landroid/content/pm/SuspendDialogInfo;Landroid/os/PersistableBundle;Landroid/os/PersistableBundle;Z)V

    return-object v0

    :sswitch_data_9c
    .sparse-switch
        -0x20149871 -> :sswitch_51
        -0x15b69ed -> :sswitch_47
        0x61017530 -> :sswitch_3c
    .end sparse-switch

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_88
        :pswitch_82
        :pswitch_7c
    .end packed-switch
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .registers 7
    .param p1, "obj"    # Ljava/lang/Object;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 68
    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    .line 69
    return v0

    .line 71
    :cond_4
    instance-of v1, p1, Lcom/android/server/pm/pkg/SuspendParams;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 72
    return v2

    .line 74
    :cond_a
    move-object v1, p1

    check-cast v1, Lcom/android/server/pm/pkg/SuspendParams;

    .line 75
    .local v1, "other":Lcom/android/server/pm/pkg/SuspendParams;
    iget-object v3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    iget-object v4, v1, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    .line 76
    return v2

    .line 78
    :cond_18
    iget-object v3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    iget-object v4, v1, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    invoke-static {v3, v4}, Landroid/os/BaseBundle;->kindofEquals(Landroid/os/BaseBundle;Landroid/os/BaseBundle;)Z

    move-result v3

    if-nez v3, :cond_23

    .line 79
    return v2

    .line 81
    :cond_23
    iget-object v3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    iget-object v4, v1, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    invoke-static {v3, v4}, Landroid/os/BaseBundle;->kindofEquals(Landroid/os/BaseBundle;Landroid/os/BaseBundle;)Z

    move-result v3

    if-nez v3, :cond_2e

    .line 82
    return v2

    .line 84
    :cond_2e
    iget-boolean v3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mQuarantined:Z

    iget-boolean v4, v1, Lcom/android/server/pm/pkg/SuspendParams;->mQuarantined:Z

    if-eq v3, v4, :cond_35

    .line 85
    return v2

    .line 87
    :cond_35
    return v0
.end method

.method public getAppExtras()Landroid/os/PersistableBundle;
    .registers 2

    .line 184
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    return-object v0
.end method

.method public getDialogInfo()Landroid/content/pm/SuspendDialogInfo;
    .registers 2

    .line 180
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    return-object v0
.end method

.method public getLauncherExtras()Landroid/os/PersistableBundle;
    .registers 2

    .line 188
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    return-object v0
.end method

.method public hashCode()I
    .registers 5

    .line 92
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    invoke-static {v0}, Ljava/util/Objects;->hashCode(Ljava/lang/Object;)I

    move-result v0

    .line 93
    .local v0, "hashCode":I
    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    const/4 v3, 0x0

    if-eqz v2, :cond_14

    iget-object v2, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    invoke-virtual {v2}, Landroid/os/PersistableBundle;->size()I

    move-result v2

    goto :goto_15

    :cond_14
    move v2, v3

    :goto_15
    add-int/2addr v1, v2

    .line 94
    .end local v0    # "hashCode":I
    .local v1, "hashCode":I
    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    if-eqz v2, :cond_22

    iget-object v2, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    invoke-virtual {v2}, Landroid/os/PersistableBundle;->size()I

    move-result v3

    :cond_22
    add-int/2addr v0, v3

    .line 95
    .end local v1    # "hashCode":I
    .restart local v0    # "hashCode":I
    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/android/server/pm/pkg/SuspendParams;->mQuarantined:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    .line 96
    .end local v0    # "hashCode":I
    .restart local v1    # "hashCode":I
    return v1
.end method

.method public isQuarantined()Z
    .registers 2

    .line 192
    iget-boolean v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mQuarantined:Z

    return v0
.end method

.method public saveToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V
    .registers 7
    .param p1, "out"    # Lcom/android/modules/utils/TypedXmlSerializer;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    const-string/jumbo v0, "quarantined"

    iget-boolean v1, p0, Lcom/android/server/pm/pkg/SuspendParams;->mQuarantined:Z

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v1}, Lcom/android/modules/utils/TypedXmlSerializer;->attributeBoolean(Ljava/lang/String;Ljava/lang/String;Z)Lorg/xmlpull/v1/XmlSerializer;

    .line 106
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    if-eqz v0, :cond_1a

    .line 107
    const-string v0, "dialog-info"

    invoke-interface {p1, v2, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 108
    iget-object v1, p0, Lcom/android/server/pm/pkg/SuspendParams;->mDialogInfo:Landroid/content/pm/SuspendDialogInfo;

    invoke-virtual {v1, p1}, Landroid/content/pm/SuspendDialogInfo;->saveToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V

    .line 109
    invoke-interface {p1, v2, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 111
    :cond_1a
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    const-string v1, "FrameworkPackageUserState"

    if-eqz v0, :cond_34

    .line 112
    const-string v0, "app-extras"

    invoke-interface {p1, v2, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 114
    :try_start_25
    iget-object v3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mAppExtras:Landroid/os/PersistableBundle;

    invoke-virtual {v3, p1}, Landroid/os/PersistableBundle;->saveToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V
    :try_end_2a
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_25 .. :try_end_2a} :catch_2b

    .line 118
    goto :goto_31

    .line 115
    :catch_2b
    move-exception v3

    .line 116
    .local v3, "e":Lorg/xmlpull/v1/XmlPullParserException;
    const-string v4, "Exception while trying to write appExtras. Will be lost on reboot"

    invoke-static {v1, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 119
    .end local v3    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_31
    invoke-interface {p1, v2, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 121
    :cond_34
    iget-object v0, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    if-eqz v0, :cond_4d

    .line 122
    const-string/jumbo v0, "launcher-extras"

    invoke-interface {p1, v2, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->startTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 124
    :try_start_3e
    iget-object v3, p0, Lcom/android/server/pm/pkg/SuspendParams;->mLauncherExtras:Landroid/os/PersistableBundle;

    invoke-virtual {v3, p1}, Landroid/os/PersistableBundle;->saveToXml(Lcom/android/modules/utils/TypedXmlSerializer;)V
    :try_end_43
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3e .. :try_end_43} :catch_44

    .line 128
    goto :goto_4a

    .line 125
    :catch_44
    move-exception v3

    .line 126
    .restart local v3    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    const-string v4, "Exception while trying to write launcherExtras. Will be lost on reboot"

    invoke-static {v1, v4, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    .end local v3    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    :goto_4a
    invoke-interface {p1, v2, v0}, Lcom/android/modules/utils/TypedXmlSerializer;->endTag(Ljava/lang/String;Ljava/lang/String;)Lorg/xmlpull/v1/XmlSerializer;

    .line 131
    :cond_4d
    return-void
.end method
