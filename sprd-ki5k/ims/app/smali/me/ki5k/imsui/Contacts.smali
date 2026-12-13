.class public Lme/ki5k/imsui/Contacts;
.super Ljava/lang/Object;
.source "Contacts.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lme/ki5k/imsui/Contacts$Info;
    }
.end annotation


# static fields
.field static final NONE:Lme/ki5k/imsui/Contacts$Info;

.field static final cache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Lme/ki5k/imsui/Contacts$Info;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 21
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lme/ki5k/imsui/Contacts;->cache:Ljava/util/HashMap;

    .line 22
    new-instance v0, Lme/ki5k/imsui/Contacts$Info;

    invoke-direct {v0}, Lme/ki5k/imsui/Contacts$Info;-><init>()V

    sput-object v0, Lme/ki5k/imsui/Contacts;->NONE:Lme/ki5k/imsui/Contacts$Info;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static avatar(Landroid/content/Context;Lme/ki5k/imsui/Contacts$Info;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 9

    .prologue
    const/4 v1, 0x0

    const/4 v7, 0x1

    const/high16 v8, 0x40000000    # 2.0f

    .line 90
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p3, p3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 91
    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 92
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 93
    if-eqz p1, :cond_0

    iget-object v3, p1, Lme/ki5k/imsui/Contacts$Info;->photo:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    .line 94
    iget-object v1, p1, Lme/ki5k/imsui/Contacts$Info;->photo:Landroid/graphics/Bitmap;

    .line 95
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 96
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    sub-int/2addr v5, v3

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    sub-int/2addr v6, v3

    div-int/lit8 v6, v6, 0x2

    invoke-static {v1, v5, v6, v3, v3}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 97
    invoke-static {v1, p3, p3, v7}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 98
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v5, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v1, v5, v6}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 99
    int-to-float v1, p3

    div-float/2addr v1, v8

    int-to-float v3, p3

    div-float/2addr v3, v8

    int-to-float v5, p3

    div-float/2addr v5, v8

    invoke-virtual {v4, v1, v3, v5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move-object v0, v2

    .line 127
    :goto_0
    return-object v0

    .line 102
    :cond_0
    if-eqz p1, :cond_2

    iget-object v3, p1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object p2, p1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    .line 103
    :cond_1
    :goto_1
    const/4 v3, 0x7

    new-array v3, v3, [I

    fill-array-data v3, :array_0

    .line 104
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    array-length v6, v3

    rem-int/2addr v5, v6

    aget v3, v3, v5

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 105
    int-to-float v3, p3

    div-float/2addr v3, v8

    int-to-float v5, p3

    div-float/2addr v5, v8

    int-to-float v6, p3

    div-float/2addr v6, v8

    invoke-virtual {v4, v3, v5, v6, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 106
    const/4 v3, 0x0

    .line 107
    if-eqz p1, :cond_5

    iget-object v0, p1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    if-eqz v0, :cond_5

    move v0, v1

    .line 108
    :goto_2
    iget-object v5, p1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v0, v5, :cond_5

    .line 109
    iget-object v5, p1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    .line 110
    invoke-static {v5}, Ljava/lang/Character;->isLetter(C)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 113
    :goto_3
    if-eqz v0, :cond_4

    .line 114
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 115
    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 116
    int-to-float v5, p3

    const v6, 0x3eeb851f    # 0.46f

    mul-float/2addr v5, v6

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 117
    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 118
    const-string v5, "sans-serif-medium"

    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 119
    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 120
    int-to-float v5, p3

    div-float/2addr v5, v8

    int-to-float v6, p3

    div-float/2addr v6, v8

    iget v7, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, v7

    div-float/2addr v1, v8

    sub-float v1, v6, v1

    invoke-virtual {v4, v0, v5, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_4
    move-object v0, v2

    .line 127
    goto :goto_0

    .line 102
    :cond_2
    if-nez p2, :cond_1

    const-string p2, ""

    goto :goto_1

    .line 108
    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 122
    :cond_4
    const v0, 0x7f020007

    invoke-virtual {p0, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 123
    int-to-float v1, p3

    const v3, 0x3e6147ae    # 0.22f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 124
    sub-int v3, p3, v1

    sub-int v5, p3, v1

    invoke-virtual {v0, v1, v1, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 125
    invoke-virtual {v0, v4}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_4

    :cond_5
    move-object v0, v3

    goto :goto_3

    .line 103
    nop

    :array_0
    .array-data 4
        -0xc47d0a
        -0x74a30a
        -0xeb475a
        -0xa61f5
        -0x13b767
        -0xef467f
        -0x9c990f
    .end array-data
.end method

.method public static declared-synchronized cached(Ljava/lang/String;)Lme/ki5k/imsui/Contacts$Info;
    .locals 3

    .prologue
    .line 25
    const-class v1, Lme/ki5k/imsui/Contacts;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lme/ki5k/imsui/Contacts;->cache:Ljava/util/HashMap;

    if-nez p0, :cond_0

    const-string p0, ""

    :cond_0
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/ki5k/imsui/Contacts$Info;

    .line 26
    sget-object v2, Lme/ki5k/imsui/Contacts;->NONE:Lme/ki5k/imsui/Contacts$Info;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-ne v0, v2, :cond_1

    const/4 v0, 0x0

    :cond_1
    monitor-exit v1

    return-object v0

    .line 25
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method static load(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    .locals 6

    .prologue
    const/4 v2, 0x1

    const/4 v0, 0x0

    .line 59
    .line 61
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 62
    :try_start_1
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 63
    const/4 v4, 0x1

    iput-boolean v4, v3, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 64
    const/4 v4, 0x0

    invoke-static {v1, v4, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 65
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 67
    :goto_0
    iget v4, v3, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    div-int/2addr v4, v2

    const/16 v5, 0x258

    if-le v4, v5, :cond_0

    mul-int/lit8 v2, v2, 0x2

    goto :goto_0

    .line 68
    :cond_0
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 69
    iput v2, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 70
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    .line 71
    const/4 v2, 0x0

    invoke-static {v1, v2, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v0

    .line 75
    if-eqz v1, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_2

    .line 73
    :cond_1
    :goto_1
    return-object v0

    .line 72
    :catch_0
    move-exception v1

    move-object v1, v0

    .line 75
    :goto_2
    if-eqz v1, :cond_1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_1

    :catch_1
    move-exception v1

    goto :goto_1

    :catchall_0
    move-exception v1

    move-object v2, v1

    move-object v3, v0

    :goto_3
    if-eqz v3, :cond_2

    :try_start_4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_3

    .line 76
    :cond_2
    :goto_4
    throw v2

    .line 75
    :catch_2
    move-exception v1

    goto :goto_1

    :catch_3
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object v3, v1

    goto :goto_3

    .line 72
    :catch_4
    move-exception v2

    goto :goto_2
.end method

.method public static declared-synchronized lookup(Landroid/content/Context;Ljava/lang/String;)Lme/ki5k/imsui/Contacts$Info;
    .locals 8

    .prologue
    const/4 v6, 0x0

    .line 31
    const-class v7, Lme/ki5k/imsui/Contacts;

    monitor-enter v7

    if-eqz p1, :cond_0

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    move-object v0, v6

    .line 55
    :cond_1
    :goto_0
    monitor-exit v7

    return-object v0

    .line 32
    :cond_2
    :try_start_1
    sget-object v0, Lme/ki5k/imsui/Contacts;->cache:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lme/ki5k/imsui/Contacts$Info;

    .line 33
    if-eqz v0, :cond_3

    sget-object v1, Lme/ki5k/imsui/Contacts;->NONE:Lme/ki5k/imsui/Contacts$Info;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v0, v1, :cond_1

    move-object v0, v6

    goto :goto_0

    .line 37
    :cond_3
    :try_start_2
    sget-object v0, Landroid/provider/ContactsContract$PhoneLookup;->CONTENT_FILTER_URI:Landroid/net/Uri;

    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "display_name"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "photo_uri"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "photo_thumb_uri"

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_2
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-result-object v0

    .line 42
    if-eqz v0, :cond_6

    :try_start_3
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 43
    new-instance v1, Lme/ki5k/imsui/Contacts$Info;

    invoke-direct {v1}, Lme/ki5k/imsui/Contacts$Info;-><init>()V

    .line 44
    const/4 v2, 0x0

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lme/ki5k/imsui/Contacts$Info;->name:Ljava/lang/String;

    .line 45
    const/4 v2, 0x1

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 46
    if-nez v2, :cond_4

    const/4 v2, 0x2

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 47
    :cond_4
    if-eqz v2, :cond_5

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-static {p0, v2}, Lme/ki5k/imsui/Contacts;->load(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v1, Lme/ki5k/imsui/Contacts$Info;->photo:Landroid/graphics/Bitmap;
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_5
    move-object v6, v1

    .line 52
    :cond_6
    if-eqz v0, :cond_a

    :try_start_4
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    move-object v0, v6

    .line 54
    :goto_1
    sget-object v2, Lme/ki5k/imsui/Contacts;->cache:Ljava/util/HashMap;

    if-nez v0, :cond_8

    sget-object v1, Lme/ki5k/imsui/Contacts;->NONE:Lme/ki5k/imsui/Contacts$Info;

    :goto_2
    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_0

    .line 31
    :catchall_0
    move-exception v0

    monitor-exit v7

    throw v0

    .line 49
    :catch_0
    move-exception v0

    move-object v0, v6

    .line 52
    :goto_3
    if-eqz v0, :cond_9

    :try_start_5
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    move-object v0, v6

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v1, v0

    :goto_4
    if-eqz v6, :cond_7

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 53
    :cond_7
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :cond_8
    move-object v1, v0

    .line 54
    goto :goto_2

    .line 52
    :catchall_2
    move-exception v1

    move-object v6, v0

    goto :goto_4

    .line 49
    :catch_1
    move-exception v1

    goto :goto_3

    :cond_9
    move-object v0, v6

    goto :goto_1

    :cond_a
    move-object v0, v6

    goto :goto_1
.end method

.method public static pretty(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 80
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    const-string p0, "Unknown number"

    .line 85
    :cond_1
    :goto_0
    return-object p0

    .line 82
    :cond_2
    :try_start_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 83
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    move-result v1

    if-nez v1, :cond_1

    move-object p0, v0

    goto :goto_0

    .line 84
    :catch_0
    move-exception v0

    goto :goto_0
.end method
