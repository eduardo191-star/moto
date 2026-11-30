.class public final Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;
.super Ljava/lang/Object;
.source "WapPushOverSms.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/telephony/WapPushOverSms;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x14
    name = "DecodedResult"
.end annotation


# instance fields
.field public blacklist contentType:Ljava/lang/String;

.field public blacklist contentTypeParameters:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public blacklist header:[B

.field public blacklist intentData:[B

.field public blacklist mimeType:Ljava/lang/String;

.field blacklist parsedPdu:Lcom/google/android/mms/pdu/GenericPdu;

.field public blacklist pduType:I

.field public blacklist phoneId:I

.field public blacklist statusCode:I

.field public blacklist subId:I

.field final synthetic blacklist this$0:Lcom/android/internal/telephony/WapPushOverSms;

.field public blacklist transactionId:I

.field public blacklist wapAppId:Ljava/lang/String;


# direct methods
.method protected constructor blacklist <init>(Lcom/android/internal/telephony/WapPushOverSms;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 490
    iput-object p1, p0, Lcom/android/internal/telephony/WapPushOverSms$DecodedResult;->this$0:Lcom/android/internal/telephony/WapPushOverSms;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
