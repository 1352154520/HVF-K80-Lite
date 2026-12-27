.class final Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PanelNumber.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/usama6878786/hypervolumefine/PanelNumber;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NumberDrawable"
.end annotation


# instance fields
.field private density:F

.field private height:I

.field private max:I

.field private opacity:I

.field private final paint:Landroid/text/TextPaint;

.field private scaledDensity:F

.field private text:Ljava/lang/String;

.field private final transform:Landroid/graphics/Matrix;

.field private volume:I

.field private width:I


# direct methods
.method constructor <init>()V
    .locals 3

    .line 336
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 325
    new-instance v0, Landroid/text/TextPaint;

    const/16 v1, 0x81

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    .line 326
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->transform:Landroid/graphics/Matrix;

    .line 330
    const-string v1, ""

    iput-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->text:Ljava/lang/String;

    const/4 v1, -0x1

    .line 331
    iput v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->volume:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 333
    iput v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->density:F

    .line 334
    iput v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->scaledDensity:F

    .line 337
    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 338
    const-string v1, "\'tnum\'"

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFontFeatureSettings(Ljava/lang/String;)V

    .line 339
    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 9

    .line 365
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->text:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_7

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->opacity:I

    if-eqz v0, :cond_7

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->width:I

    if-lez v0, :cond_7

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    if-gtz v0, :cond_0

    goto/16 :goto_5

    .line 368
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v0

    .line 369
    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->transform:Landroid/graphics/Matrix;

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 370
    iget v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->width:I

    iget v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v3, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 371
    iget v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->width:I

    iget v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    const/4 v4, 0x1

    if-le v1, v2, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    .line 372
    :goto_0
    iget-object v6, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    const/high16 v7, 0x41700000    # 15.0f

    iget v8, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->scaledDensity:F

    mul-float/2addr v8, v7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v1, v2

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {v6, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz v5, :cond_2

    .line 373
    iget v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    int-to-float v2, v2

    div-float/2addr v2, v1

    goto :goto_1

    :cond_2
    const/high16 v2, 0x422c0000    # 43.0f

    iget v6, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->density:F

    mul-float/2addr v6, v2

    iget v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    int-to-float v2, v2

    const v7, 0x3ea3d70a    # 0.32f

    mul-float/2addr v2, v7

    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 374
    :goto_1
    iget-object v6, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    iget-object v7, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->descent()F

    move-result v7

    add-float/2addr v6, v7

    div-float/2addr v6, v1

    sub-float v6, v2, v6

    .line 375
    iget v7, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->max:I

    if-lez v7, :cond_3

    iget v8, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->volume:I

    int-to-float v8, v8

    int-to-float v7, v7

    div-float/2addr v8, v7

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    if-eqz v5, :cond_4

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, v8, v2

    if-ltz v2, :cond_5

    goto :goto_3

    .line 377
    :cond_4
    iget v5, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    int-to-float v5, v5

    const/high16 v7, 0x3f800000    # 1.0f

    sub-float/2addr v7, v8

    mul-float/2addr v5, v7

    cmpg-float v2, v5, v2

    if-gtz v2, :cond_5

    :goto_3
    move v3, v4

    .line 379
    :cond_5
    iget-object v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    if-eqz v3, :cond_6

    const v3, -0xdadad7

    goto :goto_4

    :cond_6
    const v3, -0x80806

    :goto_4
    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 380
    iget-object v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    iget v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->opacity:I

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 381
    iget-object v2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->text:Ljava/lang/String;

    iget v3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->width:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    iget-object v1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->paint:Landroid/text/TextPaint;

    invoke-virtual {p1, v2, v3, v6, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 382
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->restoreToCount(I)V

    :cond_7
    :goto_5
    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    .line 386
    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->opacity:I

    if-eq v0, p1, :cond_0

    .line 387
    iput p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->opacity:I

    .line 388
    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->invalidateSelf()V

    :cond_0
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

.method setGeometry(Landroid/graphics/Matrix;III)V
    .locals 1

    .line 355
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->transform:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->width:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    if-eq v0, p3, :cond_1

    .line 356
    :cond_0
    iget-object v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->transform:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 357
    iput p2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->width:I

    .line 358
    iput p3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->height:I

    .line 359
    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->invalidateSelf()V

    .line 361
    :cond_1
    invoke-virtual {p0, p4}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->setAlpha(I)V

    return-void
.end method

.method update(IIFF)V
    .locals 1

    .line 343
    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->volume:I

    if-ne v0, p1, :cond_1

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->max:I

    if-ne v0, p2, :cond_1

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->density:F

    cmpl-float v0, v0, p3

    if-nez v0, :cond_1

    iget v0, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->scaledDensity:F

    cmpl-float v0, v0, p4

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 345
    :cond_1
    :goto_0
    iput p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->volume:I

    .line 346
    iput p2, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->max:I

    .line 347
    iput p3, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->density:F

    .line 348
    iput p4, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->scaledDensity:F

    if-gez p1, :cond_2

    .line 349
    const-string p1, ""

    goto :goto_1

    :cond_2
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->text:Ljava/lang/String;

    .line 350
    invoke-virtual {p0}, Lio/github/usama6878786/hypervolumefine/PanelNumber$NumberDrawable;->invalidateSelf()V

    return-void
.end method
