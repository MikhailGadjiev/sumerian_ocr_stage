# Sumerian OCR Stage MVP

Human-in-the-loop OCR stage for Sumerian cuneiform recognition.

## Features

- YOLO-based sign detection
- Bounding box visualization
- Confidence scores
- Reading-order reconstruction
- Expert correction interface
- Autography rendering
- OCR sequence export

## Architecture

Image
->
YOLO detection
->
Bounding boxes
->
Reading order reconstruction
->
OCR sequence
->
Expert correction
->
Autography rendering

## Launch

```bash
./launcher.sh
