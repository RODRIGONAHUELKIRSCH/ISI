# Script PowerShell para crear presentacion.pptx usando System.IO.Packaging
# Estructura Open XML para PowerPoint 2007+

Add-Type -AssemblyName System.IO
Add-Type -AssemblyName System.IO.Packaging

$outputFile = "C:\Users\mrnaa\OneDrive\Desktop\Material de Estudio Final lenguaje y comunicaicones\presentacion.pptx"

# Eliminar archivo si existe
if (Test-Path $outputFile) { Remove-Item $outputFile -Force }

# Crear ZIP (PPTX es un ZIP)
Add-Type -AssemblyName System.IO.Compression.FileSystem

$tempDir = New-Item -ItemType Directory -Path "$env:TEMP\presentacion_$([guid]::NewGuid())" -Force

# Crear estructura de directorios
$dirs = @(
    "_rels",
    "ppt\_rels",
    "ppt\slides\_rels",
    "ppt\theme",
    "docProps"
)
foreach ($d in $dirs) {
    New-Item -ItemType Directory -Path (Join-Path $tempDir.FullName $d) -Force | Out-Null
}

# Contenido de los archivos XML
$contentTypes = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
<Default Extension="xml" ContentType="application/xml"/>
<Override PartName="/ppt/presentation.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.presentation.main+xml"/>
<Override PartName="/ppt/slides/slide1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide2.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide3.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide4.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide5.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide6.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide7.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/slides/slide8.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slide+xml"/>
<Override PartName="/ppt/theme/theme1.xml" ContentType="application/vnd.openxmlformats-officedocument.theme+xml"/>
<Override PartName="/ppt/slideLayouts/slideLayout1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideLayout+xml"/>
<Override PartName="/ppt/slideMasters/slideMaster1.xml" ContentType="application/vnd.openxmlformats-officedocument.presentationml.slideMaster+xml"/>
<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>
<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>
</Types>
'@

$rels = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="ppt/presentation.xml"/>
<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>
<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>
</Relationships>
'@

$coreProps = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:dcterms="http://purl.org/dc/terms/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
<dc:title>El texto expositivo - Lecci&#243;n de 8 minutos</dc:title>
<dc:creator>Mag. Risbelys Querales</dc:creator>
</cp:coreProperties>
'@

$appProps = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties" xmlns:vt="http://schemas.openxmlformats.org/officeDocument/2006/docPropsVTypes">
<Application>Microsoft PowerPoint</Application>
</Properties>
'@

$presRels = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideMaster" Target="slideMasters/slideMaster1.xml"/>
<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme" Target="theme/theme1.xml"/>
<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout" Target="slideLayouts/slideLayout1.xml"/>
<Relationship Id="rId4" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide1.xml"/>
<Relationship Id="rId5" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide2.xml"/>
<Relationship Id="rId6" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide3.xml"/>
<Relationship Id="rId7" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide4.xml"/>
<Relationship Id="rId8" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide5.xml"/>
<Relationship Id="rId9" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide6.xml"/>
<Relationship Id="rId10" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide7.xml"/>
<Relationship Id="rId11" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/slide" Target="slides/slide8.xml"/>
</Relationships>
'@

$presentation = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:presentation xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<p:sldMasterIdLst><p:sldMasterId id="1" r:id="rId1"/></p:sldMasterIdLst>
<p:sldIdLst><p:sldId id="256" r:id="rId4"/><p:sldId id="257" r:id="rId5"/><p:sldId id="258" r:id="rId6"/><p:sldId id="259" r:id="rId7"/><p:sldId id="260" r:id="rId8"/><p:sldId id="261" r:id="rId9"/><p:sldId id="262" r:id="rId10"/><p:sldId id="263" r:id="rId11"/></p:sldIdLst>
<p:sldSz cx="9144000" cy="5143500"/>
<p:notesSz cx="6858000" cy="9144000"/>
</p:presentation>
'@

$slideMaster = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sldMaster xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<p:cSld><p:spTree><p:nvGrpSpPr><p:cNvPr id="1" name=""/><p:cNvGrpSpPr/></p:nvGrpSpPr><p:grpSpPr/></p:spTree></p:cSld>
<p:clrMap bg1="bg1" tx1="tx1" bg2="bg2" tx2="tx2" accent1="accent1" accent2="accent2" accent3="accent3" accent4="accent4" accent5="accent5" accent6="accent6" hlink="hlink" folHlink="folHlink"/>
</p:sldMaster>
'@

$slideLayout = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sldLayout xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" type="title" preserve="1"/>
'@

