.class public abstract Lcom/android/server/uwb/secure/csml/FiRaResponse;
.super Ljava/lang/Object;
.source "FiRaResponse.java"


# static fields
.field public static final PROPRIETARY_RESPONSE_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;


# instance fields
.field public final statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 27
    new-instance v0, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    const/16 v1, 0x71

    invoke-direct {v0, v1}, Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;-><init>(B)V

    sput-object v0, Lcom/android/server/uwb/secure/csml/FiRaResponse;->PROPRIETARY_RESPONSE_TAG:Lcom/android/server/uwb/secure/iso7816/TlvDatum$Tag;

    return-void
.end method

.method protected constructor <init>(I)V
    .registers 2

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    invoke-static {p1}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->fromInt(I)Lcom/android/server/uwb/secure/iso7816/StatusWord;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    return-void
.end method


# virtual methods
.method public isSuccess()Z
    .registers 2

    .line 42
    iget-object p0, p0, Lcom/android/server/uwb/secure/csml/FiRaResponse;->statusWord:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    sget-object v0, Lcom/android/server/uwb/secure/iso7816/StatusWord;->SW_NO_ERROR:Lcom/android/server/uwb/secure/iso7816/StatusWord;

    invoke-virtual {p0, v0}, Lcom/android/server/uwb/secure/iso7816/StatusWord;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method
