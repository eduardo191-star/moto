.class public abstract Lcom/android/wifi/x/org/ksoap2/transport/Transport;
.super Ljava/lang/Object;
.source "Transport.java"


# instance fields
.field private bufferLength:I

.field public debug:Z

.field private prefixes:Ljava/util/HashMap;

.field protected proxy:Ljava/net/Proxy;

.field public requestDump:Ljava/lang/String;

.field public responseDump:Ljava/lang/String;

.field protected timeout:I

.field protected url:Ljava/lang/String;

.field private xmlVersionTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/net/Proxy;Ljava/lang/String;)V
    .registers 4

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x4e20

    .line 52
    iput v0, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->timeout:I

    const/4 v0, 0x1

    .line 54
    iput-boolean v0, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->debug:Z

    .line 59
    const-string v0, ""

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->xmlVersionTag:Ljava/lang/String;

    const/high16 v0, 0x40000

    .line 66
    iput v0, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->bufferLength:I

    .line 68
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->prefixes:Ljava/util/HashMap;

    .line 104
    iput-object p1, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->proxy:Ljava/net/Proxy;

    .line 105
    iput-object p2, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->url:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected createRequestData(Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/lang/String;)[B
    .registers 7

    .line 143
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    iget v1, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->bufferLength:I

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 145
    iget-object v1, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->xmlVersionTag:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write([B)V

    .line 148
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v1

    invoke-virtual {v1}, Lorg/xmlpull/v1/XmlPullParserFactory;->newSerializer()Lorg/xmlpull/v1/XmlSerializer;

    move-result-object v1

    .line 150
    iget-object v2, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->prefixes:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 151
    invoke-interface {v1, v0, p2}, Lorg/xmlpull/v1/XmlSerializer;->setOutput(Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 152
    :goto_25
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3d

    .line 153
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 154
    iget-object v3, p0, Lcom/android/wifi/x/org/ksoap2/transport/Transport;->prefixes:Ljava/util/HashMap;

    invoke-virtual {v3, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v1, p2, v3}, Lorg/xmlpull/v1/XmlSerializer;->setPrefix(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_25

    .line 156
    :cond_3d
    invoke-virtual {p1, v1}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->write(Lorg/xmlpull/v1/XmlSerializer;)V

    .line 157
    invoke-interface {v1}, Lorg/xmlpull/v1/XmlSerializer;->flush()V

    const/16 p0, 0xd

    .line 158
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    const/16 p0, 0xa

    .line 159
    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 160
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->flush()V

    .line 161
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method protected parseResponse(Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;Ljava/io/InputStream;)V
    .registers 5

    .line 128
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object p0

    invoke-virtual {p0}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object p0

    .line 129
    const-string v0, "http://xmlpull.org/v1/doc/features.html#process-namespaces"

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Lorg/xmlpull/v1/XmlPullParser;->setFeature(Ljava/lang/String;Z)V

    const/4 v0, 0x0

    .line 130
    invoke-interface {p0, p2, v0}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 131
    invoke-virtual {p1, p0}, Lcom/android/wifi/x/org/ksoap2/SoapEnvelope;->parse(Lorg/xmlpull/v1/XmlPullParser;)V

    .line 135
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    return-void
.end method
