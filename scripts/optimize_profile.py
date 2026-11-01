"""Preserve JPEG quality and publish only verified rights metadata.

Private inputs default to <repo>/privat; --private-root overrides
WEBSITE_PRIVATE_DIR. --output-root supports isolated regeneration checks.
Normal Jekyll builds use the committed derivatives and do not run this script.
"""
from pathlib import Path
import argparse
import hashlib
import json
import os
import tempfile
from xml.sax.saxutils import escape

root = Path(__file__).resolve().parents[1]


def prepare_profile(source, rights):
    if source[:2] != b"\xff\xd8":
        raise ValueError("Expected a JPEG profile photo")
    output = bytearray(source[:2])
    position = 2
    width = height = None
    found_scan = False
    while position < len(source):
        start = position
        if source[position] != 255:
            raise ValueError("Invalid JPEG marker")
        while position < len(source) and source[position] == 255:
            position += 1
        if position >= len(source):
            raise ValueError("Truncated JPEG marker")
        marker = source[position]
        position += 1
        if marker == 0xDA:
            # Preserve the complete compressed scan, including subsequent scans.
            output.extend(source[start:])
            found_scan = True
            break
        if marker in (0xD8, 0xD9) or 0xD0 <= marker <= 0xD7:
            output.extend(source[start:position])
            continue
        length = int.from_bytes(source[position:position + 2], "big")
        end = position + length
        if length < 2 or end > len(source):
            raise ValueError("Invalid JPEG segment length")
        if marker in (0xC0, 0xC1, 0xC2):
            height = int.from_bytes(source[position + 3:position + 5], "big")
            width = int.from_bytes(source[position + 5:position + 7], "big")
        if marker not in (0xE1, 0xED, 0xFE):  # EXIF/XMP, IPTC, comments
            output.extend(source[start:end])
        position = end
    if not width or not height or not found_scan:
        raise ValueError("Could not determine profile dimensions and image scan")

    # Add only public rights metadata; retain no camera/location/private metadata.
    # This changes JPEG metadata, never the pixels or the compressed image scan.
    # A display permission does not establish copyright ownership. Include a
    # copyright assertion only when a verified notice is explicitly supplied.
    copyright_metadata = ""
    if rights.get("copyright_notice"):
        copyright_metadata = (
            '<dc:rights><rdf:Alt><rdf:li xml:lang="x-default">'
            + escape(rights["copyright_notice"])
            + '</rdf:li></rdf:Alt></dc:rights>\n'
        )
    xmp = f'''<x:xmpmeta xmlns:x="adobe:ns:meta/">
<rdf:RDF xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#">
<rdf:Description rdf:about="" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:xmpRights="http://ns.adobe.com/xap/1.0/rights/">
{copyright_metadata}<xmpRights:Marked>True</xmpRights:Marked>
<xmpRights:WebStatement>{escape(rights["rights_url"])}</xmpRights:WebStatement>
<xmpRights:UsageTerms><rdf:Alt><rdf:li xml:lang="x-default">{escape(rights["usage_terms"])}</rdf:li></rdf:Alt></xmpRights:UsageTerms>
</rdf:Description></rdf:RDF></x:xmpmeta>'''
    payload = b"http://ns.adobe.com/xap/1.0/\x00" + xmp.encode("utf-8")
    if len(payload) + 2 > 65535:
        raise ValueError("Rights metadata exceeds JPEG segment limit")
    output[2:2] = b"\xff\xe1" + (len(payload) + 2).to_bytes(2, "big") + payload
    relative = "/assets/images/profile.jpg"
    version = hashlib.sha256(output).hexdigest()[:12]
    record = {
        "source": "/assets/images/profile.jpg", "source_width": width,
        "source_height": height, "source_bytes": len(source),
        "variants": [{"path": relative, "width": width, "height": height,
                      "bytes": len(output), "version": version}],
    }
    return bytes(output), record


def atomic_write(path, content):
    """Publish a complete file on its destination volume, or keep the old file."""
    path.parent.mkdir(parents=True, exist_ok=True)
    temporary_path = None
    try:
        with tempfile.NamedTemporaryFile(dir=path.parent, prefix=".image-", delete=False) as temporary:
            temporary_path = Path(temporary.name)
            temporary.write(content)
            temporary.flush()
            os.fsync(temporary.fileno())
        os.replace(temporary_path, path)
    finally:
        if temporary_path is not None:
            temporary_path.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--private-root", type=Path,
                        default=Path(os.environ.get("WEBSITE_PRIVATE_DIR") or root / "privat"))
    parser.add_argument("--output-root", type=Path, default=root,
                        help="write derivatives and manifest here (default: repository)")
    args = parser.parse_args()
    source_path = args.private_root.expanduser().resolve() / "assets/images/profile.jpg"
    output_root = args.output_root.expanduser().resolve()
    try:
        if not source_path.is_file():
            raise ValueError(f"Missing private portrait: {source_path}. Set --private-root or WEBSITE_PRIVATE_DIR. Jekyll builds do not need private inputs.")
        rights_records = json.loads((root / "_data/image_rights.json").read_text(encoding="utf-8-sig"))
        rights = next((r for r in rights_records if r["source"] == "/assets/images/profile.jpg"), None)
        if rights is None:
            raise ValueError("No profile rights record in _data/image_rights.json")
        output, record = prepare_profile(source_path.read_bytes(), rights)
        manifest_path = output_root / "_data/images.json"
        records = json.loads(manifest_path.read_text(encoding="utf-8-sig")) if manifest_path.exists() else []
        manifest = json.dumps([record] + [r for r in records if r["source"] != record["source"]], indent=2) + "\n"
        # Finish validation before publishing. Existing manifests remain valid on failure.
        relative = record["variants"][0]["path"]
        atomic_write(output_root / relative.lstrip("/"), output)
        atomic_write(manifest_path, manifest.encode("utf-8"))
    except (OSError, ValueError, KeyError, TypeError) as error:
        parser.error(str(error))
    print(f"Preserved original profile image quality: {record['source_width']} x {record['source_height']}; {len(output):,} bytes")
    print(f"Active profile image: {relative}")


if __name__ == "__main__":
    main()
