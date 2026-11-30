.class Lcom/android/server/wifi/LogcatLog$RealLogMessage;
.super Ljava/lang/Object;
.source "LogcatLog.java"

# interfaces
.implements Lcom/android/server/wifi/WifiLog$LogMessage;


# instance fields
.field private final mFormat:Ljava/lang/String;

.field private final mLogLevel:I

.field private mNextFormatCharPos:I

.field private final mStringBuilder:Ljava/lang/StringBuilder;

.field private final mTag:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/4 v0, 0x0

    .line 148
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mLogLevel:I

    .line 153
    iput-object p2, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mTag:Ljava/lang/String;

    .line 154
    iput-object p3, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    .line 155
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    const/4 p2, 0x0

    .line 156
    iput p2, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    if-eqz p4, :cond_1d

    .line 158
    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    return-void
.end method

.method private copyUntilPlaceholder()V
    .registers 5

    .line 223
    iget v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_b

    return-void

    .line 227
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    const/16 v1, 0x25

    iget v2, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1e

    .line 229
    iget-object v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    .line 232
    :cond_1e
    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    iget v3, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    invoke-virtual {v1, v2, v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 233
    iput v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    return-void
.end method


# virtual methods
.method public c(J)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 5

    .line 181
    invoke-direct {p0}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->copyUntilPlaceholder()V

    .line 182
    iget v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_18

    .line 183
    iget-object v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 184
    iget p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    :cond_18
    return-object p0
.end method

.method public c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 4

    .line 171
    invoke-direct {p0}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->copyUntilPlaceholder()V

    .line 172
    iget v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_18

    .line 173
    iget-object v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 174
    iget p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    :cond_18
    return-object p0
.end method

.method public c(Z)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 4

    .line 201
    invoke-direct {p0}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->copyUntilPlaceholder()V

    .line 202
    iget v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_18

    .line 203
    iget-object v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 204
    iget p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    :cond_18
    return-object p0
.end method

.method public flush()V
    .registers 5

    .line 211
    iget v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_17

    .line 212
    iget-object v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mFormat:Ljava/lang/String;

    iget v2, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mNextFormatCharPos:I

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    .line 214
    :cond_17
    iget v0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mLogLevel:I

    iget-object v1, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mTag:Ljava/lang/String;

    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Landroid/util/Log;->println(ILjava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public r(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;
    .registers 2

    .line 166
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->c(Ljava/lang/String;)Lcom/android/server/wifi/WifiLog$LogMessage;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .registers 1

    .line 219
    iget-object p0, p0, Lcom/android/server/wifi/LogcatLog$RealLogMessage;->mStringBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
