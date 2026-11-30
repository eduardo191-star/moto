.class public Lcom/android/server/scheduling/RebootStats;
.super Ljava/lang/Object;
.source "RebootStats.java"


# instance fields
.field private readyTimeMs:Ljava/lang/Long;

.field private startTimeMs:Ljava/lang/Long;

.field private timeUntilNextInteractionMs:Ljava/lang/Long;

.field private timesBlockedByAppActivity:Ljava/lang/Integer;

.field private timesBlockedByInteractivity:Ljava/lang/Integer;

.field private timesBlockedBySubsystems:Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static read(Lorg/xmlpull/v1/XmlPullParser;)Lcom/android/server/scheduling/RebootStats;
    .registers 5

    .line 120
    new-instance v0, Lcom/android/server/scheduling/RebootStats;

    invoke-direct {v0}, Lcom/android/server/scheduling/RebootStats;-><init>()V

    .line 122
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    .line 124
    :goto_8
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eq v1, v2, :cond_9c

    if-eq v1, v3, :cond_9c

    .line 126
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_1a

    goto :goto_8

    .line 127
    :cond_1a
    invoke-interface {p0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v1

    .line 128
    const-string v2, "startTimeMs"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 129
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 130
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 131
    invoke-virtual {v0, v1, v2}, Lcom/android/server/scheduling/RebootStats;->setStartTimeMs(J)V

    goto :goto_8

    .line 132
    :cond_32
    const-string v2, "readyTimeMs"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_46

    .line 133
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 134
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 135
    invoke-virtual {v0, v1, v2}, Lcom/android/server/scheduling/RebootStats;->setReadyTimeMs(J)V

    goto :goto_8

    .line 136
    :cond_46
    const-string v2, "timesBlockedByInteractivity"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 137
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 138
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 139
    invoke-virtual {v0, v1}, Lcom/android/server/scheduling/RebootStats;->setTimesBlockedByInteractivity(I)V

    goto :goto_8

    .line 140
    :cond_5a
    const-string v2, "timesBlockedByAppActivity"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 141
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 142
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 143
    invoke-virtual {v0, v1}, Lcom/android/server/scheduling/RebootStats;->setTimesBlockedByAppActivity(I)V

    goto :goto_8

    .line 144
    :cond_6e
    const-string v2, "timesBlockedBySubsystems"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_82

    .line 145
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 146
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 147
    invoke-virtual {v0, v1}, Lcom/android/server/scheduling/RebootStats;->setTimesBlockedBySubsystems(I)V

    goto :goto_8

    .line 148
    :cond_82
    const-string v2, "timeUntilNextInteractionMs"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_97

    .line 149
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->readText(Lorg/xmlpull/v1/XmlPullParser;)Ljava/lang/String;

    move-result-object v1

    .line 150
    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    .line 151
    invoke-virtual {v0, v1, v2}, Lcom/android/server/scheduling/RebootStats;->setTimeUntilNextInteractionMs(J)V

    goto/16 :goto_8

    .line 153
    :cond_97
    invoke-static {p0}, Lcom/android/server/scheduling/XmlParser;->skip(Lorg/xmlpull/v1/XmlPullParser;)V

    goto/16 :goto_8

    :cond_9c
    if-ne v1, v3, :cond_9f

    return-object v0

    .line 157
    :cond_9f
    new-instance p0, Ljavax/xml/datatype/DatatypeConfigurationException;

    const-string v0, "RebootStats is not closed"

    invoke-direct {p0, v0}, Ljavax/xml/datatype/DatatypeConfigurationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getReadyTimeMs()J
    .registers 3

    .line 30
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->readyTimeMs:Ljava/lang/Long;

    if-nez p0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    .line 33
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getStartTimeMs()J
    .registers 3

    .line 12
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->startTimeMs:Ljava/lang/Long;

    if-nez p0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    .line 15
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTimeUntilNextInteractionMs()J
    .registers 3

    .line 102
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timeUntilNextInteractionMs:Ljava/lang/Long;

    if-nez p0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    .line 105
    :cond_7
    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTimesBlockedByAppActivity()I
    .registers 1

    .line 66
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedByAppActivity:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 69
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getTimesBlockedByInteractivity()I
    .registers 1

    .line 48
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedByInteractivity:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 51
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getTimesBlockedBySubsystems()I
    .registers 1

    .line 84
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedBySubsystems:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 87
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method hasReadyTimeMs()Z
    .registers 1

    .line 37
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->readyTimeMs:Ljava/lang/Long;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method hasStartTimeMs()Z
    .registers 1

    .line 19
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->startTimeMs:Ljava/lang/Long;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method hasTimeUntilNextInteractionMs()Z
    .registers 1

    .line 109
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timeUntilNextInteractionMs:Ljava/lang/Long;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method hasTimesBlockedByAppActivity()Z
    .registers 1

    .line 73
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedByAppActivity:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method hasTimesBlockedByInteractivity()Z
    .registers 1

    .line 55
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedByInteractivity:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method hasTimesBlockedBySubsystems()Z
    .registers 1

    .line 91
    iget-object p0, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedBySubsystems:Ljava/lang/Integer;

    if-nez p0, :cond_6

    const/4 p0, 0x0

    return p0

    :cond_6
    const/4 p0, 0x1

    return p0
.end method

.method public setReadyTimeMs(J)V
    .registers 3

    .line 44
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootStats;->readyTimeMs:Ljava/lang/Long;

    return-void
.end method

.method public setStartTimeMs(J)V
    .registers 3

    .line 26
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootStats;->startTimeMs:Ljava/lang/Long;

    return-void
.end method

.method public setTimeUntilNextInteractionMs(J)V
    .registers 3

    .line 116
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootStats;->timeUntilNextInteractionMs:Ljava/lang/Long;

    return-void
.end method

.method public setTimesBlockedByAppActivity(I)V
    .registers 2

    .line 80
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedByAppActivity:Ljava/lang/Integer;

    return-void
.end method

.method public setTimesBlockedByInteractivity(I)V
    .registers 2

    .line 62
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedByInteractivity:Ljava/lang/Integer;

    return-void
.end method

.method public setTimesBlockedBySubsystems(I)V
    .registers 2

    .line 98
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/scheduling/RebootStats;->timesBlockedBySubsystems:Ljava/lang/Integer;

    return-void
.end method

.method write(Lcom/android/server/scheduling/XmlWriter;Ljava/lang/String;)V
    .registers 6

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 164
    const-string v0, ">\n"

    invoke-virtual {p1, v0}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 165
    invoke-virtual {p1}, Lcom/android/server/scheduling/XmlWriter;->increaseIndent()V

    .line 166
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->hasStartTimeMs()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 167
    const-string v1, "<startTimeMs>"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 168
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->getStartTimeMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 169
    const-string v1, "</startTimeMs>\n"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 171
    :cond_37
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->hasReadyTimeMs()Z

    move-result v1

    if-eqz v1, :cond_52

    .line 172
    const-string v1, "<readyTimeMs>"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->getReadyTimeMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 174
    const-string v1, "</readyTimeMs>\n"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 176
    :cond_52
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->hasTimesBlockedByInteractivity()Z

    move-result v1

    if-eqz v1, :cond_6d

    .line 177
    const-string v1, "<timesBlockedByInteractivity>"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 178
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->getTimesBlockedByInteractivity()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 179
    const-string v1, "</timesBlockedByInteractivity>\n"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 181
    :cond_6d
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->hasTimesBlockedByAppActivity()Z

    move-result v1

    if-eqz v1, :cond_88

    .line 182
    const-string v1, "<timesBlockedByAppActivity>"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 183
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->getTimesBlockedByAppActivity()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 184
    const-string v1, "</timesBlockedByAppActivity>\n"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 186
    :cond_88
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->hasTimesBlockedBySubsystems()Z

    move-result v1

    if-eqz v1, :cond_a3

    .line 187
    const-string v1, "<timesBlockedBySubsystems>"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 188
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->getTimesBlockedBySubsystems()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 189
    const-string v1, "</timesBlockedBySubsystems>\n"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 191
    :cond_a3
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->hasTimeUntilNextInteractionMs()Z

    move-result v1

    if-eqz v1, :cond_be

    .line 192
    const-string v1, "<timeUntilNextInteractionMs>"

    invoke-virtual {p1, v1}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 193
    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootStats;->getTimeUntilNextInteractionMs()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 194
    const-string p0, "</timeUntilNextInteractionMs>\n"

    invoke-virtual {p1, p0}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    .line 196
    :cond_be
    invoke-virtual {p1}, Lcom/android/server/scheduling/XmlWriter;->decreaseIndent()V

    .line 197
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "</"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/scheduling/XmlWriter;->print(Ljava/lang/String;)V

    return-void
.end method