$theme = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<a:theme xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" name="Office"><a:themeElements><a:clrScheme name="Office"><a:dk1><a:sysClr val="windowText" lastClr="000000"/></a:dk1><a:lt1><a:sysClr val="window" lastClr="FFFFFF"/></a:lt1><a:dk2><a:srgbClr val="1F497D"/></a:dk2><a:lt2><a:srgbClr val="EEECE1"/></a:lt2><a:accent1><a:srgbClr val="4F81BD"/></a:accent1><a:accent2><a:srgbClr val="C0504D"/></a:accent2><a:accent3><a:srgbClr val="9BBB59"/></a:accent3><a:accent4><a:srgbClr val="8064A2"/></a:accent4><a:accent5><a:srgbClr val="4BACC6"/></a:accent5><a:accent6><a:srgbClr val="F79646"/></a:accent6><a:hlink><a:srgbClr val="0000FF"/></a:hlink><a:folHlink><a:srgbClr val="800080"/></a:folHlink></a:clrScheme><a:fontScheme name="Office"><a:majorFont><a:latin typeface="Calibri"/><a:ea typeface=""/><a:cs typeface=""/></a:majorFont><a:minorFont><a:latin typeface="Calibri"/><a:ea typeface=""/><a:cs typeface=""/></a:minorFont></a:fontScheme><a:fmtScheme name="Office"><a:fillStyleLst><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:fillStyleLst><a:lnStyleLst><a:ln><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln><a:ln><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln><a:ln><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:ln></a:lnStyleLst><a:effectStyleLst><a:effectStyle><a:effectLst/></a:effectStyle><a:effectStyle><a:effectLst/></a:effectStyle><a:effectStyle><a:effectLst/></a:effectStyle></a:effectStyleLst><a:bgFillStyleLst><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill><a:solidFill><a:schemeClr val="phClr"/></a:solidFill></a:bgFillStyleLst></a:fmtScheme></a:themeElements></a:theme>
'@

# Generador de slide
function New-Slide($title, $body) {
    $bodyLines = ($body -split "`n") | ForEach-Object { [System.Security.SecurityElement]::Escape($_) }
    $bodyParagraphs = ($body -split "`n") | ForEach-Object {
        $a = ([System.Security.SecurityElement]::Escape($_))
        "<a:p><a:r><a:rPr lang=\"es-AR\"/><a:t>$a</a:t></a:r></a:p>"
    }
    $bodyXml = $bodyParagraphs -join ""
    $titleSafe = [System.Security.SecurityElement]::Escape($title)
    return @"
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<p:sld xmlns:p="http://schemas.openxmlformats.org/presentationml/2006/main" xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<p:cSld>
<p:sp>
<p:nvSpPr><p:cNvPr id="1" name="Title"/><p:cNvSpPr/><p:nvSpPr/></p:nvSpPr>
<p:spPr><a:xfrm><a:off x="457200" y="274638"/><a:ext cx="8229600" cy="457200"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom><a:solidFill><a:srgbClr val="1F497D"/></a:solidFill></p:spPr>
<p:txBody>
<a:bodyPr/><a:lstStyle/><a:p><a:pPr algn="ctr"/><a:r><a:rPr lang="es-AR" sz="32" b="1"><a:solidFill><a:srgbClr val="FFFFFF"/></a:solidFill></a:rPr><a:t>$titleSafe</a:t></a:r></a:p>
</p:txBody>
</p:sp>
<p:sp>
<p:nvSpPr><p:cNvPr id="2" name="Body"/><p:cNvSpPr/><p:nvSpPr/></p:nvSpPr>
<p:spPr><a:xfrm><a:off x="457200" y="822960"/><a:ext cx="8229600" cy="3505200"/></a:xfrm><a:prstGeom prst="rect"><a:avLst/></a:prstGeom><a:solidFill><a:srgbClr val="F2F2F2"/></a:solidFill></p:spPr>
<p:txBody>
<a:bodyPr/><a:lstStyle/>
$bodyXml
</p:txBody>
</p:sp>
</p:cSld>
</p:sld>
"@
}

