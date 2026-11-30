import { PDFDocument, StandardFonts, degrees, rgb } from 'pdf-lib';

const MAX_WATERMARK_PDF_BYTES = 15 * 1024 * 1024; // 15 MB safety ceiling on serverless memory

/**
 * Reads a Web ReadableStream into a Uint8Array up to maxBytes.
 * Returns null if the stream exceeds maxBytes.
 */
async function readStreamWithLimit(
  stream: ReadableStream<Uint8Array>,
  maxBytes: number
): Promise<Uint8Array | null> {
  const reader = stream.getReader();
  const chunks: Uint8Array[] = [];
  let total = 0;

  while (true) {
    const { done, value } = await reader.read();
    if (done) break;
    if (!value) continue;
    total += value.byteLength;
    if (total > maxBytes) {
      await reader.cancel().catch(() => {});
      return null;
    }
    chunks.push(value);
  }

  const out = new Uint8Array(total);
  let offset = 0;
  for (const c of chunks) {
    out.set(c, offset);
    offset += c.byteLength;
  }
  return out;
}

/**
 * Stamps a clean, non-destructive "Students of Bihar" watermark and footer onto
 * every page of a PDF buffer. Falls back cleanly to original bytes if a PDF is
 * encrypted, malformed, or larger than 15 MB.
 */
export async function applyStudentsOfBiharWatermark(
  input: Uint8Array
): Promise<Uint8Array> {
  if (input.byteLength === 0 || input.byteLength > MAX_WATERMARK_PDF_BYTES) {
    return input;
  }

  try {
    const pdfDoc = await PDFDocument.load(input, {
      ignoreEncryption: true,
      updateMetadata: false,
    });
    const font = await pdfDoc.embedFont(StandardFonts.HelveticaBold);
    const pages = pdfDoc.getPages();

    for (const page of pages) {
      const { width, height } = page.getSize();
      const diagFontSize = Math.max(22, Math.min(44, Math.round(width * 0.065)));
      const diagText = 'Students of Bihar';
      const diagWidth = font.widthOfTextAtSize(diagText, diagFontSize);

      // Centered subtle diagonal watermark across each page
      page.drawText(diagText, {
        x: Math.max(24, (width - diagWidth * 0.75) / 2),
        y: Math.max(40, height * 0.42),
        size: diagFontSize,
        font,
        color: rgb(0.12, 0.23, 0.54),
        opacity: 0.085,
        rotate: degrees(32),
      });

      // Crisp bottom-right & bottom-left footer attribution
      const footerText = 'Students of Bihar (Classes 9-12)  |  students.uhskaparpurakanti.in';
      const footerSize = 8.5;
      const footerWidth = font.widthOfTextAtSize(footerText, footerSize);
      page.drawText(footerText, {
        x: Math.max(18, (width - footerWidth) / 2),
        y: 12,
        size: footerSize,
        font,
        color: rgb(0.28, 0.34, 0.44),
        opacity: 0.55,
      });
    }

    return await pdfDoc.save({ useObjectStreams: false });
  } catch {
    return input;
  }
}

/**
 * Streams and watermarks a PDF from a Web ReadableStream, returning a Buffer
 * and byteLength ready for a Next.js Response. Falls back to raw stream if > 15 MB.
 */
export async function watermarkPdfStream(
  driveFileId: string,
  streamFactory: (fileId: string) => Promise<{
    stream: ReadableStream<Uint8Array>;
    contentLength: string | null;
  }>
): Promise<{
  body: Uint8Array | ReadableStream<Uint8Array>;
  contentLength: string | null;
}> {
  const initial = await streamFactory(driveFileId);
  const declaredLen = initial.contentLength ? Number(initial.contentLength) : 0;
  if (declaredLen > MAX_WATERMARK_PDF_BYTES) {
    return {
      body: initial.stream,
      contentLength: initial.contentLength,
    };
  }

  const rawBytes = await readStreamWithLimit(initial.stream, MAX_WATERMARK_PDF_BYTES);
  if (!rawBytes) {
    // Stream exceeded 15 MB mid-read; re-stream raw without buffering
    const fallback = await streamFactory(driveFileId);
    return {
      body: fallback.stream,
      contentLength: fallback.contentLength,
    };
  }

  const watermarked = await applyStudentsOfBiharWatermark(rawBytes);
  return {
    body: watermarked,
    contentLength: String(watermarked.byteLength),
  };
}
