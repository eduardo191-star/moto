.class public final Landroid/os/vibrator/persistence/VibrationXmlParser$VibrationXmlParserException;
.super Ljava/lang/Exception;
.source "VibrationXmlParser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/vibrator/persistence/VibrationXmlParser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "VibrationXmlParserException"
.end annotation


# direct methods
.method private constructor blacklist <init>(Ljava/lang/String;)V
    .registers 2
    .param p1, "message"    # Ljava/lang/String;

    .line 300
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 301
    return-void
.end method

.method private constructor blacklist <init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 3
    .param p1, "message"    # Ljava/lang/String;
    .param p2, "cause"    # Ljava/lang/Throwable;

    .line 296
    invoke-direct {p0, p1, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 297
    return-void
.end method

.method synthetic constructor blacklist <init>(Ljava/lang/String;Ljava/lang/Throwable;Landroid/os/vibrator/persistence/VibrationXmlParser$VibrationXmlParserException-IA;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/os/vibrator/persistence/VibrationXmlParser$VibrationXmlParserException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