# Definir slides
$slides = @(
    @{
        title = "El texto expositivo - Lecci&#243;n de 8 minutos"
        body = "Mag. Risbelys Querales`nLenguaje y Comunicaciones`nUniversidad de la Cuenca del Plata"
    },
    @{
        title = "&#191;Por qu&#233; importa? (Apertura)"
        body = "Piensen en la &#250;ltima vez que tuvieron que explicar algo en el &#225;mbito acad&#233;mico o profesional.`nCasi siempre, lo que hicieron fue producir un texto expositivo.`nEs la base de manuales, informes, art&#237;culos, clases y documentaci&#243;n t&#233;cnica."
    },
    @{
        title = "Definici&#243;n y prop&#243;sito (Zamudio y Atorresi, 2000)"
        body = "Un texto expositivo es un tipo de texto cuyo prop&#243;sito es explicar o informar acerca de un tema.`nCaracter&#237;sticas:`n- Apariencia de objetividad`n- Lenguaje claro y acorde con la tem&#225;tica`n- Tercera persona del singular`n- Pocas marcas de subjetividad`n- Presente atemporal y pret&#233;rito perfecto"
    },
    @{
        title = "Secuencia: MARCO &#8594; TEMA &#8594; EXPLICACI&#211;N &#8594; CONCLUSI&#211;N"
        body = "1. MARCO: &#191;por qu&#233; importa este tema?`n2. TEMA: &#191;de qu&#233; vamos a hablar?`n3. EXPLICACI&#211;N: desarrollo con estrategias expositivas`n4. CONCLUSI&#211;N: evaluaci&#243;n final del autor`nLas cuatro partes son obligatorias. Si falta una, el texto se desmorona."
    },
    @{
        title = "Las 4 estrategias expositivas"
        body = "1. Definici&#243;n: &#191;qu&#233; es?`n- Tipos: nominal, descriptiva, funcional, por ejemplos, por contraste`n`n2. Ejemplo: caso concreto que ilustra el tema`n`n3. Descripci&#243;n: &#191;c&#243;mo es? Caracteriza el referente`n`n4. Comparaci&#243;n: &#191;en qu&#233; se parece/diferencia? Semejanzas y diferencias"
    },
    @{
        title = "Ejemplo aplicado: agente vs IAG"
        body = "Definici&#243;n: 'Un agente es una entidad dentro de un sistema inform&#225;tico que percibe informaci&#243;n de su entorno, la procesa y ejecuta acciones en funci&#243;n de determinados criterios'.`n`nComparaci&#243;n: 'Una IA generativa es un sistema que crea contenido nuevo a partir de instrucciones. Un agente, en cambio, es una entidad que percibe su entorno, toma decisiones y ejecuta acciones para cumplir objetivos'."
    },
    @{
        title = "Conclusi&#243;n: tres ideas fuerza"
        body = "1. El texto expositivo sigue una secuencia de cuatro pasos: marco, tema, explicaci&#243;n y conclusi&#243;n.`n`n2. Las cuatro estrategias principales son: definici&#243;n, ejemplo, descripci&#243;n y comparaci&#243;n.`n`n3. Un buen texto expositivo requiere un explicador competente: conoce el referente, anticipa al destinatario y verifica la comprensi&#243;n."
    },
    @{
        title = "Referencias bibliogr&#225;ficas (APA 7)"
        body = "Calsamiglia, H. y Tus&#243;n, A. (1999). Las cosas del decir. Ariel.`n`nZamudio, B. y Atorresi, A. (2000). La explicaci&#243;n. Eudeba.`n`nBeaugrande, R. de y Dressler, W. (1981). Introduction to text linguistics. Longman.`n`nBajt&#237;n, M. (1982). El problema de los g&#233;neros discursivos. Siglo XXI.`n`nCassany, D. (1999). Construir la escritura. Paid&#243;s."
    }
)

# Escribir archivos
Set-Content -Path (Join-Path $tempDir.FullName "[Content_Types].xml") -Value $contentTypes -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "_rels\.rels") -Value $rels -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "docProps\core.xml") -Value $coreProps -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "docProps\app.xml") -Value $appProps -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "ppt\_rels\presentation.xml.rels") -Value $presRels -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "ppt\presentation.xml") -Value $presentation -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "ppt\slideMasters\slideMaster1.xml") -Value $slideMaster -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "ppt\slideLayouts\slideLayout1.xml") -Value $slideLayout -Encoding UTF8
Set-Content -Path (Join-Path $tempDir.FullName "ppt\theme\theme1.xml") -Value $theme -Encoding UTF8

for ($i = 0; $i -lt $slides.Count; $i++) {
    $slideNum = $i + 1
    $slideXml = New-Slide $slides[$i].title $slides[$i].body
    Set-Content -Path (Join-Path $tempDir.FullName "ppt\slides\slide$slideNum.xml") -Value $slideXml -Encoding UTF8
    $slideRels = "<?xml version=`"1.0`" encoding=`"UTF-8`" standalone=`"yes`"?>`n<Relationships xmlns=`"http://schemas.openxmlformats.org/package/2006/relationships`">`n<Relationship Id=`"rId1`" Type=`"http://schemas.openxmlformats.org/officeDocument/2006/relationships/slideLayout`" Target=`"../slideLayouts/slideLayout1.xml`"/>`n</Relationships>"
    Set-Content -Path (Join-Path $tempDir.FullName "ppt\slides\_rels\slide$slideNum.xml.rels") -Value $slideRels -Encoding UTF8
}

# Crear ZIP usando System.IO.Compression
[System.IO.Compression.ZipFile]::CreateFromDirectory($tempDir.FullName, $outputFile, [System.IO.Compression.CompressionLevel]::Optimal, $false)

# Limpiar
Remove-Item -Recurse -Force $tempDir

Write-Host "Archivo PPTX creado correctamente en: $outputFile"
Write-Host "Tama&#241;o: $((Get-Item $outputFile).Length) bytes"
